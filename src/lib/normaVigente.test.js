import { readdirSync, readFileSync, statSync } from 'node:fs'
import { dirname, join } from 'node:path'
import { fileURLToPath } from 'node:url'
import { describe, expect, it } from 'vitest'
import { NORMA } from './normaVigente.js'

// Cuando salga la RM de 2027, el cambio tiene que ser en UN lugar. Esta prueba
// avisa si alguien vuelve a escribir la resolución a mano en un texto que ve el
// maestro. Los comentarios sí pueden nombrarla: explican de dónde salió una regla.
function archivos(dir) {
  return readdirSync(dir).flatMap((n) => {
    const p = join(dir, n)
    if (statSync(p).isDirectory()) return archivos(p)
    return /\.(js|jsx)$/.test(n) && !/\.test\./.test(n) ? [p] : []
  })
}

function sinComentarios(codigo) {
  return codigo
    .replace(/\/\*[\s\S]*?\*\//g, '')
    .replace(/(^|[^:'"`])\/\/[^\n]*/g, '$1')
}

describe('norma vigente en un solo lugar', () => {
  it('ningún texto de la app escribe la resolución a mano', () => {
    const raiz = join(dirname(fileURLToPath(import.meta.url)), '..')
    const conTexto = archivos(raiz)
      .filter((p) => !p.endsWith('normaVigente.js'))
      .filter((p) => /0001\s*\/\s*2026/.test(sinComentarios(readFileSync(p, 'utf8'))))
      .map((p) => p.slice(raiz.length + 1))
    expect(conTexto).toEqual([])
  })

  it('la cita corta y la larga nombran la misma resolución', () => {
    expect(NORMA.rmLarga.replace('N° ', '')).toBe(NORMA.rm)
    expect(NORMA.rm.endsWith(String(NORMA.gestion))).toBe(true)
  })
})
