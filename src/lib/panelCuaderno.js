/**
 * Los filtros del tablero del Cuaderno (components/PanelCuaderno.jsx).
 */
export const GRUPOS = [
  { id: 'todo', etiqueta: 'Todo' },
  { id: 'clase', etiqueta: 'En clase' },
  { id: 'notas', etiqueta: 'Notas' },
  { id: 'estudiantes', etiqueta: 'Estudiantes' },
  { id: 'imprimir', etiqueta: 'Imprimir' },
]

const sinTildes = (s) =>
  String(s ?? '')
    .toLowerCase()
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')

/** Las herramientas que coinciden con el filtro y la búsqueda, las destacadas primero. */
export function filtrarHerramientas(herramientas, { grupo = 'todo', busqueda = '' } = {}) {
  const palabras = sinTildes(busqueda).split(/\s+/).filter(Boolean)
  return herramientas
    .filter((h) => !h.oculta)
    .filter((h) => grupo === 'todo' || h.grupo === grupo)
    .filter((h) => {
      if (!palabras.length) return true
      const texto = sinTildes(`${h.titulo} ${h.que} ${h.claves ?? ''}`)
      return palabras.every((p) => texto.includes(p))
    })
    .map((h, i) => ({ h, i }))
    .sort((a, b) => Number(Boolean(b.h.destacada)) - Number(Boolean(a.h.destacada)) || a.i - b.i)
    .map(({ h }) => h)
}


/** ¿La herramienta sigue «NUEVO»? Hasta su `nuevoHasta` (AAAA-MM-DD, la fecha local). */
const hoyISO = () => {
  const d = new Date()
  return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`
}
export const esNueva = (h, hoy = hoyISO()) => Boolean(h.nuevoHasta && hoy <= h.nuevoHasta)

/**
 * Las de todos los días, en este orden: a la vista hasta SEIS (25-12-2026).
 * POR QUÉ. Con tres botones grandes arriba (Pasar lista · Tareas · Evaluar)
 * quedaban diez tarjetas más debajo, y el dueño pidió (22-11-2026) «con
 * demasiadas opciones se atrofian o no pueden decidir». Lo que tiene algo
 * urgente (contador en rojo) o es propio de su curso (destacada) pasa primero.
 */
export const DIARIAS = ['ayuda', 'notas', 'evaluaciones', 'estudiantes', 'ficha', 'ausencias', 'cuaderno']
export const A_LA_VISTA = 6

/** Las tarjetas que se ven sin tocar «Más herramientas». */
export function tarjetasALaVista(herramientas) {
  const peso = (h) => (h.contadorAlerta ? 0 : h.destacada ? 1 : 2)
  const orden = (h) => (DIARIAS.includes(h.id) ? DIARIAS.indexOf(h.id) : DIARIAS.length)
  return filtrarHerramientas(herramientas)
    .filter((h) => !h.principal && (DIARIAS.includes(h.id) || h.destacada || h.contadorAlerta))
    .sort((a, b) => peso(a) - peso(b) || orden(a) - orden(b))
    .slice(0, A_LA_VISTA)
}
