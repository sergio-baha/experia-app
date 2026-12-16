-- Capacitación GenIA Impulsa — Consultores · pregunta 5 de ENTRADA (genia-ke-05,
-- opción A) y de SALIDA (genia-ks-05, opción C): la respuesta correcta pasa de
-- «Archivo, interactivo y evaluación» a «Archivo, contenido interactivo y
-- evaluación». Las claves no cambian (entrada A, salida C).
-- Corrige el curso y los grupos ya creados (cada uno guarda su copia).
-- Se puede correr más de una vez. Correr completo en el SQL Editor de Supabase.

-- 1) El curso
update public.course_modules m
   set challenge_data = jsonb_set(m.challenge_data, array['questions', x.i::text, 'options', x.op::text],
                                  to_jsonb('Archivo, contenido interactivo y evaluación'::text))
  from (select m2.id, (t.o - 1) as i, (t.q->>'correct')::int as op
          from public.course_modules m2
          join public.courses c on c.id = m2.course_id
          cross join jsonb_array_elements(m2.challenge_data->'questions') with ordinality t(q, o)
         where c.name = 'Capacitación GenIA Impulsa — Consultores'
           and t.q->>'id' in ('genia-ke-05', 'genia-ks-05')) x
 where m.id = x.id;

-- 2) Los grupos ya creados: entrada
update public.prepost_sessions s
   set pre_questions = jsonb_set(s.pre_questions, array[x.i::text, 'options', x.op::text],
                                 to_jsonb('Archivo, contenido interactivo y evaluación'::text))
  from (select s2.id, (t.o - 1) as i, (t.q->>'correct')::int as op
          from public.prepost_sessions s2
          cross join jsonb_array_elements(s2.pre_questions) with ordinality t(q, o)
         where t.q->>'id' = 'genia-ke-05') x
 where s.id = x.id;

-- 3) Los grupos ya creados: salida
update public.prepost_sessions s
   set post_questions = jsonb_set(s.post_questions, array[x.i::text, 'options', x.op::text],
                                  to_jsonb('Archivo, contenido interactivo y evaluación'::text))
  from (select s2.id, (t.o - 1) as i, (t.q->>'correct')::int as op
          from public.prepost_sessions s2
          cross join jsonb_array_elements(s2.post_questions) with ordinality t(q, o)
         where t.q->>'id' = 'genia-ks-05') x
 where s.id = x.id;

-- Verificación: la opción correcta debe decir «Archivo, contenido interactivo y
-- evaluación», con clave A en la entrada y C en la salida
select 'curso' as donde, q->>'id' as pregunta, chr(65 + (q->>'correct')::int) as clave,
       q->'options'->>((q->>'correct')::int) as opcion_correcta
  from public.course_modules m, jsonb_array_elements(m.challenge_data->'questions') q
 where q->>'id' in ('genia-ke-05', 'genia-ks-05')
union all
select 'grupo ' || s.code, q->>'id', chr(65 + (q->>'correct')::int), q->'options'->>((q->>'correct')::int)
  from public.prepost_sessions s, jsonb_array_elements(s.pre_questions || s.post_questions) q
 where q->>'id' in ('genia-ke-05', 'genia-ks-05')
 order by 1, 2;
