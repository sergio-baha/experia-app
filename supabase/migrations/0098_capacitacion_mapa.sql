-- 0098 · Capacitación CEINFES: dos cursos de MAPA (dic 2026)
--
--   · Capacitación MAPA — Ejecutivos comerciales (15 preguntas)
--       Word «Evaluación Ejecutivos Comerciales MAPA 1.docx» (versión corta).
--   · Capacitación MAPA — Consultores (14 preguntas + 2 casos integradores)
--       Word «Evaluación de Capacitación de MAPA Consultores.docx».
--
-- Cada Word es UNA evaluación: se usa igual como prueba de entrada y de salida.
--
-- ⚠️ Claves. Ejecutivos: clave entregada por el equipo. Consultores: solo la 14 venía marcada en el Word;
-- las demás son PROPUESTAS. Confirmarlas con el equipo; se corrigen después en
-- Admin → Cursos → "📝 Pruebas" (aplica a los grupos nuevos).
--
-- Requiere 0096 y 0097. Idempotente. Ejecutar manual en el SQL Editor.

do $$
declare cid uuid; qs jsonb := $json$[
 {
  "id": "mapa-com-01",
  "question": "¿Cuál es la principal propuesta de valor de MAPA?",
  "options": [
   "Incrementar automáticamente los resultados de las pruebas externas.",
   "Reemplazar los procesos de gestión académica.",
   "Transformar información y evidencias en decisiones, acciones y seguimiento para el mejoramiento institucional.",
   "Digitalizar todos los procesos institucionales."
  ],
  "correct": 2
 },
 {
  "id": "mapa-com-02",
  "question": "MAPA es una solución:",
  "options": [
   "Exclusivamente digital.",
   "Exclusivamente presencial.",
   "Mixta, integrando consultoría, herramientas e instrumentos de gestión.",
   "Exclusivamente tecnológica."
  ],
  "correct": 2
 },
 {
  "id": "mapa-com-03",
  "question": "¿Cuál es uno de los problemas que MAPA ayuda a resolver?",
  "options": [
   "Falta de infraestructura tecnológica.",
   "Información dispersa que dificulta la toma de decisiones institucionales.",
   "Ausencia de recursos financieros.",
   "Rotación docente."
  ],
  "correct": 1
 },
 {
  "id": "mapa-com-04",
  "question": "¿Qué diferencia a MAPA de una solución centrada únicamente en resultados?",
  "options": [
   "Se concentra exclusivamente en indicadores.",
   "Integra análisis, responsabilidades, acciones y seguimiento.",
   "Evalúa únicamente docentes.",
   "Produce informes automáticos."
  ],
  "correct": 1
 },
 {
  "id": "mapa-com-05",
  "question": "¿Quiénes participan normalmente en la implementación de MAPA?",
  "options": [
   "Solo rectoría.",
   "Únicamente docentes.",
   "Niveles estratégico, táctico y operativo.",
   "Solo coordinadores."
  ],
  "correct": 2
 },
 {
  "id": "mapa-com-06",
  "question": "¿Cuál es una señal de oportunidad comercial para MAPA?",
  "options": [
   "MAPA garantiza un incremento mínimo de 10 puntos en las Pruebas Saber.",
   "MAPA reemplaza las estrategias pedagógicas de la institución.",
   "MAPA ayuda a identificar, priorizar y gestionar condiciones académicas y organizacionales que pueden contribuir al fortalecimiento de los aprendizajes y al mejoramiento institucional, pero no garantiza resultados específicos en las pruebas.",
   "MAPA evalúa directamente a los estudiantes y corrige sus dificultades."
  ],
  "correct": 2
 },
 {
  "id": "mapa-com-07",
  "question": "Si un rector menciona que existen muchos datos, pero pocas decisiones, el comercial debería:",
  "options": [
   "Hablar inmediatamente de precios.",
   "Profundizar en cómo actualmente analizan la información y toman decisiones.",
   "Remitir el caso a soporte.",
   "Ofrecer únicamente capacitación."
  ],
  "correct": 1
 },
 {
  "id": "mapa-com-08",
  "question": "¿Cuál es el principal beneficiario institucional de MAPA?",
  "options": [
   "Un único actor institucional.",
   "Todo el sistema de gestión académica de la institución.",
   "Exclusivamente los estudiantes.",
   "Exclusivamente los docentes."
  ],
  "correct": 1
 },
 {
  "id": "mapa-com-09",
  "question": "¿Cuál de las siguientes afirmaciones describe correctamente el alcance de MAPA?",
  "options": [
   "Garantiza el mejoramiento de los resultados académicos mediante la implementación de una metodología estandarizada.",
   "Permite identificar, priorizar y gestionar oportunidades de mejora institucional mediante el análisis de evidencias, la toma de decisiones informadas y el seguimiento de acciones estratégicas.",
   "Sustituye los procesos de planeación, seguimiento y evaluación desarrollados por la institución.",
   "Centraliza la gestión académica para que las decisiones dependan exclusivamente de herramientas tecnológicas."
  ],
  "correct": 1
 },
 {
  "id": "mapa-com-10",
  "question": "Durante una reunión comercial, un rector pregunta: \"¿Qué resultados concretos nos garantiza MAPA?\". ¿Cuál de las siguientes respuestas sería metodológicamente inapropiada?",
  "options": [
   "MAPA fortalece los procesos institucionales necesarios para comprender, decidir, actuar y realizar seguimiento al mejoramiento académico.",
   "MAPA ayuda a convertir información y evidencias en acciones priorizadas y mecanismos de seguimiento.",
   "MAPA garantiza el incremento de los resultados académicos y el mejoramiento de las pruebas externas independientemente de las condiciones de implementación de la institución.",
   "MAPA acompaña a la institución en la identificación de oportunidades de mejora y en el fortalecimiento de capacidades para gestionar el cambio."
  ],
  "correct": 2
 },
 {
  "id": "mapa-com-11",
  "question": "El principal diferenciador de MAPA frente a soluciones centradas que se enfocan únicamente en la generación y análisis de datos:",
  "options": [
   "Producir una mayor cantidad de reportes e indicadores institucionales.",
   "Transformar la información disponible en decisiones, acciones de mejora, seguimiento y aprendizaje institucional, articulando los niveles estratégico, táctico y operativo.",
   "Automatizar completamente los procesos de gestión académica y la toma de decisiones.",
   "Centralizar la información institucional para reducir la participación de los equipos académicos."
  ],
  "correct": 1
 },
 {
  "id": "mapa-com-12",
  "question": "¿Cuál de los siguientes resultados refleja de manera más precisa el propósito que MAPA busca fortalecer en las instituciones educativas?",
  "options": [
   "Incrementar los mecanismos de control administrativo y supervisión de actividades institucionales.",
   "Desarrollar una cultura institucional de análisis, toma de decisiones, implementación, seguimiento y mejoramiento continuo sustentada en evidencias.",
   "Automatizar integralmente los procesos académicos y la gestión institucional mediante herramientas tecnológicas.",
   "Concentrar los esfuerzos institucionales en la evaluación periódica del desempeño docente."
  ],
  "correct": 1
 },
 {
  "id": "mapa-com-13",
  "question": "Durante una reunión con un rector, ¿cuál de las siguientes preguntas refleja mejor un enfoque comercial consultivo alineado con MAPA?",
  "options": [
   "¿Cuál es el presupuesto disponible para el próximo año académico?",
   "¿Qué desafíos enfrenta actualmente la institución para convertir la información académica y los resultados de evaluación en decisiones y acciones de mejora sostenibles?",
   "¿Cuántos equipos tecnológicos están disponibles para los docentes?",
   "¿Qué porcentaje de docentes cuenta con estudios de posgrado?"
  ],
  "correct": 1
 },
 {
  "id": "mapa-com-14",
  "question": "Durante una reunión, un rector comenta que cada área académica desarrolla iniciativas de mejoramiento de manera independiente, con poca coordinación entre directivos, coordinadores y docentes. ¿Qué situación institucional asociada a la propuesta de valor de MAPA podría estar evidenciándose?",
  "options": [
   "Limitaciones en la disponibilidad de información para apoyar la toma de decisiones.",
   "Desarticulación entre los niveles estratégico, táctico y operativo, lo que dificulta la continuidad y alineación de acuerdos, acciones y objetivos institucionales.",
   "Insuficiencia de infraestructura física para desarrollar los procesos académicos.",
   "Dificultades relacionadas con la asistencia y permanencia de los estudiantes."
  ],
  "correct": 1
 },
 {
  "id": "mapa-com-15",
  "question": "Durante una reunión con el rector y el equipo directivo de una institución educativa, el comercial dispone de menos de dos minutos para explicar el valor de MAPA. ¿Cuál de los siguientes discursos comunica de manera más efectiva la propuesta de valor del producto?",
  "options": [
   "\"MAPA es una solución que permite recopilar información institucional, generar diagnósticos y construir informes para identificar oportunidades de mejora en distintas áreas de la gestión académica.\"",
   "\"MAPA es una metodología que ayuda a las instituciones a comprender mejor sus resultados académicos, realizar seguimiento a sus procesos y fortalecer las prácticas de evaluación y planeación institucional.\"",
   "\"MAPA es un modelo de acompañamiento que ayuda a las instituciones a transformar información dispersa en decisiones priorizadas, acciones de mejora verificables y mecanismos de seguimiento. A través de la articulación de los niveles estratégico, táctico y operativo, fortalece la capacidad institucional para comprender su realidad, orientar recursos hacia las prioridades de aprendizaje y consolidar una cultura de mejoramiento continuo basada en evidencias.\"",
   "\"MAPA integra herramientas de análisis, indicadores y procesos de seguimiento que permiten automatizar la gestión académica y mejorar los resultados institucionales mediante una metodología estructurada.\""
  ],
  "correct": 2
 }
]$json$::jsonb;
begin
  select id into cid from public.courses where name = 'Capacitación MAPA — Ejecutivos comerciales' and parent_course_id is null limit 1;
  if cid is null then
    insert into public.courses (name, description, color, is_active, product_id, assessment_mode)
    values ('Capacitación MAPA — Ejecutivos comerciales', 'Evaluación de la capacitación MAPA para ejecutivos comerciales: propuesta de valor y enfoque comercial consultivo.', '#2563EB', true, 'capacitacion-ceinfes', 'prepost')
    returning id into cid;
  end if;
  -- La misma evaluación sirve de entrada y de salida: el avance se mide con las mismas preguntas.
  if not exists (select 1 from public.course_modules where course_id = cid and challenge_data->>'phase' = 'pre') then
    insert into public.course_modules (course_id, title, subtitle, type, challenge_type, "order", is_enabled, xp, content, challenge_data)
    values (cid, 'Prueba de entrada', 'Antes de la capacitación', 'challenge', 'quiz', 1, true, 0, '[]'::jsonb,
            jsonb_build_object('phase', 'pre', 'passingScore', 0, 'questions', qs));
  end if;
  if not exists (select 1 from public.course_modules where course_id = cid and challenge_data->>'phase' = 'post') then
    insert into public.course_modules (course_id, title, subtitle, type, challenge_type, "order", is_enabled, xp, content, challenge_data)
    values (cid, 'Prueba de salida', 'Después de la capacitación', 'challenge', 'quiz', 2, true, 0, '[]'::jsonb,
            jsonb_build_object('phase', 'post', 'passingScore', 0, 'questions', qs));
  end if;
end $$;

do $$
declare cid uuid; qs jsonb := $json$[
 {
  "id": "mapa-con-01",
  "question": "¿Qué distingue un proceso de una actividad aislada?",
  "options": [
   "El proceso relaciona entradas, actividades y resultados orientados a un propósito.",
   "El proceso es cualquier reunión, sin necesidad de identificar lo que produce.",
   "El proceso consiste únicamente en llenar un formato de control.",
   "El proceso se define por la cantidad de personas que participan."
  ],
  "correct": 0
 },
 {
  "id": "mapa-con-02",
  "question": "Después de revisar la aplicación y los resultados de una estrategia, el equipo decide ajustarla. ¿A qué momento de PHVA corresponde esa decisión?",
  "options": [
   "Planear.",
   "Hacer.",
   "Actuar.",
   "Verificar."
  ],
  "correct": 2
 },
 {
  "id": "mapa-con-03",
  "question": "¿Cuál es el propósito principal del modelo conceptual MAPA?",
  "options": [
   "Automatizar la evaluación institucional.",
   "Estructuración del conocimiento institucional, construcción de conclusiones analíticas, Orientación de acciones de mejora basadas en evidencias.",
   "Estandarizar únicamente la recolección de información.",
   "Mejorar el criterio profesional del consultor"
  ],
  "correct": 1
 },
 {
  "id": "mapa-con-04",
  "question": "Dentro de la estructura MAPA, las evidencias cumplen la función de:",
  "options": [
   "Sustituir el análisis institucional.",
   "Justificar exclusivamente las calificaciones asignadas.",
   "Sustentar la interpretación de los criterios evaluados.",
   "Reemplazar las entrevistas realizadas."
  ],
  "correct": 2
 },
 {
  "id": "mapa-con-05",
  "question": "¿Por qué MAPA requiere criterios explícitos de valoración?",
  "options": [
   "Para disminuir el tiempo de análisis.",
   "Para asegurar consistencia y trazabilidad entre evidencias y conclusiones.",
   "Para facilitar el registro documental.",
   "Para homogenizar todas las instituciones."
  ],
  "correct": 1
 },
 {
  "id": "mapa-con-06",
  "question": "Una institución solicita que MAPA determine automáticamente las causas de sus resultados y genere un plan de mejora definitivo sin participación de los equipos institucionales. Desde la metodología de MAPA, ¿cuál es la respuesta más pertinente?",
  "options": [
   "Configurar la IA para emitir diagnósticos concluyentes y planes de mejora automáticos.",
   "Utilizar únicamente los resultados cuantitativos para reducir la subjetividad del análisis.",
   "Explicar que MAPA integra información, orienta la interpretación de evidencias y apoya la toma de decisiones, manteniendo la corresponsabilidad institucional sobre los análisis y acciones.",
   "Priorizar exclusivamente la percepción de rectoría para agilizar la construcción del diagnóstico."
  ],
  "correct": 2
 },
 {
  "id": "mapa-con-07",
  "question": "Durante el análisis de un componente, la documentación institucional evidencia seguimiento sistemático, pero docentes y coordinadores reportan baja utilización de los acuerdos establecidos. ¿Cuál actuación refleja mejor la lógica de análisis MAPA?",
  "options": [
   "Asignar la valoración según la evidencia documental porque es la fuente más objetiva.",
   "Promediar las opiniones y la documentación para obtener una valoración intermedia.",
   "Identificar la divergencia, precisar alcances temporales y funcionales de cada fuente y contrastar evidencias antes de emitir una valoración.",
   "Priorizar la percepción de quienes participan directamente en la implementación."
  ],
  "correct": 2
 },
 {
  "id": "mapa-con-08",
  "question": "La IA identifica un patrón recurrente y propone clasificar un componente en nivel Táctico-Alto. El consultor encuentra evidencia contradictoria en entrevistas y documentos. ¿Qué actuación es consistente con el marco MAPA?",
  "options": [
   "Mantener la clasificación sugerida por la IA para conservar consistencia algorítmica.",
   "Ajustar las evidencias para alinearlas con la valoración propuesta.",
   "Elevar automáticamente la valoración al siguiente nivel de madurez.",
   "Revisar la trazabilidad de la conclusión analítica, contrastar evidencias, documentar diferencias y emitir una valoración sustentada por juicio profesional."
  ],
  "correct": 3
 },
 {
  "id": "mapa-con-09",
  "question": "¿Cuál de las siguientes formulaciones corresponde a un hallazgo MAPA de nivel avanzado?",
  "options": [
   "Los docentes presentan resistencia al cambio.",
   "Existe baja apropiación institucional de las estrategias.",
   "Aunque el 85 % de las planeaciones incorpora el aprendizaje priorizado, solo el 40 % evidencia criterios comunes de evaluación; esta brecha entre planeación y seguimiento puede limitar la coherencia pedagógica y orienta fortalecer acuerdos institucionales de valoración.",
   "La institución debe mejorar sus procesos académicos."
  ],
  "correct": 2
 },
 {
  "id": "mapa-con-10",
  "question": "Una institución presenta prácticas implementadas de manera consistente en varias áreas, dispone de seguimiento periódico y evidencia uso de resultados para ajustar decisiones; sin embargo, aún no demuestra articulación sistémica entre todos los procesos asociados. ¿Cuál valoración preliminar resulta más consistente?",
  "options": [
   "Inicial.",
   "Operativo-Bajo.",
   "Táctico-Alto.",
   "Estratégico-Superior."
  ],
  "correct": 2
 },
 {
  "id": "mapa-con-11",
  "question": "¿Cuál condición es indispensable para que una conclusión institucional pueda considerarse técnicamente sustentada en MAPA?",
  "options": [
   "Que exista consenso entre los actores entrevistados.",
   "Que las evidencias disponibles permitan demostrar de manera explícita y trazable la relación entre los criterios evaluados, los descriptores observados, las fuentes de información consultadas, los hallazgos identificados y la conclusión analítica formulada.",
   "Que la mayoría de los indicadores presenten resultados favorables.",
   "Que los directivos validen previamente la conclusión."
  ],
  "correct": 1
 },
 {
  "id": "mapa-con-12",
  "question": "¿Qué se entiende por evidencia dentro de la metodología MAPA?",
  "options": [
   "Información o percepciones expresadas por los actores institucionales, independientemente de su nivel de soporte o verificación.",
   "Documentos institucionales que demuestran el cumplimiento de actividades programadas.",
   "Información verificable obtenida a través de diferentes fuentes que permite sustentar el análisis de un criterio, validar una práctica institucional y respaldar la construcción de conclusiones analíticas.",
   "Resultados cuantitativos utilizados para determinar el nivel de gestión de una institución."
  ],
  "correct": 2
 },
 {
  "id": "mapa-con-13",
  "question": "Los líderes académicos y los docentes describen procesos diferentes para una misma práctica institucional.\n¿Qué actuación corresponde al enfoque MAPA?",
  "options": [
   "Seleccionar la versión de rectoría.",
   "Promediar ambas versiones.",
   "Contrastar evidencias, determinar alcances y validar la implementación real.",
   "Mantener ambas interpretaciones."
  ],
  "correct": 2
 },
 {
  "id": "mapa-con-14",
  "question": "Antes de consolidar y emitir el Informe Diagnóstico MAPA, ¿qué verificación metodológica es indispensable realizar?",
  "options": [
   "Completar los vacíos de información mediante supuestos para garantizar la totalidad de las respuestas.",
   "Presentar las valoraciones preliminares como conclusiones institucionales definitivas sin validación adicional.",
   "Verificar que los hallazgos, análisis, valoraciones, conclusiones y oportunidades de mejora mantengan trazabilidad con las evidencias, coherencia metodológica y correspondencia con el alcance de la información recopilada.",
   "Unificar las perspectivas de los diferentes niveles de gestión, eliminando diferencias para presentar una única interpretación institucional."
  ],
  "correct": 2
 },
 {
  "id": "mapa-con-15",
  "question": "Caso Integrador 1\nUna Nota de Consultoría presenta la siguiente información:\n• Rectoría reporta seguimiento mensual.\n• Coordinación reporta seguimiento bimestral.\n• Solo existen actas de tres reuniones durante el semestre.\n• Los compromisos registrados no tienen evidencia de cierre.\n• El informe institucional concluye que existe seguimiento sistemático.\n\n¿Cuál es la conclusión metodológicamente más sólida?",
  "options": [
   "Existe seguimiento sistemático porque así lo indica el informe institucional.",
   "No existe seguimiento.",
   "La información disponible evidencia seguimiento parcial; se requiere validar frecuencia, cumplimiento y cierre de compromisos antes de determinar el nivel de madurez.",
   "La información disponible es insuficiente para establecer una conclusión analítica"
  ],
  "correct": 2
 },
 {
  "id": "mapa-con-16",
  "question": "Caso Integrador 2\nUna acción de mejora fue implementada durante cuatro meses. El cumplimiento de actividades alcanzó 95 %, pero las evidencias de aprendizaje permanecieron estables respecto a la línea base.\n\nDesde MAPA, la interpretación más rigurosa es:",
  "options": [
   "La acción fue exitosa por su nivel de ejecución.",
   "La acción fue un fracaso.",
   "La implementación fue alta, pero la información disponible no evidencia cambios asociados en el aprendizaje; se requiere analizar pertinencia, calidad de implementación y factores contextuales.",
   "Debe repetirse exactamente la misma acción."
  ],
  "correct": 2
 }
]$json$::jsonb;
begin
  select id into cid from public.courses where name = 'Capacitación MAPA — Consultores' and parent_course_id is null limit 1;
  if cid is null then
    insert into public.courses (name, description, color, is_active, product_id, assessment_mode)
    values ('Capacitación MAPA — Consultores', 'Evaluación de la capacitación MAPA para consultores: metodología, evidencias, valoración y conclusiones analíticas.', '#2563EB', true, 'capacitacion-ceinfes', 'prepost')
    returning id into cid;
  end if;
  -- La misma evaluación sirve de entrada y de salida: el avance se mide con las mismas preguntas.
  if not exists (select 1 from public.course_modules where course_id = cid and challenge_data->>'phase' = 'pre') then
    insert into public.course_modules (course_id, title, subtitle, type, challenge_type, "order", is_enabled, xp, content, challenge_data)
    values (cid, 'Prueba de entrada', 'Antes de la capacitación', 'challenge', 'quiz', 1, true, 0, '[]'::jsonb,
            jsonb_build_object('phase', 'pre', 'passingScore', 0, 'questions', qs));
  end if;
  if not exists (select 1 from public.course_modules where course_id = cid and challenge_data->>'phase' = 'post') then
    insert into public.course_modules (course_id, title, subtitle, type, challenge_type, "order", is_enabled, xp, content, challenge_data)
    values (cid, 'Prueba de salida', 'Después de la capacitación', 'challenge', 'quiz', 2, true, 0, '[]'::jsonb,
            jsonb_build_object('phase', 'post', 'passingScore', 0, 'questions', qs));
  end if;
end $$;

-- Verificación
select c.name, m.title, jsonb_array_length(m.challenge_data->'questions') as preguntas
  from public.courses c join public.course_modules m on m.course_id = c.id
 where c.assessment_mode = 'prepost' order by c.name, m."order";
