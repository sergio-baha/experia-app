-- Corrige el curso «Capacitación MAPA — Ejecutivos comerciales»: quedó con las
-- 21 preguntas de la primera versión del Word porque 0098 se corrió antes de
-- pasar a la versión corta (15 preguntas, clave del equipo). 0098 no reemplaza
-- módulos que ya existen, por eso va este script aparte.
-- Cambia las preguntas de las pruebas de entrada y salida. Los grupos ya creados
-- guardan su propia copia; al 9 dic 2026 no había ninguno de MAPA.
-- Correr completo en el SQL Editor de Supabase.
update public.course_modules m
   set challenge_data = jsonb_set(m.challenge_data, '{questions}', $json$[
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
]$json$::jsonb)
  from public.courses c
 where c.id = m.course_id
   and c.name = 'Capacitación MAPA — Ejecutivos comerciales'
   and c.parent_course_id is null
   and m.challenge_data->>'phase' in ('pre', 'post');

-- Verificación: deben salir 15 y 15
select c.name, m.title, jsonb_array_length(m.challenge_data->'questions') as preguntas
  from public.courses c join public.course_modules m on m.course_id = c.id
 where c.name like 'Capacitación MAPA%' order by c.name, m."order";
