-- 0097 · Capacitación CEINFES: prueba de entrada y de salida por QR (dic 2026)
--
-- Producto nuevo "Capacitación CEINFES". Sus cursos no tienen ruta: son una
-- prueba de ENTRADA y una de SALIDA que los asistentes responden SIN cuenta,
-- escaneando un QR que genera el tutor. Se identifican con nombre y correo; el
-- correo une las dos pruebas. La capacitación se hace fuera de la plataforma.
--
--   courses.assessment_mode = 'prepost'  → curso de entrada y salida.
--   Sus dos módulos quiz llevan challenge_data.phase = 'pre' | 'post'
--   (sin la marca: el primer quiz por orden es la entrada y el segundo la salida).
--
--   prepost_sessions      un grupo de capacitación del tutor: código, título y
--                         COPIA de las preguntas con sus respuestas (editar el
--                         curso después no cambia un grupo ya creado).
--   prepost_participants  asistente (nombre + correo, único por grupo).
--   prepost_responses     una respuesta por asistente y prueba, calificada en
--                         el servidor.
--
-- Anti-trampa: los asistentes (anon) solo llegan por las RPC security definer;
-- prepost_get_test les entrega las preguntas SIN la respuesta correcta. Solo al
-- enviar la prueba de salida reciben su informe completo (entrada + salida).
--
-- Idempotente. Requiere 0096 (productos). Ejecutar manual en el SQL Editor.

insert into public.products (id, name, description, icon, color, sort_order) values
  ('capacitacion-ceinfes', 'Capacitación CEINFES',
   'Capacitaciones presenciales con prueba de entrada y de salida por código QR.', '📋', '#2563EB', 4)
on conflict (id) do nothing;

alter table public.courses add column if not exists assessment_mode text;
do $$ begin
  if not exists (select 1 from pg_constraint where conname = 'courses_assessment_mode_chk') then
    alter table public.courses add constraint courses_assessment_mode_chk
      check (assessment_mode is null or assessment_mode in ('prepost'));
  end if;
end $$;

-- ── Tablas ──
create table if not exists public.prepost_sessions (
  id             uuid primary key default gen_random_uuid(),
  code           text not null unique,
  course_id      uuid not null references public.courses(id) on delete cascade,
  tutor_id       uuid references public.profiles(id) on delete set null default auth.uid(),
  title          text not null,
  pre_questions  jsonb not null default '[]'::jsonb,
  post_questions jsonb not null default '[]'::jsonb,
  pre_open       boolean not null default true,
  post_open      boolean not null default false,
  created_at     timestamptz not null default now(),
  closed_at      timestamptz
);
create index if not exists prepost_sessions_tutor_idx on public.prepost_sessions (tutor_id, created_at desc);

create table if not exists public.prepost_participants (
  id         uuid primary key default gen_random_uuid(),
  session_id uuid not null references public.prepost_sessions(id) on delete cascade,
  nombre     text not null,
  correo     text not null,                -- siempre en minúsculas, sin espacios
  created_at timestamptz not null default now(),
  unique (session_id, correo)
);

create table if not exists public.prepost_responses (
  id             uuid primary key default gen_random_uuid(),
  session_id     uuid not null references public.prepost_sessions(id) on delete cascade,
  participant_id uuid not null references public.prepost_participants(id) on delete cascade,
  phase          text not null check (phase in ('pre', 'post')),
  answers        jsonb not null,           -- [índice elegido | null] en el orden de las preguntas
  correct        int not null,
  total          int not null,
  submitted_at   timestamptz not null default now(),
  unique (participant_id, phase)
);
create index if not exists prepost_responses_session_idx on public.prepost_responses (session_id);

-- ── RLS: el tutor ve y maneja SUS grupos; el admin, todos. Los asistentes no
-- tienen policies: entran solo por las RPC de abajo. ──
alter table public.prepost_sessions     enable row level security;
alter table public.prepost_participants enable row level security;
alter table public.prepost_responses    enable row level security;

create or replace function public.prepost_is_owner(p_session uuid)
returns boolean language sql stable security definer set search_path = public as $$
  select public.is_admin() or exists (
    select 1 from public.prepost_sessions s where s.id = p_session and s.tutor_id = auth.uid());
$$;

drop policy if exists prepost_sessions_owner on public.prepost_sessions;
create policy prepost_sessions_owner on public.prepost_sessions for all to authenticated
  using (tutor_id = auth.uid() or public.is_admin())
  with check (tutor_id = auth.uid() or public.is_admin());

drop policy if exists prepost_participants_owner on public.prepost_participants;
create policy prepost_participants_owner on public.prepost_participants for select to authenticated
  using (public.prepost_is_owner(session_id));
drop policy if exists prepost_participants_owner_del on public.prepost_participants;
create policy prepost_participants_owner_del on public.prepost_participants for delete to authenticated
  using (public.prepost_is_owner(session_id));

drop policy if exists prepost_responses_owner on public.prepost_responses;
create policy prepost_responses_owner on public.prepost_responses for select to authenticated
  using (public.prepost_is_owner(session_id));

-- ── Preguntas de una fase desde los módulos del curso ──
create or replace function public._prepost_course_questions(p_course uuid, p_phase text)
returns jsonb language sql stable security definer set search_path = public as $$
  with quizzes as (
    select m.challenge_data cd, m.challenge_data->>'phase' ph,
           row_number() over (order by m."order", m.created_at) rn
      from public.course_modules m
     where m.course_id = p_course and m.is_enabled and m.challenge_type = 'quiz'
  )
  select coalesce(
    (select cd->'questions' from quizzes where ph = p_phase limit 1),
    (select cd->'questions' from quizzes
      where not exists (select 1 from quizzes where ph in ('pre', 'post'))
        and rn = case when p_phase = 'pre' then 1 else 2 end),
    '[]'::jsonb);
$$;

-- ── Tutor: crear un grupo de capacitación ──
create or replace function public.create_prepost_session(p_course_id uuid, p_title text)
returns public.prepost_sessions
language plpgsql security definer set search_path = public as $$
declare
  v_pre jsonb; v_post jsonb; v_code text; v_row public.prepost_sessions;
  alphabet constant text := 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
begin
  if not (public.is_instructor() or public.is_admin()) then
    raise exception 'Solo un tutor o un administrador puede crear el grupo';
  end if;
  if coalesce(trim(p_title), '') = '' then raise exception 'Falta el nombre del grupo'; end if;
  if not exists (select 1 from public.courses
                  where id = p_course_id and assessment_mode = 'prepost' and is_active) then
    raise exception 'El curso no es de prueba de entrada y salida';
  end if;
  v_pre  := public._prepost_course_questions(p_course_id, 'pre');
  v_post := public._prepost_course_questions(p_course_id, 'post');
  if jsonb_array_length(v_pre) = 0 or jsonb_array_length(v_post) = 0 then
    raise exception 'El curso necesita preguntas en la prueba de entrada y en la de salida';
  end if;
  loop
    v_code := (select string_agg(substr(alphabet, 1 + floor(random() * length(alphabet))::int, 1), '')
                 from generate_series(1, 6));
    exit when not exists (select 1 from public.prepost_sessions where code = v_code);
  end loop;
  insert into public.prepost_sessions (code, course_id, tutor_id, title, pre_questions, post_questions)
  values (v_code, p_course_id, auth.uid(), trim(p_title), v_pre, v_post)
  returning * into v_row;
  return v_row;
end $$;
revoke all on function public.create_prepost_session(uuid, text) from public, anon;
grant execute on function public.create_prepost_session(uuid, text) to authenticated;

-- ── Asistente (sin cuenta): leer la prueba SIN respuestas ──
create or replace function public.prepost_get_test(p_code text, p_phase text)
returns jsonb language sql stable security definer set search_path = public as $$
  select jsonb_build_object(
    'title', s.title,
    'course', c.name,
    'phase', p_phase,
    'open', s.closed_at is null and case p_phase when 'pre' then s.pre_open else s.post_open end,
    'questions', (
      select coalesce(jsonb_agg(jsonb_build_object(
               'id', q->'id', 'question', q->'question', 'options', q->'options',
               'image', q->'image') order by i), '[]'::jsonb)
        from jsonb_array_elements(case p_phase when 'pre' then s.pre_questions else s.post_questions end)
             with ordinality t(q, i)))
  from public.prepost_sessions s join public.courses c on c.id = s.course_id
  where s.code = upper(trim(p_code)) and p_phase in ('pre', 'post');
$$;

-- ¿Ya respondió este correo? Para saludar en la prueba de salida y avisar
-- antes de empezar si ya respondió.
create or replace function public.prepost_lookup(p_code text, p_correo text)
returns jsonb language sql stable security definer set search_path = public as $$
  select jsonb_build_object(
    'nombre', p.nombre,
    'has_pre',  exists (select 1 from public.prepost_responses r where r.participant_id = p.id and r.phase = 'pre'),
    'has_post', exists (select 1 from public.prepost_responses r where r.participant_id = p.id and r.phase = 'post'))
  from public.prepost_sessions s
  join public.prepost_participants p on p.session_id = s.id and p.correo = lower(trim(p_correo))
  where s.code = upper(trim(p_code));
$$;

-- Informe de un asistente: preguntas CON respuestas + lo que eligió, por fase.
create or replace function public._prepost_report(p_participant uuid)
returns jsonb language sql stable security definer set search_path = public as $$
  select jsonb_build_object(
    'nombre', p.nombre, 'correo', p.correo, 'title', s.title, 'course', c.name,
    'pre',  (select jsonb_build_object('answers', r.answers, 'correct', r.correct, 'total', r.total,
                                       'submitted_at', r.submitted_at, 'questions', s.pre_questions)
               from public.prepost_responses r where r.participant_id = p.id and r.phase = 'pre'),
    'post', (select jsonb_build_object('answers', r.answers, 'correct', r.correct, 'total', r.total,
                                       'submitted_at', r.submitted_at, 'questions', s.post_questions)
               from public.prepost_responses r where r.participant_id = p.id and r.phase = 'post'))
  from public.prepost_participants p
  join public.prepost_sessions s on s.id = p.session_id
  join public.courses c on c.id = s.course_id
  where p.id = p_participant;
$$;
revoke all on function public._prepost_report(uuid) from public, anon, authenticated;

-- ── Asistente: enviar una prueba ──
-- status: 'ok' | 'already' (ya la había enviado) | 'closed' | 'not_found' | 'invalid'
-- En la salida devuelve además el informe completo.
create or replace function public.prepost_submit(p_code text, p_phase text, p_nombre text, p_correo text, p_answers jsonb)
returns jsonb language plpgsql security definer set search_path = public as $$
declare
  s public.prepost_sessions; v_qs jsonb; v_correo text := lower(trim(coalesce(p_correo, '')));
  v_nombre text := regexp_replace(trim(coalesce(p_nombre, '')), '\s+', ' ', 'g');
  v_pid uuid; v_correct int := 0; v_total int; v_ans jsonb := '[]'::jsonb; i int; a jsonb;
begin
  select * into s from public.prepost_sessions where code = upper(trim(p_code));
  if not found or p_phase not in ('pre', 'post') then return jsonb_build_object('status', 'not_found'); end if;
  if s.closed_at is not null or not (case p_phase when 'pre' then s.pre_open else s.post_open end) then
    return jsonb_build_object('status', 'closed');
  end if;
  if v_correo !~ '^[^@\s]+@[^@\s]+\.[^@\s]+$' or length(v_correo) > 200 then
    return jsonb_build_object('status', 'invalid', 'message', 'Revisa el correo.');
  end if;
  if length(v_nombre) < 3 or length(v_nombre) > 120 then
    return jsonb_build_object('status', 'invalid', 'message', 'Escribe tu nombre completo.');
  end if;
  v_qs := case p_phase when 'pre' then s.pre_questions else s.post_questions end;
  v_total := jsonb_array_length(v_qs);
  if jsonb_typeof(p_answers) <> 'array' or jsonb_array_length(p_answers) <> v_total then
    return jsonb_build_object('status', 'invalid', 'message', 'Responde todas las preguntas.');
  end if;

  insert into public.prepost_participants (session_id, nombre, correo) values (s.id, v_nombre, v_correo)
  on conflict (session_id, correo) do nothing;
  select id into v_pid from public.prepost_participants where session_id = s.id and correo = v_correo;

  if exists (select 1 from public.prepost_responses where participant_id = v_pid and phase = p_phase) then
    return jsonb_build_object('status', 'already', 'phase', p_phase,
      'report', case when p_phase = 'post' then public._prepost_report(v_pid) end);
  end if;
  -- El nombre que vale es el de la prueba de entrada (con él se identificó).
  if p_phase = 'pre' then
    update public.prepost_participants set nombre = v_nombre where id = v_pid;
  end if;

  for i in 0 .. v_total - 1 loop
    a := p_answers -> i;
    if jsonb_typeof(a) = 'number' and a::text ~ '^\d{1,2}$'
       and (a::text)::int < jsonb_array_length(v_qs -> i -> 'options') then
      v_ans := v_ans || jsonb_build_array((a::text)::int);
      if (a::text)::int = (v_qs -> i ->> 'correct')::int then v_correct := v_correct + 1; end if;
    else
      v_ans := v_ans || jsonb_build_array(null::int);
    end if;
  end loop;

  insert into public.prepost_responses (session_id, participant_id, phase, answers, correct, total)
  values (s.id, v_pid, p_phase, v_ans, v_correct, v_total)
  on conflict (participant_id, phase) do nothing;

  return jsonb_build_object('status', 'ok', 'phase', p_phase,
    'report', case when p_phase = 'post' then public._prepost_report(v_pid) end);
end $$;

revoke all on function public.prepost_get_test(text, text) from public;
revoke all on function public.prepost_lookup(text, text) from public;
revoke all on function public.prepost_submit(text, text, text, text, jsonb) from public;
grant execute on function public.prepost_get_test(text, text) to anon, authenticated;
grant execute on function public.prepost_lookup(text, text) to anon, authenticated;
grant execute on function public.prepost_submit(text, text, text, text, jsonb) to anon, authenticated;

-- ── Primer curso: Capacitación Uppie HSE (Word «Pruebas entrada y salida
-- Capacitacion HSE»). Se edita después en Admin → Cursos → "📝 Pruebas". ──
do $$
declare cid uuid;
begin
  select id into cid from public.courses
   where name = 'Capacitación Uppie HSE' and parent_course_id is null limit 1;
  if cid is null then
    insert into public.courses (name, description, color, is_active, product_id, assessment_mode)
    values ('Capacitación Uppie HSE',
            'Prueba de entrada y de salida de la capacitación en Uppie HSE (habilidades socioemocionales).',
            '#2563EB', true, 'capacitacion-ceinfes', 'prepost')
    returning id into cid;
  end if;

  if not exists (select 1 from public.course_modules where course_id = cid and challenge_data->>'phase' = 'pre') then
    insert into public.course_modules (course_id, title, subtitle, type, challenge_type, "order", is_enabled, xp, content, challenge_data)
    values (cid, 'Prueba de entrada', 'Antes de la capacitación', 'challenge', 'quiz', 1, true, 0, '[]'::jsonb,
      jsonb_build_object('phase', 'pre', 'passingScore', 0, 'questions', $json$[
 {
  "question": "¿Cuál es el propósito principal de Uppie HSE?",
  "options": [
   "Diagnosticar trastornos emocionales y comportamentales de estudiantes.",
   "Evaluar, hacer seguimiento y fortalecer habilidades socioemocionales en la comunidad educativa.",
   "Medir el cumplimento de la legislación colombiana en habilidades socioemocionales.",
   "Reemplazar los procesos de orientación escolar y convivencia."
  ],
  "correct": 1,
  "id": "hse-e1"
 },
 {
  "question": "¿Qué información se relaciona en Uppie HSE para analizar la conexión entre las habilidades socioemocionales y el desempeño académico?",
  "options": [
   "Los resultados de las habilidades socioemocionales y los resultados de las áreas de un producto de evaluación.",
   "Los resultados de las habilidades socioemocionales y los resultados de convivencia escolar.",
   "Los resultados de las dimensiones intrapersonal e interpersonal exclusivamente.",
   "Los resultados de comportamiento y asistencia de los estudiantes."
  ],
  "correct": 0,
  "id": "hse-e2"
 },
 {
  "question": "¿Qué aspectos permiten comprender cómo se obtienen los resultados de las habilidades socioemocionales en Uppie?",
  "options": [
   "La cantidad de estudiantes evaluados y el promedio general del grupo.",
   "La cantidad de dimensiones y ejes que conforman el modelo EMHA.",
   "La cantidad de preguntas utilizadas por habilidad y la escala de valoración de los resultados.",
   "La cantidad de docentes y estudiantes que participan en las cuatro aplicaciones del producto."
  ],
  "correct": 2,
  "id": "hse-e3"
 },
 {
  "question": "¿Cuáles son los Núcleos Básicos del Conocimiento que tiene en cuenta el producto para hacer el cruce de la matriz de correlación?",
  "options": [
   "Ciencias Sociales y ciudadanas, Inglés, Lenguaje, Matemáticas y Ciencias Naturales.",
   "Matemáticas, Ciencias Experimentales, Ciencias Sociales y Humanidades.",
   "Ciencias Sociales, Ciencias Naturales, Matemáticas y Lenguaje.",
   "Inglés, Ciencias experimentales, Humanidades, Matemáticas y Ciencias."
  ],
  "correct": 1,
  "id": "hse-e4"
 },
 {
  "question": "¿Cómo se estructura el modelo de UPPIE HSE en cuanto a dimensiones, ejes y habilidades, y cuáles son sus niveles de desarrollo en el producto?",
  "options": [
   "Tres dimensiones, once ejes y 49 habilidades; conocer, comprender, aplicar, analizar y evaluar.",
   "Tres dimensiones, seis ejes y 16 habilidades; descriptivo, analítico, resolutivo, autónomo y estratégico.",
   "Seis dimensiones, tres ejes y 49 habilidades; descriptivo, analítico, resolutivo, autónomo y estratégico.",
   "Seis dimensiones, once ejes y 16 habilidades; conocer, analizar, resolver, evaluar y describir."
  ],
  "correct": 1,
  "id": "hse-e5"
 }
]$json$::jsonb));
  end if;
  if not exists (select 1 from public.course_modules where course_id = cid and challenge_data->>'phase' = 'post') then
    insert into public.course_modules (course_id, title, subtitle, type, challenge_type, "order", is_enabled, xp, content, challenge_data)
    values (cid, 'Prueba de salida', 'Después de la capacitación', 'challenge', 'quiz', 2, true, 0, '[]'::jsonb,
      jsonb_build_object('phase', 'post', 'passingScore', 0, 'questions', $json$[
 {
  "question": "¿Qué elementos se toman en cuenta para la creación de la matriz de correlación y cómo se ve en la plataforma?",
  "options": [
   "Los resultados de las habilidades socioemocionales y los resultados de las áreas de un producto de evaluación y se ve a nivel individual en la plataforma.",
   "Los resultados de las áreas de un producto de evaluación y los resultados de las habilidades socioemocionales y se ve a nivel grupal en la plataforma.",
   "Los resultados de las habilidades socioemocionales de la dimensión intrapersonal con los resultados de las habilidades socioemocionales de la dimensión interpersonal y se ve a nivel grupal en la plataforma.",
   "Los resultados de las áreas de un producto de evaluación y los resultados de las 49 habilidades socioemocionales que evalúa el producto y se ve a nivel individual en la plataforma."
  ],
  "correct": 1,
  "id": "hse-s1"
 },
 {
  "question": "El modelo de calificación de la fase 1 y la fase 2 del producto son",
  "options": [
   "Iguales, porque las dos fases tienen la misma cantidad de preguntas y tienen en cuenta la misma escala de valoración de 0 a 100",
   "Diferentes, porque en una tiene en cuenta los puntajes de 8 preguntas y en la otra los puntajes de 5 preguntas por habilidad, pero los resultados de las dos están en escala de 0 a 100.",
   "Iguales, porque las dos fases tienen la misma cantidad de preguntas y entregan resultados en una escala de 0 a 500",
   "Diferentes, porque en uno tiene en cuenta los puntajes de 32 preguntas y en el otro los puntajes de 40 preguntas por habilidad, pero los resultados de las dos están en escala de 0 a 500"
  ],
  "correct": 1,
  "id": "hse-s2"
 },
 {
  "question": "¿Qué escalas se usan para mostrar los resultados de la matriz de correlación?",
  "options": [
   "Los cinco niveles cualitativos que salen de las habilidades socioemocionales y se crea una escala igual para los resultados de los cuatro NBC.",
   "Se utiliza una segmentación de bajo, medio y alto, tanto para las habilidades socioemocionales y los resultados de los cuatro NBC.",
   "Los niveles bajo, medio y alto de los resultados de los cuatro NBC y los cinco niveles cualitativos de las habilidades socioemocionales.",
   "Se utiliza una escala de 0 a 100 para los resultados de las habilidades socioemocionales y una escala de 0 a 500 para los resultados de los cuatro NBC."
  ],
  "correct": 2,
  "id": "hse-s3"
 },
 {
  "question": "¿Cuáles son los cinco niveles de desarrollo de las habilidades socioemocionales para el producto Uppie HSE?",
  "options": [
   "Descriptivo, analítico, resolutivo, autónomo y estratégico.",
   "Conocer, comprender, aplicar, analizar y evaluar.",
   "Descriptivo, comprender, aplicar, autónomo y evaluar.",
   "Conocer, analizar, resolver, evaluar, describir."
  ],
  "correct": 0,
  "id": "hse-s4"
 },
 {
  "question": "¿Cuántas habilidades socioemocionales evalúa el producto Uppie HSE?",
  "options": [
   "Tres dimensiones, once ejes, 49 habilidades",
   "Tres dimensiones, seis ejes y 16 habilidades",
   "Seis dimensiones, tres ejes y 49 habilidades",
   "Seis dimensiones, once ejes y 16 habilidades."
  ],
  "correct": 1,
  "id": "hse-s5"
 }
]$json$::jsonb));
  end if;
end $$;

-- Verificación
select c.name, c.product_id, c.assessment_mode, m.title, m.challenge_data->>'phase' as fase,
       jsonb_array_length(m.challenge_data->'questions') as preguntas
  from public.courses c join public.course_modules m on m.course_id = c.id
 where c.assessment_mode = 'prepost' order by c.name, m."order";
