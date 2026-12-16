// =============================================
// EXPERIA — Contenido educativo fijo (en código)
// =============================================
// Áreas, insignias, niveles de XP, rúbrica y los módulos base de la ruta
// de DCE (compartidos + por área). Datos puros: sin estado ni base de datos.
// Se sacó tal cual de store.jsx (dic 2026); store.jsx los vuelve a exportar,
// así que quien importa desde el store no cambia.

// --- Areas --- (colores alineados con CEINFES Brandbook)
// ALL_AREAS conserva las áreas retiradas (`retired`) para resolver datos
// históricos (usuarios, entregas, intentos con esa área). AREAS es lo que se
// OFRECE y se pinta en filtros, selectores y tableros. Inglés se retiró en
// oct 2026: la asignatura no se aborda.
const ALL_AREAS = [
  { id:'lectura',      name:'Lectura Crítica',           icon:'📖', color:'#EC671A', bg:'#FEF0E6' }, // Naranja Evolución
  { id:'ciudadanas',   name:'Competencias Ciudadanas',   icon:'🏛️', color:'#5E4F9C', bg:'#EDEAF7' }, // Morado Formación
  { id:'ingles',       name:'Inglés',                    icon:'🌎', color:'#3A5BA7', bg:'#EBF0FA', retired:true }, // Azul Pensamiento
  { id:'matematicas',  name:'Matemáticas',               icon:'📐', color:'#2D9070', bg:'#E8F6F1' }, // Verde Desarrollo (oscurecido para legibilidad)
  { id:'ciencias',     name:'Ciencias Naturales',        icon:'🔬', color:'#024B4E', bg:'#E0EEED' }, // Verde Transformación
];
const AREAS = ALL_AREAS.filter(a => !a.retired);

const BADGES = {
  explorer:{id:'explorer',name:'Explorador DCE',icon:'🧭',desc:'Completaste la introducción'},
  empathist:{id:'empathist',name:'Empático Educativo',icon:'💛',desc:'Dominaste la empatía educativa'},
  designer:{id:'designer',name:'Diseñador Experiencial',icon:'✏️',desc:'Completaste diseño instruccional'},
  innovator:{id:'innovator',name:'Innovador Pedagógico',icon:'🚀',desc:'Innovación pedagógica completada'},
  master:{id:'master',name:'Maestro DCE',icon:'👑',desc:'Completaste toda la formación'},
  challenger:{id:'challenger',name:'Retador',icon:'⚡',desc:'Completaste tu primer reto'},
  speedster:{id:'speedster',name:'Veloz',icon:'⏱️',desc:'Reto avanzado completado'},
  builder:{id:'builder',name:'Constructor',icon:'🏗️',desc:'Creaste tu producto final'},
  companero:{id:'companero',name:'Voz de la Comunidad',icon:'💬',desc:'Participaste en el foro educativo'},
};
const LEVELS = [0,100,250,500,800,1200,1800,2500,3500];
const RUBRIC_CRITERIA = [
  { key:'pertinencia', label:'Pertinencia Pedagógica', desc:'¿La entrega es pertinente al área?' },
  { key:'calidad', label:'Calidad de la Pregunta', desc:'¿La pregunta está bien formulada?' },
  { key:'alineacion', label:'Alineación con el Área', desc:'¿Contenidos alineados con estándares del área?' },
  { key:'completitud', label:'Completitud de la Rejilla', desc:'¿La rejilla contiene todos los campos?' },
];

// ==========================================
// MODULE DEFINITIONS
// ==========================================

// --- Shared Modules (everyone) ---
const SHARED_MODULES = [
  { id:'mod1', type:'lesson', area:null, title:'Introducción al DCE', subtitle:'Módulo 1',
    desc:'Fundamentos del Diseño Centrado en Evidencias y su relevancia educativa.',
    task:'Lee todo el contenido del módulo. Cuando hayas avanzado más del 85% de la lectura, aparecerá el botón "Completar lección" para ganar 100 XP y desbloquear el primer reto.',
    xp:100, badge:'explorer', req:[], pos:{x:42,y:0}, side:'right',
    content:[
      {type:'intro',title:'¿Qué es el Diseño Centrado en Evidencias?',text:'El DCE sitúa la experiencia del estudiante como eje central del proceso educativo, creando momentos de aprendizaje significativos y transformadores.'},
      {type:'callout',icon:'💡',title:'Principio Fundamental',text:'Los estudiantes no solo aprenden contenidos — viven experiencias. La calidad de esas experiencias determina la profundidad del aprendizaje.'},
      {type:'concepts',title:'Pilares del DCE',items:[
        {t:'Empatía',d:'Comprender las necesidades, emociones y contextos de los estudiantes.'},
        {t:'Co-creación',d:'Involucrar a los estudiantes como co-diseñadores de sus experiencias.'},
        {t:'Iteración',d:'Diseñar, probar, reflexionar y mejorar continuamente.'},
        {t:'Reflexión',d:'Crear espacios para dar significado a las experiencias.'},
      ]},
      {type:'text',title:'Orígenes del DCE',text:'El DCE integra el aprendizaje experiencial de John Dewey, el Design Thinking de IDEO, y la pedagogía humanista en un marco práctico para docentes del siglo XXI.'},
      {type:'video',title:'Video introductorio: DCE en acción',
        desc:'Mira este video antes de continuar con el ejemplo práctico.',
        url:'https://www.youtube.com/watch?v=n2itLW4yp4o'},
      {type:'embed',title:'Recurso interactivo: Explora el DCE',
        desc:'Recorre esta presentación interactiva para reforzar los conceptos vistos.',
        url:'https://view.genially.com/6a4bdec552b0cf887466e451'},
      {type:'compare',title:'Ejemplo Práctico — Clase de Historia',label:'Revolución Industrial',
        trad:'El docente expone los hechos con diapositivas y los estudiantes toman notas.',
        dce:'Los estudiantes recrean un taller de la época, simulan roles, debaten condiciones laborales y reflexionan sobre su impacto actual.'},
    ]
  },
  { id:'ch1', type:'challenge', ctype:'dragdrop', area:null, title:'Evaluación: Introducción al DCE', subtitle:'Reto',
    desc:'Ordena las fases del DCE correctamente.', xp:150, badge:'challenger', req:['mod1'], pos:{x:62,y:1}, side:'left',
    task:'Arrastra las 5 fases del DCE y colócalas en el orden correcto: Empatizar → Definir → Idear → Prototipar → Evaluar. Haz clic en "Verificar orden" cuando estés listo.' },
  { id:'mod2', type:'lesson', area:null, title:'Empatía Educativa', subtitle:'Módulo 2',
    desc:'Técnicas para comprender las experiencias y emociones de los estudiantes.',
    task:'Lee el módulo completo sobre las 3 dimensiones de la empatía (cognitiva, emocional, contextual) y el Mapa de Empatía. Desplázate hasta el final para habilitar el botón de completar.',
    xp:120, badge:'empathist', req:['ch1'], pos:{x:36,y:2}, side:'right',
    content:[
      {type:'intro',title:'La Empatía como Competencia Docente',text:'La empatía educativa permite comprender y conectar con las experiencias y perspectivas de los estudiantes para diseñar desde esa comprensión.'},
      {type:'video',title:'Video: La empatía en el aula',
        desc:'Mira este video para profundizar en la empatía educativa.',
        url:'https://www.youtube.com/watch?v=inC0xQV7eak'},
      {type:'concepts',title:'Dimensiones de la Empatía',items:[
        {t:'Cognitiva',d:'Entender cómo piensan los estudiantes y sus modelos mentales.'},
        {t:'Emocional',d:'Conectar con las emociones durante el aprendizaje.'},
        {t:'Contextual',d:'Comprender el contexto de vida y circunstancias de cada estudiante.'},
      ]},
      {type:'callout',icon:'🗺️',title:'Mapa de Empatía',text:'Organiza lo que sabemos del estudiante en cuatro cuadrantes: piensa, siente, dice y hace.'},
    ]
  },
  { id:'ch2', type:'challenge', ctype:'empathy', area:null, title:'Mapa de Empatía Interactivo', subtitle:'Reto',
    desc:'Construye un mapa de empatía para un estudiante tipo.', xp:180, req:['mod2'], pos:{x:66,y:3}, side:'left',
    task:'Arrastra las 8 tarjetas al cuadrante correcto del Mapa de Empatía: Piensa, Siente, Dice o Hace. Coloca todas las tarjetas antes de hacer clic en "Verificar mapa".' },
];

// --- Area-specific content ---
const AREA_CONTENT = {
  lectura: {
    m3:{title:'DCE en Lectura Crítica',desc:'Diseña experiencias de lectura crítica usando el DCE.',
      content:[
        {type:'intro',title:'Lectura como Experiencia',text:'La lectura crítica no es solo decodificar texto — es vivir una experiencia cognitiva y emocional. El DCE transforma la clase de lectura en un espacio donde los estudiantes interactúan con textos de forma significativa.'},
        {type:'concepts',title:'Estrategias DCE para Lectura',items:[
          {t:'Lectura inmersiva',d:'Crear contextos que sumerjan al estudiante en el mundo del texto.'},
          {t:'Diálogo textual',d:'Facilitar conversaciones genuinas entre el lector y el texto.'},
          {t:'Análisis experiencial',d:'Conectar los textos con experiencias vividas por los estudiantes.'},
        ]},
        {type:'callout',icon:'📖',title:'Clave',text:'Pregúntate: ¿qué experiencia quiero que mis estudiantes vivan al leer este texto? No solo qué deben aprender.'},
      ]},
    m4:{title:'Evaluación Experiencial en Lectura',desc:'Métodos de evaluación experiencial para lectura crítica.',
      content:[
        {type:'intro',title:'Evaluar la Experiencia Lectora',text:'La evaluación en lectura crítica bajo el DCE va más allá de la comprensión literal. Evalúa la relación del estudiante con el texto y su capacidad de análisis crítico.'},
        {type:'concepts',title:'Instrumentos de Evaluación',items:[
          {t:'Diario de lectura reflexivo',d:'El estudiante registra sus reacciones, preguntas y conexiones con cada texto.'},
          {t:'Debate argumentativo',d:'Evaluación oral donde el estudiante defiende interpretaciones con evidencia textual.'},
          {t:'Portfolio de análisis',d:'Colección de análisis que muestra la evolución del pensamiento crítico.'},
        ]},
      ]},
    simContext:'una clase de lectura crítica sobre análisis de noticias para 10° grado',
    matchPairs:[
      {id:1,concept:'Inferencia',def:'Deducir información implícita del texto',color:'#E8732C'},
      {id:2,concept:'Propósito del autor',def:'Intención comunicativa detrás del texto',color:'#7B3FA0'},
      {id:3,concept:'Argumento',def:'Afirmación respaldada con evidencia textual',color:'#3B82F6'},
      {id:4,concept:'Sesgo',def:'Perspectiva parcial que influye en la información',color:'#10B981'},
      {id:5,concept:'Intertextualidad',def:'Relación entre diferentes textos y contextos',color:'#F59E0B'},
      {id:6,concept:'Contexto',def:'Circunstancias históricas y sociales de un texto',color:'#EC4899'},
    ],
  },
  ciudadanas: {
    m3:{title:'DCE en Competencias Ciudadanas',desc:'Diseña experiencias de formación ciudadana.',
      content:[
        {type:'intro',title:'Ciudadanía como Experiencia',text:'Las competencias ciudadanas se desarrollan viviendo experiencias democráticas, no memorizando conceptos. El DCE transforma el aula en un laboratorio de convivencia.'},
        {type:'concepts',title:'Estrategias DCE Ciudadanas',items:[
          {t:'Dilemas éticos',d:'Plantear situaciones reales que requieran toma de decisiones éticas.'},
          {t:'Simulación democrática',d:'Crear experiencias de participación, debate y consenso.'},
          {t:'Proyectos comunitarios',d:'Conectar el aprendizaje con acciones en la comunidad real.'},
        ]},
      ]},
    m4:{title:'Evaluación en Competencias Ciudadanas',desc:'Evaluar competencias ciudadanas de forma experiencial.',
      content:[
        {type:'intro',title:'Evaluar la Ciudadanía Activa',text:'La evaluación ciudadana observa cómo el estudiante actúa en situaciones que requieren empatía, pensamiento crítico y participación.'},
        {type:'concepts',title:'Instrumentos',items:[
          {t:'Portafolio ciudadano',d:'Evidencia de acciones ciudadanas y reflexión ética.'},
          {t:'Autoevaluación ética',d:'El estudiante analiza sus propias decisiones y su impacto.'},
        ]},
      ]},
    simContext:'un taller de resolución de conflictos en una comunidad escolar diversa',
    matchPairs:[
      {id:1,concept:'Participación',def:'Involucrarse activamente en decisiones colectivas',color:'#E8732C'},
      {id:2,concept:'Pluralidad',def:'Reconocer y valorar la diversidad de perspectivas',color:'#7B3FA0'},
      {id:3,concept:'Convivencia',def:'Construir relaciones respetuosas en comunidad',color:'#3B82F6'},
      {id:4,concept:'Pensamiento crítico',def:'Cuestionar y analizar situaciones sociales',color:'#10B981'},
      {id:5,concept:'Derechos humanos',def:'Garantías fundamentales de toda persona',color:'#F59E0B'},
      {id:6,concept:'Responsabilidad social',def:'Compromiso con el bienestar colectivo',color:'#EC4899'},
    ],
  },
  ingles: {
    m3:{title:'DCE en la Enseñanza del Inglés',desc:'Diseña experiencias inmersivas de aprendizaje del inglés.',
      content:[
        {type:'intro',title:'English as Experience',text:'Aprender inglés no es memorizar gramática — es vivir experiencias comunicativas auténticas. El DCE crea contextos donde el idioma se usa con propósito real.'},
        {type:'concepts',title:'Estrategias DCE para Inglés',items:[
          {t:'Inmersión contextual',d:'Crear escenarios donde el inglés sea medio, no fin.'},
          {t:'Storytelling',d:'Usar narrativas para contextualizar estructuras lingüísticas.'},
          {t:'Role-play comunicativo',d:'Simulaciones de situaciones reales que requieren inglés.'},
        ]},
      ]},
    m4:{title:'Innovación en English Teaching',desc:'Métodos innovadores para la enseñanza del inglés con DCE.',
      content:[
        {type:'intro',title:'Innovar en la Clase de Inglés',text:'La innovación en la enseñanza del inglés integra tecnología, cultura y experiencias multisensoriales para un aprendizaje significativo.'},
        {type:'concepts',title:'Técnicas Innovadoras',items:[
          {t:'Podcast estudiantil',d:'Los estudiantes crean contenido en inglés sobre temas que les interesan.'},
          {t:'Cultural exchange',d:'Conexiones con hablantes nativos para experiencias auténticas.'},
          {t:'Gamified reading',d:'Lectura gamificada con retos y misiones en inglés.'},
        ]},
      ]},
    simContext:'una actividad de conversación en inglés para estudiantes de nivel intermedio',
    matchPairs:[
      {id:1,concept:'Fluency',def:'Capacidad de comunicarse con fluidez y naturalidad',color:'#E8732C'},
      {id:2,concept:'Scaffolding',def:'Apoyo gradual que se retira a medida que el estudiante avanza',color:'#7B3FA0'},
      {id:3,concept:'Authentic input',def:'Material lingüístico real, no artificial',color:'#3B82F6'},
      {id:4,concept:'Output',def:'Producción activa del idioma por el estudiante',color:'#10B981'},
      {id:5,concept:'Communicative competence',def:'Usar el idioma de forma efectiva en contexto',color:'#F59E0B'},
      {id:6,concept:'Task-based learning',def:'Aprender el idioma realizando tareas significativas',color:'#EC4899'},
    ],
  },
  matematicas: {
    m3:{title:'DCE en Matemáticas',desc:'Diseña experiencias de aprendizaje matemático significativas.',
      content:[
        {type:'intro',title:'Matemáticas como Experiencia',text:'Las matemáticas cobran sentido cuando se viven, no cuando se memorizan. El DCE crea situaciones donde el razonamiento matemático emerge de problemas auténticos.'},
        {type:'concepts',title:'Estrategias DCE para Matemáticas',items:[
          {t:'Problemas auténticos',d:'Plantear situaciones reales que requieran pensamiento matemático.'},
          {t:'Manipulación concreta',d:'Usar materiales tangibles antes de la abstracción.'},
          {t:'Modelación matemática',d:'Conectar modelos abstractos con fenómenos observables.'},
        ]},
      ]},
    m4:{title:'Evaluación Experiencial Matemática',desc:'Evaluar competencias matemáticas de forma experiencial.',
      content:[
        {type:'intro',title:'Evaluar el Pensamiento Matemático',text:'La evaluación experiencial en matemáticas observa procesos de razonamiento, no solo resultados correctos.'},
        {type:'concepts',title:'Instrumentos',items:[
          {t:'Resolución de problemas abiertos',d:'Problemas con múltiples caminos y soluciones posibles.'},
          {t:'Exposición de estrategias',d:'El estudiante explica su razonamiento paso a paso.'},
          {t:'Proyecto de modelación',d:'Aplicar matemáticas a un fenómeno real y presentar el modelo.'},
        ]},
      ]},
    simContext:'una clase de geometría experiencial para 9° grado usando diseño de espacios reales',
    matchPairs:[
      {id:1,concept:'Razonamiento lógico',def:'Proceso ordenado de deducción e inferencia',color:'#E8732C'},
      {id:2,concept:'Modelación',def:'Representar situaciones reales con herramientas matemáticas',color:'#7B3FA0'},
      {id:3,concept:'Resolución de problemas',def:'Encontrar estrategias para situaciones desconocidas',color:'#3B82F6'},
      {id:4,concept:'Pensamiento variacional',def:'Comprender el cambio y las relaciones entre cantidades',color:'#10B981'},
      {id:5,concept:'Comunicación matemática',def:'Expresar ideas matemáticas con claridad y precisión',color:'#F59E0B'},
      {id:6,concept:'Pensamiento numérico',def:'Comprensión profunda de números y operaciones',color:'#EC4899'},
    ],
  },
  ciencias: {
    m3:{title:'DCE en Ciencias Naturales',desc:'Diseña experiencias de indagación científica.',
      content:[
        {type:'intro',title:'Ciencia como Experiencia',text:'La ciencia se aprende investigando, no leyendo sobre investigaciones. El DCE crea laboratorios de indagación donde los estudiantes son científicos activos.'},
        {type:'concepts',title:'Estrategias DCE para Ciencias',items:[
          {t:'Indagación guiada',d:'Facilitar preguntas que conduzcan a investigación genuina.'},
          {t:'Experimentos auténticos',d:'Diseñar experimentos con variables reales y resultados inciertos.'},
          {t:'Observación de campo',d:'Conectar la ciencia con fenómenos naturales observables.'},
        ]},
      ]},
    m4:{title:'Laboratorio Experiencial de Ciencias',desc:'Crear laboratorios experienciales de ciencias naturales.',
      content:[
        {type:'intro',title:'Reinventar el Laboratorio',text:'El laboratorio experiencial no sigue protocolos rígidos — plantea problemas abiertos donde los estudiantes diseñan sus propios experimentos.'},
        {type:'concepts',title:'Formatos de Laboratorio',items:[
          {t:'Lab de diseño experimental',d:'Los estudiantes crean hipótesis y diseñan procedimientos propios.'},
          {t:'Estación de observación',d:'Espacios de observación prolongada de fenómenos naturales.'},
          {t:'Feria de ciencia experiencial',d:'Presentación pública de investigaciones con demostración.'},
        ]},
      ]},
    simContext:'un laboratorio de biología experimental sobre ecosistemas para 8° grado',
    matchPairs:[
      {id:1,concept:'Hipótesis',def:'Explicación tentativa que se puede verificar experimentalmente',color:'#E8732C'},
      {id:2,concept:'Variable',def:'Factor que puede cambiar en un experimento',color:'#7B3FA0'},
      {id:3,concept:'Método científico',def:'Proceso sistemático de investigación y validación',color:'#3B82F6'},
      {id:4,concept:'Ecosistema',def:'Sistema de interacciones entre organismos y su entorno',color:'#10B981'},
      {id:5,concept:'Indagación',def:'Proceso de exploración guiado por preguntas',color:'#F59E0B'},
      {id:6,concept:'Evidencia',def:'Datos observables que respaldan una conclusión',color:'#EC4899'},
    ],
  },
};

// --- Generate area-specific modules ---
const makeAreaModules = (areaId) => {
  const ac = AREA_CONTENT[areaId]; if(!ac) return [];
  const area = ALL_AREAS.find(a => a.id === areaId);
  return [
    { id:`mod3_${areaId}`, type:'lesson', area:areaId, title:ac.m3.title, subtitle:'Módulo 3',
      desc:ac.m3.desc, xp:140, badge:'designer', req:['ch2'],
      task:'Lee cómo se aplica el DCE en tu área de formación. Explora las estrategias y ejemplos del módulo. Desplázate hasta el final para habilitar el botón de completar.',
      pos:{x:38,y:4}, side:'right', content:ac.m3.content },
    { id:`ch3_${areaId}`, type:'challenge', ctype:'simulation', area:areaId,
      title:'Simulación: '+ac.m3.title.replace('DCE en ',''), subtitle:'Reto',
      desc:'Toma decisiones pedagógicas en '+area.name+'.',
      task:'Recorre el árbol de decisiones pedagógicas. Hay 2 o 3 decisiones encadenadas. Elige la opción que mejor aplique el enfoque DCE en cada situación del escenario.',
      xp:200, req:[`mod3_${areaId}`], pos:{x:60,y:5}, side:'left',
      simContext: ac.simContext },
    { id:`mod4_${areaId}`, type:'lesson', area:areaId, title:ac.m4.title, subtitle:'Módulo 4',
      desc:ac.m4.desc, xp:140, badge:'innovator', req:[`ch3_${areaId}`],
      task:'Estudia los instrumentos de evaluación experiencial para tu área. Lee todo el contenido y completa la lección para desbloquear el último reto antes de la evaluación final.',
      pos:{x:34,y:6}, side:'right', content:ac.m4.content },
    { id:`ch4_${areaId}`, type:'challenge', ctype:'matching', area:areaId,
      title:'Conecta Conceptos: '+area.name, subtitle:'Reto',
      desc:'Conecta cada concepto con su definición correcta.',
      task:'Haz clic en un concepto (columna izquierda) y luego en su definición correcta (columna derecha) para emparejarlos. Debes conectar los 6 pares correctamente para completar el reto.',
      xp:200, badge:'speedster', req:[`mod4_${areaId}`], pos:{x:64,y:7}, side:'left',
      matchPairs: ac.matchPairs },
    { id:`final_${areaId}`, type:'evaluation', ctype:'designlab', area:areaId,
      title:'Lab DCE: '+area.name, subtitle:'Evaluación Final',
      desc:'Diseña una experiencia de aprendizaje para '+area.name+'.',
      task:'Diseña una experiencia de aprendizaje DCE completa respondiendo 5 preguntas (una por cada fase: Empatizar, Definir, Idear, Prototipar, Evaluar). Tus elecciones determinan tu nivel de alineación con el DCE.',
      xp:300, badge:'master', req:[`ch4_${areaId}`], pos:{x:50,y:8}, side:'center' },
  ];
};

// Build full module list
const ALL_MODULES = [...SHARED_MODULES];
ALL_AREAS.forEach(a => ALL_MODULES.push(...makeAreaModules(a.id)));
const MODULE_MAP = new Map(ALL_MODULES.map(m => [m.id, m]));

const getStudentModules = (areaId) => ALL_MODULES.filter(m => !m.area || m.area === areaId);
// Alcance del módulo dentro de una ruta:
//   transversales (m.area == null) → se muestran en TODAS las áreas
//   específicos    (m.area === areaId) → solo en esa área
const TRANSVERSAL_AREA = 'transversal';
const getTransversalModules = () => ALL_MODULES.filter(m => !m.area);
const getAreaOnlyModules   = (areaId) => ALL_MODULES.filter(m => m.area === areaId);
// Base de un alcance (pestaña) del editor de ruta
const getScopeModules = (scopeId) =>
  scopeId === TRANSVERSAL_AREA ? getTransversalModules() : getAreaOnlyModules(scopeId);

export {
  ALL_AREAS, AREAS, BADGES, LEVELS, RUBRIC_CRITERIA, SHARED_MODULES, AREA_CONTENT, makeAreaModules, ALL_MODULES, MODULE_MAP, getStudentModules, TRANSVERSAL_AREA, getTransversalModules, getAreaOnlyModules, getScopeModules,
};
