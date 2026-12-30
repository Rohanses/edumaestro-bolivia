import { claseQueToca } from './ordenInicio.js'

/**
 * El Inicio como conversación con el búho (29-12-2026): él saluda, cuenta en
 * una línea lo que más importa hoy y pregunta «¿Qué necesitas hoy?»; las
 * respuestas son cuatro botones grandes. Aquí se decide qué dice y en qué
 * orden van, para que el componente sólo pinte.
 */
export function saludoDelBuho({ nombre, hoy, aMedias = 0, tocaNum = null, ue = '' }) {
  const hola = `¡Hola, ${nombre || 'profe'}!`
  const clase = claseQueToca(hoy)
  if (clase) {
    const ahora = clase.estado === 'en-curso' ? 'Ahora' : 'Hoy'
    // `curso` aparte: el componente lo pinta sin cortar («4.° B» se partía en «4.» y «° B»).
    return { hola, linea: `${ahora} te toca pasar lista en`, curso: clase.curso.label }
  }
  if (hoy?.items?.length) {
    // Las clases ya pasaron: sólo se dice «pasaste todas» si de verdad están todas.
    const todas = hoy.items.every((x) => x.curso?.total && x.curso.lista >= x.curso.total)
    return {
      hola,
      linea: todas ? 'Hoy ya pasaste todas tus listas.' : 'Tus clases de hoy ya terminaron.',
    }
  }
  if (aMedias) return { hola, linea: 'Tienes un PDC a medias.' }
  if (tocaNum) return { hola, linea: `Te toca el PDC ${tocaNum}.` }
  return { hola, linea: ue || '' }
}

/**
 * Las cuatro respuestas, en el orden del boceto. Si hoy queda una lista por
 * pasar, «Mi clase de hoy» sube al primer lugar: es lo urgente (la misma
 * regla de ordenInicio.js).
 */
export function botonesDelInicio({ hoy, cursos = 0, detallePDC }) {
  const clase = claseQueToca(hoy)
  const pdc = { id: 'pdc', titulo: 'Hacer mi PDC', detalle: detallePDC, icono: '/buho/pdc.webp' }
  const deHoy = {
    id: 'clase',
    titulo: 'Mi clase de hoy',
    detalle: clase
      ? `${clase.estado === 'en-curso' ? 'Ahora' : 'Hoy'} ${clase.curso.label}`
      : cursos
        ? 'Pasar lista'
        : 'Arma tu cuaderno',
    icono: '/buho/clase.webp',
    cursoId: clase?.curso?.id ?? null,
  }
  const notas = {
    id: 'notas',
    titulo: 'Poner notas',
    detalle: 'Clase, tarea o prueba',
    icono: '/buho/notas.webp',
  }
  const imprimir = {
    id: 'imprimir',
    titulo: 'Imprimir',
    detalle: 'Cuaderno en PDF o Excel',
    icono: '/buho/imprimir.webp',
  }
  return clase ? [deHoy, pdc, notas, imprimir] : [pdc, deHoy, notas, imprimir]
}
