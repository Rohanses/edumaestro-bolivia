import { NORMA } from '../normaVigente.js'
/**
 * POA DEL COLEGIO (29-12-2026). Paso a paso para que el director arme el Plan
 * Operativo Anual de su unidad educativa y lo comparta con sus maestros.
 *
 * Lo que pide la norma (RM 0001/2026, Art. 5 I a): el POA articula la gestión
 * ADMINISTRATIVA, PEDAGÓGICA y SOCIOCOMUNITARIA; parte de un DIAGNÓSTICO
 * integral; fija OBJETIVOS, ACCIONES, MECANISMOS DE PARTICIPACIÓN y SEGUIMIENTO
 * Y EVALUACIÓN; PRIORIZA escritura, comprensión lectora y pensamiento
 * lógico-matemático en todos los niveles y áreas; e INCLUYE acciones de
 * contingencia de riesgos. Lo elabora el director con la comunidad educativa.
 * Además: sólo se autorizan actividades extracurriculares que estén en el POA
 * (Art. 53), los viajes de estudio piden un plan programado en el POA (Art.
 * 48 II), la evaluación institucional se hace sobre el POA y el PDC (Art. 61) y
 * el POA con su cronograma es con lo que se evalúa al director (Disp. Final 7.ª).
 * Por eso cada paso del asistente es uno de esos componentes, y el cronograma
 * sale de las fechas de las acciones.
 *
 * La RM de 2027 todavía no salió: se sigue la de 2026 (regla del dueño: la
 * norma más actual primero).
 *
 * SIN BASE DE DATOS a propósito: lo del colegio entero espera el plan de datos
 * por colegio. El borrador vive en el aparato (localStorage, por cuenta) y se
 * puede bajar una copia. El objetivo llega a los maestros por un ENLACE cuyo
 * contenido va después del «#»: el navegador no lo manda al servidor, así que
 * no pasa por la base ni por los registros de Hostinger.
 */

export const GESTION_POR_DEFECTO = 2027

/**
 * Abierto a todas las cuentas de maestro desde el 29-12-2026 (sí del dueño:
 * «abrir el POA a los directores»). Con `false` vuelve a ser sólo del
 * administrador; el enlace del maestro (/poa/recibir) funciona igual.
 */
export const POA_ABIERTO = true

export const AMBITOS = [
  { valor: 'pedagogico', etiqueta: 'Pedagógico' },
  { valor: 'administrativo', etiqueta: 'Administrativo' },
  { valor: 'sociocomunitario', etiqueta: 'Sociocomunitario' },
]
export const etiquetaAmbito = (v) => AMBITOS.find((a) => a.valor === v)?.etiqueta ?? ''

export const MESES = [
  'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
  'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre',
]

export const NIVELES = ['Inicial', 'Primaria', 'Secundaria']

/** Las tres prioridades que el Art. 5 manda a TODOS los niveles y áreas. */
export const PRIORIDADES = [
  { valor: 'lectura', etiqueta: 'Comprensión lectora', enFrase: 'la comprensión lectora' },
  { valor: 'escritura', etiqueta: 'Escritura', enFrase: 'la escritura' },
  { valor: 'matematica', etiqueta: 'Pensamiento lógico-matemático', enFrase: 'el pensamiento lógico-matemático' },
]

export const ACTORES = [
  'Maestras y maestros',
  'Junta Escolar de Padres y Madres de Familia',
  'Consejo Educativo Social Comunitario',
  'Gobierno Estudiantil',
  'Madres, padres y tutores',
  'Gobierno municipal o autoridades locales',
]

/**
 * Acciones listas para sumar: cubren las tres prioridades del Art. 5, la
 * participación y el cierre del Art. 61. El director las edita; son un punto
 * de partida, no un POA hecho.
 */
export const ACCIONES_SUGERIDAS = [
  {
    accion: 'Elaboración del POA con maestros, Junta Escolar y Gobierno Estudiantil',
    ambito: 'administrativo', responsable: 'Dirección', desde: 1, hasta: 1, evento: true,
    indicador: 'POA aprobado y socializado',
  },
  {
    accion: 'Diagnóstico de lectura, escritura y matemática de cada estudiante al iniciar la gestión',
    ambito: 'pedagogico', responsable: 'Maestros de cada curso', desde: 2, hasta: 3,
    indicador: 'Todos los cursos con diagnóstico registrado',
  },
  {
    accion: '15 minutos diarios de lectura en todos los cursos y áreas',
    ambito: 'pedagogico', responsable: 'Dirección y maestros', desde: 2, hasta: 11,
    indicador: 'Cursos que cumplen la lectura diaria',
  },
  {
    accion: 'Producción de textos por trimestre (cartas, cuentos, informes) con exposición',
    ambito: 'pedagogico', responsable: 'Maestros de Comunicación y Lenguajes', desde: 3, hasta: 10,
    indicador: 'Un texto revisado por estudiante cada trimestre',
  },
  {
    accion: 'Olimpiada o feria interna de matemática y razonamiento lógico',
    ambito: 'pedagogico', responsable: 'Maestros de Matemática', desde: 8, hasta: 8, evento: true,
    indicador: 'Participación de todos los cursos',
  },
  {
    accion: 'Grupos de nivelación para estudiantes con logro inicial',
    ambito: 'pedagogico', responsable: 'Maestros de cada curso', desde: 3, hasta: 11,
    indicador: 'Estudiantes que pasan a «en proceso» o «logrado»',
  },
  {
    accion: 'Revisión mensual de PDC y Cuaderno Pedagógico con cada maestro',
    ambito: 'administrativo', responsable: 'Dirección', desde: 2, hasta: 11,
    indicador: 'PDC entregados a tiempo',
  },
  {
    accion: 'Mantenimiento de aulas, baños y patio antes de cada trimestre',
    ambito: 'administrativo', responsable: 'Dirección y Junta Escolar', desde: 1, hasta: 9,
  },
  {
    accion: 'Reunión trimestral con la Junta Escolar y las familias para mostrar avances',
    ambito: 'sociocomunitario', responsable: 'Dirección', desde: 4, hasta: 11, evento: true,
    indicador: 'Asistencia de familias a cada reunión',
  },
  {
    accion: 'Taller para familias: cómo acompañar la lectura y las tareas en casa',
    ambito: 'sociocomunitario', responsable: 'Dirección y maestros', desde: 3, hasta: 3, evento: true,
  },
  {
    accion: 'Acuerdos de convivencia por curso, elaborados con los estudiantes',
    ambito: 'sociocomunitario', responsable: 'Maestros y Gobierno Estudiantil', desde: 2, hasta: 2,
  },
  {
    accion: `Evaluación institucional y rendición de cuentas de la gestión (${NORMA.rm}, Art. 61)`,
    ambito: 'administrativo', responsable: 'Dirección con la comunidad educativa', desde: 12, hasta: 12, evento: true,
    indicador: 'Informe de cumplimiento del POA',
  },
]

/** Los riesgos que la misma RM nombra (Art. 4 II) más los de la escuela. */
export const RIESGOS_SUGERIDOS = [
  {
    riesgo: 'Lluvias, granizo o inundaciones',
    prevencion: 'Revisar techos y desagües; tener lista la comunicación con las familias',
    respuesta: 'Suspender o adecuar el horario con aviso de la Dirección Distrital; tareas para casa',
    responsable: 'Dirección',
  },
  {
    riesgo: 'Heladas o frío intenso',
    prevencion: 'Coordinar con la Dirección Distrital el horario de invierno',
    respuesta: 'Aplicar el horario adecuado y el descanso pedagógico que se disponga',
    responsable: 'Dirección',
  },
  {
    riesgo: 'Incendios forestales o humo',
    prevencion: 'Plan de evacuación señalizado y simulacro por trimestre',
    respuesta: 'Clases en ambientes cerrados o a distancia mientras dure el humo',
    responsable: 'Comisión de gestión de riesgos',
  },
  {
    riesgo: 'Enfermedades o brotes (gripe, dengue, otros)',
    prevencion: 'Lavado de manos, ventilación y control de vectores con el centro de salud',
    respuesta: 'Aviso inmediato a las familias y al centro de salud; seguir la orden sanitaria',
    responsable: 'Dirección y centro de salud',
  },
  {
    riesgo: 'Conflictos sociales o bloqueos',
    prevencion: 'Grupo de WhatsApp de familias al día y tareas preparadas',
    respuesta: 'Clases a distancia o recuperación de días según lo que disponga el distrito',
    responsable: 'Dirección y maestros',
  },
  {
    riesgo: 'Sismo',
    prevencion: 'Simulacro de evacuación y puntos seguros señalizados',
    respuesta: 'Evacuación ordenada y entrega de estudiantes solo a sus responsables',
    responsable: 'Comisión de gestión de riesgos',
  },
]

export function poaVacio(gestion = GESTION_POR_DEFECTO) {
  return {
    v: 1,
    gestion,
    colegio: { nombre: '', sie: '', distrito: '', director: '', niveles: [], estudiantes: '', maestros: '' },
    diagnostico: {
      pedagogico: '',
      administrativo: '',
      sociocomunitario: '',
      fortalezas: '',
      prioridades: PRIORIDADES.map((p) => p.valor),
    },
    objetivo: '',
    especificos: { pedagogico: '', administrativo: '', sociocomunitario: '' },
    acciones: [],
    participacion: { actores: [ACTORES[0], ACTORES[1]], como: '' },
    riesgos: [],
    seguimiento: {
      trimestral: true,
      cierre: true,
      detalle: '',
    },
  }
}

let contador = 0
export const nuevoId = () => `${Date.now().toString(36)}${(contador++).toString(36)}`

export const accionVacia = () => ({
  id: nuevoId(), accion: '', ambito: 'pedagogico', responsable: '', desde: 2, hasta: 2,
  recursos: '', indicador: '', evento: false,
})
export const riesgoVacio = () => ({ id: nuevoId(), riesgo: '', prevencion: '', respuesta: '', responsable: '' })

const listaNatural = (xs) =>
  xs.length <= 1 ? xs.join('') : `${xs.slice(0, -1).join(', ')} y ${xs[xs.length - 1]}`

/**
 * Un objetivo general armado con lo que el director ya respondió: QUÉ se
 * fortalece (las prioridades del Art. 5), en QUIÉNES (los niveles), CÓMO (las
 * tres gestiones con la comunidad) y PARA QUÉ (los logros de aprendizaje). Es
 * un borrador: el director lo cambia a su gusto.
 */
export function armarObjetivo(poa) {
  const prioridades = PRIORIDADES.filter((p) => poa.diagnostico.prioridades.includes(p.valor)).map(
    (p) => p.enFrase,
  )
  const que = prioridades.length ? listaNatural(prioridades) : 'los aprendizajes fundamentales'
  const niveles = poa.colegio.niveles.length ? `de ${listaNatural(poa.colegio.niveles)}` : ''
  const colegio = poa.colegio.nombre.trim() ? ` de la Unidad Educativa ${poa.colegio.nombre.trim()}` : ''
  return (
    `Fortalecer ${que} de las y los estudiantes ${niveles}${colegio}, ` +
    'mediante acciones pedagógicas, administrativas y sociocomunitarias planificadas con la ' +
    'participación de la comunidad educativa, para mejorar los logros de aprendizaje y la ' +
    `convivencia durante la gestión ${poa.gestion}.`
  )
    .replace(/\s+,/g, ',')
    .replace(/\s{2,}/g, ' ')
}

/** Qué le falta a cada paso. Sólo avisa: el director puede seguir igual. */
export function faltantes(poa) {
  const f = []
  if (!poa.colegio.nombre.trim()) f.push('el nombre de la unidad educativa')
  if (!poa.diagnostico.pedagogico.trim()) f.push('el diagnóstico pedagógico')
  if (!poa.objetivo.trim()) f.push('el objetivo general')
  if (!poa.acciones.some((a) => a.accion.trim())) f.push('al menos una acción')
  const ambitosConAccion = new Set(poa.acciones.filter((a) => a.accion.trim()).map((a) => a.ambito))
  for (const a of AMBITOS) if (!ambitosConAccion.has(a.valor)) f.push(`una acción ${a.etiqueta.toLowerCase()}`)
  if (!poa.riesgos.some((r) => r.riesgo.trim())) f.push('las acciones de contingencia de riesgos')
  if (!poa.participacion.actores.length) f.push('quiénes participan')
  return f
}

/** Las acciones ordenadas por mes de inicio: es el cronograma de la Disp. Final 7.ª. */
export const cronograma = (poa) =>
  poa.acciones
    .filter((a) => a.accion.trim())
    .slice()
    .sort((a, b) => a.desde - b.desde || a.hasta - b.hasta)

export const textoMeses = (a) =>
  a.desde === a.hasta ? MESES[a.desde - 1] : `${MESES[a.desde - 1]} a ${MESES[a.hasta - 1]}`

// --- Guardado en el aparato -------------------------------------------------

const claveBorrador = (userId) => `poa:borrador:${userId}`
const claveDelColegio = (userId) => `poa:delColegio:${userId}`

function leer(clave) {
  try {
    return JSON.parse(localStorage.getItem(clave) ?? 'null')
  } catch {
    return null
  }
}

/** Mezcla con un POA vacío para que un borrador viejo no rompa la pantalla. */
export function normalizar(dato) {
  const base = poaVacio(dato?.gestion ?? GESTION_POR_DEFECTO)
  if (!dato || typeof dato !== 'object') return base
  return {
    ...base,
    ...dato,
    colegio: { ...base.colegio, ...(dato.colegio ?? {}) },
    diagnostico: { ...base.diagnostico, ...(dato.diagnostico ?? {}) },
    especificos: { ...base.especificos, ...(dato.especificos ?? {}) },
    participacion: { ...base.participacion, ...(dato.participacion ?? {}) },
    seguimiento: { ...base.seguimiento, ...(dato.seguimiento ?? {}) },
    acciones: Array.isArray(dato.acciones) ? dato.acciones.map((a) => ({ ...accionVacia(), ...a })) : [],
    riesgos: Array.isArray(dato.riesgos) ? dato.riesgos.map((r) => ({ ...riesgoVacio(), ...r })) : [],
  }
}

export const leerBorrador = (userId) => {
  const b = leer(claveBorrador(userId))
  return b ? normalizar(b) : null
}
export const guardarBorrador = (userId, poa) =>
  localStorage.setItem(claveBorrador(userId), JSON.stringify(poa))
export const borrarBorrador = (userId) => localStorage.removeItem(claveBorrador(userId))

// --- Lo que recibe el maestro -----------------------------------------------

/**
 * Lo que viaja en el enlace: el objetivo y los eventos del POA (para las
 * clases extra, Art. 53). Nada de estudiantes ni del diagnóstico.
 */
export function paraMaestros(poa) {
  return {
    v: 1,
    g: poa.gestion,
    c: poa.colegio.nombre.trim(),
    o: poa.objetivo.trim(),
    e: cronograma(poa)
      .filter((a) => a.evento)
      .slice(0, 20)
      .map((a) => ({ n: a.accion.trim().slice(0, 140), d: a.desde, h: a.hasta })),
  }
}

const aBase64Url = (texto) => {
  const bytes = new TextEncoder().encode(texto)
  let bin = ''
  for (const b of bytes) bin += String.fromCharCode(b)
  return btoa(bin).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '')
}
const deBase64Url = (s) => {
  const bin = atob(s.replace(/-/g, '+').replace(/_/g, '/'))
  return new TextDecoder().decode(Uint8Array.from(bin, (c) => c.charCodeAt(0)))
}

export function enlaceParaMaestros(poa, origen = 'https://pdcfaster.com') {
  return `${origen}/poa/recibir#${aBase64Url(JSON.stringify(paraMaestros(poa)))}`
}

/** Lee lo que vino en el enlace; null si está roto o no trae objetivo. */
export function leerEnlace(hash) {
  try {
    const d = JSON.parse(deBase64Url(String(hash || '').replace(/^#/, '')))
    if (!d || typeof d.o !== 'string' || !d.o.trim()) return null
    return {
      gestion: Number(d.g) || GESTION_POR_DEFECTO,
      colegio: String(d.c ?? '').slice(0, 160),
      objetivo: d.o.slice(0, 1500),
      eventos: (Array.isArray(d.e) ? d.e : [])
        .slice(0, 20)
        .map((e) => ({
          nombre: String(e?.n ?? '').slice(0, 140),
          desde: Math.min(12, Math.max(1, Number(e?.d) || 1)),
          hasta: Math.min(12, Math.max(1, Number(e?.h) || Number(e?.d) || 1)),
        }))
        .filter((e) => e.nombre),
    }
  } catch {
    return null
  }
}

export function mensajeWhatsApp(poa, enlace) {
  const colegio = poa.colegio.nombre.trim() ? ` de la U.E. ${poa.colegio.nombre.trim()}` : ''
  return (
    `Colegas${colegio}: este es el objetivo del POA ${poa.gestion}.\n\n` +
    `«${poa.objetivo.trim()}»\n\n` +
    'Toquen este enlace para que PDCFaster lo ponga solo en sus planificaciones ' +
    `y les muestre los eventos del POA:\n${enlace}`
  )
}

/**
 * Sin sesión, el enlace se guarda «pendiente» y lo adopta la primera cuenta que
 * entre en este aparato: si no, el maestro que abre el enlace sin haber entrado
 * lo perdía en el paso por /login (que no conserva el «#»).
 */
const PENDIENTE = 'pendiente'
export function leerDelColegio(userId) {
  const propio = leer(claveDelColegio(userId || PENDIENTE))
  if (propio || !userId) return propio
  const pendiente = leer(claveDelColegio(PENDIENTE))
  if (!pendiente) return null
  localStorage.setItem(claveDelColegio(userId), JSON.stringify(pendiente))
  localStorage.removeItem(claveDelColegio(PENDIENTE))
  return pendiente
}
export const guardarDelColegio = (userId, recibido) =>
  localStorage.setItem(
    claveDelColegio(userId || PENDIENTE),
    JSON.stringify({ ...recibido, recibido: Date.now() }),
  )
export const olvidarDelColegio = (userId) => localStorage.removeItem(claveDelColegio(userId || PENDIENTE))

/**
 * El objetivo que va en un PDC nuevo: el del colegio, sólo si es de la gestión
 * del año en curso o la siguiente (en enero se planifica la que empieza).
 */
export function objetivoParaPdc(userId, hoy = new Date()) {
  const d = leerDelColegio(userId)
  if (!d?.objetivo) return ''
  const anio = hoy.getFullYear()
  return d.gestion === anio || d.gestion === anio + 1 ? d.objetivo : ''
}
