-- 0101 · Capacitación CEINFES: dos cursos de GenIA Impulsa (dic 2026)
--
--   · Capacitación GenIA Impulsa — Comerciales   (Word «GenIA Impulsa - Pruebas entrada y salida - Comerciales.docx»)
--   · Capacitación GenIA Impulsa — Consultores   (Word «GenIA Impulsa - Pruebas entrada y salida - Consultores.docx»)
--
-- 10 + 10 preguntas en cada curso; entrada y salida DISTINTAS y pareadas por número.
-- Claves (marcadas en el Word y cruzadas con la tabla del facilitador):
--   Comerciales  entrada CBDACBDABB · salida BCBDABDCDA
--   Consultores  entrada ADBCABCDBA · salida CADBCABACB
-- Van en el producto Capacitación CEINFES (prueba por QR), no en GenIA.
--
-- Requiere 0096 y 0097. Idempotente. Ejecutar manual en el SQL Editor.

do $$
declare cid uuid;
  qpre  jsonb := $json$
[
 {
  "id": "genia-ce-01",
  "question": "¿A qué estudiantes está dirigido GenIA Impulsa?",
  "options": [
   "Grados 9.° a 11.°",
   "Únicamente grado 11.°",
   "Grados 10.° y 11.°",
   "Grados 6.° a 11.°"
  ],
  "correct": 2
 },
 {
  "id": "genia-ce-02",
  "question": "¿En qué modalidades se ofrece GenIA Impulsa?",
  "options": [
   "Solo modalidad institucional",
   "Institucional e individual",
   "Solo modalidad individual",
   "Presencial y a distancia"
  ],
  "correct": 1
 },
 {
  "id": "genia-ce-03",
  "question": "¿En cuántas preguntas por evaluación aclara el contenido el agente de IA?",
  "options": [
   "Una pregunta",
   "Cinco preguntas",
   "Diez preguntas",
   "Tres preguntas"
  ],
  "correct": 3
 },
 {
  "id": "genia-ce-04",
  "question": "En la modalidad institucional (B2B), ¿quién habilita la ayuda de la IA?",
  "options": [
   "El docente",
   "El estudiante",
   "El consultor",
   "El directivo"
  ],
  "correct": 0
 },
 {
  "id": "genia-ce-05",
  "question": "En la modalidad individual (B2C), ¿quién activa las evaluaciones?",
  "options": [
   "La asigna el docente",
   "La programa el consultor",
   "La activa el sistema",
   "La programa el colegio"
  ],
  "correct": 2
 },
 {
  "id": "genia-ce-06",
  "question": "¿Cuál de estos elementos NO está incluido en GenIA Impulsa?",
  "options": [
   "Videos tutoriales",
   "Materiales físicos",
   "Soporte por WhatsApp",
   "Rutas de refuerzo"
  ],
  "correct": 1
 },
 {
  "id": "genia-ce-07",
  "question": "¿Qué diferencia a GenIA Impulsa de otras soluciones?",
  "options": [
   "Reemplaza las clases del docente en el aula",
   "Aplica únicamente simulacros tipo Saber 11",
   "Entrega libros impresos para cada área",
   "Integra evaluación, refuerzo y seguimiento"
  ],
  "correct": 3
 },
 {
  "id": "genia-ce-08",
  "question": "¿En qué etapa se presenta al cliente la propuesta con segmento, cobertura y precio?",
  "options": [
   "Demostración y definición de la propuesta",
   "Configuración y habilitación de usuarios",
   "Capacitación e inicio de uso del ecosistema",
   "Seguimiento a la apropiación del producto"
  ],
  "correct": 0
 },
 {
  "id": "genia-ce-09",
  "question": "¿Qué flujo se presenta en la demostración al cliente?",
  "options": [
   "Matrícula, pago y certificación",
   "Diagnóstico, IA e intervención",
   "Cronograma, asistencia y cierre",
   "Inscripción, simulacro y ranking"
  ],
  "correct": 1
 },
 {
  "id": "genia-ce-10",
  "question": "¿Qué botón usa el docente en Estadísticas para asignar refuerzo a sus estudiantes?",
  "options": [
   "Descargar como informe",
   "Generar reforzamiento online",
   "Descargar como Excel",
   "Filtrar los resultados"
  ],
  "correct": 1
 }
]
$json$::jsonb;
  qpost jsonb := $json$
[
 {
  "id": "genia-cs-01",
  "question": "Un rector pregunta para qué grados es GenIA Impulsa. ¿Qué le responde?",
  "options": [
   "Para los grados 9.° y 10.°",
   "Para los grados 10.° y 11.°",
   "Únicamente para el grado 11.°",
   "Para los grados 6.° a 11.°"
  ],
  "correct": 1
 },
 {
  "id": "genia-cs-02",
  "question": "¿Qué modalidades puede ofrecer el comercial a un cliente?",
  "options": [
   "Solo institucional (B2B)",
   "Solo individual (B2C)",
   "Institucional e individual",
   "Virtual y presencial"
  ],
  "correct": 2
 },
 {
  "id": "genia-cs-03",
  "question": "¿Cuántas preguntas de cada evaluación puede aclarar el agente de IA?",
  "options": [
   "Dos preguntas",
   "Tres preguntas",
   "Cuatro preguntas",
   "Diez preguntas"
  ],
  "correct": 1
 },
 {
  "id": "genia-cs-04",
  "question": "En un colegio, ¿quién habilita la ayuda de la IA en una evaluación?",
  "options": [
   "El rector",
   "El consultor",
   "El estudiante",
   "El docente"
  ],
  "correct": 3
 },
 {
  "id": "genia-cs-05",
  "question": "Un estudiante adquiere la modalidad individual. ¿Quién le activa las evaluaciones?",
  "options": [
   "La activa el sistema",
   "La asigna su docente",
   "La programa el comercial",
   "La programa el consultor"
  ],
  "correct": 0
 },
 {
  "id": "genia-cs-06",
  "question": "Un rector pide libros impresos para sus estudiantes. ¿Qué le responde?",
  "options": [
   "Se entregan por cada área",
   "No están incluidos",
   "Se entregan al finalizar",
   "Solo en la modalidad B2C"
  ],
  "correct": 1
 },
 {
  "id": "genia-cs-07",
  "question": "¿Cuál es la propuesta de valor de GenIA Impulsa frente a otras soluciones?",
  "options": [
   "Clases virtuales con docentes externos",
   "Banco de libros digitales por cada área",
   "Simulacros tipo Saber 11 sin refuerzo",
   "Evaluación, refuerzo y seguimiento integrados"
  ],
  "correct": 3
 },
 {
  "id": "genia-cs-08",
  "question": "¿En qué etapa de la ruta se definen el segmento, la cobertura y el precio?",
  "options": [
   "Configuración y habilitación de usuarios",
   "Capacitación e inicio de uso del ecosistema",
   "Demostración y definición de la propuesta",
   "Seguimiento a la apropiación del producto"
  ],
  "correct": 2
 },
 {
  "id": "genia-cs-09",
  "question": "En la demostración, ¿qué secuencia muestra el comercial?",
  "options": [
   "Inscripción, simulacro y ranking",
   "Matrícula, pago y certificación",
   "Cronograma, asistencia y cierre",
   "Diagnóstico, IA e intervención"
  ],
  "correct": 3
 },
 {
  "id": "genia-cs-10",
  "question": "Después de revisar Estadísticas, ¿con qué botón crea el docente el refuerzo de sus estudiantes?",
  "options": [
   "Generar reforzamiento online",
   "Descargar como informe",
   "Compartir plan de clase",
   "Filtrar los resultados"
  ],
  "correct": 0
 }
]
$json$::jsonb;
begin
  select id into cid from public.courses where name = 'Capacitación GenIA Impulsa — Comerciales' and parent_course_id is null limit 1;
  if cid is null then
    insert into public.courses (name, description, color, is_active, product_id, assessment_mode)
    values ('Capacitación GenIA Impulsa — Comerciales', 'Evaluación de la capacitación de GenIA Impulsa para el equipo comercial: público, modalidades, ayuda de la IA, alcance, propuesta de valor, ruta comercial y demostración.', '#7C3AED', true, 'capacitacion-ceinfes', 'prepost')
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
  "id": "genia-ke-01",
  "question": "¿Qué secciones tiene el botón Seguimiento?",
  "options": [
   "Evaluaciones, Estadísticas y Progreso",
   "Biblioteca, Comunidad y Noticias",
   "Evaluar, Planes de clase y Ayuda",
   "Mis noticias, Logros y Ranking"
  ],
  "correct": 0
 },
 {
  "id": "genia-ke-02",
  "question": "¿Qué tipos de evaluación puede crear el docente en Evaluar?",
  "options": [
   "Taller y Examen",
   "Diagnóstico y Final",
   "Cuestionario y Tarea",
   "Prueba y Simulacro"
  ],
  "correct": 3
 },
 {
  "id": "genia-ke-03",
  "question": "¿Cuál de estas configuraciones ofrece la plataforma para una prueba?",
  "options": [
   "10 preguntas en 20 minutos",
   "15 preguntas en 30 minutos",
   "25 preguntas en 45 minutos",
   "40 preguntas en 60 minutos"
  ],
  "correct": 1
 },
 {
  "id": "genia-ke-04",
  "question": "¿Desde dónde genera el docente el reforzamiento online?",
  "options": [
   "Planes de clase › Mis planes",
   "Biblioteca › Material por área",
   "Seguimiento › Estadísticas",
   "Centro de Ayuda › Tutoriales"
  ],
  "correct": 2
 },
 {
  "id": "genia-ke-05",
  "question": "¿Qué contiene cada sesión del Plan Personal de Reforzamiento?",
  "options": [
   "Archivo, contenido interactivo y evaluación",
   "Video, foro y encuesta final",
   "Guía impresa y taller grupal",
   "Evaluación y certificado final"
  ],
  "correct": 0
 },
 {
  "id": "genia-ke-06",
  "question": "¿Por qué categoría muestra Estadísticas el desempeño del grupo?",
  "options": [
   "Por jornada escolar",
   "Por Área CEINFES",
   "Por docente asignado",
   "Por grado escolar"
  ],
  "correct": 1
 },
 {
  "id": "genia-ke-07",
  "question": "¿Qué niveles tienen los planes de clase recomendados?",
  "options": [
   "Inicial, Medio y Final",
   "Grupal, Individual y Mixto",
   "Básico, Intermedio y Avanzado",
   "Simulacro 1, 2 y 3"
  ],
  "correct": 2
 },
 {
  "id": "genia-ke-08",
  "question": "¿Cuál es el momento crítico al inicio del uso del ecosistema?",
  "options": [
   "La descarga de informes",
   "La reunión de cierre técnico",
   "La carga de los usuarios",
   "La activación del diagnóstico"
  ],
  "correct": 3
 },
 {
  "id": "genia-ke-09",
  "question": "Si el bajo uso no mejora después de intervenir con docentes y estudiantes, ¿qué hace Consultoría?",
  "options": [
   "Cierra el servicio del colegio",
   "Escala el caso a directivos",
   "Reinicia los accesos de usuarios",
   "Reporta el caso a Financiera"
  ],
  "correct": 1
 },
 {
  "id": "genia-ke-10",
  "question": "¿Qué área carga los usuarios y asocia docente, área, curso y estudiantes?",
  "options": [
   "Operaciones",
   "Consultoría",
   "Comercial",
   "Tecnología"
  ],
  "correct": 0
 }
]
$json$::jsonb;
  qpost jsonb := $json$
[
 {
  "id": "genia-ks-01",
  "question": "¿En qué sección de Seguimiento ve el docente la evolución de sus estudiantes en el tiempo?",
  "options": [
   "Evaluaciones",
   "Estadísticas",
   "Progreso",
   "Biblioteca"
  ],
  "correct": 2
 },
 {
  "id": "genia-ks-02",
  "question": "Al entrar a Evaluar, ¿entre qué tipos de evaluación elige el docente?",
  "options": [
   "Prueba o Simulacro",
   "Taller o Examen",
   "Tarea o Quiz",
   "Inicial o Final"
  ],
  "correct": 0
 },
 {
  "id": "genia-ks-03",
  "question": "En la configuración de una prueba de 30 preguntas, ¿cuánto tiempo asigna la plataforma?",
  "options": [
   "30 minutos",
   "45 minutos",
   "90 minutos",
   "60 minutos"
  ],
  "correct": 3
 },
 {
  "id": "genia-ks-04",
  "question": "Un docente quiere generar el refuerzo después de una prueba. ¿Qué ruta sigue?",
  "options": [
   "Evaluar › Personalizar",
   "Seguimiento › Estadísticas",
   "Biblioteca › Material por área",
   "Planes de clase › Recomendados"
  ],
  "correct": 1
 },
 {
  "id": "genia-ks-05",
  "question": "Un estudiante abre la sesión 1 de su Plan Personal de Reforzamiento. ¿Qué encuentra?",
  "options": [
   "Video, foro y encuesta final",
   "Guía impresa y taller grupal",
   "Archivo, contenido interactivo y evaluación",
   "Evaluación y certificado final"
  ],
  "correct": 2
 },
 {
  "id": "genia-ks-06",
  "question": "En Estadísticas, ¿cómo se agrupa el desempeño del curso para orientar el refuerzo?",
  "options": [
   "Por Área CEINFES",
   "Por jornada escolar",
   "Por docente asignado",
   "Por sede del colegio"
  ],
  "correct": 0
 },
 {
  "id": "genia-ks-07",
  "question": "¿En qué niveles se organizan los planes de clase recomendados para un curso?",
  "options": [
   "Grupal, Individual y Mixto",
   "Básico, Intermedio y Avanzado",
   "Inicial, Medio y Final",
   "Simulacro 1, 2 y 3"
  ],
  "correct": 1
 },
 {
  "id": "genia-ks-08",
  "question": "Al iniciar el uso del ecosistema, ¿qué momento debe asegurar primero Consultoría?",
  "options": [
   "La activación del diagnóstico",
   "La descarga de informes",
   "La reunión de cierre técnico",
   "La carga de los usuarios"
  ],
  "correct": 0
 },
 {
  "id": "genia-ks-09",
  "question": "Consultoría intervino con docentes y estudiantes, pero el uso sigue bajo. ¿Cuál es el siguiente paso?",
  "options": [
   "Reiniciar los accesos de usuarios",
   "Reportar el caso a Financiera",
   "Escalar el caso a directivos",
   "Cerrar el servicio del colegio"
  ],
  "correct": 2
 },
 {
  "id": "genia-ks-10",
  "question": "¿Qué departamento de la empresa asocia en la plataforma a los docentes con sus cursos y estudiantes?",
  "options": [
   "Consultoría",
   "Operaciones",
   "Comercial",
   "Tecnología"
  ],
  "correct": 1
 }
]
$json$::jsonb;
begin
  select id into cid from public.courses where name = 'Capacitación GenIA Impulsa — Consultores' and parent_course_id is null limit 1;
  if cid is null then
    insert into public.courses (name, description, color, is_active, product_id, assessment_mode)
    values ('Capacitación GenIA Impulsa — Consultores', 'Evaluación de la capacitación de GenIA Impulsa para consultores: Seguimiento, Evaluar, reforzamiento online, Plan Personal de Reforzamiento, planes de clase, inicio del uso y escalamiento.', '#7C3AED', true, 'capacitacion-ceinfes', 'prepost')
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

-- Verificación: 10 y 10 en cada curso
select c.name, m.title, jsonb_array_length(m.challenge_data->'questions') as preguntas
  from public.courses c join public.course_modules m on m.course_id = c.id
 where c.name like 'Capacitación GenIA Impulsa%' order by c.name, m."order";
