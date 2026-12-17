-- 0109 · Capacitación CEINFES: GenIA Trasciende — Consultores (dic 2026)
--
--   Word «GenIA_Trasciende_Pruebas_Consultores_2.docx». 10 + 10, entrada y salida distintas.
--   Claves (tabla «Clave de respuestas» del Word): entrada CADBDACBAD · salida BDACCBADBA
--   Producto Capacitación CEINFES (prueba por QR). Acceso para Andrea Albornoz y Katherine Bustos.
--
-- Requiere 0096 y 0097. Idempotente.

do $$
declare cid uuid;
  qpre  jsonb := $json$
[
 {
  "id": "gtrc-e-01",
  "question": "¿Cuál descripción se acerca más al propósito de GenIA Trasciende?",
  "options": [
   "Ofrecer simulacros y entregar al colegio sus resultados finales.",
   "Desarrollar las unidades del libro en un orden común para todos.",
   "Usar resultados para orientar clases, refuerzo y seguimiento académico.",
   "Reemplazar las clases habituales del colegio por preparación para Saber 11."
  ],
  "correct": 2
 },
 {
  "id": "gtrc-e-02",
  "question": "¿Qué aporta el primer simulacro al inicio del curso?",
  "options": [
   "Ofrece un diagnóstico para reconocer necesidades de aprendizaje.",
   "Determina las fechas disponibles para programar a los docentes.",
   "Confirma qué unidades fueron desarrolladas durante las clases.",
   "Comprueba el avance logrado después del primer bloque."
  ],
  "correct": 0
 },
 {
  "id": "gtrc-e-03",
  "question": "Después de aplicar un simulacro, ¿qué debe ocurrir para utilizar sus resultados en la planeación?",
  "options": [
   "Seleccionar un plan antes de revisar la información obtenida.",
   "Programar las clases antes de consultar las respuestas recibidas.",
   "Entregar el libro para definir el desempeño de los grupos.",
   "Registrar y procesar las respuestas para disponer de resultados."
  ],
  "correct": 3
 },
 {
  "id": "gtrc-e-04",
  "question": "¿Cuál es una responsabilidad del consultor en la definición del plan académico?",
  "options": [
   "Asignar directamente los profesores y monitores de cada sesión.",
   "Interpretar resultados y sustentar una recomendación al colegio.",
   "Desarrollar personalmente las unidades previstas para cada grupo.",
   "Elegir por el colegio la cantidad de horas que contratará."
  ],
  "correct": 1
 },
 {
  "id": "gtrc-e-05",
  "question": "¿Para qué se presentan diferentes panoramas de intervención?",
  "options": [
   "Para que cada docente elija las unidades de su preferencia.",
   "Para asignar el mismo tiempo de clase a cada área.",
   "Para sustituir los resultados obtenidos en el primer simulacro.",
   "Para comparar formas de repartir las 36 horas del bloque."
  ],
  "correct": 3
 },
 {
  "id": "gtrc-e-06",
  "question": "Tras recibir la recomendación del consultor, ¿qué participación tiene el colegio?",
  "options": [
   "Acepta el panorama propuesto o solicita un ajuste.",
   "Sistematiza las respuestas de los estudiantes del diagnóstico.",
   "Asigna a los docentes que impartirán cada área del curso.",
   "Modifica directamente los resultados utilizados para priorizar."
  ],
  "correct": 0
 },
 {
  "id": "gtrc-e-07",
  "question": "Una vez acordado el plan académico, ¿qué proceso permite organizar las clases?",
  "options": [
   "La selección de las respuestas que aparecerán en el reporte.",
   "La elaboración de nuevas preguntas para el siguiente simulacro.",
   "El cronograma de sesiones de 2 h con profesor y monitor.",
   "La distribución del libro entre las áreas no priorizadas."
  ],
  "correct": 2
 },
 {
  "id": "gtrc-e-08",
  "question": "¿Qué función cumple el segundo simulacro dentro de Trasciende?",
  "options": [
   "Confirmar la entrega del material antes de iniciar el curso.",
   "Revisar avances y orientar las prioridades del segundo bloque.",
   "Reemplazar las clases que no se alcanzaron a programar.",
   "Definir el diagnóstico con el que comienza la intervención."
  ],
  "correct": 1
 },
 {
  "id": "gtrc-e-09",
  "question": "¿Cómo se relaciona el libro con el desarrollo de las clases?",
  "options": [
   "Organiza cada unidad en una secuencia de cinco momentos.",
   "Establece las fechas y franjas de cada sesión programada.",
   "Sustituye el análisis de resultados que hace el consultor.",
   "Define las condiciones que acepta el colegio al contratar."
  ],
  "correct": 0
 },
 {
  "id": "gtrc-e-10",
  "question": "¿Para qué le sirve al consultor consultar el tablero de seguimiento durante la ejecución?",
  "options": [
   "Para modificar las respuestas registradas en los simulacros.",
   "Para elegir por el docente cómo desarrollar cada momento.",
   "Para asignar salones y franjas a las sesiones pendientes.",
   "Para revisar el avance y orientar el acompañamiento al colegio."
  ],
  "correct": 3
 }
]
$json$::jsonb;
  qpost jsonb := $json$
[
 {
  "id": "gtrc-s-01",
  "question": "El material ya fue recibido y está prevista la primera aplicación. ¿Qué información necesita el consultor para recomendar un plan de intervención fundamentado?",
  "options": [
   "Las fechas de clase disponibles, antes de aplicar el primer simulacro.",
   "Los resultados del primer simulacro, una vez procesadas las respuestas.",
   "Las unidades que prefieren desarrollar los docentes de cada área.",
   "Los resultados del simulacro de cierre del curso anterior."
  ],
  "correct": 1
 },
 {
  "id": "gtrc-s-02",
  "question": "El colegio pregunta por qué no se recomendó distribuir las horas por igual entre las áreas. ¿Qué explicación corresponde dar?",
  "options": [
   "La distribución depende de la cantidad de páginas de cada libro.",
   "La distribución se fija al confirmar la recepción del material.",
   "La distribución responde al orden en que se aplican las pruebas.",
   "La distribución considera las necesidades identificadas en los resultados."
  ],
  "correct": 3
 },
 {
  "id": "gtrc-s-03",
  "question": "El consultor compara los panoramas y considera que uno responde mejor al diagnóstico. ¿Qué debe hacer a continuación?",
  "options": [
   "Recomendarlo al colegio y explicar las razones de la elección.",
   "Programar las clases de ese panorama sin consultar al colegio.",
   "Pedir al docente que escoja el panorama durante la primera clase.",
   "Esperar al segundo simulacro antes de presentar alguna propuesta."
  ],
  "correct": 0
 },
 {
  "id": "gtrc-s-04",
  "question": "El colegio revisa la recomendación y solicita un ajuste. ¿Cuál es la actuación adecuada del consultor?",
  "options": [
   "Sustituir el diagnóstico por las preferencias expresadas por el colegio.",
   "Enviar la solicitud directamente a programación sin revisar el plan.",
   "Resolver el ajuste moviendo horas entre áreas, sin pasar de 36 h.",
   "Mantener la propuesta inicial porque ya fue recomendada."
  ],
  "correct": 2
 },
 {
  "id": "gtrc-s-05",
  "question": "El colegio acepta el plan académico. ¿Qué debe quedar definido antes de organizar las clases del primer bloque?",
  "options": [
   "Las actividades que desarrollará cada estudiante después del cierre.",
   "Las respuestas que obtendrán los estudiantes en el segundo simulacro.",
   "El panorama aprobado con las horas asignadas a cada área.",
   "El balance final de resultados y cumplimiento del curso."
  ],
  "correct": 2
 },
 {
  "id": "gtrc-s-06",
  "question": "Después del primer bloque se aplica el segundo simulacro. ¿Qué debe hacer el consultor con sus resultados?",
  "options": [
   "Repetir las unidades desarrolladas para comparar a los docentes.",
   "Revisar avances y ajustar la propuesta del segundo bloque.",
   "Mantener la priorización inicial hasta terminar el curso.",
   "Usarlos como sustituto del simulacro previsto para el cierre."
  ],
  "correct": 1
 },
 {
  "id": "gtrc-s-07",
  "question": "El consultor envió la propuesta del bloque 1 y el colegio aún no responde. ¿Cuál es la actuación adecuada?",
  "options": [
   "Contactar al rector antes de que venzan las 36 horas.",
   "Enviar una nueva propuesta con un panorama distinto.",
   "Esperar sin límite de tiempo a que el colegio responda.",
   "Programar las clases sin esperar la respuesta del colegio."
  ],
  "correct": 0
 },
 {
  "id": "gtrc-s-08",
  "question": "Un colegio pregunta cómo puede seguir el desarrollo del curso una vez iniciadas las clases. ¿Qué información resulta pertinente revisar con él?",
  "options": [
   "Las condiciones comerciales usadas para calcular la propuesta.",
   "Las unidades de otras instituciones con resultados semejantes.",
   "Las respuestas esperadas en las próximas aplicaciones del simulacro.",
   "La programación y los registros de avance disponibles en el tablero."
  ],
  "correct": 3
 },
 {
  "id": "gtrc-s-09",
  "question": "Un docente pregunta para qué sirve la secuencia didáctica del libro durante su sesión. ¿Qué debe explicar el consultor?",
  "options": [
   "Determina el panorama que debe aceptar el colegio para el curso.",
   "Orienta la unidad mediante sus cinco momentos de trabajo.",
   "Reemplaza la programación de fechas aprobada para cada bloque.",
   "Registra las respuestas del diagnóstico antes de sistematizarlas."
  ],
  "correct": 1
 },
 {
  "id": "gtrc-s-10",
  "question": "Al cierre, el colegio quiere valorar qué ocurrió durante el proceso. ¿Qué información conviene reunir para ese balance?",
  "options": [
   "Los resultados de los simulacros y el avance de la intervención.",
   "La cantidad de páginas trabajadas y las fechas del primer bloque.",
   "La propuesta inicial y las preferencias de unidades del colegio.",
   "El listado de preguntas previstas para una nueva aplicación."
  ],
  "correct": 0
 }
]
$json$::jsonb;
begin
  select id into cid from public.courses where name = 'Capacitación GenIA Trasciende — Consultores' and parent_course_id is null limit 1;
  if cid is null then
    insert into public.courses (name, description, color, is_active, product_id, assessment_mode)
    values ('Capacitación GenIA Trasciende — Consultores', 'Evaluación de la capacitación de GenIA Trasciende para consultores: diagnóstico con el primer simulacro, panoramas de intervención y plan académico, programación de sesiones, segundo simulacro, secuencia didáctica del libro y tablero de seguimiento.', '#A855F7', true, 'capacitacion-ceinfes', 'prepost')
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
end $$;

-- Tutoras: Andrea Albornoz y Katherine Bustos
insert into public.user_courses (user_id, course_id, is_active)
select p.id, c.id, true from public.profiles p
  join public.courses c on c.parent_course_id is null and c.name = 'Capacitación GenIA Trasciende — Consultores'
 where lower(p.email) in ('andrea.albornoz2@ceinfes.com', 'yeimy.bustos2@ceinfes.com')
on conflict (user_id, course_id) do update set is_active = true;

-- Verificación: 10 + 10 preguntas
select c.name, m.title, jsonb_array_length(m.challenge_data->'questions') as preguntas
  from public.courses c join public.course_modules m on m.course_id = c.id
 where c.name = 'Capacitación GenIA Trasciende — Consultores'
 order by m."order";
