/**
 * Hijos que el padre agrega solo, sin código del maestro (pedido del usuario,
 * 17-10-2026), y lo que practican: los aprendizajes fundamentales del Anexo 1
 * de la Estrategia Nacional de Fortalecimiento (Anexo 2 en Inicial), con tres
 * actividades en escalera por aprendizaje.
 *
 * Sin el maestro no hay marca de la Ruta de refuerzo: el padre elige cómo le
 * va a su hijo en ese aprendizaje, en sus palabras («le cuesta», «va
 * avanzando», «ya lo hace»), y eso decide el peldaño.
 *
 * Del menor se guarda lo mínimo: un nombre o apodo, el grado y el paralelo.
 * Nunca apellidos, RUDE ni fecha de nacimiento.
 */
import {
  APRENDIZAJES,
  AREAS_APRENDIZAJE,
  CARGAR_CURSO,
  CON_ACTIVIDADES,
} from './familiaAprendizajesIndice.js'

export const DEPARTAMENTOS_BOLIVIA = [
  'Chuquisaca',
  'La Paz',
  'Cochabamba',
  'Oruro',
  'Potosí',
  'Tarija',
  'Santa Cruz',
  'Beni',
  'Pando',
]

/** Cómo le va, dicho por el padre, y el peldaño que le toca. */
export const COMO_LE_VA = [
  { nivel: 'N', texto: 'Le cuesta', detalle: 'Todavía necesita ayuda', icono: '🌱' },
  { nivel: 'P', texto: 'Va avanzando', detalle: 'A veces le sale solo', icono: '🌿' },
  { nivel: 'L', texto: 'Ya lo hace', detalle: 'Quiere un reto', icono: '⭐' },
]

export const HIJO_VACIO = {
  apodo: '',
  nivel: 'Primaria',
  grado: '',
  paralelo: '',
  departamento: '',
  municipio: '',
  unidad_educativa: '',
  acepto: false,
}

const limpio = (s) =>
  String(s ?? '')
    .replace(/\s+/g, ' ')
    .trim()

/** Lo que falta o está mal en el formulario, por campo. Vacío si está bien. */
export function erroresHijo(f) {
  const e = {}
  if (!limpio(f.apodo)) e.apodo = 'Escribe su nombre o como le dicen en casa.'
  else if (limpio(f.apodo).length > 40) e.apodo = 'Muy largo: basta con el nombre o un apodo.'
  const g = Number(f.grado)
  if (!g) e.grado = 'Elige el curso.'
  else if (f.nivel === 'Inicial' && g > 2) e.grado = 'Inicial tiene 1.er y 2.° año.'
  if (!DEPARTAMENTOS_BOLIVIA.includes(f.departamento)) e.departamento = 'Elige el departamento.'
  if (limpio(f.municipio).length < 2) e.municipio = 'Escribe el municipio o la ciudad.'
  if (limpio(f.unidad_educativa).length < 3) e.unidad_educativa = 'Escribe el nombre del colegio.'
  if (limpio(f.paralelo).length > 3) e.paralelo = 'Solo la letra, por ejemplo A.'
  if (!f.acepto) e.acepto = 'Necesitamos tu permiso para guardar estos datos.'
  return e
}

/** La fila que va a la base: sin campos de más y con los textos limpios. */
export function filaHijo(f) {
  return {
    apodo: limpio(f.apodo),
    nivel: ['Inicial', 'Secundaria'].includes(f.nivel) ? f.nivel : 'Primaria',
    grado: Number(f.grado),
    paralelo: limpio(f.paralelo).toUpperCase(),
    departamento: f.departamento,
    municipio: limpio(f.municipio),
    unidad_educativa: limpio(f.unidad_educativa),
  }
}

const comparable = (s) =>
  limpio(s)
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/[^a-z0-9]+/g, ' ')
    .trim()

/**
 * El hijo que esta cuenta ya agregó y que parece el mismo del formulario:
 * mismo nombre, mismo curso y mismo colegio (sin importar tildes ni
 * mayúsculas). El paralelo no cuenta: es lo que más se escribe distinto.
 */
export function hijoRepetido(propios, f) {
  const nuevo = filaHijo(f)
  return (
    (propios ?? []).find(
      (h) =>
        comparable(h.apodo) === comparable(nuevo.apodo) &&
        h.nivel === nuevo.nivel &&
        Number(h.grado) === nuevo.grado &&
        comparable(h.unidad_educativa) === comparable(nuevo.unidad_educativa),
    ) ?? null
  )
}

const ORDINAL = { 1: '1.°', 2: '2.°', 3: '3.°', 4: '4.°', 5: '5.°', 6: '6.°' }
/** «3.° B de Primaria», «5.° A de Secundaria» o «1.er año de Inicial». */
export function cursoDelHijo(h) {
  if (h.nivel === 'Inicial') return `${h.grado === 1 ? '1.er' : '2.°'} año de Inicial`
  const nivel = h.nivel === 'Secundaria' ? 'Secundaria' : 'Primaria'
  return `${ORDINAL[h.grado] ?? h.grado}${h.paralelo ? ` ${h.paralelo}` : ''} de ${nivel}`
}

/** Los aprendizajes de su curso, por área, y si ya tienen actividades. */
export function aprendizajesDelHijo(h) {
  const suyos = APRENDIZAJES.filter((a) => a.nivel === h.nivel && a.grado === Number(h.grado))
  const con = new Set(CON_ACTIVIDADES)
  const areas = [...new Set(suyos.map((a) => a.area))]
  return areas.map((area) => ({
    area,
    nombre: AREAS_APRENDIZAJE[area],
    aprendizajes: suyos.filter((a) => a.area === area).map((a) => ({ ...a, listo: con.has(a.id) })),
  }))
}

export const aprendizajePorId = (id) => APRENDIZAJES.find((a) => a.id === id) ?? null

// Cada curso va en su propio archivo (~70 KB con los dibujos): se baja al abrir una actividad.
const DATOS = {}
const claveCurso = (a) => `${a.nivel.toLowerCase()}-${a.grado}`
/** Baja las actividades del curso de ese aprendizaje; sin id, las de todos los cursos. */
export async function cargarActividadesAprendizaje(id) {
  const claves = id ? [claveCurso(aprendizajePorId(id) ?? {})] : Object.keys(CARGAR_CURSO)
  for (const c of claves) {
    if (!CARGAR_CURSO[c]) continue
    Object.assign(DATOS, (await CARGAR_CURSO[c]()).ACTIVIDADES)
  }
  return DATOS
}

/** La actividad del peldaño, con la forma que usa la pantalla de la familia. */
export function actividadDeAprendizaje(id, nivel) {
  const a = DATOS[id]?.[nivel]
  if (!a) return null
  return {
    completa: true,
    nivel,
    materiales: [],
    explicar: [],
    practicar: [],
    ayuda: [],
    ...a,
  }
}

/**
 * El curso que sigue (dueño, 18-11-2026: «Pasar de curso»). 2.° de Inicial
 * pasa a 1.° de Primaria y 6.° de Primaria a 1.° de Secundaria. Después de 6.°
 * de Secundaria no hay siguiente.
 */
export function siguienteCurso(h) {
  const g = Number(h?.grado)
  if (h?.nivel === 'Inicial')
    return g >= 2 ? { nivel: 'Primaria', grado: 1 } : { nivel: 'Inicial', grado: 2 }
  if (h?.nivel === 'Primaria')
    return g >= 6 ? { nivel: 'Secundaria', grado: 1 } : { nivel: 'Primaria', grado: g + 1 }
  if (h?.nivel === 'Secundaria' && g < 6) return { nivel: 'Secundaria', grado: g + 1 }
  return null
}

/** Entre diciembre y marzo se ofrece pasar de curso con un botón a la vista. */
export const esTiempoDePasar = (fecha = new Date()) => {
  const m = fecha.getMonth()
  return m === 11 || m <= 2
}
