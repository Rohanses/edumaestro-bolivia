import { areasDePDC } from './misPDC.js'

/**
 * Qué PDC «sin terminar» mostrar (revisión del 05-10-2026).
 *
 * POR QUÉ. Al descargar, el borrador de la cuenta no se borraba: 95 de 117
 * eran de PDC que el maestro ya había descargado, y a 44 maestros el Inicio les
 * decía «Lo dejaste a medias» por un PDC que ya tenían en su historial. Peor:
 * «Seguir» lo reabría sin saber que ya estaba pagado. Y quien empezaba de nuevo
 * el mismo PDC dejaba otra copia más (la cuenta de pruebas llegó a 27).
 *
 * Se esconde, sin borrar nada: el borrador de un PDC que ya está en el
 * historial —guardado DESPUÉS del último cambio del borrador— y las copias más
 * viejas del mismo PDC.
 */
const numero = (g) => String(g ?? '').match(/\d+/)?.[0] ?? ''
const limpio = (s) =>
  String(s ?? '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .trim()
    .toLowerCase()

const areasDelBorrador = (b) => {
  const delPlan = (b?.payload?.pdc?.areas ?? []).map((a) => a?.area).filter(Boolean)
  return delPlan.length ? delPlan : (b?.payload?.datos?.areas_iniciales ?? [])
}

/** Qué PDC es: nivel, grado (sin paralelo), trimestre y N°. */
const curso = ({ nivel, grado, anios, trimestre, num_pdc }) =>
  [
    limpio(nivel),
    numero(grado || (Array.isArray(anios) ? anios.join(',') : '')),
    String(trimestre ?? ''),
    String(num_pdc ?? ''),
  ].join('|')
const materias = (lista) => [...new Set(lista.map(limpio))].sort().join('+')

export function claveDeBorrador(b) {
  const d = b?.payload?.datos ?? {}
  return `${curso(d)}|${limpio(d.paralelo)}|${materias(areasDelBorrador(b))}`
}

/** ¿Este PDC del historial es el del borrador, ya descargado después? */
const yaDescargado = (b, p) => {
  const d = b?.payload?.datos ?? {}
  if (curso(d) !== curso(p)) return false
  const delBorrador = areasDelBorrador(b)
  if (delBorrador.length && materias(delBorrador) !== materias(areasDePDC(p))) return false
  const cuando = new Date(b?.actualizado_en ?? 0).getTime()
  // Un minuto de margen: el borrador se sube unos segundos antes de descargar.
  return new Date(p?.created_at ?? 0).getTime() >= cuando - 60_000
}

/** Los borradores que de verdad están a medias, uno por PDC (el más reciente). */
export function borradoresVigentes(borradores = [], pdcs = []) {
  const vistos = new Set()
  return [...borradores]
    .sort((a, b) => String(b.actualizado_en).localeCompare(String(a.actualizado_en)))
    .filter((b) => {
      const k = claveDeBorrador(b)
      if (vistos.has(k)) return false
      vistos.add(k)
      return !pdcs.some((p) => yaDescargado(b, p))
    })
}

/** Los borradores escondidos por ser copias del mismo PDC que `b`. */
export const copiasDe = (b, borradores = []) =>
  borradores.filter((x) => x.id !== b.id && claveDeBorrador(x) === claveDeBorrador(b))

/** ¿Hay un borrador de este PDC? (para no ofrecer «Te toca» crearlo de cero). */
export const hayBorradorDe = (borradores = [], datos = {}) =>
  borradores.some((b) => curso(b?.payload?.datos ?? {}) === curso(datos))
