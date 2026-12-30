/**
 * Unidad integrada del trimestre (función 5 de «¿Para qué me sirve?»): dos o
 * tres áreas de Secundaria trabajan un mismo fenómeno local, cada una desde
 * sus contenidos, y lo cierran con un producto común.
 *
 * No es una sección nueva del PDC: entra como una línea en la Producción de la
 * primera semana de cada área («desde esta área aporta …»), igual que el mini
 * proyecto entra en la última. Art. 5 de la RM 0001/2026 deja las actividades
 * de toda la unidad educativa en el POA, así que la línea dice «articulada con»
 * las otras áreas y no promete nada que el PDC de otro maestro no tenga.
 *
 * En Secundaria cada maestro suele planificar UNA área, así que la unidad viene
 * también como hoja para compartir con los colegas de las otras áreas
 * (fichaUnidadIntegradaPdf.js): sin ella, «integrada» quedaría en el papel.
 */

export const MARCA_UNIDAD = 'Unidad integrada del trimestre'

// Clave de cada área por su nombre (sin tildes, en minúsculas). Anclado donde
// hace falta: «educacion fisica» no es Física.
const CLAVES = [
  ['matematica', /^matematica/],
  ['fisica', /^fisica/],
  ['quimica', /^quimica/],
  ['biologia', /^biologia|^ciencias naturales/],
  ['sociales', /^ciencias sociales/],
  ['comunicacion', /^comunicacion|^lengua castellana|^lengua originaria/],
  ['tecnica', /^tecnica/],
  ['artes', /^artes/],
  ['valores', /^valores/],
  ['cosmovisiones', /^cosmovisiones/],
]

const sinTildes = (s) =>
  String(s ?? '')
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .toLowerCase()
    .trim()

export const NOMBRE_AREA = {
  matematica: 'Matemática',
  fisica: 'Física',
  quimica: 'Química',
  biologia: 'Biología-Geografía',
  sociales: 'Ciencias Sociales',
  comunicacion: 'Comunicación y Lenguajes',
  tecnica: 'Técnica Tecnológica',
  artes: 'Artes Plásticas y Visuales',
  valores: 'Valores, Espiritualidades y Religiones',
  cosmovisiones: 'Cosmovisiones, Filosofía y Psicología',
}

export function claveDeArea(area) {
  const a = sinTildes(area)
  return CLAVES.find(([, re]) => re.test(a))?.[0] ?? null
}

const F = (id, titulo, pregunta, producto, aportes) => ({ id, titulo, pregunta, producto, aportes })

/** Fenómenos de Bolivia que piden varias áreas a la vez. Cada aporte, una oración. */
export const FENOMENOS = [
  F(
    'agua',
    'El agua de nuestra comunidad',
    '¿De dónde viene el agua que tomamos, cuánta usamos y cómo cuidarla?',
    'un informe con mapa, datos y propuestas para la junta vecinal',
    {
      matematica:
        'mide el consumo de agua de las familias del curso y lo muestra en tablas, gráficos y promedios',
      fisica:
        'estudia la presión y el caudal de la red o del tanque elevado y calcula cuánto se pierde en una fuga',
      quimica: 'analiza muestras de agua (pH, dureza, turbidez) y explica cómo se potabiliza',
      biologia: 'ubica la cuenca y las fuentes de agua de la zona y su relación con el ecosistema',
      sociales:
        'investiga quién gestiona el agua en la comunidad y los conflictos por el agua en Bolivia',
      comunicacion: 'redacta el informe y la carta a la junta vecinal con las propuestas',
    },
  ),
  F(
    'energia',
    'La energía que mueve Bolivia',
    '¿De dónde sale la electricidad y el gas que usamos y qué energías tiene el país?',
    'una feria o exposición «Energía en Bolivia» con maquetas y datos',
    {
      matematica: 'compara facturas y consumo con porcentajes, funciones y gráficos',
      fisica:
        'explica cómo se genera electricidad (hidroeléctrica, solar, eólica) y calcula consumos en kWh',
      quimica: 'estudia el gas natural y el litio del salar de Uyuni: combustión y baterías',
      biologia: 'evalúa el impacto ambiental de cada fuente de energía',
      sociales: 'revisa la historia del gas y del litio en la economía boliviana',
      tecnica: 'arma un circuito o un pequeño panel demostrativo para la exposición',
    },
  ),
  F(
    'alimentos',
    'Los alimentos de la feria',
    '¿Qué comemos, de dónde viene y cuánto nos cuesta alimentarnos bien?',
    'una guía de alimentación sana y barata con productos de la región',
    {
      matematica:
        'registra precios de la feria, calcula variaciones y arma un presupuesto familiar',
      quimica:
        'identifica nutrientes (carbohidratos, proteínas, grasas) y aditivos en las etiquetas',
      biologia: 'estudia la nutrición y los cultivos andinos y amazónicos (quinua, papa, castaña)',
      sociales: 'investiga la producción, el comercio y la soberanía alimentaria',
      comunicacion: 'redacta y diseña la guía y entrevistas a productores o vendedores',
      fisica: 'compara la energía de los alimentos con la que gasta el cuerpo al moverse',
    },
  ),
  F(
    'clima',
    'El clima y las heladas, sequías e inundaciones',
    '¿Cómo cambia el clima en nuestra región y cómo nos afecta?',
    'un boletín del clima local con registros del curso y recomendaciones',
    {
      matematica: 'registra temperaturas y lluvias, calcula promedios y extremos y los grafica',
      fisica:
        'explica el calor, la presión atmosférica y por qué hiela más en las noches despejadas',
      quimica: 'estudia los gases de efecto invernadero y la quema de chaqueos',
      biologia: 'relaciona el clima con los pisos ecológicos, los cultivos y la biodiversidad',
      sociales:
        'investiga cómo afectan los desastres a las comunidades y qué hace la gestión de riesgos',
      comunicacion: 'redacta el boletín y lo presenta en la radio o el periódico mural',
    },
  ),
  F(
    'transporte',
    'Movernos por la ciudad o el municipio',
    '¿Cómo nos movemos, cuánto tardamos, cuánto cuesta y qué tan seguro es?',
    'una propuesta de mejora vial o de transporte para la zona del colegio',
    {
      matematica:
        'mide tiempos y distancias de los recorridos del curso y calcula velocidades medias y costos',
      fisica: 'estudia la velocidad, el frenado y por qué el cinturón y los límites salvan vidas',
      quimica: 'analiza los gases del escape y la calidad del aire en las horas punta',
      sociales: 'investiga la planificación urbana y la historia del transporte de la ciudad',
      comunicacion: 'prepara la propuesta escrita y la presenta ante la dirección o el municipio',
      tecnica: 'dibuja un plano o maqueta de la zona con la mejora propuesta',
    },
  ),
  F(
    'residuos',
    'La basura de nuestro barrio',
    '¿Cuánta basura producimos, a dónde va y qué podemos aprovechar?',
    'una campaña de separación y un punto de reciclaje en el colegio',
    {
      matematica:
        'pesa y clasifica los residuos del colegio durante una semana y proyecta cuánto suman al año',
      quimica: 'estudia los plásticos, su degradación y el compostaje de residuos orgánicos',
      biologia: 'investiga el efecto de los residuos en suelos, ríos y animales',
      sociales:
        'revisa cómo se recoge la basura en el municipio y las leyes de gestión de residuos',
      artes: 'diseña los afiches de la campaña y piezas con material reciclado',
      comunicacion: 'escribe los mensajes de la campaña y la presenta a otros cursos',
    },
  ),
  F(
    'salud',
    'La salud de nuestra comunidad',
    '¿Qué enfermedades son comunes en la zona y cómo se previenen?',
    'una feria de salud con stands del curso para las familias',
    {
      matematica: 'hace una encuesta de hábitos en el curso y presenta frecuencias y porcentajes',
      quimica: 'explica cómo actúan los desinfectantes, los medicamentos y la rehidratación oral',
      biologia:
        'estudia el sistema inmune, las vacunas y las enfermedades de la región (dengue, Chagas)',
      sociales: 'investiga los servicios de salud del municipio y el SUS',
      comunicacion: 'prepara los textos de los stands y entrevista a personal de salud',
      valores: 'reflexiona sobre el cuidado de uno mismo y de los demás',
    },
  ),
  F(
    'identidad',
    'La historia y la cultura de nuestro pueblo',
    '¿Qué nos cuentan los mayores, las fiestas y los lugares de nuestra comunidad?',
    'un museo o una revista del curso sobre la historia local',
    {
      sociales: 'reconstruye la historia de la comunidad con entrevistas y documentos',
      comunicacion: 'recoge relatos orales, los escribe y edita la revista',
      artes: 'registra con dibujos o fotos los textiles, la arquitectura y las fiestas',
      matematica: 'estudia la geometría de los tejidos y los diseños tradicionales',
      cosmovisiones: 'analiza los saberes y la cosmovisión de los pueblos de la región',
      valores: 'reflexiona sobre el respeto a la diversidad cultural',
    },
  ),
]

/**
 * Fenómenos que puede tomar este PDC: los que tienen aporte para al menos un
 * área del PDC, primero los que cubren más áreas. Sólo Secundaria.
 */
export function unidadesParaPdc(areas, { nivel } = {}) {
  if (!/secundaria/i.test(String(nivel ?? ''))) return []
  const claves = [...new Set((areas ?? []).map((a) => claveDeArea(a?.area)).filter(Boolean))]
  if (!claves.length) return []
  return FENOMENOS.map((f, i) => ({ f, n: claves.filter((c) => f.aportes[c]).length, i }))
    .filter((x) => x.n > 0)
    .sort((a, b) => b.n - a.n || a.i - b.i)
    .map((x) => x.f)
}

/** Las otras áreas que trabajan el fenómeno, para nombrarlas en la línea. */
export function otrasAreas(fenomeno, clave) {
  return Object.keys(fenomeno.aportes)
    .filter((c) => c !== clave)
    .map((c) => NOMBRE_AREA[c])
}

export function lineaUnidad(fenomeno, clave) {
  const otras = otrasAreas(fenomeno, clave).slice(0, 2)
  return (
    `${MARCA_UNIDAD}, articulada con ${otras.join(' y ')}: «${fenomeno.titulo}». ` +
    `${fenomeno.pregunta} Desde esta área se ${fenomeno.aportes[clave]}. ` +
    `Producto común: ${fenomeno.producto}.`
  )
}

const indicePrimera = (areaObj) => (areaObj?.semanas ?? []).findIndex((s) => s?.secuencia)

export function puedeLlevarUnidad(areaObj) {
  if (!claveDeArea(areaObj?.area) || indicePrimera(areaObj) < 0) return false
  return !(areaObj.semanas ?? []).some((s) =>
    String(s?.secuencia?.produccion?.texto ?? '').includes(MARCA_UNIDAD),
  )
}

/**
 * Suma la línea a la Producción de la primera semana con plan, si el área
 * tiene aporte en el fenómeno elegido; si no, deja el área como está.
 */
export function agregarUnidadIntegrada(areaObj, { fenomenoId } = {}) {
  const fenomeno = FENOMENOS.find((f) => f.id === fenomenoId)
  const clave = claveDeArea(areaObj?.area)
  if (!fenomeno || !clave || !fenomeno.aportes[clave] || !puedeLlevarUnidad(areaObj)) return areaObj
  const idx = indicePrimera(areaObj)
  const linea = lineaUnidad(fenomeno, clave)
  return {
    ...areaObj,
    semanas: areaObj.semanas.map((s, i) => {
      if (i !== idx) return s
      const previo = String(s.secuencia.produccion?.texto ?? '').trim()
      return {
        ...s,
        secuencia: {
          ...s.secuencia,
          produccion: { ...s.secuencia.produccion, texto: previo ? `${previo}\n${linea}` : linea },
        },
      }
    }),
  }
}
