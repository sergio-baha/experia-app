-- 0110 · Capacitación CEINFES: GenIA Trasciende — Comerciales (dic 2026)
--
--   Word «GenIA_Trasciende_Pruebas_Comerciales 1.docx». 10 + 10, entrada y salida distintas.
--   Claves (tabla «Clave de respuestas» del Word): entrada BDACDBCADA · salida CADBADBCAC
--   Producto Capacitación CEINFES (prueba por QR). Acceso para Andrea Albornoz y Katherine Bustos.
--
-- Requiere 0096 y 0097. Idempotente.

do $$
declare cid uuid;
  qpre  jsonb := $json$
[
 {
  "id": "gtrco-e-01",
  "question": "Un rector te pregunta qué es GenIA Trasciende. ¿Cuál descripción le das?",
  "options": [
   "Un banco de simulacros que el colegio aplica durante el año escolar.",
   "Un curso de 68 horas que Ceinfes planea con el diagnóstico y dicta.",
   "Una plataforma para que los docentes del colegio programen clases.",
   "Un libro de ejercicios para el trabajo autónomo de cada estudiante."
  ],
  "correct": 1
 },
 {
  "id": "gtrco-e-02",
  "question": "En la visita, el rector pregunta quién dictará las clases del curso. ¿Qué le respondes?",
  "options": [
   "Los docentes del colegio, después de una capacitación de Ceinfes.",
   "Los docentes del colegio, con apoyo de un monitor de Ceinfes.",
   "Un tutor virtual de Ceinfes, que se conecta desde la plataforma.",
   "Profesores y monitores de Ceinfes asignados por Gestión de operaciones."
  ],
  "correct": 3
 },
 {
  "id": "gtrco-e-03",
  "question": "Vas a crear el pedido de un colegio en Enlazaa. ¿Qué debe quedar registrado para que el servicio arranque?",
  "options": [
   "El paquete, la nómina, los simulacros con fechas y las observaciones.",
   "El cronograma de clases con los profesores asignados a cada curso.",
   "La propuesta de horas por área aprobada por el rector del colegio.",
   "Los resultados del Simulacro 1 con el diagnóstico de cada estudiante."
  ],
  "correct": 0
 },
 {
  "id": "gtrco-e-04",
  "question": "El rector te dice que prefiere que las clases sean en la mañana. ¿Qué haces con esa información?",
  "options": [
   "La envías al consultor para que la incluya en la propuesta de horas.",
   "La dejas para la reunión de cierre con los directivos del colegio.",
   "La registras en las observaciones comerciales del pedido en Enlazaa.",
   "Le pides al colegio que la registre en el tablero de seguimiento."
  ],
  "correct": 2
 },
 {
  "id": "gtrco-e-05",
  "question": "Un coordinador pregunta cómo se decide cuántas horas recibe cada área. ¿Qué le explicas?",
  "options": [
   "Cada área recibe la misma cantidad de horas en los dos bloques.",
   "El colegio reparte las horas entre las áreas antes de firmar.",
   "El asesor comercial define las horas según la necesidad del colegio.",
   "El diagnóstico del Simulacro 1 y el panorama aprobado las definen."
  ],
  "correct": 3
 },
 {
  "id": "gtrco-e-06",
  "question": "El colegio recibe la propuesta de horas y no está de acuerdo con la distribución. ¿Qué le explicas?",
  "options": [
   "Que debe aceptarla, porque la propuesta ya no admite ningún cambio.",
   "Que puede pedir un ajuste en Enlazaa dentro de las 36 horas.",
   "Que el ajuste se hace al terminar el bloque 1 con el Simulacro 2.",
   "Que debe firmar un nuevo pedido con la distribución que prefiera."
  ],
  "correct": 1
 },
 {
  "id": "gtrco-e-07",
  "question": "Un rector quiere saber cómo seguirá el avance del curso durante el año. ¿Qué le muestras?",
  "options": [
   "Un informe impreso que Ceinfes entrega al terminar todo el curso.",
   "Los resultados del Simulacro 3, que se aplican al final del curso.",
   "El tablero de Enlazaa: asistencia, efectividad, cumplimiento y mediciones.",
   "Las notas de cada estudiante que los profesores registran por período."
  ],
  "correct": 2
 },
 {
  "id": "gtrco-e-08",
  "question": "Un colegio ya vio la demostración y pide una oferta formal. ¿Qué te corresponde hacer?",
  "options": [
   "Elaborar la propuesta comercial y validar su viabilidad con las áreas.",
   "Programar las sesiones del curso y asignar los profesores al colegio.",
   "Aplicar el Simulacro 1 para conocer el nivel de los estudiantes.",
   "Recomendar el panorama de horas que mejor se ajusta al colegio."
  ],
  "correct": 0
 },
 {
  "id": "gtrco-e-09",
  "question": "Un coordinador pregunta cómo está organizado el libro de GenIA Trasciende. ¿Qué le describes?",
  "options": [
   "Un capítulo por área con preguntas tipo Saber 11 al final del libro.",
   "Un cuadernillo por simulacro con sus claves y explicaciones.",
   "Una guía para el docente con actividades opcionales por grado.",
   "Unidades con un núcleo común y tres rutas para la misma competencia."
  ],
  "correct": 3
 },
 {
  "id": "gtrco-e-10",
  "question": "Un rector pregunta qué aporta el módulo de orientación a sus estudiantes. ¿Qué le respondes?",
  "options": [
   "Orienta la exploración de carreras con intereses y resultados académicos.",
   "Asigna a cada estudiante la carrera en la que tendrá mejor desempeño.",
   "Reemplaza el simulacro diagnóstico con una prueba de intereses.",
   "Define el cupo universitario de cada estudiante según su puntaje."
  ],
  "correct": 0
 }
]
$json$::jsonb;
  qpost jsonb := $json$
[
 {
  "id": "gtrco-s-01",
  "question": "Un rector que ya trabaja con GenIA Construye pregunta qué cambia con GenIA Trasciende. ¿Qué le explicas?",
  "options": [
   "Que el colegio programa el curso y sus docentes dictan las clases.",
   "Que solo cambia el libro, porque la operación del curso es igual.",
   "Que Ceinfes planea, programa y dicta; el colegio aprueba y hace seguimiento.",
   "Que Ceinfes aplica los simulacros y el colegio programa las clases."
  ],
  "correct": 2
 },
 {
  "id": "gtrco-s-02",
  "question": "Revisas tu pedido y la propuesta académica del colegio aparece «Sin nómina». ¿Qué haces?",
  "options": [
   "Cargar la nómina en el pedido para que la propuesta pueda continuar.",
   "Pedir al consultor que envíe la propuesta mientras llega la nómina.",
   "Esperar a que el colegio aplique el Simulacro 1 para cargarla.",
   "Crear un pedido nuevo con otro paquete que no requiera nómina."
  ],
  "correct": 0
 },
 {
  "id": "gtrco-s-03",
  "question": "El colegio ya aplicó el Simulacro 1. ¿Qué ocurre antes de que exista una propuesta de horas?",
  "options": [
   "Gestión de operaciones programa las sesiones del bloque 1 del curso.",
   "El colegio elige el panorama que prefiere para el primer bloque.",
   "El asesor comercial reparte las horas según lo acordado en la visita.",
   "Sistematización lee las hojas y el consultor revisa el diagnóstico."
  ],
  "correct": 3
 },
 {
  "id": "gtrco-s-04",
  "question": "El rector pregunta por qué Matemáticas tiene más horas que Inglés en el bloque 1. ¿Qué le explicas?",
  "options": [
   "Porque Matemáticas siempre tiene más horas en todos los colegios.",
   "Porque el diagnóstico mostró más necesidad en esa área del colegio.",
   "Porque Inglés solo se trabaja durante el segundo bloque del curso.",
   "Porque el pedido define las horas de cada área desde el principio."
  ],
  "correct": 1
 },
 {
  "id": "gtrco-s-05",
  "question": "Pasaron las 36 horas y el colegio no respondió la propuesta de horas. ¿Qué le explicas al rector?",
  "options": [
   "Que queda el panorama recomendado por el consultor para el bloque.",
   "Que la propuesta se cancela y hay que crear un pedido nuevo.",
   "Que el curso queda detenido hasta que el colegio responda.",
   "Que el consultor debe enviar una propuesta distinta al colegio."
  ],
  "correct": 0
 },
 {
  "id": "gtrco-s-06",
  "question": "El colegio pregunta cómo se definen las horas del segundo bloque. ¿Qué le respondes?",
  "options": [
   "Se repite la misma distribución de horas que tuvo el bloque 1.",
   "El colegio las reparte libremente entre las siete áreas del curso.",
   "Se definen con el Simulacro 3, al terminar todas las clases.",
   "Con los resultados del Simulacro 2 se definen las 32 horas del bloque 2."
  ],
  "correct": 3
 },
 {
  "id": "gtrco-s-07",
  "question": "Un coordinador pregunta qué pasa dentro de una clase de 2 horas. ¿Qué le describes?",
  "options": [
   "Una explicación del profesor y un taller que se califica al final.",
   "Seis momentos, del reto inicial al entrenamiento tipo Saber 11.",
   "Un simulacro corto con su revisión de respuestas por área.",
   "Dos clases de una hora con temas distintos de la misma área."
  ],
  "correct": 1
 },
 {
  "id": "gtrco-s-08",
  "question": "Un rector teme que los grupos con más dificultades aprendan contenidos distintos. ¿Qué le respondes sobre las rutas?",
  "options": [
   "Que esos grupos repiten el núcleo común en todas las sesiones.",
   "Que las rutas avanzadas se reservan para los mejores estudiantes.",
   "Que todas las rutas entrenan la misma competencia que evalúa el ICFES.",
   "Que cada ruta prepara una prueba distinta según el nivel del grupo."
  ],
  "correct": 2
 },
 {
  "id": "gtrco-s-09",
  "question": "Un rector pregunta si el módulo de orientación dirá en qué carrera le irá bien a cada estudiante. ¿Qué le respondes?",
  "options": [
   "No; orienta la exploración y no mide aptitud ni predice el éxito.",
   "Sí; indica la carrera con mayor probabilidad de éxito para cada uno.",
   "Sí; ordena las carreras según la aptitud de cada estudiante.",
   "No; solo muestra los resultados del simulacro por cada área."
  ],
  "correct": 0
 },
 {
  "id": "gtrco-s-10",
  "question": "En el tablero de Enlazaa, el rector ve una clase marcada como «Parcial». ¿Qué le explicas?",
  "options": [
   "Que la clase se canceló y se debe programar de nuevo en otra fecha.",
   "Que asistió menos de la mitad de los estudiantes del curso.",
   "Que no se completaron todos los momentos y el profesor la justificó.",
   "Que la clase se dictó en otra franja distinta a la programada."
  ],
  "correct": 2
 }
]
$json$::jsonb;
begin
  select id into cid from public.courses where name = 'Capacitación GenIA Trasciende — Comerciales' and parent_course_id is null limit 1;
  if cid is null then
    insert into public.courses (name, description, color, is_active, product_id, assessment_mode)
    values ('Capacitación GenIA Trasciende — Comerciales', 'Evaluación de la capacitación de GenIA Trasciende para comerciales: qué es el curso y quién lo dicta, pedido en Enlazaa, propuesta de horas según el diagnóstico, segundo bloque, organización del libro y las clases, orientación profesional y tablero de seguimiento.', '#C084FC', true, 'capacitacion-ceinfes', 'prepost')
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
  join public.courses c on c.parent_course_id is null and c.name = 'Capacitación GenIA Trasciende — Comerciales'
 where lower(p.email) in ('andrea.albornoz2@ceinfes.com', 'yeimy.bustos2@ceinfes.com')
on conflict (user_id, course_id) do update set is_active = true;

-- Verificación: 10 + 10 preguntas
select c.name, m.title, jsonb_array_length(m.challenge_data->'questions') as preguntas
  from public.courses c join public.course_modules m on m.course_id = c.id
 where c.name = 'Capacitación GenIA Trasciende — Comerciales'
 order by m."order";
