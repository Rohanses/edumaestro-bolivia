import { afterEach, beforeEach, describe, expect, it } from 'vitest'
import { GEN, tira } from './generadores.js'
import { VARIANTES_MAT } from './variantesMat.js'
import { guardarMascota, leerMascota, mascotaDe } from './mascota.js'

// Pedidos del dueño del 15-11-2026 sobre los juegos del Espacio familia.

describe('resta de fracciones', () => {
  it('lo que se resta queda borroso y tachado; lo que queda, pintado', () => {
    const svg = tira(8, 3, 0, 2)
    expect(svg.match(/class="quitada"/g)).toHaveLength(2)
    expect(svg.match(/var\(--sun\)/g)).toHaveLength(5)
    expect(svg).toContain('2 tachadas')
  })
  it('la suma sigue igual: dos colores, nada tachado', () => {
    const svg = tira(8, 3, 2)
    expect(svg).not.toContain('quitada')
    expect(svg).toContain('var(--fam)')
  })
  it('en «a/d − b/d» se tachan las b que se quitan', () => {
    for (let k = 0; k < 40; k++) {
      const e = GEN['mat-3-n-f1'].P()
      if (!e.pregunta.includes('−')) continue
      const b = Number(e.pregunta.match(/<b>(\d+)<\/b><span>\d+<\/span><\/span> = \?/)[1])
      expect(e.visual.match(/class="quitada"/g)).toHaveLength(b)
    }
  })
})

describe('la torta de fracciones', () => {
  it('las preguntas de la torta traen la torta para tocar, no la tira', () => {
    let vistas = 0
    for (let k = 0; k < 40; k++) {
      const e = GEN['mat-3-n-f1'].L()
      expect(e.torta).toBeTruthy()
      expect(e.visual).toBeUndefined()
      const comidas = e.torta.comieron.reduce((s, [, n]) => s + n, 0)
      const [num, den] = String(e.correcta).split('/').map(Number)
      expect(den).toBe(e.torta.partes)
      expect(num).toBe(e.torta.pregunta === 'queda' ? den - comidas : comidas)
      vistas++
    }
    expect(vistas).toBe(40)
  })
})

describe('medidas', () => {
  it('cada objeto tiene su propio dibujo sobre la regla', () => {
    const dibujos = new Map()
    for (let k = 0; k < 200; k++) {
      const e = GEN['mat-3-g-f1'].N()
      const obj = e.pregunta.match(/el (\S+)\?/)[1]
      dibujos.set(obj, e.visual.replace(/[\d.]+/g, '#'))
    }
    expect([...dibujos.keys()].sort()).toEqual(['clavo', 'crayón', 'listón', 'lápiz'])
    expect(new Set(dibujos.values()).size).toBe(4)
  })
  it('«¿Qué mide más o menos…?» se responde tocando una imagen', () => {
    for (let k = 0; k < 60; k++) {
      const e = GEN['mat-3-g-f1'].L()
      if (!e.pregunta.startsWith('¿Qué mide')) continue
      for (const o of e.ops) expect(e.imagenes[o], o).toMatch(/<svg|img-emoji/)
    }
  })
  it('«… mide más o menos» muestra el objeto de referencia', () => {
    const juego = VARIANTES_MAT['mat-3-g-f1'].find((v) => v.clave === 'estima3')
    for (let k = 0; k < 20; k++) expect(juego.gen.N().visual).toContain('visual grande')
  })
})

describe('mascota', () => {
  // Estas pruebas corren sin navegador: un localStorage de mentira basta.
  beforeEach(() => {
    const m = new Map()
    globalThis.localStorage = {
      getItem: (k) => (m.has(k) ? m.get(k) : null),
      setItem: (k, v) => m.set(k, String(v)),
      removeItem: (k) => m.delete(k),
    }
  })
  afterEach(() => delete globalThis.localStorage)
  it('Kusi por defecto; una figurita del álbum la reemplaza; se puede volver', () => {
    expect(mascotaDe(leerMascota('h1')).nombre).toBe('Kusi')
    guardarMascota('h1', 'Cóndor')
    expect(mascotaDe(leerMascota('h1'))).toMatchObject({ nombre: 'Cóndor', img: 'condor' })
    expect(mascotaDe(leerMascota('h2')).nombre).toBe('Kusi')
    guardarMascota('h1', null)
    expect(leerMascota('h1')).toBeNull()
  })
  it('la llama del álbum es Kusi', () => {
    expect(mascotaDe('Llama').nombre).toBe('Kusi')
  })
})
