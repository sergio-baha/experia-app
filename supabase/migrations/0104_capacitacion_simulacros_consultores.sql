-- 0104 · Capacitación CEINFES: Simulacros EB y DB para consultores (dic 2026)
--
--   Word «Pruebas entrada y salida - Consultores Simulacros EB DB.docx».
--   12 + 12 preguntas; entrada y salida DISTINTAS, pareadas por número.
--   Claves de la tabla del facilitador: entrada CBDADCABDCAB · salida BDACBADCBDAC.
--   Producto Capacitación CEINFES (prueba por QR). Al final se asigna a las tutoras
--   Andrea Albornoz y Katherine Bustos (la versión aplicada se lo dio a Andrea
--   Buitrago; lo corrigió scripts/sql/asignaciones/reasignar_simulacros_consultores.sql).
--
-- Requiere 0096 y 0097. Idempotente. Ejecutar manual en el SQL Editor.

do $$
declare cid uuid; tid uuid;
  qpre  jsonb := $json$
[
 {
  "id": "simk-e-01",
  "question": "El coordinador compara el puntaje global de un mismo grupo: 252 en EB (10.º) y 236 en DB (11.º), un año después. Dice: «Retrocedimos». ¿Qué le respondes?",
  "options": [
   "Que retrocedieron 16 puntos y deben revisar lo que hicieron en 10.º",
   "Que la caída se explica porque en 11.º cambiaron varios docentes",
   "Que EB y DB reparten distinto por ciclo; se compara por eje y ciclo",
   "Que la comparación es válida porque los dos globales van de 0 a 500"
  ],
  "correct": 2
 },
 {
  "id": "simk-e-02",
  "question": "La jefa de Ciencias dice: «Estas preguntas no se parecen a las del Icfes; las inventan ustedes». ¿Con qué argumento respondes?",
  "options": [
   "Que son preguntas tomadas de los cuadernillos liberados por el Icfes",
   "Que se diseñan con DCE, desde lo que el Icfes evaluó en cinco años",
   "Que el colegio puede pedir cambiar las preguntas que no le convenzan",
   "Que el parecido se comprueba cuando el colegio recibe Saber 11"
  ],
  "correct": 1
 },
 {
  "id": "simk-e-03",
  "question": "En el reporte de acierto por área, Matemáticas de 11.º aparece en 45. El rector concluye: «Solo el 45 % de mis estudiantes pasó Matemáticas». ¿Qué le aclaras?",
  "options": [
   "Que es correcto: 45 indica la proporción de estudiantes que aprobó",
   "Que 45 está sobre 500, así que el área está muy por debajo del global",
   "Que 45 corresponde al puntaje del mejor estudiante del grado en el área",
   "Que 45 es el acierto promedio del grado en el área, sobre 100"
  ],
  "correct": 3
 },
 {
  "id": "simk-e-04",
  "question": "El promedio de Química de 11.º es 48, parecido al de la ciudad, pero el reporte por niveles muestra el 35 % del grado en el nivel más bajo. ¿Qué le dices a la coordinadora?",
  "options": [
   "Que el promedio oculta un grupo grande que necesita apoyo diferenciado",
   "Que con un promedio similar al de la ciudad no hace falta un plan especial",
   "Que el 35 % debe ser un error, porque no cuadra con un promedio de 48",
   "Que primero hay que subir el promedio y después mirar los niveles"
  ],
  "correct": 0
 },
 {
  "id": "simk-e-05",
  "question": "En el reporte de eje articulador de Matemáticas de 11.º, un mismo eje queda bajo en los ciclos III, IV y V. ¿Qué le planteas al jefe de área?",
  "options": [
   "Que es un asunto del docente de 11.º, que debe reforzar ese eje solo",
   "Que el ciclo III no importa en 11.º porque Saber 11 evalúa el ciclo V",
   "Que conviene esperar la aplicación C para confirmar que la brecha es real",
   "Que la brecha viene de las bases y conviene revisarla con otros grados"
  ],
  "correct": 3
 },
 {
  "id": "simk-e-06",
  "question": "Un aprendizaje aparece con 0 de acierto, medido con una sola pregunta. Los demás aprendizajes del mismo eje están en 70 o más. ¿Cómo lo lees?",
  "options": [
   "Como la prioridad número uno del área, por tener el acierto más bajo",
   "Como un dato que hay que retirar, porque una pregunta no mide nada",
   "Como una alerta con poca evidencia, que se verifica en otra aplicación",
   "Como el tema al que el docente debe dedicar el periodo completo"
  ],
  "correct": 2
 },
 {
  "id": "simk-e-07",
  "question": "En 2027, en un colegio con EB, el rector dice: «HSE salió bajo; seguro por eso nos fue mal en Sociales». ¿Qué le respondes?",
  "options": [
   "Que HSE es otra lectura: no se suma ni explica el puntaje académico",
   "Que sí, porque HSE forma parte del puntaje de Sociales y Ciudadanas",
   "Que es probable, y conviene descontar ese efecto del puntaje global",
   "Que HSE solo se reporta en DB, así que ese dato debe ser un error"
  ],
  "correct": 0
 },
 {
  "id": "simk-e-08",
  "question": "De la aplicación A a la B, un salón de 11.º pasa de 230 a 255 en el puntaje global. La coordinadora quiere felicitar al director de grupo. ¿Qué le recomiendas?",
  "options": [
   "Que lo felicite, porque 25 puntos es una mejora clara sobre 500",
   "Que antes se revisen las anclas: parte de la subida puede ser de la forma",
   "Que lo felicite solo si la subida se repitió en las cinco áreas",
   "Que espere los resultados de Saber 11 para confirmar la mejora"
  ],
  "correct": 1
 },
 {
  "id": "simk-e-09",
  "question": "El coordinador pregunta: «¿En qué pantalla de Enlazaa veo las preguntas de anclaje?». ¿Qué le respondes?",
  "options": [
   "Que en el reporte de eje articulador, filtrando por la aplicación C",
   "Que en el detalle por estudiante, al tocar «Ver» en cada aprendizaje",
   "Que en el comparativo, junto a los promedios de la ciudad y del país",
   "Que no hay una pantalla directa; esa lectura la aporta el consultor"
  ],
  "correct": 3
 },
 {
  "id": "simk-e-10",
  "question": "En el consejo directivo, una madre pregunta: «Mi hija sacó 300 en el simulacro. ¿Sacará cerca de 300 en Saber 11?». ¿Qué le respondes?",
  "options": [
   "Que sí, porque la correlación con Saber 11 es de 0,91",
   "Que sí, siempre que presente las tres aplicaciones del simulacro",
   "Que el 0,91 compara colegios; no anticipa el puntaje de un estudiante",
   "Que obtendrá en Saber 11 cerca del 91 % de su puntaje en el simulacro"
  ],
  "correct": 2
 },
 {
  "id": "simk-e-11",
  "question": "El rector dice: «Si el simulacro se parece tanto a Saber 11, es una prueba muy confiable». ¿Qué le precisas?",
  "options": [
   "Que correlación y confiabilidad responden preguntas distintas",
   "Que es correcto: un r alto con Saber 11 demuestra la confiabilidad",
   "Que la confiabilidad supera 0,91 porque se aplica tres veces",
   "Que la confiabilidad solo se calcula con resultados de Saber 11"
  ],
  "correct": 0
 },
 {
  "id": "simk-e-12",
  "question": "En 10.º (EB), el salón 2 queda 40 puntos por debajo del salón 1 en las tres aplicaciones y casi no se mueve. ¿Qué recomiendas?",
  "options": [
   "Esperar a 11.º, cuando DB mide lo que más pesa en Saber 11",
   "Intervenir ya: con r = 0,85, lo de 10.º anticipa bien lo de 11.º",
   "Cambiar a los estudiantes de salón para equilibrar los dos grupos",
   "Aplicarles DB en 10.º para que se familiaricen con la prueba de 11.º"
  ],
  "correct": 1
 }
]
$json$::jsonb;
  qpost jsonb := $json$
[
 {
  "id": "simk-s-01",
  "question": "Un rector quiere un solo ranking con todos sus salones de 10.º (EB) y 11.º (DB), ordenados por puntaje global. ¿Qué le recomiendas?",
  "options": [
   "Armarlo, porque los dos globales están en la misma escala de 0 a 500",
   "No mezclar grados: EB y DB pesan distinto los ciclos; se lee por grado",
   "Armarlo solo con la aplicación A, que es la más comparable entre grados",
   "Ordenar por el promedio de las áreas en lugar del global para nivelar"
  ],
  "correct": 1
 },
 {
  "id": "simk-s-02",
  "question": "Un docente de Matemáticas duda de que una pregunta evalúe lo que dice evaluar. ¿Dónde le muestras el sustento?",
  "options": [
   "En el comparativo, frente a los promedios de la ciudad y del país",
   "En el reporte por niveles, donde se ve cuántos estudiantes acertaron",
   "En la ficha de vinculación que el colegio firmó al contratar el producto",
   "En el detalle de prueba: estándar, afirmación, evidencia y tarea"
  ],
  "correct": 3
 },
 {
  "id": "simk-s-03",
  "question": "El informe muestra un puntaje global de 245 y Lectura Crítica en 64. La coordinadora concluye que Lectura Crítica «está muy por debajo del global». ¿Qué le aclaras?",
  "options": [
   "Que no se comparan así: el área va de 0 a 100 y el global de 0 a 500",
   "Que tiene razón, porque 64 es una cifra mucho menor que 245",
   "Que primero hay que multiplicar 64 por cinco para compararlo con 245",
   "Que Lectura Crítica no entra en el global y por eso no se compara"
  ],
  "correct": 0
 },
 {
  "id": "simk-s-04",
  "question": "Dos salones de 11.º tienen el mismo promedio en Biología (52). En el reporte por niveles, el salón 1 tiene el 10 % en el nivel más bajo y el salón 2, el 30 %. ¿Dónde pones primero el apoyo?",
  "options": [
   "En los dos por igual, porque tienen el mismo promedio en el área",
   "En el salón 1, porque tiene menos estudiantes por recuperar",
   "En el salón 2, porque concentra más estudiantes que necesitan apoyo",
   "En ninguno, porque 52 está por encima de la mitad de la escala"
  ],
  "correct": 2
 },
 {
  "id": "simk-s-05",
  "question": "En Matemáticas de 11.º, un eje articulador está en 80 en el ciclo III, en 75 en el ciclo IV y en 25 en el ciclo V. ¿Qué le planteas al jefe de área?",
  "options": [
   "Que refuerce primero las bases de los ciclos III y IV",
   "Que la brecha nace en el ciclo V y el refuerzo es en 11.º",
   "Que revise ese eje con los docentes de 6.º y 7.º",
   "Que es un efecto de la forma y no necesita refuerzo"
  ],
  "correct": 1
 },
 {
  "id": "simk-s-06",
  "question": "Un jefe de área quiere dedicar el periodo a un aprendizaje con 20 de acierto, medido con 1 pregunta. Otro aprendizaje del mismo eje tiene 25, medido con 6 preguntas. ¿Qué le sugieres?",
  "options": [
   "Priorizar el de 6 preguntas, porque su evidencia es más sólida",
   "Priorizar el de 1 pregunta, porque tiene el acierto más bajo",
   "Trabajar los dos por igual, porque solo se separan 5 puntos",
   "Esperar la aplicación C, porque ninguno de los dos es confiable"
  ],
  "correct": 0
 },
 {
  "id": "simk-s-07",
  "question": "En 2027, la coordinadora de un colegio con DB pide cruzar el clima escolar de cada salón con su puntaje global «para ver la causa». ¿Qué le respondes?",
  "options": [
   "Que los cruce: si coinciden, el clima explica el puntaje del salón",
   "Que el cruce solo es válido con HSE, que es el módulo propio de DB",
   "Que reemplace el global por el clima en los salones más bajos",
   "Que se presentan aparte, sin establecer relaciones de causa"
  ],
  "correct": 3
 },
 {
  "id": "simk-s-08",
  "question": "Con la misma forma B, el salón 1 de 11.º baja de 236 a 228 y el salón 2 sube de 240 a 262. ¿Qué concluyes?",
  "options": [
   "Que los dos cambios se explican por la dificultad de la forma B",
   "Que hubo un error de lectura en las hojas de respuestas del salón 1",
   "Que la diferencia entre salones no se explica por la forma: vale indagar",
   "Que hay que esperar Saber 11 para interpretar los dos cambios"
  ],
  "correct": 2
 },
 {
  "id": "simk-s-09",
  "question": "El rector te pide un informe del avance entre aplicaciones que incluya las preguntas de anclaje. ¿Cómo lo preparas?",
  "options": [
   "Exportando el reporte de anclas desde el menú de Enlazaa",
   "Con el Desagregado por salón y la lectura de anclas del consultor",
   "Con el detalle por estudiante, que ya marca las preguntas de anclaje",
   "Pidiéndole al colegio que identifique las anclas en los cuadernillos"
  ],
  "correct": 1
 },
 {
  "id": "simk-s-10",
  "question": "Un rector quiere anunciar a los padres: «Con un r de 0,91, si subimos 20 puntos en el simulacro, subiremos 20 en Saber 11». ¿Qué le recomiendas?",
  "options": [
   "Que lo anuncie, porque la relación entre las dos pruebas es casi perfecta",
   "Que lo anuncie solo con el global de la última aplicación del año",
   "Que lo diga en porcentaje: subirán el 91 % de esos 20 puntos",
   "Que no: la correlación no traslada cambios uno a uno ni indica causa"
  ],
  "correct": 3
 },
 {
  "id": "simk-s-11",
  "question": "Un consultor nuevo afirma en una reunión: «El 0,91 demuestra que la medición del simulacro es estable». ¿Cómo lo corriges?",
  "options": [
   "La estabilidad es confiabilidad; el 0,91 es la relación con Saber 11",
   "La estabilidad se demuestra con el 0,85 entre 10.º y 11.º",
   "La frase es correcta si se refiere solo a los colegios",
   "La estabilidad depende del número de aplicaciones presentadas"
  ],
  "correct": 0
 },
 {
  "id": "simk-s-12",
  "question": "En 11.º, Ciencias Naturales está 15 puntos por debajo de la ciudad; en 10.º, un salón lleva tres aplicaciones estancado. ¿Cuál es la recomendación más sólida?",
  "options": [
   "Concentrar todo el esfuerzo en 11.º, porque Saber 11 está más cerca",
   "Esperar la aplicación C para tener más datos antes de priorizar",
   "Urgente: Ciencias en 11.º; preventivo: el salón de 10.º; seguir las anclas",
   "Reforzar todas las áreas de ambos grados con la misma intensidad"
  ],
  "correct": 2
 }
]
$json$::jsonb;
begin
  select id into cid from public.courses where name = 'Capacitación Simulacros EB y DB — Consultores' and parent_course_id is null limit 1;
  if cid is null then
    insert into public.courses (name, description, color, is_active, product_id, assessment_mode)
    values ('Capacitación Simulacros EB y DB — Consultores', 'Evaluación de la capacitación de Simulacros EB y DB para consultores: arquitectura de las pruebas, novedades 2027, dificultad y anclaje, correlación y confiabilidad, lectura de resultados en Enlazaa y recomendaciones al colegio.', '#1E40AF', true, 'capacitacion-ceinfes', 'prepost')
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

  -- Acceso de las tutoras (si las cuentas existen)
  for tid in select id from public.profiles where lower(email) in ('andrea.albornoz2@ceinfes.com', 'yeimy.bustos2@ceinfes.com') loop
    insert into public.user_courses (user_id, course_id, is_active)
    values (tid, cid, true)
    on conflict (user_id, course_id) do update set is_active = true;
  end loop;
end $$;

-- Verificación: 12 y 12 preguntas, y las tutoras con acceso
select c.name, m.title, jsonb_array_length(m.challenge_data->'questions') as preguntas
  from public.courses c join public.course_modules m on m.course_id = c.id
 where c.name = 'Capacitación Simulacros EB y DB — Consultores' order by m."order";
select p.email, uc.is_active
  from public.user_courses uc join public.profiles p on p.id = uc.user_id
  join public.courses c on c.id = uc.course_id
 where c.name = 'Capacitación Simulacros EB y DB — Consultores';
