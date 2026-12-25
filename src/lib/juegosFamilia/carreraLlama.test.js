import { readFileSync, readdirSync, statSync } from 'node:fs'
import { join } from 'node:path'
import { describe, expect, it } from 'vitest'
import { META, SEGUNDOS, carreraNueva, mensajeFinal, responder, unSegundo } from './carreraLlama.js'

describe('carrera de la llama (prueba de Phaser)', () => {
  it('cada acierto es un paso; con META aciertos llega a la meta', () => {
    let c = carreraNueva()
    for (let k = 0; k < META; k++) c = responder(c, true)
    expect(c.fin).toBe('meta')
    expect(responder(c, true)).toBe(c) // terminada, no cambia
  })

  it('un error no hace retroceder: sólo pasa a la siguiente pregunta', () => {
    const c = responder(responder(carreraNueva(), true), false)
    expect(c).toMatchObject({ pasos: 1, errores: 1, i: 2, fin: null })
  })

  it('a los 60 segundos se acaba, y el mensaje nunca dice «perdiste»', () => {
    let c = responder(carreraNueva(), true)
    for (let k = 0; k < SEGUNDOS; k++) c = unSegundo(c)
    expect(c.fin).toBe('tiempo')
    expect(mensajeFinal(c)).toContain(`1 de ${META}`)
    expect(mensajeFinal(carreraNueva())).not.toMatch(/perd/i)
  })
})

// Phaser pesa ~440 KB comprimido: si alguien lo importa en otro archivo, se
// cuela en la entrada de CHISPA o en el precaché de los maestros.
describe('Phaser sólo vive en la escena de la llama', () => {
  const archivos = (dir) =>
    readdirSync(dir).flatMap((f) => {
      const p = join(dir, f)
      return statSync(p).isDirectory() ? archivos(p) : /\.(jsx?|mjs)$/.test(f) ? [p] : []
    })

  it('ningún otro archivo de src importa phaser', () => {
    const conPhaser = archivos('src').filter((p) =>
      /from ['"]phaser['"]|import\(['"]phaser['"]\)/.test(readFileSync(p, 'utf8')),
    )
    expect(conPhaser.map((p) => p.replaceAll('\\', '/'))).toEqual([
      'src/components/familia/llama/escenaLlama.js',
    ])
  })

  it('la escena se carga con import() y queda fuera del precaché de PDCFast', () => {
    const carrera = readFileSync('src/components/familia/llama/CarreraLlama.jsx', 'utf8')
    expect(carrera).toMatch(/import\(['"]\.\/escenaLlama\.js['"]\)/)
    expect(carrera).not.toMatch(/from ['"]\.\/escenaLlama/)
    expect(readFileSync('vite.config.js', 'utf8')).toContain("'assets/escenaLlama-*'")
  })
})
