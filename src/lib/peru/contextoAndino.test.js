import { describe, it, expect } from 'vitest'
import JSZip from 'jszip'
import { AREAS } from './cneb.js'
import {
  GRUPOS,
  LENGUAS,
  PALABRAS,
  REVISADO_POR_HABLANTE,
  SITUACIONES,
  gruposSugeridos,
  palabrasDe,
  situacionesPara,
} from './contextoAndino.js'
import { cargarEjemplo, sesionVacia } from './sesionPeru.js'
import { generarDocxSesionPeruBlob } from './docxSesionPeru.js'

const xmlDe = async (s) => {
  const { blob } = await generarDocxSesionPeruBlob(s)
  return (await JSZip.loadAsync(await blob.arrayBuffer())).file('word/document.xml').async('string')
}

describe('situaciones de Puno y Cusco', () => {
  it('hay situaciones de las dos regiones y de las dos áreas', () => {
    for (const region of ['Puno', 'Cusco'])
      for (const area of ['Matemática', 'Comunicación'])
        expect(situacionesPara({ region, area }).length).toBeGreaterThan(0)
  })

  it('cada situación usa competencias que existen en su área', () => {
    for (const s of SITUACIONES) {
      const ids = AREAS[s.area].map((c) => c.id)
      for (const c of s.competencias) expect(ids).toContain(c)
      expect(LENGUAS[s.lengua]).toBeTruthy()
    }
  })

  it('filtra por grado: 1.º grado no recibe el croquis del Qhapaq Ñan (4.º-6.º)', () => {
    expect(situacionesPara({ region: 'Cusco', grado: '1.º' }).map((s) => s.id)).not.toContain(
      'qhapaq-nan',
    )
    expect(situacionesPara({ region: 'Cusco', grado: '5.º' }).map((s) => s.id)).toContain(
      'qhapaq-nan',
    )
  })
})

describe('apoyo EIB', () => {
  it('cada palabra está en castellano, quechua y aymara', () => {
    for (const g of GRUPOS.map(([id]) => id))
      for (const p of PALABRAS[g]) {
        expect(p.es).toBeTruthy()
        expect(p.quechua).toBeTruthy()
        expect(p.aymara).toBeTruthy()
      }
  })

  it('sigue marcado como por revisar con un hablante nativo', () => {
    expect(REVISADO_POR_HABLANTE).toBe(false)
  })

  it('Matemática sugiere los números; Comunicación, no', () => {
    expect(gruposSugeridos('Matemática')).toContain('numeros')
    expect(gruposSugeridos('Comunicación')).not.toContain('numeros')
  })

  it('devuelve castellano → lengua elegida, sin repetir', () => {
    const f = palabrasDe('aymara', ['numeros', 'numeros'])
    expect(f).toHaveLength(10)
    expect(f[0]).toEqual({ es: 'Uno', lo: 'Maya' })
    expect(palabrasDe('', ['numeros'])).toEqual([])
  })
})

describe('Word con contexto y EIB', () => {
  it('el ejemplo de Puno lleva situación significativa y apoyo en aymara, con la numeración corrida', async () => {
    const xml = await xmlDe(cargarEjemplo('feria-puno'))
    expect(xml).toContain('II. SITUACIÓN SIGNIFICATIVA')
    expect(xml).toContain('APOYO EN LENGUA ORIGINARIA (EIB)')
    expect(xml).toContain('Kamisaki')
    expect(xml).toContain('Phisqa')
    expect(xml).toContain('Ajústalas con los sabios')
  })

  it('sin lengua ni situación no aparecen esas partes', async () => {
    const s = {
      ...cargarEjemplo('feria-puno'),
      contexto: sesionVacia().contexto,
      eib: sesionVacia().eib,
    }
    const xml = await xmlDe(s)
    expect(xml).not.toContain('SITUACIÓN SIGNIFICATIVA')
    expect(xml).not.toContain('EIB')
    expect(xml).toContain('II. PROPÓSITOS DE APRENDIZAJE')
  })
})
