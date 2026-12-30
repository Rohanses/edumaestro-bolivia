import { ordinalTrimestre } from './asistentePDC.js'
import { DESTINO_OTRO } from './pdcsDelCuaderno.js'

/**
 * Lo que el búho pregunta y lo que el maestro ya respondió, para pintar el PDC
 * con preguntas como un chat (estilo «Conversación con el búho», 29-12-2026).
 *
 * Sólo se muestran las últimas respuestas (`cuantas`): en un celular de gama
 * media una conversación entera de burbujas animadas es trabajo de más, y lo
 * que importa es ver que la respuesta anterior quedó bien.
 */
export const PREGUNTA_DEL_BUHO = {
  destino: '¿Para quién es este PDC?',
  nivel: '¿En qué nivel das clases?',
  areas: '¿Qué vas a planificar?',
  grado: '¿Para qué año?',
  pdc: '¿Qué PDC te toca?',
  formato: '¿En qué formato lo quieres?',
  datos: '¿Qué va en el encabezado?',
}

// El dueño pide escribir el año como «1.° de Primaria» (2026-11-24); el
// catálogo lo guarda «1°».
export const gradoLegible = (g) => String(g ?? '').replace(/^(\d+)°/, '$1.°')

export function respuestaDe(paso, datos) {
  if (paso === 'destino') {
    if (!datos.destino) return ''
    return datos.destino === DESTINO_OTRO ? 'Para un colega o de prueba' : 'Para mi Cuaderno'
  }
  if (paso === 'nivel') return datos.nivel || ''
  if (paso === 'areas') return (datos.areas_iniciales ?? []).join(', ')
  if (paso === 'grado') {
    if (!datos.grado) return ''
    return `${gradoLegible(datos.grado)}${datos.paralelo ? ` ${datos.paralelo}` : ''} de ${datos.nivel}`
  }
  if (paso === 'pdc') {
    if (!datos.num_pdc) return ''
    return `PDC ${datos.num_pdc} del ${ordinalTrimestre(datos.trimestre)} trimestre`
  }
  if (paso === 'formato') return 'Este formato'
  if (paso === 'datos') return datos.unidad_educativa || 'Listo'
  return ''
}

export function historialDelChat(pasos, indice, datos, cuantas = 2) {
  return pasos
    .slice(0, Math.max(0, indice))
    .map((paso) => ({
      paso,
      pregunta: PREGUNTA_DEL_BUHO[paso] ?? '',
      respuesta: respuestaDe(paso, datos),
    }))
    .filter((h) => h.respuesta)
    .slice(-cuantas)
}

/**
 * Lo que dice el búho al terminar: nombra el PDC y la materia con las palabras
 * del maestro, para que se vea que entendió lo que respondió.
 */
export function lineaDelBuho(paso, { numero, area, grado, paralelo, nivel, variasAreas }) {
  const curso = [gradoLegible(grado), paralelo].filter(Boolean).join(' ')
  const deCurso = curso ? ` de ${curso}${nivel ? ` de ${nivel}` : ''}` : ''
  if (paso === 'temas') {
    const de = variasAreas || !area ? '' : ` de ${area}`
    return `Te toca el ${numero}${de}${deCurso}. Te sugiero estos temas:`
  }
  if (paso === 'sumar') return 'Listo, ya armé tus semanas. ¿Quieres sumar algo?'
  if (paso === 'listo') return `¡Tu ${numero} está armado!`
  return ''
}
