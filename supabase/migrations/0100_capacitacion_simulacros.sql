-- 0100 · Capacitación CEINFES: Simulacros EB y DB para ejecutivos comerciales (dic 2026)
--
--   Word «Pruebas entrada y salida - Comerciales Simulacros EB DB.docx».
--   Entrada 11 preguntas (reconoce) y salida 11 (aplica), pareadas una a una.
--   Claves de la tabla del facilitador: entrada ABCDACDBACD, salida ABCDACDBACA.
--
-- Requiere 0096 y 0097. Idempotente. Ejecutar manual en el SQL Editor.

do $$
declare cid uuid;
  qpre  jsonb := $json$
[
 {
  "id": "sim-e-01",
  "question": "¿A qué grado corresponde cada familia?",
  "options": [
   "EB en 10.º y DB en 11.º",
   "EB en 11.º y DB en 10.º",
   "EB en 9.º y DB en 11.º",
   "EB en 11.º y DB en 11.º"
  ],
  "correct": 0
 },
 {
  "id": "sim-e-02",
  "question": "¿En qué se diferencia la composición de preguntas de DB frente a EB?",
  "options": [
   "Evalúa más áreas que la familia EB",
   "Tiene más preguntas del ciclo V que EB",
   "Tiene más sesiones de aplicación que EB",
   "Tiene menos preguntas del ciclo V que EB"
  ],
  "correct": 1
 },
 {
  "id": "sim-e-03",
  "question": "¿Cuántas aplicaciones incluye cada familia?",
  "options": [
   "Una",
   "Dos",
   "Tres",
   "Cuatro"
  ],
  "correct": 2
 },
 {
  "id": "sim-e-04",
  "question": "¿Cómo está organizada cada aplicación?",
  "options": [
   "Una sesión de 240 minutos",
   "Dos sesiones de 120 minutos",
   "Tres sesiones de 180 minutos",
   "Dos sesiones de 240 minutos"
  ],
  "correct": 3
 },
 {
  "id": "sim-e-05",
  "question": "¿Qué se incorpora en la edición 2027?",
  "options": [
   "DB: clima escolar · EB: clima escolar y HSE",
   "DB: clima escolar y HSE · EB: clima escolar",
   "DB: HSE · EB: clima escolar y tecnología",
   "DB: tecnología · EB: tecnología y HSE"
  ],
  "correct": 0
 },
 {
  "id": "sim-e-06",
  "question": "¿Para qué sirve el sistema de máscaras?",
  "options": [
   "Calificar con mayor rapidez las hojas de respuestas",
   "Ajustar la dificultad de la prueba a cada estudiante",
   "Actualizar el producto y evitar transferir contenidos",
   "Cambiar las áreas evaluadas en cada nueva aplicación"
  ],
  "correct": 2
 },
 {
  "id": "sim-e-07",
  "question": "¿Dónde y cómo se consultan los resultados?",
  "options": [
   "En un informe PDF enviado únicamente al rector del colegio",
   "En la plataforma del Icfes, con el registro de cada estudiante",
   "En los cuadernillos corregidos que se devuelven a la institución",
   "En Enlazaa, con información diferenciada según el rol del usuario"
  ],
  "correct": 3
 },
 {
  "id": "sim-e-08",
  "question": "¿Cuál es el objetivo de las preguntas (ítems) de anclaje?",
  "options": [
   "Aumentar el puntaje promedio que obtiene la institución",
   "Observar ciertos aprendizajes en distintos momentos de aplicación",
   "Reemplazar las preguntas que los estudiantes no respondieron",
   "Evaluar con mayor profundidad únicamente el área de Inglés"
  ],
  "correct": 1
 },
 {
  "id": "sim-e-09",
  "question": "El producto reporta r = 0,91 entre el último simulacro y los resultados Icfes. ¿Cuál es la lectura correcta?",
  "options": [
   "Los resultados por colegio en el simulacro y en Saber 11 se relacionan fuertemente",
   "El simulacro acierta el 91 % del puntaje individual de cada estudiante en Saber 11",
   "El 91 % de los estudiantes mejora su puntaje cuando presenta la prueba Saber 11",
   "La prueba mide de manera consistente en el 91 % de las aplicaciones realizadas"
  ],
  "correct": 0
 },
 {
  "id": "sim-e-10",
  "question": "¿Cuál de estos elementos NO está incluido en el producto?",
  "options": [
   "Consultoría para el uso de la plataforma y la interpretación",
   "Recursos interactivos asociados a cada eje articulador evaluado",
   "Inscripción, presentación o certificación del examen Saber 11",
   "Cuadernillos impresos y hojas de respuestas personalizadas"
  ],
  "correct": 2
 },
 {
  "id": "sim-e-11",
  "question": "Un rector te pregunta: «¿Este simulacro predice el puntaje Saber 11 de mis estudiantes?». ¿Cuál es la respuesta más precisa?",
  "options": [
   "Sí, el simulacro anticipa con exactitud el puntaje de cada estudiante",
   "Sí, el 91 % de los estudiantes obtiene el mismo puntaje en Saber 11",
   "No, sus resultados no guardan ninguna relación con la prueba Saber 11",
   "No por estudiante; por colegio, guarda una alta relación con Saber 11"
  ],
  "correct": 3
 }
]
$json$::jsonb;
  qpost jsonb := $json$
[
 {
  "id": "sim-s-01",
  "question": "Un colegio solo quiere preparar este año a sus estudiantes de 11.º. ¿Qué le ofreces?",
  "options": [
   "DB, porque es la referencia de 11.º",
   "EB, porque da más peso a las bases",
   "EB y DB, aplicadas al mismo grupo",
   "EB, porque es la familia más completa"
  ],
  "correct": 0
 },
 {
  "id": "sim-s-02",
  "question": "¿Cómo reparte EB sus preguntas entre los ciclos III, IV y V?",
  "options": [
   "20 % · 20 % · 60 %",
   "30 % · 30 % · 40 %",
   "33 % · 33 % · 34 %",
   "40 % · 30 % · 30 %"
  ],
  "correct": 1
 },
 {
  "id": "sim-s-03",
  "question": "¿Para qué sirven las tres aplicaciones de cada familia?",
  "options": [
   "Para escoger el mejor de los tres puntajes del colegio",
   "Para evaluar un área diferente en cada aplicación",
   "Para revisar el efecto de los refuerzos entre una y otra",
   "Para repetir la prueba y que memoricen las respuestas"
  ],
  "correct": 2
 },
 {
  "id": "sim-s-04",
  "question": "¿Por qué la edición 2027 tiene 278 preguntas y no 254?",
  "options": [
   "Porque se agrega una sexta área académica al simulacro",
   "Porque cada sesión pasa a durar más de 240 minutos",
   "Porque se suma una cuarta aplicación durante el año",
   "Porque incorpora los módulos de clima escolar y HSE"
  ],
  "correct": 3
 },
 {
  "id": "sim-s-05",
  "question": "Una rectora pregunta si clima escolar les baja el puntaje a sus estudiantes. ¿Qué le respondes?",
  "options": [
   "No, se presenta junto al académico, pero se lee aparte",
   "Sí, porque se promedia con las cinco áreas evaluadas",
   "Sí, porque reemplaza una parte de Sociales y Ciudadanas",
   "No, porque solo se aplica en la tercera aplicación"
  ],
  "correct": 0
 },
 {
  "id": "sim-s-06",
  "question": "Un rector te dice: «Mis estudiantes ya conocen las preguntas». ¿Qué le explicas?",
  "options": [
   "Que la clave de respuestas solo la tiene el Icfes",
   "Que las preguntas se repiten para medir el avance",
   "Que las máscaras actualizan el material y evitan filtraciones",
   "Que cada estudiante recibe preguntas al azar en línea"
  ],
  "correct": 2
 },
 {
  "id": "sim-s-07",
  "question": "Un docente pregunta qué gana él con Enlazaa. ¿Qué le muestras primero?",
  "options": [
   "El ranking nacional del colegio frente a otros colegios",
   "El puntaje que cada estudiante sacará en Saber 11",
   "La evaluación de su desempeño como docente del área",
   "Su área por ciclo, eje y competencia, con recursos por eje"
  ],
  "correct": 3
 },
 {
  "id": "sim-s-08",
  "question": "Entre la aplicación 1 y la 2, el puntaje global (de 0 a 500) bajó de 290 a 272, y el acierto en las preguntas de anclaje subió de 42 % a 51 %. ¿Qué le dices al coordinador?",
  "options": [
   "Que el colegio retrocedió y debe cambiar de estrategia",
   "Que la forma 2 era más exigente y en las anclas sí hay avance",
   "Que hubo un error en la calificación de la aplicación 2",
   "Que conviene retirarse antes de la tercera aplicación"
  ],
  "correct": 1
 },
 {
  "id": "sim-s-09",
  "question": "Entre EB en 10.º y el simulacro posterior en 11.º, r = 0,85. ¿Qué significa?",
  "options": [
   "Que lo visto en 10.º anticipa bastante bien lo de 11.º",
   "Que el 85 % de los estudiantes mejora al pasar a 11.º",
   "Que EB tiene un 85 % de preguntas iguales a las de DB",
   "Que el puntaje de 11.º será el 85 % del de 10.º"
  ],
  "correct": 0
 },
 {
  "id": "sim-s-10",
  "question": "¿Cuál de estas frases SÍ puedes decirle a un rector?",
  "options": [
   "«Con DB, sus estudiantes quedan preparados e inscritos para presentar Saber 11»",
   "«Con las tres aplicaciones, el colegio tiene asegurado un mejor puntaje en Saber 11»",
   "«Con las preguntas de anclaje, verán si el refuerzo funcionó entre aplicaciones»",
   "«El simulacro le anticipa el puntaje que cada estudiante obtendrá en Saber 11»"
  ],
  "correct": 2
 },
 {
  "id": "sim-s-11",
  "question": "¿Cuál es la diferencia entre correlación y confiabilidad?",
  "options": [
   "La correlación relaciona dos pruebas; la confiabilidad mide estabilidad",
   "Son el mismo indicador estadístico expresado con dos nombres",
   "La confiabilidad compara colegios y la correlación compara estudiantes",
   "La correlación es un porcentaje de acierto y la confiabilidad no"
  ],
  "correct": 0
 }
]
$json$::jsonb;
begin
  select id into cid from public.courses where name = 'Capacitación Simulacros EB y DB — Ejecutivos comerciales' and parent_course_id is null limit 1;
  if cid is null then
    insert into public.courses (name, description, color, is_active, product_id, assessment_mode)
    values ('Capacitación Simulacros EB y DB — Ejecutivos comerciales', 'Evaluación de la capacitación de Simulacros EB y DB para el equipo comercial: familias, aplicaciones y estructura, resultados en Enlazaa, correlación y alcance del producto.', '#1D4ED8', true, 'capacitacion-ceinfes', 'prepost')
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

-- Verificación: 11 y 11
select c.name, m.title, jsonb_array_length(m.challenge_data->'questions') as preguntas
  from public.courses c join public.course_modules m on m.course_id = c.id
 where c.name = 'Capacitación Simulacros EB y DB — Ejecutivos comerciales' order by m."order";
