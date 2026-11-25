import { periodoActual, rangosPorDefecto } from './calendarioEscolar.js'
/**
 * «Nuevo PDC» con preguntas, una por pantalla (dueño, 21-11-2026: «que
 * seleccione el botón, luego le pregunte los datos necesarios, luego lo
 * siguiente, y así vaya respondiendo»). El formulario de una sola pantalla
 * sigue existiendo para quien lo prefiera y para lo que el asistente no
 * pregunta (BTH, CEA, fechas, carga horaria): ver NuevoPDC.jsx.
 *
 * Qué se pregunta depende de quién es. Lo que la app ya sabe NO se vuelve a
 * preguntar: el formato y los datos del encabezado sólo la primera vez.
 */
export const CLAVE_FORMULARIO = 'edumaestro:pdc-formulario'

export function pasosDelAsistente({
  conCuaderno = false,
  primeraVez = false,
  variosFormatos = false,
  faltanDatos = false,
} = {}) {
  return [
    conCuaderno && 'destino',
    'nivel',
    'areas',
    'grado',
    'pdc',
    primeraVez && variosFormatos && 'formato',
    faltanDatos && 'datos',
  ].filter(Boolean)
}

/**
 * A qué pregunta ir, siguiendo la pregunta por su NOMBRE y no por su número.
 *
 * Las preguntas cambian mientras la maestra contesta: «¿Para quién es este
 * PDC?» aparece recién cuando llega su cuaderno de la cuenta, que en un
 * celular lento tarda, y «datos» o «formato» desaparecen cuando llega el
 * perfil. Seguirla por número la movía de pregunta sin tocar nada y al final
 * quedaba «Elige arriba para quién es…» sin un «arriba» al que ir (24-11-2026,
 * E2E). Por nombre se queda donde está.
 *
 * `actual` es `{ nombre, i }` (o `null` al empezar): si su pregunta ya no
 * existe, se queda en el mismo lugar —nunca vuelve al principio—.
 */
export function indicePregunta(pasos, actual) {
  const tope = pasos.length - 1
  const i = actual ? pasos.indexOf(actual.nombre) : 0
  if (i >= 0) return i
  return Math.min(Math.max(0, actual.i ?? 0), tope)
}

/**
 * - `destino`: índice pedido (el de PreguntasPDC: anterior, siguiente…).
 * - `volverAlFinal`: si se fue a una pregunta que faltaba al armar, al
 *   contestarla vuelve directo a la última en vez de recorrer todo otra vez.
 * Devuelve la nueva `{ nombre, i }`.
 */
export function moverPregunta(pasos, actual, destino, volverAlFinal = false) {
  const aqui = indicePregunta(pasos, actual)
  const tope = pasos.length - 1
  const i = volverAlFinal && destino > aqui ? tope : Math.min(Math.max(0, destino), tope)
  return { nombre: pasos[i], i }
}

/**
 * La pregunta que falta contestar antes de armar, si alguna apareció detrás
 * de la maestra (hoy sólo «para quién es»). `null` si no falta nada.
 */
export function preguntaQueFalta(pasos, datos) {
  if (pasos.includes('destino') && !datos?.destino) return 'destino'
  return null
}

/** Si «Nuevo PDC» abre con preguntas o con el formulario de siempre. */
export function abrirConPreguntas({ prefiereFormulario, hayBorrador, guiaActiva }) {
  // Un borrador o un «siguiente PDC» ya traen todo respondido; la guía en vivo
  // señala los campos del formulario.
  return !prefiereFormulario && !hayBorrador && !guiaActiva
}

export function prefiereFormulario() {
  try {
    return localStorage.getItem(CLAVE_FORMULARIO) === '1'
  } catch {
    return false
  }
}

export function recordarFormulario(si) {
  try {
    if (si) localStorage.setItem(CLAVE_FORMULARIO, '1')
    else localStorage.removeItem(CLAVE_FORMULARIO)
  } catch {
    /* sin almacenamiento: sólo vale para esta vez */
  }
}

/** «1.er», «2.º», «3.er» trimestre, como lo dice el maestro. */
export const ordinalTrimestre = (t) => ({ 1: '1.er', 2: '2.º', 3: '3.er' })[Number(t)] ?? `${t}.º`

/**
 * El trimestre en que estamos según el calendario oficial (calendarioEscolar.js).
 * Antes «Nuevo PDC» abría siempre en el 1.er trimestre: en noviembre la maestra
 * nueva tenía que acordarse de cambiarlo o salía un PDC del trimestre equivocado.
 */
export function trimestreDeHoy(hoy = new Date()) {
  const id = periodoActual(
    [{ id: 'trimestre-1' }, { id: 'trimestre-2' }, { id: 'trimestre-3' }],
    rangosPorDefecto('regular', hoy.getFullYear()),
    hoy,
  )
  return Number(String(id).slice(-1)) || 1
}
