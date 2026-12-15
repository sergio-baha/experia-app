-- 0105 · Capacitación CEINFES: dos cursos de Timy (dic 2026)
--
--   · Capacitación Timy — Comercial
--   · Capacitación Timy — Consultoría
--   Word «Evaluaciones_Timy_Comercial_Consultoria.docx».
--   7 + 7 preguntas en cada curso; entrada y salida DISTINTAS, pareadas por número
--   (misma competencia). Cada pregunta = caso + pregunta, separados por una línea.
--   Claves (anexo del facilitador):
--     Comercial    entrada BDACABD · salida CADBCDA
--     Consultoría  entrada DBCABAC · salida ACBDCDB
--   Producto Capacitación CEINFES (prueba por QR). Se asignan al tutor
--   Julián Bedoya (julian.bedoya@ceinfes.com).
--
-- Requiere 0096 y 0097. Idempotente. Ejecutar manual en el SQL Editor.

do $$
declare cid uuid; tid uuid;
  qpre  jsonb := $json$
[
 {
  "id": "timy-ce-01",
  "question": "Un colegio aplica pruebas en papel con preguntas abiertas y cerradas. Los docentes tardan varios días en calificarlas y los estudiantes reciben sus notas cuando ya han olvidado cómo respondieron. Rectoría busca conservar sus instrumentos actuales.\n\n¿Qué necesidad permite vincular mejor este colegio con Timy?",
  "options": [
   "Sustituir las pruebas propias por instrumentos comunes que permitan comparar al colegio con otras instituciones.",
   "Agilizar el procesamiento de sus evaluaciones y convertir las respuestas en retroalimentación revisada por el docente.",
   "Trasladar la aplicación de sus pruebas a una modalidad en línea que evite la digitalización posterior.",
   "Delegar la decisión de calificación para que los docentes se concentren en preparar las siguientes clases."
  ],
  "correct": 1
 },
 {
  "id": "timy-ce-02",
  "question": "Una coordinadora cuenta que su institución ya tiene una plataforma para registrar notas, pero no logra identificar qué debe fortalecer cada estudiante a partir de sus respuestas.\n\n¿Qué argumento comunica el valor de Timy para esta situación?",
  "options": [
   "Reúne las notas de las asignaturas en un registro institucional para facilitar la entrega de boletines.",
   "Permite presentar una posición del colegio frente a otros para orientar su estrategia de mejoramiento.",
   "Entrega actividades de práctica dentro del sistema para que cada estudiante ejercite sus dificultades.",
   "Relaciona las respuestas con retroalimentación y planes personalizados para orientar el acompañamiento de cada estudiante."
  ],
  "correct": 3
 },
 {
  "id": "timy-ce-03",
  "question": "En una demostración, un rector pide que sus estudiantes respondan el examen directamente en Timy y que el reporte compare el desempeño del colegio con el de otras instituciones.\n\n¿Cuál respuesta delimita correctamente la oferta del lanzamiento?",
  "options": [
   "Timy procesa evaluaciones internas aplicadas en papel y sus resultados son de uso interno, sin comparación entre colegios.",
   "Timy admite responder en línea, pero la comparación entre colegios requiere una contratación adicional.",
   "Timy admite comparar colegios, pero las respuestas de los estudiantes deben recogerse en papel.",
   "Timy admite ambas solicitudes si el colegio carga previamente sus referentes y usuarios."
  ],
  "correct": 0
 },
 {
  "id": "timy-ce-04",
  "question": "Un profesor teme perder el control de la evaluación porque Timy utiliza inteligencia artificial. El comercial debe explicar qué ocurre con una nota propuesta por el sistema.\n\n¿Qué explicación corresponde al producto?",
  "options": [
   "El docente revisa la prueba antes de cargarla y la coordinación aprueba después las notas del sistema.",
   "El docente consulta las notas cuando ya se publicaron y solicita a soporte corregir las que considere inadecuadas.",
   "El docente revisa y aprueba la calificación, y revisa la retroalimentación y el plan antes de publicarlos.",
   "El docente valida los referentes una vez y esa validación autoriza la publicación de las evaluaciones posteriores."
  ],
  "correct": 2
 },
 {
  "id": "timy-ce-05",
  "question": "Una rectora pide incluir en la cotización el porcentaje de tiempo que ahorrará su colegio. El comercial tiene la ficha del producto, pero no una medición comparable de ese colegio.\n\n¿Qué respuesta está sustentada?",
  "options": [
   "Se espera reducir la carga de calificación; para estimar el ahorro del colegio se requiere medir su proceso y el uso de Timy.",
   "El ahorro puede expresarse como el tiempo que hoy se dedica a calificar, pues el sistema asume esa tarea.",
   "El ahorro puede estimarse a partir del número de docentes, sin incluir el tiempo de digitalización y revisión.",
   "El ahorro puede fijarse usando la experiencia de otro colegio, aunque no se conozca su forma de evaluar."
  ],
  "correct": 0
 },
 {
  "id": "timy-ce-06",
  "question": "Un colegio interesado quiere comenzar en el próximo cierre de periodo. El comercial debe recoger información que permita a las áreas ejecutoras preparar una implementación viable.\n\n¿Qué conjunto de datos resulta más útil para esa entrega?",
  "options": [
   "Número de estudiantes, fecha deseada de inicio y persona que firmará, dejando los requisitos para después de programar.",
   "Alcance requerido, grupos y evaluaciones, condiciones de digitalización, responsables y compromisos incluidos en la oferta.",
   "Presupuesto disponible, interés del rector y número de sedes, suponiendo que todas tienen condiciones equivalentes.",
   "Asignaturas de mayor matrícula y calendario de promoción, definiendo el acompañamiento después de iniciar el servicio."
  ],
  "correct": 1
 },
 {
  "id": "timy-ce-07",
  "question": "Un cliente potencial pregunta si Timy se conecta con el sistema académico que ya utiliza. No hay evidencia de compatibilidad para ese sistema en la información disponible.\n\n¿Qué acción comercial es adecuada?",
  "options": [
   "Incluir la integración en la oferta y acordar sus detalles técnicos durante la capacitación a docentes.",
   "Descartar la integración y proponer que el colegio cambie de sistema antes de contratar Timy.",
   "Confirmar la integración porque ambos servicios funcionan en la nube y usan información académica.",
   "Recoger los datos del sistema y gestionar el diagnóstico técnico antes de comprometer la integración."
  ],
  "correct": 3
 }
]
$json$::jsonb;
  qpost jsonb := $json$
[
 {
  "id": "timy-cs-01",
  "question": "En una reunión, tres necesidades compiten por presupuesto: comparar al colegio con instituciones vecinas, aplicar exámenes en línea y reducir la demora al devolver evaluaciones propias con preguntas abiertas.\n\n¿Cuál necesidad ofrece el punto de entrada más pertinente para Timy en su lanzamiento?",
  "options": [
   "Comparar los resultados del colegio con los de sus vecinos para identificar su posición en el mercado.",
   "Aplicar los exámenes en línea para concentrar todo el proceso de respuesta en la plataforma.",
   "Reducir la demora al procesar las evaluaciones propias y devolver retroalimentación bajo revisión docente.",
   "Atender las tres necesidades mediante una configuración inicial de referentes y perfiles institucionales."
  ],
  "correct": 2
 },
 {
  "id": "timy-cs-02",
  "question": "Una docente dice: «Ya tenemos las notas; lo que nos cuesta es saber qué hacer con ellas». El comercial dispone de pocos segundos para responder sin limitarse a enumerar funciones.\n\n¿Qué mensaje conecta mejor el producto con esa necesidad?",
  "options": [
   "Timy convierte las respuestas en orientaciones de mejora que usted revisa para acompañar lo que cada estudiante necesita fortalecer.",
   "Timy incorpora clasificación, rúbricas, sin pesos ni filtros que amplían las herramientas disponibles para sus evaluaciones.",
   "Timy organiza sus notas en la nube para que el cierre del periodo tenga un registro accesible desde distintos lugares.",
   "Timy identifica las necesidades y ejecuta la recuperación de cada estudiante mediante ejercicios dentro de la plataforma."
  ],
  "correct": 0
 },
 {
  "id": "timy-cs-03",
  "question": "Un rector acepta conservar las pruebas en papel y solicita dos cosas: reportes para uso de su equipo y actividades de práctica que el estudiante resuelva dentro de Timy después de recibir el plan.\n\n¿Cómo debe ajustarse la propuesta comercial?",
  "options": [
   "Incluir ambos componentes porque la existencia de un plan personalizado implica que hay ejercicios disponibles.",
   "Incluir los ejercicios y sustituir los reportes internos por una comparación con colegios de características similares.",
   "Excluir los reportes y mantener las actividades de práctica para concentrar la oferta en el trabajo del estudiante.",
   "Incluir resultados para uso interno y explicar que el lanzamiento no incorpora actividades de práctica dentro del sistema."
  ],
  "correct": 3
 },
 {
  "id": "timy-cs-04",
  "question": "El rector afirma: «Si Timy ya propone notas, quiero que se publiquen al terminar el escaneo para evitar otra tarea docente».\n\n¿Qué respuesta permite mantener una oferta coherente con el funcionamiento de Timy?",
  "options": [
   "Podemos publicar tras el escaneo si el rector deja autorizada esa decisión en el acuerdo de implementación.",
   "La propuesta requiere revisión y aprobación docente de la calificación y revisión de los demás resultados antes de publicar.",
   "Podemos publicar tras el escaneo si el profesor aprobó las rúbricas antes de aplicar la evaluación.",
   "Podemos publicar tras el escaneo y dejar que el profesor modifique después las notas que reciba en reclamación."
  ],
  "correct": 1
 },
 {
  "id": "timy-cs-05",
  "question": "Un comprador pide garantizar un aumento del desempeño académico al finalizar el primer periodo de uso. El equipo aún no tiene una medición que demuestre ese impacto.\n\n¿Qué compromiso puede comunicar el comercial con sustento?",
  "options": [
   "Timy garantiza mejora si el colegio usa todas las funciones y los estudiantes consultan sus planes.",
   "Timy garantiza mejora en las preguntas abiertas porque utiliza rúbricas y procesamiento con inteligencia artificial.",
   "Timy aporta retroalimentación y seguimiento; el desempeño posterior debe analizarse con evidencia y no se garantiza una mejora.",
   "Timy garantiza mejora si el colegio conserva las mismas preguntas para comparar el siguiente periodo."
  ],
  "correct": 2
 },
 {
  "id": "timy-cs-06",
  "question": "Un colegio tiene 700 estudiantes, dos sedes y un cierre concentrado en una semana. Solo informa que «hay un escáner». Solicita confirmar hoy el inicio de la aplicación.\n\n¿Qué decisión debe tomar el comercial para preparar una entrega viable?",
  "options": [
   "Confirmar el inicio con base en la matrícula y dejar que Operaciones distribuya la carga cuando lleguen las pruebas.",
   "Confirmar el inicio con una capacitación docente, pues el número de sedes no afecta la digitalización de las evaluaciones.",
   "Asignar dos equipos por tener dos sedes y mantener la fecha sin revisar volumen ni compatibilidad del escáner existente.",
   "Recoger volumen por evaluación y sede, condiciones del equipo y responsables, y validar habilitantes antes de confirmar el inicio."
  ],
  "correct": 3
 },
 {
  "id": "timy-cs-07",
  "question": "Durante el cierre de una venta, el colegio exige soporte con solución en dos horas. La ruta interna consultada señala que horarios y tiempos están por definir.\n\n¿Qué debe hacer el comercial con esa solicitud?",
  "options": [
   "Gestionar la definición con el área responsable y comunicar el compromiso que quede aprobado antes de incorporarlo a la oferta.",
   "Incorporar las dos horas en la oferta y pedir a soporte que ajuste su programación al nuevo compromiso.",
   "Ofrecer dos horas como tiempo de solución, aclarando verbalmente que puede variar según la falla.",
   "Usar como tiempo oficial la atención más rápida de un caso anterior y documentarla en la cotización."
  ],
  "correct": 0
 }
]
$json$::jsonb;
begin
  select id into cid from public.courses where name = 'Capacitación Timy — Comercial' and parent_course_id is null limit 1;
  if cid is null then
    insert into public.courses (name, description, color, is_active, product_id, assessment_mode)
    values ('Capacitación Timy — Comercial', 'Evaluación de la capacitación de Timy para el equipo comercial: necesidad y pertinencia, comunicación de valor, alcance del lanzamiento, control docente, compromisos sustentados, diagnóstico y articulación interna.', '#0891B2', true, 'capacitacion-ceinfes', 'prepost')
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

  -- Acceso del tutor (si la cuenta existe)
  select id into tid from public.profiles where lower(email) = 'julian.bedoya@ceinfes.com' limit 1;
  if tid is not null then
    insert into public.user_courses (user_id, course_id, is_active)
    values (tid, cid, true)
    on conflict (user_id, course_id) do update set is_active = true;
  end if;
end $$;

do $$
declare cid uuid; tid uuid;
  qpre  jsonb := $json$
[
 {
  "id": "timy-ke-01",
  "question": "Durante la preparación, el colegio entrega dos listados de grupos con diferencias y un documento curricular sin indicar a qué versión del plan de estudios corresponde. La evaluación está lista para cargarse.\n\n¿Cuál es la actuación inicial más adecuada?",
  "options": [
   "Usar el listado más reciente por fecha de archivo y el documento curricular recibido para avanzar con el cargue.",
   "Crear los grupos de ambos listados y permitir que los docentes escojan después cuáles utilizar en cada evaluación.",
   "Cargar la evaluación sin referentes y tomar la clasificación generada como base para resolver las diferencias.",
   "Consolidar con el colegio una versión validada de los listados y referentes antes de configurar la información afectada."
  ],
  "correct": 3
 },
 {
  "id": "timy-ke-02",
  "question": "Timy propone un nivel bajo para una respuesta abierta. El docente identifica una solución alternativa que no aparece en la respuesta esperada, pero cumple la tarea y presenta evidencia pertinente.\n\n¿Qué debe orientar el consultor?",
  "options": [
   "Mantener el nivel porque apartarse de la respuesta esperada impediría usar el mismo criterio para el grupo.",
   "Contrastar la solución con la tarea y la rúbrica, permitir el ajuste docente pertinente y conservar la trazabilidad de la decisión.",
   "Remitir la decisión de puntaje a soporte técnico para que determine si la solución alternativa merece aceptación.",
   "Modificar la respuesta del estudiante para que coincida con la esperada y volver a procesar la evaluación."
  ],
  "correct": 1
 },
 {
  "id": "timy-ke-03",
  "question": "Un colegio quiere aplicar su primera evaluación el viernes. No ha validado el equipo de digitalización y el responsable de escaneo no participó en la formación. Los docentes sí asistieron.\n\n¿Qué recomendación es más adecuada?",
  "options": [
   "Mantener la fecha porque la asistencia docente permite resolver las tareas del responsable de escaneo durante la aplicación.",
   "Mantener la fecha y usar el primer lote como prueba del equipo, informando al colegio si falla durante el procesamiento.",
   "Verificar equipo y práctica del responsable de escaneo, y condicionar la fecha a la comprobación de esos habilitantes.",
   "Cambiar al modelo de escaneo por docente y considerar resuelta la preparación sin verificar equipos ni práctica."
  ],
  "correct": 2
 },
 {
  "id": "timy-ke-04",
  "question": "Los resultados ya están publicados. Un coordinador puede consultar información de otros grupos, pero no encuentra a varios estudiantes del grupo 8B. Los estudiantes aparecen en el listado institucional entregado.\n\n¿Qué primera comprobación orienta mejor el diagnóstico?",
  "options": [
   "Revisar la configuración y asociación de esos estudiantes al grupo y los permisos pertinentes.",
   "Revisar las rúbricas de las preguntas abiertas para identificar si bloquearon la consulta de estudiantes.",
   "Repetir el escaneo de todo el grado para descartar una causa técnica antes de revisar la configuración.",
   "Revisar los pesos de las preguntas para comprobar si el cálculo impidió mostrar a los estudiantes."
  ],
  "correct": 0
 },
 {
  "id": "timy-ke-05",
  "question": "Según la ruta técnica propuesta, un técnico aplica un cambio para solucionar un error de cargue y avisa al consultor. El colegio aún no ha repetido el proceso afectado.\n\n¿Qué evidencia falta antes de cerrar el caso?",
  "options": [
   "Una descripción técnica del cambio acompañada de la fecha en que se realizó la intervención.",
   "Una prueba del proceso y la confirmación del usuario o líder institucional sobre el funcionamiento.",
   "La asignación de un responsable para revisar el caso si el colegio vuelve a reportar la dificultad.",
   "La ausencia de un nuevo mensaje del colegio durante el tiempo restante de la jornada de atención."
  ],
  "correct": 1
 },
 {
  "id": "timy-ke-06",
  "question": "En una primera lectura, 16 de 28 estudiantes obtienen nivel bajo en preguntas que exigen justificar decisiones. La coordinación pide al consultor una recomendación inmediata.\n\n¿Qué acción de acompañamiento es más pertinente?",
  "options": [
   "Revisar con el docente respuestas y criterios para precisar la dificultad y acordar una acción pedagógica con seguimiento.",
   "Recomendar repetir toda la prueba para determinar si el bajo desempeño se debió a la atención de los estudiantes.",
   "Concluir que existe un problema general de lectura y programar la misma intervención para todos los grupos.",
   "Ajustar los niveles de desempeño hasta equilibrar la distribución de resultados antes de informar a coordinación."
  ],
  "correct": 0
 },
 {
  "id": "timy-ke-07",
  "question": "Después de usar Timy, un grupo mejora en una segunda evaluación. Entre ambas pruebas, el docente cambió las tareas de enseñanza y la dificultad de algunas preguntas.\n\n¿Qué interpretación es defendible?",
  "options": [
   "La diferencia demuestra el impacto de Timy porque ambas evaluaciones pertenecen al mismo grupo.",
   "La diferencia mide el efecto del plan personalizado aunque las preguntas tengan distinta exigencia.",
   "Hay una mejora observada que requiere revisar comparabilidad y acciones pedagógicas antes de atribuirla a Timy.",
   "La diferencia carece de utilidad para el seguimiento porque el docente cambió algunas actividades."
  ],
  "correct": 2
 }
]
$json$::jsonb;
  qpost jsonb := $json$
[
 {
  "id": "timy-ks-01",
  "question": "Antes de aplicar una prueba, el docente detecta que Timy relacionó varias preguntas con un referente que no corresponde a la intención evaluativa. El colegio sí dispone del referente pertinente en su documentación curricular validada.\n\n¿Qué secuencia debe orientar el consultor?",
  "options": [
   "Contrastar preguntas y referente pertinente con el docente, ajustar la clasificación y revisar respuestas esperadas, rúbricas y pesos.",
   "Conservar la clasificación propuesta y ajustar solo el informe final para que use los nombres del currículo institucional.",
   "Aceptar la clasificación porque se generó desde documentos validados, y revisar únicamente los pesos de la evaluación.",
   "Sustituir el referente institucional por el propuesto y mantener respuestas y rúbricas para evitar cambios en la prueba."
  ],
  "correct": 0
 },
 {
  "id": "timy-ks-02",
  "question": "En un ejercicio didáctico, una evaluación tiene tres preguntas con pesos de 20 %, 50 % y 30 %. Todas se puntúan de 0 a 4 y la contribución se calcula como puntaje ÷ 4 × peso. Los puntajes iniciales son 4, 2 y 3. Al revisar evidencia, el docente cambia la segunda a 3. Esta fórmula se usa solo para el ejercicio.\n\n¿Cuál actuación y resultado son correctos antes de publicar?",
  "options": [
   "Registrar el motivo del ajuste docente y comprobar que el total pasa de 67,5 a 75 sobre 100.",
   "Mantener el total en 67,5, pues el peso de la segunda pregunta no cambió durante la revisión.",
   "Registrar el motivo del ajuste docente y comprobar que el total pasa de 67,5 a 80 sobre 100.",
   "Publicar 80 sobre 100 y solicitar después al docente la evidencia que justifique la modificación."
  ],
  "correct": 2
 },
 {
  "id": "timy-ks-03",
  "question": "Un colegio prevé 600 estudiantes, cuatro evaluaciones por estudiante y cuatro hojas por evaluación en un periodo. El 70 % del volumen se concentra en las dos semanas finales. Pide definir la flota de escáneres únicamente con su matrícula.\n\n¿Qué respuesta técnica está mejor sustentada?",
  "options": [
   "La carga concentrada es de 6.720 hojas semanales; se debe contrastar con capacidad efectiva antes de dimensionar la flota.",
   "La carga concentrada es de 3.360 hojas semanales; se debe contrastar con capacidad efectiva, disponibilidad y respaldo antes de dimensionar.",
   "La carga total es de 9.600 hojas; esa cifra determina por sí sola la cantidad de equipos que necesita el colegio.",
   "La carga es de 3.360 hojas semanales; el 90 % de utilización equivale a disponibilidad garantizada y resuelve la contingencia."
  ],
  "correct": 1
 },
 {
  "id": "timy-ks-04",
  "question": "Doce estudiantes de dos grupos no ven resultados. Los docentes dicen haber terminado la revisión. No se ha comprobado si los resultados se publicaron para ambos grupos y no hay mensajes de error.\n\n¿Qué primera respuesta orienta mejor la atención?",
  "options": [
   "Abrir de inmediato un caso de procesamiento y repetir el escaneo de los dos grupos para recuperar resultados.",
   "Asignar acompañamiento académico para revisar las rúbricas, porque terminar la revisión implica que ya se publicó.",
   "Solicitar que se vuelvan a crear las cuentas de los doce estudiantes antes de revisar el estado de publicación.",
   "Verificar publicación y usuarios afectados, y clasificar inicialmente el caso según lo observado antes de atribuir una falla técnica."
  ],
  "correct": 3
 },
 {
  "id": "timy-ks-05",
  "question": "En la ruta propuesta, soporte informa que corrigió un acceso. Durante la prueba con el usuario autorizado, la dificultad persiste en el mismo proceso. Operaciones solicita cerrar el caso porque la intervención ya se realizó.\n\n¿Qué decisión corresponde a la ruta técnica propuesta?",
  "options": [
   "Cerrar el caso por intervención ejecutada y registrar la prueba fallida como una observación de cierre.",
   "Cambiar el caso a necesidad de capacitación porque el ajuste técnico ya fue aplicado por soporte.",
   "Volver al diagnóstico con la evidencia de la prueba fallida y mantener responsable y seguimiento del caso.",
   "Cerrar el caso actual y pedir al colegio que vuelva a reportarlo si necesita una nueva intervención."
  ],
  "correct": 2
 },
 {
  "id": "timy-ks-06",
  "question": "En una prueba, 18 de 30 estudiantes omiten justificar una decisión con los datos del contexto. El docente revisa las respuestas y confirma esa dificultad. Timy propone un plan personalizado y el colegio pide actividades de práctica dentro de la plataforma.\n\n¿Qué orientación integra el acompañamiento con el alcance del lanzamiento?",
  "options": [
   "Modificar el plan para que incluya enlaces de práctica que Timy deba generar como parte de su función de personalización.",
   "Orientar al colegio a repetir las preguntas originales y usar el aumento del puntaje como evidencia suficiente de aprendizaje.",
   "Entregar el plan al estudiante y posponer la intervención docente hasta contar con una segunda evaluación institucional.",
   "Revisar el plan con el docente, acordar práctica pertinente fuera del sistema y definir qué nueva evidencia permitirá seguir el aprendizaje."
  ],
  "correct": 3
 },
 {
  "id": "timy-ks-07",
  "question": "Dos evaluaciones posteriores muestran mejores resultados. Además de usar Timy, el colegio hizo tutorías y cambió parte de las preguntas. Rectoría pide afirmar en un informe que el producto causó la mejora.\n\n¿Qué diseño de seguimiento permite un informe más sólido?",
  "options": [
   "Comparar los promedios globales y atribuir a Timy la diferencia porque el colegio mantuvo al mismo grupo de estudiantes.",
   "Contrastar criterios y exigencia, revisar respuestas y acciones realizadas, e informar la evolución sin atribuir causalidad exclusiva a Timy.",
   "Comparar solo estudiantes que mejoraron y presentar sus resultados como estimación del efecto institucional del producto.",
   "Contar accesos a los planes y usar esa frecuencia como demostración de que Timy produjo el aumento del desempeño."
  ],
  "correct": 1
 }
]
$json$::jsonb;
begin
  select id into cid from public.courses where name = 'Capacitación Timy — Consultoría' and parent_course_id is null limit 1;
  if cid is null then
    insert into public.courses (name, description, color, is_active, product_id, assessment_mode)
    values ('Capacitación Timy — Consultoría', 'Evaluación de la capacitación de Timy para consultoría: configuración y referentes, criterio académico, preparación de la implementación, diagnóstico y cierre de soporte, acompañamiento pedagógico y seguimiento.', '#0891B2', true, 'capacitacion-ceinfes', 'prepost')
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

  -- Acceso del tutor (si la cuenta existe)
  select id into tid from public.profiles where lower(email) = 'julian.bedoya@ceinfes.com' limit 1;
  if tid is not null then
    insert into public.user_courses (user_id, course_id, is_active)
    values (tid, cid, true)
    on conflict (user_id, course_id) do update set is_active = true;
  end if;
end $$;

-- Verificación: 7 y 7 preguntas en cada curso, y el tutor con acceso
select c.name, m.title, jsonb_array_length(m.challenge_data->'questions') as preguntas
  from public.courses c join public.course_modules m on m.course_id = c.id
 where c.name like 'Capacitación Timy —%' order by c.name, m."order";
select c.name, p.email, uc.is_active
  from public.user_courses uc join public.profiles p on p.id = uc.user_id
  join public.courses c on c.id = uc.course_id
 where c.name like 'Capacitación Timy —%' order by c.name;
