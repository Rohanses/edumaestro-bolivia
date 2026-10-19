// Genera src/lib/estrategiaSecundariaDatos.js a partir de lo que dejó
// extraer.mjs y de los resúmenes escritos a mano. Ver LEEME.md.
//   node scripts/estrategia-secundaria/generar.mjs actividades.json
import { readFileSync, writeFileSync } from 'node:fs'

const acts = JSON.parse(readFileSync(process.argv[2], 'utf8'))
const res = JSON.parse(readFileSync(new URL('./resumenes.json', import.meta.url), 'utf8'))

// El criterio de evaluación (punto 5.1) que mejor describe lo que la
// actividad pide. Es sólo el que viene marcado: el maestro puede cambiarlo.
const PISTAS = {
  lec: [[/glosario|vocabulario|localiz|ficha|tabla|dato|regla|instrucc/i, 0], [/infer|insin|intenc|interpret|s[ií]mbolo/i, 1], [/cr[ií]tic|confiab|falsa|v[aá]lid|sesgo/i, 2], [/fuentes|versiones|compar|relatos|integr/i, 3]],
  esc: [[/carta|destinatari|operario|solicitud|gu[ií]a/i, 0], [/secuencia|paso a paso|estructur|procedim|organiz|reglamento|normas/i, 1], [/revis|corrig|mejor/i, 3]],
  ora: [[/explic|expon|present|noticiero|pitch/i, 0], [/defiend|postura|argument|debate|refut/i, 1], [/pregunt|escuch|di[aá]log|acuerdo|mesa/i, 2]],
  log: [[/represent|diagrama|escala|gr[aá]fic|venn|l[ií]nea de tiempo/i, 0], [/calcul|resuelv|f[oó]rmula|problema|deduc/i, 1], [/comprueb|comprob|verific|justific/i, 2]],
  ind: [[/pregunta|investigable/i, 0], [/experiment|dise[ñn]|protocolo|prueba|encuesta|observan/i, 1], [/datos|registr|tabla|tabul|anal[ií]z/i, 2]],
}
// Sin pista, Escritura va a «Escribe con coherencia…», que es lo que toda
// producción escrita verifica; las demás, al primero.
const POR_DEFECTO = { esc: 2 }
function criterioDe(cap, texto) {
  let elegido = POR_DEFECTO[cap] ?? 0
  for (const [re, i] of PISTAS[cap] ?? []) if (re.test(texto)) elegido = i
  return elegido
}

const filas = acts.map((a) => {
  const id = `${a.area}.${a.cap}.${a.n}`
  const r = res[id]
  if (!r) throw new Error(`Falta el resumen de ${id}`)
  return [id, a.titulo.replace(/\s+/g, ' ').trim(), r.r, r.e, criterioDe(a.cap, `${r.r} ${r.e}`), a.paginas[0], a.paginas[1]]
})
const sobran = Object.keys(res).filter((k) => !k.startsWith('_') && !filas.some((f) => f[0] === k))
if (sobran.length) throw new Error(`Resúmenes sin actividad: ${sobran.join(', ')}`)

const cuerpo = `// GENERADO por scripts/estrategia-secundaria/generar.mjs. No editar a mano:
// cambia resumenes.json y vuelve a generar.
//
// Anexo 1 de «Estrategia Nacional de Fortalecimiento de Logro de Aprendizajes.
// Orientaciones Metodológicas según Áreas de Saberes y Conocimientos»
// (Dirección General de Educación Secundaria, Minedu 2026).
// [id «área.capacidad.n», título, qué se hace, evidencia, criterio (índice en
//  CRITERIOS de esa capacidad), página inicial y final del PDF]
export const ACTIVIDADES = ${JSON.stringify(filas, null, 0).replace(/\],\[/g, '],\n  [').replace(/^\[\[/, '[\n  [').replace(/\]\]$/, '],\n]')}
`
writeFileSync(new URL('../../src/lib/estrategiaSecundariaActividades.js', import.meta.url), cuerpo)
console.log(`${filas.length} actividades`)
