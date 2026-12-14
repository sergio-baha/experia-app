-- 0103 · Capacitación CEINFES: curso «Capacitación Pruebas PENSAR — Comerciales» (dic 2026)
--
--   Word «Preguntas entrada y salida Pensar comerciales.docx».
--   5 + 5 preguntas; entrada y salida DISTINTAS. Claves (marcadas en el Word):
--     entrada BDACB · salida ADCAD
--   Producto Capacitación CEINFES (prueba por QR). Al final se asigna a la tutora
--   Andrea Buitrago (andrea.buitrago2@ceinfes.com).
--
-- Requiere 0096 y 0097. Idempotente. Ejecutar manual en el SQL Editor.

do $$
declare cid uuid; tid uuid;
  qpre  jsonb := $json$
[
 {
  "id": "pen-e-01",
  "question": "¿Cuál es el propósito principal de las Pruebas PENSAR?",
  "options": [
   "Preparar a los estudiantes de todos los grados para la presentación de la prueba Saber 11.",
   "Identificar la apropiación de los aprendizajes y el desarrollo de competencias, considerando los ciclos escolares.",
   "Evaluar el desempeño de los docentes de cada institución educativa, a partir de los resultados de aprendizaje de los estudiantes.",
   "Determinar la promoción de los estudiantes que pasan al siguiente grado escolar."
  ],
  "correct": 1
 },
 {
  "id": "pen-e-02",
  "question": "¿Cuál es la estructura de las Pruebas PENSAR respecto a los aprendizajes evaluados?",
  "options": [
   "40 % del ciclo anterior y 60 % del ciclo actual.",
   "50 % del ciclo anterior y 50 % del ciclo actual.",
   "100 % de los aprendizajes del ciclo actual.",
   "60 % del ciclo anterior y 40 % del ciclo actual."
  ],
  "correct": 3
 },
 {
  "id": "pen-e-03",
  "question": "¿Cuál es el alcance de las Pruebas PENSAR en términos de grados y aplicaciones anuales?",
  "options": [
   "De primero a décimo, con cuatro aplicaciones anuales.",
   "De tercero a undécimo, con cuatro aplicaciones anuales.",
   "De primero a undécimo, con dos aplicaciones anuales.",
   "De tercero a décimo, con diez aplicaciones anuales."
  ],
  "correct": 0
 },
 {
  "id": "pen-e-04",
  "question": "¿Cuáles son los referentes curriculares que orientan la construcción de las Pruebas PENSAR?",
  "options": [
   "Los planes de estudio particulares de cada institución educativa.",
   "Los contenidos establecidos exclusivamente por los libros de texto escolares.",
   "Los Estándares Básicos de Competencias del Ministerio de Educación Nacional.",
   "Los indicadores internacionales de evaluación de la prueba PISA exclusivamente."
  ],
  "correct": 2
 },
 {
  "id": "pen-e-05",
  "question": "Durante una visita comercial, un rector pregunta por qué las Pruebas PENSAR evalúan aprendizajes del ciclo anterior. ¿Cuál sería la respuesta más adecuada?",
  "options": [
   "Porque permiten reducir el nivel de dificultad de la prueba.",
   "Porque permiten identificar vacíos en los aprendizajes previos que pueden afectar la adquisición de nuevos conocimientos y competencias.",
   "Porque la prueba Pensar permite hacer una transición de los aprendizajes del ciclo anterior con los aprendizajes que se evalúan durante el año escolar.",
   "Porque permite hacer auditorias del desempeño de los docentes."
  ],
  "correct": 1
 }
]
$json$::jsonb;
  qpost jsonb := $json$
[
 {
  "id": "pen-s-01",
  "question": "¿Cuáles son las áreas evaluadas por las Pruebas PENSAR?",
  "options": [
   "Matemáticas, Lenguaje, Ciencias Naturales, Sociales e Inglés.",
   "Matemáticas, Lenguaje, Tecnología, Filosofía e Inglés.",
   "Lectura Crítica, Matemáticas, Inglés y Tecnología.",
   "Matemáticas, Lenguaje, Ciencias Naturales y Habilidades Socioemocionales."
  ],
  "correct": 0
 },
 {
  "id": "pen-s-02",
  "question": "Un coordinador académico manifiesta que su institución ya realiza evaluaciones internas y, por lo tanto, no considera necesario adquirir las Pruebas PENSAR. ¿Cuál debería ser el argumento del asesor comercial?",
  "options": [
   "Las evaluaciones internas no son suficientes porque son elaboradas por los docentes y no están alineadas con documentos rectores del MEN.",
   "Las Pruebas PENSAR permiten reducir la carga administrativa de los docentes durante el periodo de planeación curricular.",
   "La adquisición de las Pruebas PENSAR garantiza mejores resultados en las pruebas de Estado.",
   "Las Pruebas PENSAR complementan la evaluación interna mediante información externa y estandarizada que permite identificar fortalezas y brechas de aprendizaje."
  ],
  "correct": 3
 },
 {
  "id": "pen-s-03",
  "question": "¿Cuál es el principal diferenciador de las Pruebas PENSAR frente a Martes de Prueba Gold?",
  "options": [
   "Las Pruebas PENSAR evalúan conocimientos y Martes de Prueba Gold evalúa exclusivamente habilidades.",
   "Las Pruebas PENSAR evalúan la adquisición de conocimientos al final de cada periodo académico y Martes de Prueba Gold entre periodos académicos.",
   "Las Pruebas PENSAR enfatizan la apropiación y articulación de los aprendizajes entre ciclos escolares, mientras que Martes de Prueba Gold favorece un seguimiento académico de mayor frecuencia.",
   "Martes de Prueba Gold permite acceder a la plataforma a través de un único usuario genérico y Pruebas Pensar tiene usuarios diferenciados en plataforma."
  ],
  "correct": 2
 },
 {
  "id": "pen-s-04",
  "question": "Una institución educativa obtiene resultados bajos en Matemáticas en varios grados. ¿Qué debería recomendar el asesor comercial a partir de los resultados de las Pruebas PENSAR?",
  "options": [
   "Analizar los resultados por competencias y componentes, identificar los aprendizajes que requieren fortalecimiento y orientar estrategias pedagógicas focalizadas.",
   "Incrementar el número de evaluaciones aumentando la dificultad de las mismas.",
   "Concentrar todas las intervenciones en los estudiantes de los grados afectados a través de la implementación únicamente de los recursos generados en plataforma.",
   "Utilizar únicamente el promedio general para establecer un plan de mejoramiento."
  ],
  "correct": 0
 },
 {
  "id": "pen-s-05",
  "question": "Un rector pregunta si la adquisición de las Pruebas PENSAR garantiza el mejoramiento de los resultados académicos de su institución. ¿Cuál es la respuesta comercial más pertinente?",
  "options": [
   "Sí, porque la aplicación de una prueba externa mejora automáticamente los aprendizajes, ya que están alineados a los documentos rectores del Ministerio de Educación Nacional en Colombia.",
   "Sí, siempre que la institución adquiera las cuatro aplicaciones.",
   "No, porque las pruebas externas solamente tienen una finalidad estadística.",
   "No, las pruebas proporcionan evidencia para orientar la toma de decisiones; el mejoramiento depende también de las intervenciones pedagógicas que implemente la institución."
  ],
  "correct": 3
 }
]
$json$::jsonb;
begin
  select id into cid from public.courses where name = 'Capacitación Pruebas PENSAR — Comerciales' and parent_course_id is null limit 1;
  if cid is null then
    insert into public.courses (name, description, color, is_active, product_id, assessment_mode)
    values ('Capacitación Pruebas PENSAR — Comerciales', 'Evaluación de la capacitación de Pruebas PENSAR para el equipo comercial: propósito, estructura por ciclos, alcance, referentes curriculares, áreas evaluadas y argumentación con el cliente.', '#0F766E', true, 'capacitacion-ceinfes', 'prepost')
    returning id into cid;
  end if;
  if not exists (select 1 from public.course_modules where course_id = cid and challenge_data->>'phase' = 'pre') then
    insert into public.course_modules (course_id, title, subtitle, type, challenge_type, "order", is_enabled, xp, content, challenge_data)
    values (cid, 'Prueba de entrada', 'Antes de la capacitación', 'challenge', 'quiz', 1, true, 0, '[]'::jsonb,
            jsonb_build_object('phase', 'pre', 'passingScore', 0, 'questions', qpre));
  end if;
  if not exists (select 1 from public.course_modules where course_id = cid and challenge_data->>'phase' = 'post') then
    insert into public.course_modules (course_id, title, subtitle, type, challenge_type, "order", is_enabled, xp, content, challenge_data)
    values (cid, 'Prueba de salida', 'Después de la capacitación', 'challenge', 'quiz', 2, true, 0, '[]'::jsonb,
            jsonb_build_object('phase', 'post', 'passingScore', 0, 'questions', qpost));
  end if;

  -- Acceso de la tutora (si la cuenta existe)
  select id into tid from public.profiles where lower(email) = 'andrea.buitrago2@ceinfes.com' limit 1;
  if tid is not null then
    insert into public.user_courses (user_id, course_id, is_active)
    values (tid, cid, true)
    on conflict (user_id, course_id) do update set is_active = true;
  end if;
end $$;

-- Verificación: 5 y 5 preguntas, y la tutora con acceso
select c.name, m.title, jsonb_array_length(m.challenge_data->'questions') as preguntas
  from public.courses c join public.course_modules m on m.course_id = c.id
 where c.name = 'Capacitación Pruebas PENSAR — Comerciales' order by m."order";
select p.email, uc.is_active
  from public.user_courses uc join public.profiles p on p.id = uc.user_id
  join public.courses c on c.id = uc.course_id
 where c.name = 'Capacitación Pruebas PENSAR — Comerciales';
