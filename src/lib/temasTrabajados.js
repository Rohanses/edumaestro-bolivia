import { areasDelPlan } from './areasDelPlan.js'

/**
 * Los temas que el maestro ya trabajó en sus otros PDC.
 *
 * POR QUÉ. Nada impedía elegir en el PDC 2 un tema que ya se desarrolló en el
 * PDC 1, y el maestro se confundía o repetía un tema ya trabajado (pedido del
 * usuario, 2026-09-13). Esos temas nunca se PROPONEN solos. Primero salían
 * bloqueados; desde el 28-09-2026 se marcan y, al elegirlos, se pregunta si se
 * quiere volver a usarlos: bloquearlos perjudicaba (hay temas que se retoman).
 *
 * QUÉ CUENTA COMO «OTRO PDC»: de la misma gestión, nivel, área y grado, en
 * cualquier trimestre. El paralelo sólo separa si los dos PDC lo traen escrito
 * y es distinto (2° A y 2° B son cursos distintos con el mismo programa).
 * NO cuentan el PDC que se está editando ni otra versión del mismo PDC (mismo N°
 * y trimestre): rehacer el PDC 1 no puede bloquear sus propios temas.
 *
 * El PDC guardado no conserva el id del tema, sino el texto de cada semana; por
 * eso se compara por título normalizado.
 */

/** El título de un tema reducido a lo que importa para compararlo. */
export const claveTema = (titulo) =>
  String(titulo ?? '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase()
    .replace(/^[\s•\-*]+/, '')
    .replace(/^\d+(?:\.\d+)*[.)]?\s+/, '')
    .replace(/[\s.:;,]+$/, '')
    .replace(/\s+/g, ' ')
    .trim()

const numeroGrado = (g) => String(g ?? '').match(/\d{1,2}/)?.[0] ?? ''
const paraleloDe = (g) =>
  String(g ?? '')
    .match(/\d{1,2}\s*[°º]?\s*([A-Za-z])(?![A-Za-z])/)?.[1]
    ?.toUpperCase() ?? ''
const gestionDe = (p) => new Date(p?.created_at ?? Date.now()).getFullYear()

/** Cada renglón del contenido de una semana: el título y, en BTH/CEA, los temas del módulo. */
const renglones = (contenido) =>
  String(typeof contenido === 'string' ? contenido : (contenido?.titulo ?? ''))
    .split('\n')
    .map(claveTema)
    .filter((l) => l.length > 2)

/**
 * Mapa de título normalizado → { num, trimestre } del PDC donde se trabajó.
 * contexto = { nivel, area, grado, paralelo, trimestre, numPdc, excluirId, gestion }
 */
export function temasYaTrabajados(pdcs = [], contexto = {}) {
  const { nivel, area, grado, paralelo, trimestre, numPdc, excluirId } = contexto
  const gestion = Number(contexto.gestion) || new Date().getFullYear()
  const usados = new Map()
  if (!area) return usados
  const miParalelo = String(paralelo ?? '')
    .trim()
    .toUpperCase()

  for (const p of pdcs ?? []) {
    if (!p || p.id === excluirId) continue
    if (nivel && p.nivel !== nivel) continue
    if (gestionDe(p) !== gestion) continue
    if (numeroGrado(p.grado) !== numeroGrado(grado)) continue
    const suParalelo = paraleloDe(p.grado)
    if (suParalelo && miParalelo && suParalelo !== miParalelo) continue
    if (Number(p.trimestre) === Number(trimestre) && Number(p.num_pdc) === Number(numPdc)) continue
    const a = areasDelPlan(p).find((x) => claveTema(x?.area) === claveTema(area))
    if (!a) continue
    for (const s of a.semanas ?? []) {
      for (const clave of renglones(s?.contenido)) {
        if (!usados.has(clave))
          usados.set(clave, {
            num: Number(p.num_pdc) || null,
            trimestre: Number(p.trimestre) || null,
          })
      }
    }
  }
  return usados
}

/** ¿Dónde se trabajó este tema del catálogo? `null` si no se trabajó. */
export const dondeSeTrabajo = (contenido, usados) =>
  usados?.size ? (usados.get(claveTema(contenido?.titulo)) ?? null) : null
