// Arma las actividades para la casa de cada aprendizaje fundamental:
//   ../fortalecimiento/objetivos-{mat,cyl}.json  Anexo 1 de Primaria (copiado del Ministerio)
//   ../fortalecimiento/banco-ini.json            Anexo 2 de Inicial
//   actividades/*.json                           lo redactado para las familias (escalera N/P/L)
//   img/<id>-<N|P|L>.svg                          el dibujo que guía, si la actividad lo necesita
// Salida:
//   src/lib/familiaAprendizajesIndice.js  la lista de aprendizajes (liviana, va siempre)
//   src/lib/familiaAprendizajesDatos.js   las actividades (se baja al abrir una)
// Uso: node scripts/familia-aprendizajes/generar.mjs
import fs from 'node:fs'
import path from 'node:path'

const aqui = path.dirname(new URL(import.meta.url).pathname)
const raiz = path.resolve(aqui, '../..')
const leer = (f) => JSON.parse(fs.readFileSync(f, 'utf8'))
const fort = (f) => leer(path.join(aqui, '../fortalecimiento', f))

const AREA = { mat: 'Matemática', cyl: 'Comunicación y Lenguajes', ini: 'Inicial' }
const indice = []
for (const clave of ['mat', 'cyl']) {
  for (const o of fort(`objetivos-${clave}.json`)) {
    indice.push({ id: o.id, nivel: 'Primaria', grado: o.grado, area: clave, dominio: o.dominio, texto: o.objetivo })
  }
}
for (const o of fort('banco-ini.json')) {
  indice.push({ id: o.id, nivel: 'Inicial', grado: o.grado, area: 'ini', dominio: o.dominio, texto: o.objetivo })
}
const existe = new Set(indice.map((a) => a.id))

const CAMPOS = ['titulo', 'minutos', 'materiales', 'texto', 'preparar', 'decir', 'explicar', 'practicar', 'ayuda', 'comprobar', 'logro', 'sinMateriales', 'seFrustro', 'fuente']
const actividades = {}
const dirAct = path.join(aqui, 'actividades')
const dirImg = path.join(aqui, 'img')
for (const f of fs.readdirSync(dirAct).filter((x) => x.endsWith('.json')).sort()) {
  for (const a of leer(path.join(dirAct, f))) {
    if (!existe.has(a.id)) throw new Error(`${f}: ${a.id} no es un aprendizaje del Anexo`)
    actividades[a.id] = {}
    for (const n of ['N', 'P', 'L']) {
      if (!a[n]) throw new Error(`${a.id}: falta el peldaño ${n}`)
      const x = Object.fromEntries(CAMPOS.filter((c) => a[n][c] !== undefined).map((c) => [c, a[n][c]]))
      const img = path.join(dirImg, `${a.id}-${n}.svg`)
      if (fs.existsSync(img)) {
        const meta = path.join(dirImg, `${a.id}-${n}.json`)
        x.imagen = {
          svg: fs.readFileSync(img, 'utf8').trim(),
          ...(fs.existsSync(meta) ? leer(meta) : {}),
        }
      }
      actividades[a.id][n] = x
    }
  }
}

const cabecera = (que) =>
  `// GENERADO por scripts/familia-aprendizajes/generar.mjs: no editar a mano.\n// ${que}\n`
fs.writeFileSync(
  path.join(raiz, 'src/lib/familiaAprendizajesIndice.js'),
  cabecera('Aprendizajes fundamentales (Anexo 1 de Primaria, Anexo 2 de Inicial) y qué grados ya tienen actividades para la casa.') +
    `export const AREAS_APRENDIZAJE = ${JSON.stringify(AREA)}\n` +
    `export const APRENDIZAJES = ${JSON.stringify(indice, null, 1)}\n` +
    `export const CON_ACTIVIDADES = ${JSON.stringify(Object.keys(actividades).sort())}\n`,
)
fs.writeFileSync(
  path.join(raiz, 'src/lib/familiaAprendizajesDatos.js'),
  cabecera('Actividades para la casa por aprendizaje, en escalera: N aún no lo logra, P en proceso, L ya lo logra.') +
    `export const ACTIVIDADES_APRENDIZAJE = ${JSON.stringify(actividades, null, 1)}\n`,
)
const imgs = Object.values(actividades).flatMap((a) => Object.values(a)).filter((x) => x.imagen).length
console.log(`${indice.length} aprendizajes, ${Object.keys(actividades).length} con actividades, ${imgs} dibujos`)
