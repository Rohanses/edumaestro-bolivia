import { describe, expect, it } from 'vitest'
import { existsSync } from 'node:fs'
import { fileURLToPath } from 'node:url'
import {
  PACKS_CASA,
  gratisPara,
  miniaturaCasa,
  nombreArchivoCasa,
  packsParaHijo,
  pdfCasa,
  portadaCasa,
  puedeBajar,
} from './packsFamilia.js'
import { PACKS } from './packsDidacticos.js'

const PUBLIC = fileURLToPath(new URL('../../public', import.meta.url))
const enPublic = (ruta) => existsSync(PUBLIC + ruta)
const PRI = (grado) => ({ nivel: 'Primaria', grado })

describe('Juegos para imprimir (packs en versión casa)', () => {
  it('son 11 de los 20 packs del maestro; los de manejar el aula no van', () => {
    expect(PACKS_CASA).toHaveLength(11)
    const delMaestro = new Set(PACKS.map((p) => p.id))
    for (const p of PACKS_CASA) expect(delMaestro.has(p.id)).toBe(true)
    for (const fuera of ['estaciones', 'rincones', 'semaforo', 'sale', 'mejora', 'profe'])
      expect(PACKS_CASA.some((p) => p.id === fuera)).toBe(false)
  })

  it('cada pack tiene sus dos PDF, su portada y una miniatura por página', () => {
    for (const p of PACKS_CASA) {
      expect(enPublic(pdfCasa(p.id)), p.id).toBe(true)
      expect(enPublic(pdfCasa(p.id, true)), p.id).toBe(true)
      expect(enPublic(portadaCasa(p)), p.id).toBe(true)
      // La guía es la página 1; después, una por hoja y ni una más.
      for (let n = 1; n <= p.hojas.length + 1; n++) {
        expect(enPublic(miniaturaCasa(p.id, n)), `${p.id}-${n}`).toBe(true)
        expect(enPublic(miniaturaCasa(p.id, n, true)), `${p.id}-${n} color`).toBe(true)
      }
      expect(enPublic(miniaturaCasa(p.id, p.hojas.length + 2)), p.id).toBe(false)
    }
  })

  it('cada curso de Primaria tiene juegos y su gratis es uno de ellos', () => {
    for (let g = 1; g <= 6; g++) {
      const suyos = packsParaHijo(PRI(g)).map((p) => p.id)
      expect(suyos.length, `${g}.º`).toBeGreaterThan(0)
      expect(suyos).toContain(gratisPara(PRI(g)))
    }
    const ini2 = { nivel: 'Inicial', grado: 2 }
    expect(packsParaHijo(ini2).map((p) => p.id)).toContain(gratisPara(ini2))
    expect(packsParaHijo({ nivel: 'Inicial', grado: 1 })).toEqual([])
    expect(packsParaHijo({ nivel: 'Secundaria', grado: 1 })).toEqual([])
  })

  it('el grado llega como texto desde la base y igual se reconoce', () => {
    expect(packsParaHijo({ nivel: 'Primaria', grado: '3' }).map((p) => p.id)).toContain('tiendita')
  })

  it('sin pase sólo se baja el gratis; con pase o prueba, todos', () => {
    const tiendita = PACKS_CASA.find((p) => p.id === 'tiendita')
    const feria = PACKS_CASA.find((p) => p.id === 'feria')
    expect(puedeBajar(tiendita, PRI(3), 'cerrado')).toBe(true)
    expect(puedeBajar(feria, PRI(3), 'cerrado')).toBe(false)
    for (const e of ['pase', 'prueba', 'abierto']) expect(puedeBajar(feria, PRI(3), e)).toBe(true)
  })

  it('el archivo se llama como el juego, sin tildes', () => {
    const poe = PACKS_CASA.find((p) => p.id === 'poe')
    expect(nombreArchivoCasa(poe)).toBe('predigo-observo-explico-en-casa.pdf')
    expect(nombreArchivoCasa(poe, true)).toBe('predigo-observo-explico-en-casa-a-color.pdf')
  })
})
