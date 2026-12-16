-- 0106 · Capacitación CEINFES: GenIA Construye — Consultores y Martes de Prueba Gold — Comerciales (dic 2026)
--
--   · Capacitación GenIA Construye — Consultores
--       Word «GenIA_Construye_Pruebas_Consultores 3.docx». 10 + 10, entrada y salida distintas.
--       Claves (tabla «Clave de respuestas» del Word): entrada BADCBACDBA · salida DBACBDDCAB
--   · Capacitación Martes de Prueba Gold — Comerciales
--       Word «Preguntas entrada y salida Martes de Prueba Comerciales.docx». 5 + 5, entrada y
--       salida distintas. Claves (marcadas en el Word): entrada CBBDD · salida CBCBD
--       La pregunta 6 de la entrada es ABIERTA (argumento escrito): la prueba por QR solo admite
--       selección múltiple, así que no se incluye.
--       Erratas corregidas: «coodinador» → «coordinador», «Martes de Prueba Gol» → «Gold» (salida 5).
--   Producto Capacitación CEINFES (prueba por QR). Tutores:
--     GenIA Construye → Andrea Albornoz (andrea.albornoz2@) y Katherine Bustos (yeimy.bustos2@)
--     Martes de Prueba → María Fernanda Muñoz (maria.munoz@). Su cuenta era de estudiante: se
--     pasa a instructor para que vea el panel (solo si es estudiante; la protección de roles se
--     apaga y se vuelve a encender en el mismo script).
--
-- Requiere 0096 y 0097. Idempotente. Ejecutar manual en el SQL Editor.

do $$
declare cid uuid;
  qpre  jsonb := $json$
[
 {
  "id": "gcons-e-01",
  "question": "¿Cuál de las siguientes descripciones define mejor GenIA Construye?",
  "options": [
   "Un servicio de evaluación que concluye al entregar resultados.",
   "Un programa que integra diagnóstico, trabajo académico y seguimiento.",
   "Una plataforma para organizar horarios y asistencia a clases.",
   "Un conjunto de libros para la práctica autónoma del estudiante."
  ],
  "correct": 1
 },
 {
  "id": "gcons-e-02",
  "question": "Después de la prueba, el colegio quiere identificar qué estudiantes y áreas requieren mayor apoyo. ¿Qué información necesita revisar?",
  "options": [
   "Un reporte con resultados desglosados por estudiante y área.",
   "Un promedio que resuma el resultado general del colegio.",
   "Un registro de las respuestas entregadas por los estudiantes.",
   "Una relación de las preguntas incluidas en la prueba."
  ],
  "correct": 0
 },
 {
  "id": "gcons-e-03",
  "question": "En GenIA Construye, ¿qué puede aportar la revisión de resultados al acompañamiento del colegio?",
  "options": [
   "La sustitución de las decisiones académicas del colegio.",
   "La elección de actividades solo por el promedio.",
   "La eliminación de la planeación de cada clase.",
   "Información para orientar las clases y el refuerzo académico."
  ],
  "correct": 3
 },
 {
  "id": "gcons-e-04",
  "question": "En GenIA Construye, ¿qué proceso se utiliza para organizar las fechas y sesiones de clase del curso?",
  "options": [
   "La gestión académica, donde se hace seguimiento al curso.",
   "La orden de pedido, donde se registran las condiciones del servicio.",
   "La programación, donde se organizan las sesiones del curso.",
   "La secuencia didáctica, donde se ordenan las actividades de clase."
  ],
  "correct": 2
 },
 {
  "id": "gcons-e-05",
  "question": "¿Qué recurso se relaciona con la secuencia didáctica de Construye?",
  "options": [
   "El Libro Saberes Oro usado por el docente.",
   "El Libro Plata utilizado en el trabajo docente.",
   "Los simulacros de la familia EB y DB.",
   "Los simulacros de la familia AR y GO."
  ],
  "correct": 1
 },
 {
  "id": "gcons-e-06",
  "question": "Un docente no aparece en el listado para recibir sus credenciales de GenIA Construye. ¿Qué se debe solicitar para que revisen primero?",
  "options": [
   "Si sus datos están incluidos en la nómina cargada.",
   "Si sus clases ya tienen fechas en la programación.",
   "Si su área tiene actividades asignadas en el libro.",
   "Si su grupo ya cuenta con resultados publicados."
  ],
  "correct": 0
 },
 {
  "id": "gcons-e-07",
  "question": "En GenIA Construye, un docente va a desarrollar una clase con el Libro Plata. ¿Qué elemento le orienta sobre el orden de las actividades?",
  "options": [
   "El cronograma con las fechas de las clases.",
   "El reporte con los resultados de los estudiantes.",
   "La secuencia didáctica prevista para la clase.",
   "La nómina con los datos de los docentes."
  ],
  "correct": 2
 },
 {
  "id": "gcons-e-08",
  "question": "¿Para qué le sirve a un consultor conocer la estructura general de la herramienta?",
  "options": [
   "Para evitar que el colegio consulte sus resultados.",
   "Para modificar libremente cualquier pedido registrado.",
   "Para asumir todas las tareas del equipo docente.",
   "Para ubicar procesos y orientar a los usuarios."
  ],
  "correct": 3
 },
 {
  "id": "gcons-e-09",
  "question": "En GenIA Construye, ¿cuál es una relación adecuada entre los resultados y el trabajo docente?",
  "options": [
   "Los resultados fijan las actividades que debe desarrollar el docente.",
   "Los resultados aportan información para orientar el trabajo docente.",
   "Los resultados establecen las fechas de las clases programadas.",
   "Los resultados definen la asignación de docentes a los grupos."
  ],
  "correct": 1
 },
 {
  "id": "gcons-e-10",
  "question": "Un colegio solicita ayuda para gestionar la programación de sus clases en GenIA Construye. ¿Qué debe hacer el consultor?",
  "options": [
   "Orientarlo en el uso de la herramienta para gestionar su programación.",
   "Realizar los cambios por el colegio cada vez que lo solicite.",
   "Comunicarle las fechas registradas sin explicarle cómo consultarlas.",
   "Remitirlo a las hojas de resultados para revisar sus clases."
  ],
  "correct": 0
 }
]
$json$::jsonb;
  qpost jsonb := $json$
[
 {
  "id": "gcons-s-01",
  "question": "Un colegio pide explicar cómo se relacionan los componentes vistos. ¿Qué respuesta darías?",
  "options": [
   "Cada componente funciona sin relación con los demás.",
   "El Libro Plata concentra la programación y los resultados académicos.",
   "Los resultados solo sirven para cerrar una aplicación.",
   "Los procesos conectan información, programación y trabajo académico."
  ],
  "correct": 3
 },
 {
  "id": "gcons-s-02",
  "question": "Un docente quiere revisar el desempeño obtenido por su grupo después de la prueba. ¿En qué módulo debe buscar esa información?",
  "options": [
   "En Programas de clases, donde se organizan las sesiones.",
   "En Gestión académica › Mediciones, que consulta el colegio.",
   "En Subir nóminas, donde se registran los datos docentes.",
   "En Resultados, donde se cargan las hojas de respuesta."
  ],
  "correct": 1
 },
 {
  "id": "gcons-s-03",
  "question": "Un docente necesita revisar la secuencia didáctica para preparar una clase con el Libro Plata. ¿En qué módulo debe ingresar?",
  "options": [
   "En Programaciones de clases, dentro de la clase y sus materiales.",
   "En Resultados, donde se cargan las hojas de respuesta.",
   "En Gestión académica, donde se sigue el cumplimiento.",
   "En Subir nóminas, donde se registran sus datos."
  ],
  "correct": 0
 },
 {
  "id": "gcons-s-04",
  "question": "Un colegio quiere consultar las fechas de las clases de GenIA Construye. ¿A qué sección debe ingresar?",
  "options": [
   "A Gestión académica, donde se hace seguimiento al curso.",
   "A Resultados, donde se cargan las hojas de respuesta.",
   "A Programas de clases, donde se revisan las sesiones previstas.",
   "A Subir nóminas, donde se registra información de docentes."
  ],
  "correct": 2
 },
 {
  "id": "gcons-s-05",
  "question": "Si un docente te pregunta cómo utilizar el Libro Plata durante una clase. ¿Qué le explicarías?",
  "options": [
   "Que el libro determina las fechas de las sesiones programadas.",
   "Que sus actividades se articulan con la secuencia didáctica.",
   "Que el libro contiene las credenciales de acceso docente.",
   "Que sus actividades sustituyen los reportes de resultados."
  ],
  "correct": 1
 },
 {
  "id": "gcons-s-06",
  "question": "Un docente no aparece entre quienes recibirán credenciales de acceso. ¿Qué sección debe revisarse primero?",
  "options": [
   "Programas de clases, para comprobar las sesiones asignadas.",
   "Resultados, para comprobar las hojas cargadas de su grupo.",
   "Gestión académica, para comprobar el seguimiento del curso.",
   "Subir nóminas, para comprobar que sus datos estén registrados."
  ],
  "correct": 3
 },
 {
  "id": "gcons-s-07",
  "question": "Un docente puede ingresar a GenIA Construye, pero no encuentra los recursos para preparar su clase. ¿Cómo debe apoyarlo el consultor?",
  "options": [
   "Enviarle el seguimiento del curso en Gestión académica.",
   "Pedirle que revise las hojas cargadas en Resultados.",
   "Solicitarle que cargue nuevamente sus datos en nómina.",
   "Indicarle que abra la clase en Programaciones de clases."
  ],
  "correct": 3
 },
 {
  "id": "gcons-s-08",
  "question": "Un colegio quiere consultar el desempeño de sus estudiantes y las fechas de clase. ¿Qué sección debería buscar?",
  "options": [
   "Subir nóminas y Resultados.",
   "Resultados y Subir nóminas.",
   "Gestión académica y Programas de clases.",
   "Subir nóminas y Programas de clases."
  ],
  "correct": 2
 },
 {
  "id": "gcons-s-09",
  "question": "Un docente pregunta si puede consultar la fecha de su próxima clase en el reporte de resultados. ¿Qué debe aclararle el consultor?",
  "options": [
   "Que las fechas están en sus clases y los desempeños en Gestión académica.",
   "Que los desempeños están en sus clases y las fechas en Gestión académica.",
   "Que Resultados muestra fechas y Subir nóminas contiene credenciales.",
   "Que Subir nóminas muestra fechas y Resultados contiene desempeños."
  ],
  "correct": 0
 },
 {
  "id": "gcons-s-10",
  "question": "Un colegio solicita ayuda para gestionar la programación de sus clases. ¿Qué debe hacer el consultor?",
  "options": [
   "Cambiar las fechas por el colegio cada vez que lo solicite.",
   "Orientarlo para que use Programas de clases y gestione su programación.",
   "Entregarle las hojas de resultados para que encuentre las fechas.",
   "Indicarle que la programación se modifica desde Gestión académica."
  ],
  "correct": 1
 }
]
$json$::jsonb;
begin
  select id into cid from public.courses where name = 'Capacitación GenIA Construye — Consultores' and parent_course_id is null limit 1;
  if cid is null then
    insert into public.courses (name, description, color, is_active, product_id, assessment_mode)
    values ('Capacitación GenIA Construye — Consultores', 'Evaluación de la capacitación de GenIA Construye para consultores: componentes del programa, resultados, programación de clases, secuencia didáctica con el Libro Plata, nóminas y credenciales, y acompañamiento al colegio.', '#9333EA', true, 'capacitacion-ceinfes', 'prepost')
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

do $$
declare cid uuid;
  qpre  jsonb := $json$
[
 {
  "id": "mpg-e-01",
  "question": "¿Cuál es el propósito principal de Martes de Prueba Gold?",
  "options": [
   "Obtener una visión clara del desempeño académico de los estudiantes y entregar planes de mejora efectivos.",
   "Proporcionar información clave que permite diagnosticar, verificar y diseñar estrategias para la mejora de los conocimientos.",
   "Medir el desempeño académico en áreas fundamentales a través de pruebas aplicadas a estudiantes y alineadas a los Estándares Básicos de Competencias.",
   "Evaluar el desempeño académico en habilidades blandas a través de pruebas aplicadas a estudiantes y alineadas a los Estándares Básicos de Competencias"
  ],
  "correct": 2
 },
 {
  "id": "mpg-e-02",
  "question": "¿Cuál es la estructura de Martes de Prueba Gold?",
  "options": [
   "20 pruebas para los grados 1° a 11° distribuidas en 4 ciclos.",
   "20 pruebas para los grados 1° a 10° distribuidas en 4 ciclos y 10 pruebas para grado 11° distribuidas en 2 ciclos.",
   "20 pruebas para los grados 1° a 10° distribuidas en 2 ciclos y 10 pruebas para grado 11° distribuidas en 4 ciclos.",
   "20 pruebas para los grados 1° a 10° distribuidas en 4 ciclos."
  ],
  "correct": 1
 },
 {
  "id": "mpg-e-03",
  "question": "¿Cuántas preguntas tienen los grados 2°, 7° y 11° respectivamente en Martes de Prueba Gold?",
  "options": [
   "15 preguntas, 20 preguntas y 20 preguntas.",
   "10 preguntas, 25 preguntas y 32 preguntas.",
   "5 preguntas, 20 preguntas y 35 preguntas.",
   "10 preguntas, 25 preguntas y 40 preguntas."
  ],
  "correct": 1
 },
 {
  "id": "mpg-e-04",
  "question": "¿A qué categoría del portafolio pertenece Martes de Prueba Gold?",
  "options": [
   "Parámetros para la generación de la evaluación interna.",
   "Preparación para pruebas estandarizadas nacionales.",
   "Formación para la preparación de las pruebas Saber.",
   "Evaluación externa para el seguimiento académico."
  ],
  "correct": 3
 },
 {
  "id": "mpg-e-05",
  "question": "¿Cuál es el alcance de Martes de Prueba Gold en las instituciones educativas?",
  "options": [
   "Planear y ejecutar planes de mejora.",
   "Definir prioridades pedagógicas.",
   "Implementar ajustes curriculares.",
   "Identificar el estado de los aprendizajes."
  ],
  "correct": 3
 }
]
$json$::jsonb;
  qpost jsonb := $json$
[
 {
  "id": "mpg-s-01",
  "question": "¿Cuáles son las áreas evaluadas por Martes de Prueba Gold?",
  "options": [
   "Matemáticas, Lectura crítica, Ciencias, Competencias ciudadanas e Inglés.",
   "Matemáticas, Lenguaje, Competencias ciudadanas, Ciencias e Inglés.",
   "Matemáticas, Lenguaje, Ciencias, Sociales e Inglés.",
   "Matemáticas, Lectura crítica, Ciencias e Inglés."
  ],
  "correct": 2
 },
 {
  "id": "mpg-s-02",
  "question": "¿Por qué la estructura de Martes de Prueba Gold contempla la aplicación de pruebas por trienio?",
  "options": [
   "Porque la edición y vigencia del producto es de 3 años consecutivos.",
   "Porque asegura consistencia, seguimiento, trazabilidad y comparativos.",
   "Porque es el tiempo límite para que las instituciones reciban acompañamiento de consultoría.",
   "Porque es el tiempo estimado para que un estudiante sea evaluado con la misma herramienta."
  ],
  "correct": 1
 },
 {
  "id": "mpg-s-03",
  "question": "¿Cuál es el principal diferenciador de Martes de Prueba Gold frente a las pruebas Pensar?",
  "options": [
   "Martes de Prueba Gold evalúa conocimientos genéricos de las áreas, mientras que Pruebas Pensar evalúa las competencias de los ciclos escolares.",
   "Martes de Prueba Gold evalúa la adquisición de conocimientos entre periodos académicos, mientras que Pruebas Pensar evalúan la apropiación de conocimientos al final de cada ciclo escolar.",
   "Martes de Prueba Gold favorece el seguimiento de los aprendizajes en el proceso escolar, mientras que Pruebas Pensar enfatizan la apropiación y articulación de los aprendizajes entre ciclos escolares.",
   "Martes de Prueba Gold permite acceder a la plataforma a través de un único usuario genérico y Pruebas Pensar tiene usuarios diferenciados en plataforma."
  ],
  "correct": 2
 },
 {
  "id": "mpg-s-04",
  "question": "¿Cuáles son los roles principales en la plataforma de consulta de resultados de Martes de Prueba Gold?",
  "options": [
   "Rector - Coordinador / Docente / Estudiante / Padre de familia",
   "Rector - Coordinador / Docente / Estudiante",
   "Docente / Estudiante / Padre de familia",
   "Docente / Estudiante / Jefe de área / Padre de familia"
  ],
  "correct": 1
 },
 {
  "id": "mpg-s-05",
  "question": "Si un coordinador pregunta si Martes de Prueba Gold le permite identificar los aprendizajes menos apropiados por los estudiantes, ¿cuál sería la respuesta desde el rol comercial?",
  "options": [
   "No, porque los ejes articuladores en Martes de Prueba Gold solo validan los aprendizajes del grado actual.",
   "Sí, porque la intención de Martes de Prueba Gold es validar la apropiación que tienen los estudiantes del grado anterior.",
   "No, porque las dificultades académicas solamente se evidencian en el aula y no en Martes de Prueba Gold.",
   "Sí, porque la estructura de Martes de Prueba Gold permite identificar brechas a través de los ejes articuladores."
  ],
  "correct": 3
 }
]
$json$::jsonb;
begin
  select id into cid from public.courses where name = 'Capacitación Martes de Prueba Gold — Comerciales' and parent_course_id is null limit 1;
  if cid is null then
    insert into public.courses (name, description, color, is_active, product_id, assessment_mode)
    values ('Capacitación Martes de Prueba Gold — Comerciales', 'Evaluación de la capacitación de Martes de Prueba Gold para el equipo comercial: propósito, estructura por ciclos, número de preguntas por grado, portafolio, alcance, áreas evaluadas, roles en la plataforma y diferencias con Pruebas PENSAR.', '#B45309', true, 'capacitacion-ceinfes', 'prepost')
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

-- Tutores
alter table public.profiles disable trigger trg_guard_profile_privileged;
update public.profiles set role = 'instructor'
 where lower(email) = 'maria.munoz@ceinfes.com' and role = 'student';
alter table public.profiles enable trigger trg_guard_profile_privileged;

insert into public.user_courses (user_id, course_id, is_active)
select p.id, c.id, true
  from public.profiles p
  join public.courses c on c.parent_course_id is null and (
       (c.name = 'Capacitación GenIA Construye — Consultores'
        and lower(p.email) in ('andrea.albornoz2@ceinfes.com', 'yeimy.bustos2@ceinfes.com'))
    or (c.name = 'Capacitación Martes de Prueba Gold — Comerciales'
        and lower(p.email) = 'maria.munoz@ceinfes.com'))
on conflict (user_id, course_id) do update set is_active = true;

-- Verificación: 10 + 10 y 5 + 5 preguntas
select c.name, m.title, jsonb_array_length(m.challenge_data->'questions') as preguntas
  from public.courses c join public.course_modules m on m.course_id = c.id
 where c.name in ('Capacitación GenIA Construye — Consultores', 'Capacitación Martes de Prueba Gold — Comerciales')
 order by c.name, m."order";
select c.name, p.email, p.role, uc.is_active
  from public.user_courses uc join public.profiles p on p.id = uc.user_id
  join public.courses c on c.id = uc.course_id
 where c.name in ('Capacitación GenIA Construye — Consultores', 'Capacitación Martes de Prueba Gold — Comerciales')
 order by c.name, p.email;
