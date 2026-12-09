-- 0099 · Capacitación CEINFES: dos cursos de TRAZA 360° (dic 2026)
--
--   · Capacitación TRAZA 360° — Comercial    (entrada CE 01–07, salida CS 01–07)
--   · Capacitación TRAZA 360° — Consultoría  (entrada KE 01–07, salida KS 01–07)
--   Word «Evaluacion_TRAZA360_Comercial_y_Consultoría Dic 2026.docx».
--
-- A diferencia de MAPA, la entrada y la salida son pruebas DISTINTAS (cada par
-- evalúa la misma competencia con otro caso). Claves y justificación tomadas del
-- anexo del facilitador del Word (la justificación va en `explanation`).
--
-- Requiere 0096 y 0097. Idempotente. Ejecutar manual en el SQL Editor.

do $$
declare cid uuid;
  qpre  jsonb := $json$[
 {
  "id": "traza-ce-01",
  "question": "La rectora de un colegio recibe resultados PENSAR, pero las reuniones terminan sin prioridades ni compromisos de seguimiento. Pide una explicación de cómo TRAZA podría ayudarle.\n\n¿Cuál respuesta relaciona mejor el producto con esta necesidad?",
  "options": [
   "TRAZA organiza nuevas aplicaciones de pruebas para reemplazar las reuniones de análisis.",
   "TRAZA conecta los resultados con prioridades y seguimiento de decisiones institucionales.",
   "TRAZA concentra la consulta en la posición del colegio frente a otros establecimientos.",
   "TRAZA centraliza la calificación de las evaluaciones internas elaboradas por los docentes."
  ],
  "correct": 1,
  "explanation": "La necesidad es usar la evidencia para orientar prioridades y dar continuidad a las decisiones. La aplicación de pruebas, el posicionamiento aislado o la calificación interna no responden a esa necesidad."
 },
 {
  "id": "traza-ce-02",
  "question": "Un colegio va a adquirir PENSAR y pregunta si la oferta base de TRAZA incluye también Formación docente y HSE–UPPIE.\n\n¿Cuál explicación corresponde al alcance documentado?",
  "options": [
   "La oferta base incluye los seis módulos porque todos aparecen en la arquitectura.",
   "La oferta base incluye Resultados y MAPA; los demás módulos se contratan aparte.",
   "La oferta base incluye Resultados, Comparador y HSE; los demás se contratan aparte.",
   "La oferta base incluye Resultados, Comparador, Gobierno y MAPA; los complementarios se contratan aparte."
  ],
  "correct": 3,
  "explanation": "La ficha incluye Resultados y brechas, Comparador y Gobierno educativo con PENSAR. Formación docente, HSE–UPPIE y MAPA tienen contratación separada."
 },
 {
  "id": "traza-ce-03",
  "question": "En una visita comercial, el rector señala que el colegio ya recibe informes, aunque no sabe qué necesidad académica conviene atender primero. El comercial quiere preparar una demostración pertinente.\n\n¿Qué pregunta le permite precisar mejor la necesidad del rector?",
  "options": [
   "¿Qué decisión les cuesta tomar actualmente con los resultados que reciben?",
   "¿Qué aplicaciones y años desean consultar para organizar el histórico de resultados?",
   "¿Qué usuarios necesitan ingresar para revisar los reportes institucionales?",
   "¿Qué instituciones del país tomarían como referente para comparar el puntaje global?"
  ],
  "correct": 0,
  "explanation": "La pregunta precisa la decisión que necesita apoyo. Las otras exploran históricos, usuarios o referentes sin identificar primero la dificultad para priorizar."
 },
 {
  "id": "traza-ce-04",
  "question": "Durante una demostración, un módulo contratado aparece sin información porque todavía no se ha conectado su fuente. El cliente interpreta la pantalla vacía como un resultado de cero.\n\n¿Cómo debe explicar el comercial esa situación?",
  "options": [
   "El cero resume el desempeño de ese módulo hasta que se conecte la fuente.",
   "El módulo debe retirarse de la solución hasta contar con una fuente completa.",
   "El estado indica falta de datos; el módulo permanece sin asignarle un resultado.",
   "El módulo puede usar el promedio de otra institución mientras llega la fuente."
  ],
  "correct": 2,
  "explanation": "La ausencia de fuente debe conservarse como un estado de disponibilidad. No se convierte en cero ni se reemplaza con otra institución, y no elimina el módulo de la arquitectura."
 },
 {
  "id": "traza-ce-05",
  "question": "Un consultor de la empresa solicita abrir el tablero de un colegio que no tiene asignado. Explica que necesita prepararse antes de una posible visita.\n\n¿Qué debe hacer el comercial que recibe la solicitud?",
  "options": [
   "Prestar una cuenta que ya tenga asignado el colegio para agilizar la preparación.",
   "Gestionar la autorización y la asignación antes de habilitar la consulta del colegio.",
   "Habilitar la consulta porque el cargo de consultor permite acceso a todos los colegios.",
   "Enviar una exportación del tablero para evitar tramitar una asignación institucional."
  ],
  "correct": 1,
  "explanation": "El acceso depende de una autorización y asignación vigentes. El cargo, el préstamo de cuentas o el envío de exportaciones no sustituyen ese requisito."
 },
 {
  "id": "traza-ce-06",
  "question": "El rector pregunta si comprar TRAZA garantiza que su colegio suba de categoría. No hay un modelo predictivo validado ni una garantía contractual de ese resultado.\n\n¿Qué respuesta puede dar el comercial?",
  "options": [
   "TRAZA orienta decisiones y seguimiento, pero no garantiza una categoría determinada.",
   "TRAZA garantiza el ascenso si el colegio ejecuta todas las acciones registradas en MAPA.",
   "TRAZA permite asegurar el ascenso cuando la institución supera su promedio anterior.",
   "TRAZA ofrece una probabilidad de ascenso con los porcentajes de la demostración."
  ],
  "correct": 0,
  "explanation": "El producto apoya decisiones sin garantizar un resultado educativo. La ejecución, un aumento observado o los porcentajes de una demo no acreditan una garantía ni una probabilidad validada."
 },
 {
  "id": "traza-ce-07",
  "question": "El equipo comercial prepara una propuesta y encuentra un puntaje favorable en la demostración del Colegio Ideal. La pantalla identifica los datos como sintéticos.\n\n¿Cómo puede utilizar ese puntaje en la presentación al cliente?",
  "options": [
   "Como resultado típico que obtienen los colegios al implementar la solución.",
   "Como evidencia del aumento de puntajes que produce el acompañamiento.",
   "Como referencia para fijar la meta mínima de todos los colegios contratantes.",
   "Como ejemplo ilustrativo de lectura, aclarando que no es un resultado real."
  ],
  "correct": 3,
  "explanation": "Los datos sintéticos ilustran la experiencia. No son evidencia de impacto, desempeño típico o metas generalizables a los clientes."
 }
]$json$::jsonb;
  qpost jsonb := $json$[
 {
  "id": "traza-cs-01",
  "question": "En el Colegio Robles, los resultados PENSAR se revisan una vez al año y las acciones acordadas pierden continuidad. La rectora pregunta por el beneficio principal de TRAZA para su gestión.\n\n¿Cuál propuesta responde mejor a su situación?",
  "options": [
   "Concentrar los reportes en la difusión de la posición global alcanzada por el colegio.",
   "Sustituir los resultados externos por la calificación de las actividades internas de aula.",
   "Conectar la evidencia con prioridades y seguimiento de compromisos institucionales.",
   "Aumentar las aplicaciones de pruebas sin modificar el uso de los resultados obtenidos."
  ],
  "correct": 2,
  "explanation": "La dificultad es la continuidad de las decisiones. La propuesta debe conectar la evidencia con priorización y seguimiento, no reducirse a difusión, calificación o nuevas mediciones."
 },
 {
  "id": "traza-cs-02",
  "question": "Un colegio tiene contratada la oferta base de TRAZA asociada a PENSAR. Solicita añadir seguimiento a la transferencia de la formación docente y HSE-Uppie.\n\nSegún las especificaciones del producto, ¿cuál es la respuesta comercial adecuada?",
  "options": [
   "Revisar la contratación adicional de Formación docente y HSE-Uppie antes de comprometer su habilitación.",
   "Confirmar su inclusión automática porque ambos módulos forman parte de la arquitectura de TRAZA.",
   "Sustituir Gobierno educativo por esos módulos conservando las mismas condiciones de la oferta base.",
   "Activar ambos módulos con datos de demostración mientras el colegio decide si amplía el contrato."
  ],
  "correct": 0,
  "explanation": "Formación y MAPA son complementarios de contratación separada. La arquitectura no demuestra inclusión contractual ni autoriza datos sintéticos en producción."
 },
 {
  "id": "traza-cs-03",
  "question": "La coordinadora de un colegio afirma que tiene muchos reportes, pero cada área propone una prioridad diferente. Quedan diez minutos de reunión para explorar si TRAZA responde a esta dificultad.\n\n¿Cuál actuación comercial conviene realizar primero?",
  "options": [
   "Mostrar el mayor número posible de indicadores para evidenciar la amplitud del tablero.",
   "Presentar la lista completa de módulos antes de indagar cómo el colegio toma decisiones.",
   "Comenzar con una comparación territorial para destacar la posición global de la institución.",
   "Precisar qué decisión no logran acordar y seleccionar una demostración centrada en ella."
  ],
  "correct": 3,
  "explanation": "La demostración debe responder a la necesidad de decidir una prioridad. La cantidad de indicadores, el catálogo completo o la posición territorial no sustituyen el descubrimiento."
 },
 {
  "id": "traza-cs-04",
  "question": "Un colegio ya cuenta con resultados PENSAR válidos, pero todavía no dispone de evidencia de formación docente. El comercial debe explicar cómo se incorpora la información a TRAZA.\n\n¿Qué planteamiento es consistente con el producto?",
  "options": [
   "Aplazar todas las lecturas de TRAZA hasta completar también las fuentes complementarias.",
   "Usar las lecturas habilitadas y mantener pendientes las que dependen de evidencia faltante.",
   "Asignar cero a la transferencia docente para que los indicadores estén completos desde el inicio.",
   "Usar temporalmente evidencia de otro colegio para habilitar la transferencia institucional."
  ],
  "correct": 1,
  "explanation": "Las fuentes se conectan progresivamente. Se utilizan lecturas respaldadas por datos válidos y se conserva el estado pendiente de las demás, sin sustituir faltantes."
 },
 {
  "id": "traza-cs-05",
  "question": "Una rectora administra dos colegios. Su cuenta tiene asignación vigente para uno y solicita consultar el segundo. El comercial confirma que aún no existe autorización registrada para ese acceso.\n\n¿Cuál es la respuesta adecuada?",
  "options": [
   "Permitir la consulta porque ser rectora del primer colegio amplía automáticamente su alcance.",
   "Compartirle una descarga del segundo colegio hasta que se actualice el registro de asignación.",
   "Indicarle que utilice la cuenta de otro directivo que ya tenga acceso al segundo colegio.",
   "Gestionar la autorización y la asignación del segundo colegio antes de habilitar su información."
  ],
  "correct": 3,
  "explanation": "Cada institución exige asignación vigente. El rol en otra institución no amplía permisos ni permite compartir cuentas o exportaciones para eludirlos."
 },
 {
  "id": "traza-cs-06",
  "question": "En una negociación, el rector solicita que la propuesta asegure un aumento de puntaje si el colegio cumple el plan. El comercial debe precisar el compromiso atribuible al producto.\n\n¿Cuál formulación puede incluir?",
  "options": [
   "Garantizar el aumento si todas las evidencias del plan reciben aprobación.",
   "Comprometer el ascenso si los resultados iniciales están por debajo del referente.",
   "Ofrecer apoyo a decisiones y seguimiento sin asegurar un incremento de puntaje.",
   "Asegurar una mejora equivalente a la que aparece en el caso de demostración."
  ],
  "correct": 2,
  "explanation": "La ficha documenta apoyo a la gestión y no garantías de incremento. Cumplir acciones o aprobar evidencias no demuestra por sí mismo impacto en puntajes."
 },
 {
  "id": "traza-cs-07",
  "question": "Después de ver una demostración, un cliente pregunta si el Colegio Ideal prueba que TRAZA elevó resultados reales. Las cifras utilizadas estaban identificadas como sintéticas.\n\n¿Qué respuesta corresponde dar?",
  "options": [
   "El caso ilustra cómo leer el tablero; sus cifras no acreditan mejoras reales causadas por TRAZA.",
   "El caso acredita impacto real porque conserva las mismas fórmulas utilizadas en el tablero.",
   "El caso demuestra una mejora típica siempre que el cliente registre información completa.",
   "El caso permite estimar el aumento de cada cliente según su semejanza con el Colegio Ideal."
  ],
  "correct": 0,
  "explanation": "Una simulación puede representar reglas de lectura, pero no aporta evidencia de resultados reales ni de efectos causales o incrementos esperados."
 }
]$json$::jsonb;
begin
  select id into cid from public.courses where name = 'Capacitación TRAZA 360° — Comercial' and parent_course_id is null limit 1;
  if cid is null then
    insert into public.courses (name, description, color, is_active, product_id, assessment_mode)
    values ('Capacitación TRAZA 360° — Comercial', 'Evaluación de la capacitación TRAZA 360° para el equipo comercial: valor, alcance de la oferta, descubrimiento, disponibilidad, acceso, compromisos y demostración.', '#0F766E', true, 'capacitacion-ceinfes', 'prepost')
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
  qpre  jsonb := $json$[
 {
  "id": "traza-ke-01",
  "question": "En una celda de Matemáticas, el colegio obtiene 64 puntos y su referente comparable 70, ambos en escala 0–100. La muestra es publicable. El referente excluye al colegio consultado y reúne 12 instituciones.\n\n¿Cuál lectura aplica correctamente el GAP y la condición del referente?",
  "options": [
   "El GAP es +6 y el tamaño del referente exige una advertencia de cautela.",
   "El GAP es −6 y el referente permite informar la diferencia sin advertencia.",
   "El GAP es +6 y el referente se descarta por no alcanzar 30 instituciones.",
   "El GAP es −6 y el tamaño del referente exige una advertencia de cautela."
  ],
  "correct": 3,
  "explanation": "GAP = 64 − 70 = −6. El referente cumple el mínimo de 10 instituciones, pero entre 10 y 29 requiere cautela. La muestra de personas y el número de instituciones son condiciones distintas."
 },
 {
  "id": "traza-ke-02",
  "question": "El colegio obtuvo 61 puntos en una aplicación y 67 en otra. Ambos informes están publicados, pero el catálogo indica que las escalas no son equivalentes y no existe una transformación validada.\n\n¿Qué debe presentar el consultor?",
  "options": [
   "Una mejora de seis puntos, porque ambas cifras corresponden al mismo colegio.",
   "Los dos resultados por separado, sin calcular una variación entre esas mediciones.",
   "El promedio de ambas aplicaciones, como estimación de la trayectoria institucional.",
   "La variación porcentual, porque esa transformación hace equivalentes las escalas."
  ],
  "correct": 1,
  "explanation": "La publicación de dos resultados no establece comparabilidad. Sin equivalencia de escala, no procede calcular cambio, promedio de trayectoria o porcentajes para salvar esa ausencia."
 },
 {
  "id": "traza-ke-03",
  "question": "Para calcular el índice integral están disponibles estos componentes, normalizados en una escala de 0 a 100:\nA — Resultado académico: 76.\nH — Índice de habilidades socioemocionales: 60.\nT — Transferencia al aula de la formación docente: sin información disponible.\nM — Activación de acciones MAPA: 80.\nLa ficha define los siguientes pesos: resultado académico, 50 %; habilidades socioemocionales, 20 %; transferencia al aula, 15 %; y activación de acciones MAPA, 15 %.\n\n¿Qué salida debe utilizar el consultor?",
  "options": [
   "Calcular el índice asignando cero a la transferencia al aula que no se ha observado.",
   "Calcular el índice redistribuyendo el peso de transferencia al aula entre los demás componentes.",
   "Mostrar los componentes válidos y el índice integral como no calculable.",
   "Mostrar el promedio del resultado académico, las habilidades socioemocionales y la activación de acciones MAPA con el nombre de índice integral de impacto."
  ],
  "correct": 2,
  "explanation": "El índice requiere los cuatro componentes válidos. La ausencia de T no se convierte en cero ni autoriza reponderar o renombrar un promedio como índice integral."
 },
 {
  "id": "traza-ke-04",
  "question": "UPPIE tiene ocho respuestas válidas de estudiantes y catorce de familias. Se solicita publicar el perfil de estudiantes. El mínimo general de publicación es diez casos por celda.\n\n¿Cuál decisión respeta la muestra y la separación de actores?",
  "options": [
   "No publicar el perfil de estudiantes y mantener separado el resultado de familias.",
   "Sumar ambos actores y publicar el perfil de estudiantes con veintidós respuestas.",
   "Publicar el perfil de estudiantes con una advertencia por el tamaño de la muestra.",
   "Completar el perfil de estudiantes con el promedio obtenido en las familias."
  ],
  "correct": 0,
  "explanation": "Ocho estudiantes no cumplen el mínimo de publicación. No se agregan actores distintos ni se sustituyen datos de un actor con los de otro. Una advertencia no reemplaza la supresión requerida."
 },
 {
  "id": "traza-ke-05",
  "question": "De veinte docentes objetivo, dieciséis finalizaron una formación. El mismo periodo muestra un aumento en el resultado académico, pero no hay observaciones de aula ni evidencia sobre cambios de práctica.\n\n¿Qué conclusión puede sostener el consultor?",
  "options": [
   "El aumento académico confirma que la formación se transfirió a la práctica del aula.",
   "El 80 % de los docentes presenta transferencia porque completó el trayecto formativo.",
   "La coincidencia temporal permite atribuir el aumento académico a la formación realizada.",
   "Existe evidencia de finalización, pero falta verificar la transferencia y no se demuestra causalidad."
  ],
  "correct": 3,
  "explanation": "La finalización se acredita, pero no sustituye evidencias de práctica. La coincidencia entre formación y resultados tampoco identifica un efecto causal."
 },
 {
  "id": "traza-ke-06",
  "question": "Una acción MAPA prevé como criterio de cierre aplicar una secuencia en dos cursos y verificarla con evidencias de aula. El responsable cambia el estado a finalizada, pero solo adjunta una lista de asistencia a la reunión de planeación.\n\n¿Cuál actuación corresponde al consultor?",
  "options": [
   "Cerrar la acción porque el responsable reportó que la actividad quedó finalizada.",
   "Mantener pendiente el cierre hasta verificar la evidencia exigida por el criterio acordado.",
   "Cerrar la acción y sustituir el criterio de verificación por la asistencia registrada.",
   "Registrar una mejora académica porque se completó la reunión de planeación."
  ],
  "correct": 1,
  "explanation": "La lista acredita asistencia a planeación, no aplicación en dos cursos. El cierre debe verificar el criterio y conservar evidencia, sin reemplazarlo para justificar un estado."
 },
 {
  "id": "traza-ke-07",
  "question": "En tres aplicaciones comparables, un grado obtuvo 62, 65 y 68 puntos. Para este caso, la regla vigente exige que cada cambio supere tanto 2 puntos como el cambio mínimo detectable, que es de 4 puntos en cada comparación.\n\n¿Cómo debe interpretar el consultor la secuencia?",
  "options": [
   "Como mejora sostenida, porque los dos movimientos son mayores de dos puntos.",
   "Como deterioro, porque cada diferencia queda por debajo del cambio detectable.",
   "Como aumentos observados que no alcanzan el umbral para afirmar mejora sostenida.",
   "Como estabilidad confirmada, porque los puntajes deben considerarse iguales."
  ],
  "correct": 2,
  "explanation": "Los cambios son +3 y +3. Superan 2, pero no el cambio mínimo detectable de 4. La falta de evidencia de cambio detectable no prueba igualdad ni deterioro. La regla doble se explicita para este caso."
 }
]$json$::jsonb;
  qpost jsonb := $json$[
 {
  "id": "traza-ks-01",
  "question": "En Lectura, un colegio obtiene 58 puntos y su referente comparable 67 en escala 0–100. La muestra es publicable. El referente excluye al propio colegio y está formado por quince instituciones.\n\n¿Cuál lectura es metodológicamente adecuada?",
  "options": [
   "El GAP es −9 y debe acompañarse de cautela por el tamaño del referente.",
   "El GAP es +9 y debe acompañarse de cautela por el tamaño del referente.",
   "El GAP es −9 y puede comunicarse sin cautela porque la muestra es publicable.",
   "El GAP es +9 y no puede calcularse hasta disponer de treinta instituciones."
  ],
  "correct": 0,
  "explanation": "GAP = 58 − 67 = −9. Quince instituciones cumplen el mínimo del referente, pero siguen dentro del intervalo de cautela de 10 a 29. La publicabilidad de la celda no elimina esta condición."
 },
 {
  "id": "traza-ks-02",
  "question": "Un colegio registra 66 puntos en una aplicación y 72 en la siguiente. Son del mismo grado y área, pero cambió la escala de reporte y el catálogo no acredita su equivalencia. El rector solicita informar el avance.\n\n¿Qué respuesta debe ofrecer el consultor?",
  "options": [
   "Presentar seis puntos de mejora porque la coincidencia de grado y área hace válida la resta.",
   "Convertir la diferencia a porcentaje y reportarla como avance entre ambas aplicaciones.",
   "Presentar cada resultado en su contexto y suspender la variación hasta validar equivalencia.",
   "Promediar las dos aplicaciones para eliminar la diferencia de escala entre los resultados."
  ],
  "correct": 2,
  "explanation": "La coincidencia de grado y área no basta. La equivalencia de escala debe acreditarse antes de calcular variaciones. Promediar o transformar a porcentaje no resuelve la falta de comparabilidad."
 },
 {
  "id": "traza-ks-03",
  "question": "El tablero dispone de A = 82, T = 55 y M = 90, normalizados en escala 0–100, pero el componente H no tiene información válida. Un directivo solicita usar el H de otra institución para completar el índice integral.\n\n¿Qué decisión conserva la validez del indicador?",
  "options": [
   "Usar el H de un colegio semejante y conservar los pesos originales del índice.",
   "Informar los componentes válidos y mantener el índice integral como no calculable.",
   "Repartir el peso de H entre A, T y M e informar el nuevo resultado como integral.",
   "Asignar cero a H y aclarar que la falta de información reduce el índice del colegio."
  ],
  "correct": 1,
  "explanation": "Un componente ausente no se sustituye con otro colegio, cero o reponderación. Se informan los componentes válidos y el estado no calculable del índice integral."
 },
 {
  "id": "traza-ks-04",
  "question": "En una consulta UPPIE hay nueve docentes y dieciocho estudiantes con respuestas válidas. Se requiere el perfil de docentes. La regla general exige diez casos por celda y publicación separada por actor.\n\n¿Qué debe hacer el consultor?",
  "options": [
   "Unir docentes y estudiantes para publicar un perfil institucional de docentes.",
   "Publicar el perfil de docentes con el tamaño de muestra como advertencia.",
   "Usar el perfil de estudiantes como estimación del resultado de los docentes.",
   "No publicar el perfil de docentes y conservar separada la lectura de estudiantes."
  ],
  "correct": 3,
  "explanation": "Nueve docentes no alcanzan el mínimo. La muestra de estudiantes no puede completar ni sustituir la de docentes y una advertencia no habilita la publicación de una celda suprimida."
 },
 {
  "id": "traza-ks-05",
  "question": "Un colegio registra mayor participación en formación y una mejora PENSAR en el mismo año. No cuenta con rúbricas de observación ni seguimiento de aula. Rectoría quiere afirmar que la formación produjo la mejora.\n\n¿Qué interpretación corresponde?",
  "options": [
   "La mayor participación demuestra transferencia suficiente para explicar el resultado académico.",
   "La mejora PENSAR valida retrospectivamente el efecto de la formación en las prácticas docentes.",
   "La coincidencia orienta una hipótesis, pero falta evidencia de transferencia y no demuestra causalidad.",
   "La ausencia de observaciones demuestra que la formación no contribuyó al cambio académico."
  ],
  "correct": 2,
  "explanation": "La participación y la coincidencia temporal no prueban transferencia ni causalidad. Tampoco su ausencia de medición demuestra que no hubo contribución. Se requiere evidencia adicional de práctica."
 },
 {
  "id": "traza-ks-06",
  "question": "Una acción MAPA tiene como criterio de cierre ejecutar dos observaciones de aula y aprobar sus registros. Ambas se realizaron y sus evidencias fueron verificadas. El resultado PENSAR del siguiente corte aún no está disponible.\n\n¿Qué decisión es coherente con el criterio de cierre definido?",
  "options": [
   "Cerrar la acción con su evidencia y dejar pendiente la valoración del cambio académico.",
   "Mantener la acción abierta porque cualquier cierre exige un aumento posterior en PENSAR.",
   "Cerrar la acción y registrar una mejora académica como efecto de las observaciones realizadas.",
   "Retirar las evidencias al cerrar la acción y conservar únicamente el estado de finalización."
  ],
  "correct": 0,
  "explanation": "El criterio de ejecución y verificación se cumplió, por lo que puede cerrarse la acción conservando el historial. Esto no demuestra todavía un cambio académico ni autoriza atribuir impacto."
 },
 {
  "id": "traza-ks-07",
  "question": "En tres aplicaciones comparables, un grado obtuvo 70, 73 y 76,5 puntos. La regla vigente de este caso exige superar 2 puntos y el cambio mínimo detectable de 2,5 puntos en cada comparación. Las demás condiciones metodológicas se cumplen.\n\n¿Qué lectura corresponde a esos movimientos?",
  "options": [
   "Solo hay mejora reciente, porque la segunda comparación reemplaza a la primera.",
   "Hay evidencia de mejora sostenida, porque ambos movimientos superan los dos umbrales.",
   "No hay mejora sostenida, porque se requieren cuatro aplicaciones para confirmarla.",
   "Hay estabilidad, porque el resultado final no supera en diez puntos al inicial."
  ],
  "correct": 1,
  "explanation": "Los movimientos son +3 y +3,5. Ambos superan 2 y 2,5. Dos movimientos consecutivos válidos sostienen la lectura de mejora sostenida, sin implicar causalidad."
 }
]$json$::jsonb;
begin
  select id into cid from public.courses where name = 'Capacitación TRAZA 360° — Consultoría' and parent_course_id is null limit 1;
  if cid is null then
    insert into public.courses (name, description, color, is_active, product_id, assessment_mode)
    values ('Capacitación TRAZA 360° — Consultoría', 'Evaluación de la capacitación TRAZA 360° para consultoría: GAP, comparabilidad, índice integral, lectura HSE, transferencia, acciones MAPA y trayectoria.', '#0F766E', true, 'capacitacion-ceinfes', 'prepost')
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

-- Verificación: 7 y 7 en cada curso
select c.name, m.title, jsonb_array_length(m.challenge_data->'questions') as preguntas
  from public.courses c join public.course_modules m on m.course_id = c.id
 where c.name like 'Capacitación TRAZA%' order by c.name, m."order";
