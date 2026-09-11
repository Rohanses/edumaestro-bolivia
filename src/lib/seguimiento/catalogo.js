// Referencias versionadas, sin reproducir reactivos ni baremos de instrumentos comerciales.
export const REFERENCIAS = [
  {
    id: 'tgmd3',
    name: 'TGMD-3',
    domains: ['Motricidad gruesa'],
    age: '3 años a 10 años y 11 meses',
    minMonths: 36,
    maxMonths: 131,
    use: 'Referencia especializada',
    source: 'https://www.tgmd3.org/general-information',
    evidence:
      'Instrumento estandarizado de habilidades locomotrices y con pelota. Revisar estudios para la población concreta.',
    limits:
      'No aplicar baremos fuera de edad. No se ha establecido aquí validez normativa para La Paz.',
    resources: 'Manual, material especificado y formación en observación.',
    license: 'Comercial. No se incluyen formularios ni puntuación normativa.',
  },
  {
    id: 'mabc3',
    name: 'Movement ABC-3',
    domains: ['Motricidad fina', 'Equilibrio', 'Motricidad gruesa'],
    age: 'Edición consultada: 3 a 25 años; revisar banda, idioma y normas aplicables',
    use: 'Referencia especializada',
    source:
      'https://www.pearsonassessments.com/en-us/Store/Professional-Assessments/Motor-Sensory/Movement-Assessment-Battery-for-Children-Third-Edition/p/P100051002',
    evidence:
      'Evaluación estandarizada de ejecución motriz; requiere manual y condiciones de aplicación.',
    limits:
      'No trasladar baremos ni propiedades de otra edición. Pendiente revisión de versión española y población.',
    resources: 'Kit oficial, manual y requisitos de cualificación del editor.',
    license: 'Comercial. Consultar autorización para digitalización.',
  },
  {
    id: 'dcdq',
    name: 'DCDQ’07',
    domains: ['Motricidad gruesa', 'Motricidad fina'],
    age: '5 a 15 años',
    minMonths: 60,
    maxMonths: 191,
    use: 'Detección inicial con familia',
    source: 'https://www.dcdq.ca/faq.html',
    evidence:
      'Cuestionario familiar de coordinación motriz. Una preocupación requiere valoración adicional.',
    limits: 'No diagnostica. Seleccionar traducción validada y verificar condiciones de uso.',
    resources: 'Familia informante; interpretación según el manual.',
    license:
      'El titular permite reproducir materiales íntegros, sin cambios, con atribución y sin cobro por esos materiales. Las traducciones requieren permiso. No se han integrado sus ítems aquí.',
  },
  {
    id: 'yfit',
    name: 'YFIT',
    domains: ['Condición física'],
    age: '6 a 18 años',
    minMonths: 72,
    maxMonths: 227,
    use: 'Referencia de condición física',
    source: 'https://doi.org/10.1016/j.jshs.2024.101012',
    evidence:
      'Consenso internacional informado por evidencia para seguimiento de condición física.',
    limits:
      'Consenso no equivale a baremos bolivianos. Revisar aplicabilidad y seguridad en altura antes de pruebas de esfuerzo.',
    resources: 'Dependen de la prueba seleccionada; documentar protocolo y equipo.',
    license: 'Verificar licencia de protocolos y material.',
  },
  {
    id: 'move',
    name: 'Move! (Finlandia)',
    domains: ['Condición física', 'Participación y bienestar'],
    age: 'Grados 5.º y 8.º del sistema finlandés',
    use: 'Modelo de seguimiento',
    source: 'https://www.oph.fi/en/move-0',
    evidence: 'Sistema nacional de seguimiento y devolución a estudiantes, familias y escuela.',
    limits: 'Modelo organizativo; sus referencias no se importan como normas locales.',
    resources: 'Retroalimentación comprensible y coordinación escolar.',
    license: 'Consultar derechos de cada material.',
  },
  {
    id: 'altura',
    name: 'Pruebas de campo en La Paz',
    domains: ['Condición física'],
    age: 'Población específica del estudio',
    use: 'Contexto local',
    source: 'https://pubmed.ncbi.nlm.nih.gov/7957154/',
    evidence: 'Investigación de validez de pruebas de campo a gran altura.',
    limits:
      'Estudio antiguo y muestra restringida; no aporta una corrección universal ni referencias para todo el alumnado.',
    resources: 'Registrar localidad, condiciones y protocolo.',
    license: 'Referencia bibliográfica.',
  },
]
export const ACTIVIDADES = [
  {
    domain: 'Motricidad gruesa',
    objective: 'Realizar desplazamientos con control y detenerse en la zona acordada.',
    activity:
      'Recorrer un circuito corto de conos caminando, cambiando dirección y deteniéndose. Observar una habilidad por turno.',
    support:
      'Mostrar el recorrido; ampliar espacios y permitir caminar o un desplazamiento accesible.',
    home: 'Recorrer un camino despejado en casa y detenerse en marcas acordadas, con acompañamiento.',
  },
  {
    domain: 'Motricidad fina',
    objective: 'Manipular objetos de uso escolar con el apoyo que necesita.',
    activity:
      'Trasladar objetos grandes entre recipientes y observar precisión y comodidad, sin competir por velocidad.',
    support: 'Ajustar tamaño y agarre; coordinar con el docente de aula.',
    home: 'Ordenar materiales grandes y seguros con acompañamiento.',
  },
  {
    domain: 'Equilibrio',
    objective: 'Mantener una postura o desplazamiento estable en una tarea accesible.',
    activity:
      'Seguir una línea ancha a nivel del suelo, con espacio para detenerse y apoyo disponible.',
    support: 'Permitir apoyo estable, mayor anchura o trabajo sentado según necesidades.',
    home: 'Practicar cambios de postura habituales en un espacio seguro; evitar superficies elevadas.',
  },
  {
    domain: 'Coordinación bilateral',
    objective: 'Coordinar ambos lados del cuerpo en una secuencia sencilla.',
    activity:
      'Repetir una secuencia de palmas y movimientos alternados, primero lenta y con demostración.',
    support: 'Reducir pasos, dar más tiempo y aceptar una forma accesible de participación.',
    home: 'Repetir juntos un juego de palmas elegido por el estudiante.',
  },
  {
    domain: 'Orientación espacial',
    objective: 'Seguir referencias espaciales en un recorrido conocido.',
    activity:
      'Desplazarse entre marcas cercanas usando delante, detrás y al lado; comprobar comprensión antes de evaluar.',
    support:
      'Usar señales visuales y un recorrido breve; separar comprensión verbal de ejecución motriz.',
    home: 'Ubicar objetos respecto a una silla: delante, detrás y al lado.',
  },
  {
    domain: 'Lateralidad',
    objective: 'Reconocer lados del cuerpo durante una actividad familiar.',
    activity:
      'Identificar y usar los lados del cuerpo con una marca visual, registrando preferencia sin imponer dominancia.',
    support: 'Aceptar la mano o pie elegido. No interpretar la preferencia como trastorno.',
    home: 'Juegos de imitación frente a frente, con tiempo para explorar.',
  },
  {
    domain: 'Condición física',
    objective: 'Participar en actividad accesible regulando el esfuerzo y comunicando malestar.',
    activity:
      'Juego de desplazamiento a ritmo elegido, con pausas disponibles. Respetar restricciones documentadas; detener ante dolor o malestar.',
    support:
      'Ajustar duración, recorrido y pausas; no iniciar pruebas máximas desde esta sugerencia.',
    home: 'Elegir una actividad recreativa accesible en familia y conversar sobre cómo se sintió.',
  },
  {
    domain: 'Participación y bienestar',
    objective: 'Participar en un juego acordado y comunicar si necesita ayuda o pausa.',
    activity: 'Juego cooperativo con roles claros y opción de observar antes de incorporarse.',
    support: 'Anticipar la secuencia, permitir pausas y distintas formas de comunicación.',
    home: 'Elegir juntos un juego agradable y escuchar qué facilitó o dificultó participar.',
  },
]
export const RUBRICA = [
  'Requiere apoyo frecuente',
  'Participa con apoyo',
  'Realiza la tarea acordada',
  'Aplica en otro contexto',
]
export const NOTA_RUBRICA =
  'Registro pedagógico propio, no prueba estandarizada ni diagnóstico. La última categoría requiere describir otro contexto observado.'
