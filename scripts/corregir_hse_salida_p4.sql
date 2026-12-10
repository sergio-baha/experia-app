-- Capacitación Uppie HSE · prueba de salida, pregunta 4 (hse-s4): la respuesta
-- correcta (opción A) pasa de «Descriptivo, analítico…» a «Receptivo, analítico,
-- resolutivo, autónomo y estratégico.». La clave no cambia (A).
-- Corrige el curso y también los grupos ya creados (cada uno guarda su copia),
-- para que el PDF y los informes muestren el texto nuevo. Las respuestas ya
-- enviadas se guardan por índice, así que sus calificaciones no cambian.
-- Correr completo en el SQL Editor de Supabase.

-- 1) El curso
update public.course_modules m
   set challenge_data = jsonb_set(m.challenge_data, array['questions', x.i::text, 'options', '0'],
                                  to_jsonb('Receptivo, analítico, resolutivo, autónomo y estratégico.'::text))
  from (select m2.id, (t.o - 1) as i
          from public.course_modules m2
          join public.courses c on c.id = m2.course_id
          cross join jsonb_array_elements(m2.challenge_data->'questions') with ordinality t(q, o)
         where c.name = 'Capacitación Uppie HSE'
           and m2.challenge_data->>'phase' = 'post'
           and t.q->>'id' = 'hse-s4') x
 where m.id = x.id;

-- 2) Los grupos ya creados
update public.prepost_sessions s
   set post_questions = jsonb_set(s.post_questions, array[x.i::text, 'options', '0'],
                                  to_jsonb('Receptivo, analítico, resolutivo, autónomo y estratégico.'::text))
  from (select s2.id, (t.o - 1) as i
          from public.prepost_sessions s2
          cross join jsonb_array_elements(s2.post_questions) with ordinality t(q, o)
         where t.q->>'id' = 'hse-s4') x
 where s.id = x.id;

-- Verificación: debe decir «Receptivo…» y clave A en el curso y en cada grupo
select 'curso' as donde, q->'options'->>0 as opcion_a, chr(65 + (q->>'correct')::int) as clave
  from public.course_modules m, jsonb_array_elements(m.challenge_data->'questions') q
 where q->>'id' = 'hse-s4'
union all
select 'grupo ' || s.code, q->'options'->>0, chr(65 + (q->>'correct')::int)
  from public.prepost_sessions s, jsonb_array_elements(s.post_questions) q
 where q->>'id' = 'hse-s4';
