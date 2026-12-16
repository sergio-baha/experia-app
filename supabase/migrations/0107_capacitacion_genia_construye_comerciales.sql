-- 0107 · Capacitación CEINFES: GenIA Construye — Comerciales (dic 2026)
--
--   Word «GenIA_Construye_Pruebas_Comercial_2.docx». 10 + 10, entrada y salida distintas.
--   Claves (tabla «Clave de respuestas» del Word): entrada CCDACBDACB · salida CBDACBDACB
--   Errata corregida: «uno de los recurso impresos mencionado» → «recursos … mencionados» (entrada 9).
--   Producto Capacitación CEINFES (prueba por QR). Acceso para Andrea Albornoz y Katherine Bustos.
--
-- Requiere 0096 y 0097. Idempotente. Ejecutar manual en el SQL Editor.

do $$
declare cid uuid;
  qpre  jsonb := $json$
[
 {
  "id": "gconc-e-01",
  "question": "¿Qué aspecto describe mejor a GenIA Construye?",
  "options": [
   "Un sistema dedicado exclusivamente a programar las clases del colegio.",
   "Un libro destinado exclusivamente al trabajo individual del estudiante.",
   "Un proceso que conecta resultados con trabajo académico para instituciones.",
   "Una herramienta 100% virtual que permite ejecutar cursos de entrenamiento."
  ],
  "correct": 2
 },
 {
  "id": "gconc-e-02",
  "question": "Un colegio ya acordó las condiciones de GenIA Construye. ¿Para qué sirve registrar su orden de pedido?",
  "options": [
   "Para documentar los resultados obtenidos en las aplicaciones.",
   "Para establecer la secuencia de actividades de cada clase.",
   "Para dejar definidas las condiciones del servicio acordado.",
   "Para organizar las fechas de las clases programadas."
  ],
  "correct": 2
 },
 {
  "id": "gconc-e-03",
  "question": "¿Qué tema se revisa mediante la calculadora?",
  "options": [
   "Las respuestas marcadas durante una prueba.",
   "Las actividades realizadas durante una clase.",
   "Los resultados individuales obtenidos por los estudiantes.",
   "El costo, el precio y la ganancia del programa."
  ],
  "correct": 3
 },
 {
  "id": "gconc-e-04",
  "question": "Al cargar la nómina de GenIA Construye, ¿qué información se incorpora principalmente?",
  "options": [
   "Los datos de los estudiantes y docentes de cada curso.",
   "Las sesiones y los horarios asignados a los docentes.",
   "Los registros de asistencia de los docentes a clase.",
   "Los resultados de los grupos a cargo de cada docente."
  ],
  "correct": 0
 },
 {
  "id": "gconc-e-05",
  "question": "Los estudiantes terminaron la prueba y entregaron sus hojas de respuestas. ¿Qué debe ocurrir para que el colegio pueda consultar los resultados en la plataforma?",
  "options": [
   "Programar las clases según los horarios que estén disponibles.",
   "Cargar nuevamente la nómina de los estudiantes.",
   "Registrar y procesar las hojas de respuestas en la plataforma.",
   "Configurar otra vez las condiciones del pedido."
  ],
  "correct": 2
 },
 {
  "id": "gconc-e-06",
  "question": "¿Qué componente permite revisar la organización de las clases?",
  "options": [
   "La carga y asignación de la nómina institucional.",
   "La programación de las actividades previstas.",
   "La consulta de resultados académicos.",
   "La configuración de la orden de pedido."
  ],
  "correct": 1
 },
 {
  "id": "gconc-e-07",
  "question": "¿Para qué pueden servir los resultados en el proceso académico de GenIA Construye?",
  "options": [
   "Para asignar las mismas actividades a grupos con promedios semejantes.",
   "Para atribuir las diferencias de desempeño a la labor docente.",
   "Para ajustar las calificaciones según el puntaje obtenido en la prueba.",
   "Para identificar fortalezas y necesidades que orienten el trabajo académico."
  ],
  "correct": 3
 },
 {
  "id": "gconc-e-08",
  "question": "¿Con cuál de los siguientes espacios se relaciona la secuencia didáctica?",
  "options": [
   "Con las clases que desarrolla el docente.",
   "Con la carga inicial de la nómina institucional.",
   "Con la configuración comercial del pedido.",
   "Con la consulta de las hojas de resultados."
  ],
  "correct": 0
 },
 {
  "id": "gconc-e-09",
  "question": "¿Cuál es uno de los recursos impresos mencionados para Construye?",
  "options": [
   "El Libro Oro del proceso formativo.",
   "La familia de simulacros AR y GO.",
   "El Libro Plata del proceso formativo.",
   "La familia de simulacros EB y GO."
  ],
  "correct": 2
 },
 {
  "id": "gconc-e-10",
  "question": "¿Qué debe hacer un comercial ante una funcionalidad que desconoce?",
  "options": [
   "Confirmar que estará disponible para todos los colegios.",
   "Verificarla antes de incluirla como compromiso comercial.",
   "Presentarla como una función exclusiva del consultor.",
   "Indicar que depende solo de cargar la nómina."
  ],
  "correct": 1
 }
]
$json$::jsonb;
  qpost jsonb := $json$
[
 {
  "id": "gconc-s-01",
  "question": "Un rector pregunta qué ocurre después de obtener resultados. ¿Cuál explicación es más adecuada?",
  "options": [
   "Los resultados cierran el servicio sin acciones posteriores.",
   "Los resultados reemplazan toda la planeación docente.",
   "Los resultados orientan la programación y el trabajo académico.",
   "Los resultados sirven únicamente para actualizar la nómina."
  ],
  "correct": 2
 },
 {
  "id": "gconc-s-02",
  "question": "El colegio aprobó las condiciones de GenIA Construye. Antes de enviar el pedido, ¿qué debe verificar el equipo comercial en la plataforma Argos?",
  "options": [
   "Que las hojas de resultados estén disponibles para el colegio.",
   "Que la orden de pedido refleje las condiciones acordadas.",
   "Que los docentes hayan recibido los recursos del Libro Plata.",
   "Que las clases ya figuren en la programación del curso."
  ],
  "correct": 1
 },
 {
  "id": "gconc-s-03",
  "question": "Antes de formalizar el pedido, el colegio solicita comparar el valor estimado de dos propuestas de GenIA Construye. ¿Qué debe utilizar el equipo comercial?",
  "options": [
   "La programación, para revisar las fechas previstas de clase.",
   "La nómina, para revisar los docentes registrados.",
   "Los resultados, para revisar los desempeños estudiantiles.",
   "La calculadora, para estimar el valor de cada propuesta."
  ],
  "correct": 3
 },
 {
  "id": "gconc-s-04",
  "question": "En una demostración preguntan cómo se incorpora la información de participantes. ¿Qué proceso muestras?",
  "options": [
   "La carga de nómina correspondiente al servicio.",
   "La consulta de las hojas de resultados.",
   "El desarrollo de la secuencia didáctica.",
   "La revisión de la programación académica."
  ],
  "correct": 0
 },
 {
  "id": "gconc-s-05",
  "question": "Un colegio ya aplicó la prueba, pero aún no puede consultar los resultados. ¿Qué etapa debe completarse para que estén disponibles en la plataforma?",
  "options": [
   "La recolección de las hojas de respuestas en el colegio.",
   "La verificación del número de estudiantes que presentó la prueba.",
   "La sistematización de las respuestas y el procesamiento de resultados.",
   "La programación de las clases posteriores a la prueba."
  ],
  "correct": 2
 },
 {
  "id": "gconc-s-06",
  "question": "Un rector pregunta si nuestra empresa enviará docentes para desarrollar las clases de GenIA Construye. ¿Qué debe aclarar el equipo comercial?",
  "options": [
   "La empresa contrata a los docentes según los grupos del colegio.",
   "El colegio dispone los docentes responsables de desarrollar las clases.",
   "Los consultores dictan las clases previstas en la programación.",
   "La plataforma asigna docentes cuando se confirma el pedido."
  ],
  "correct": 1
 },
 {
  "id": "gconc-s-07",
  "question": "¿Cuál afirmación sobre los resultados es prudente en una conversación comercial?",
  "options": [
   "Permiten asegurar una mejora idéntica en todos los estudiantes.",
   "Eliminan la necesidad de acompañamiento por parte del docente.",
   "Definen por sí mismos todas las actividades de clase.",
   "Aportan información para orientar decisiones académicas."
  ],
  "correct": 3
 },
 {
  "id": "gconc-s-08",
  "question": "Un colegio pregunta qué papel cumple el Libro Plata en GenIA Construye. ¿Qué debe explicar el equipo comercial?",
  "options": [
   "Apoya al docente con contenidos y actividades para desarrollar las clases.",
   "Registra los desempeños obtenidos por los estudiantes en las pruebas.",
   "Define la duración y las condiciones del servicio contratado.",
   "Organiza las fechas y asigna los docentes de cada clase."
  ],
  "correct": 0
 },
 {
  "id": "gconc-s-09",
  "question": "Un colegio pregunta si contratar GenIA Construye garantiza una mejora en el desempeño de sus estudiantes. ¿Qué debe responder el equipo comercial?",
  "options": [
   "La mejora se obtiene al completar las pruebas diagnósticas.",
   "La mejora depende principalmente de aumentar el número de clases programadas.",
   "El producto orienta el trabajo académico; los avances dependen de su desarrollo.",
   "El Libro Plata determina por sí mismo el avance de los estudiantes."
  ],
  "correct": 2
 },
 {
  "id": "gconc-s-10",
  "question": "¿Cuál descripción integra mejor los componentes vistos en la sesión?",
  "options": [
   "Entregar el libro, aplicar una prueba y finalizar.",
   "Configurar el servicio, revisar resultados y acompañar su ejecución.",
   "Programar las clases antes de definir el servicio.",
   "Consultar resultados sin relacionarlos con la gestión académica."
  ],
  "correct": 1
 }
]
$json$::jsonb;
begin
  select id into cid from public.courses where name = 'Capacitación GenIA Construye — Comerciales' and parent_course_id is null limit 1;
  if cid is null then
    insert into public.courses (name, description, color, is_active, product_id, assessment_mode)
    values ('Capacitación GenIA Construye — Comerciales', 'Evaluación de la capacitación de GenIA Construye para el equipo comercial: propósito del programa, orden de pedido en Argos, calculadora, nómina, procesamiento de resultados, programación, secuencia didáctica con el Libro Plata y alcance comercial.', '#7C3AED', true, 'capacitacion-ceinfes', 'prepost')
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
  join public.courses c on c.parent_course_id is null and c.name = 'Capacitación GenIA Construye — Comerciales'
 where lower(p.email) in ('andrea.albornoz2@ceinfes.com', 'yeimy.bustos2@ceinfes.com')
on conflict (user_id, course_id) do update set is_active = true;

-- Verificación: 10 + 10 preguntas
select c.name, m.title, jsonb_array_length(m.challenge_data->'questions') as preguntas
  from public.courses c join public.course_modules m on m.course_id = c.id
 where c.name = 'Capacitación GenIA Construye — Comerciales'
 order by m."order";
