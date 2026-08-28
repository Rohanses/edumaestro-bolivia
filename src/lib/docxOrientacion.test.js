import { describe, it, expect } from 'vitest'
import JSZip from 'jszip'
import { generarDocxBlob } from './docxGenerator.js'
import { generarDocxEspecialBlob } from './docxGeneratorEspecial.js'
import { generarDocxModularBlob } from './docxGeneratorModular.js'
import { generarDocxMultigradoBlob } from './docxGeneratorMultigrado.js'
import { anchoUtil } from './orientacionDocx.js'

/**
 * La orientación del papel. Es el MISMO documento en hoja girada: mismas
 * columnas, mismas proporciones, sólo más ancho para que el texto respire.
 * Muchas direcciones distritales reciben el PDC apaisado.
 */
const PDC = {
  nivel: 'Secundaria',
  grado: '1°',
  area: 'Matemática',
  trimestre: 1,
  num_pdc: 1,
  objetivoAprendizaje: 'Objetivo de prueba',
  objetivoHolistico: 'Holístico de prueba',
  semanas: [
    { contenido: 'Contenido 1', momentos: 'Momentos 1', recursos: 'Recursos 1', periodos: 4 },
  ],
  criterios: { ser: ['Ser 1'], saber: ['Saber 1'], hacer: ['Hacer 1'] },
}

async function xmlDe(datos) {
  const { blob } = await generarDocxBlob(datos)
  const zip = await JSZip.loadAsync(await blob.arrayBuffer())
  return zip.file('word/document.xml').async('string')
}

const pageSize = (xml) => {
  const m = xml.match(/<w:pgSz w:w="(\d+)" w:h="(\d+)"/)
  return m && { ancho: Number(m[1]), alto: Number(m[2]) }
}

describe('orientación del papel', () => {
  it('sin elegir nada sale vertical, como siempre', async () => {
    expect(pageSize(await xmlDe(PDC))).toEqual({ ancho: 11906, alto: 16838 })
  })

  it('en horizontal la hoja va girada', async () => {
    expect(pageSize(await xmlDe({ ...PDC, orientacion: 'horizontal' }))).toEqual({
      ancho: 16838,
      alto: 11906,
    })
  })

  it('las columnas se ensanchan con la hoja, sin cambiar de proporción', async () => {
    const anchos = (xml) => [...xml.matchAll(/<w:gridCol w:w="(\d+)"/g)].map((m) => Number(m[1]))
    const vertical = anchos(await xmlDe(PDC))
    const horizontal = anchos(await xmlDe({ ...PDC, orientacion: 'horizontal' }))
    expect(vertical.length).toBe(horizontal.length)

    const factor = anchoUtil('horizontal') / anchoUtil('vertical')
    expect(factor).toBeGreaterThan(1)
    // Cada columna crece por el MISMO factor: el reparto no se toca, que es lo
    // que mantiene el documento reconocible para quien lo firma.
    horizontal.forEach((ancho, i) => {
      expect(ancho).toBeCloseTo(vertical[i] * factor, -1)
    })
  })

  it('una orientación desconocida no rompe: cae en vertical', async () => {
    expect(pageSize(await xmlDe({ ...PDC, orientacion: 'diagonal' }))).toEqual({
      ancho: 11906,
      alto: 16838,
    })
  })
})

// Los otros tres niveles tienen su PROPIO generador y su propia hoja de partida:
// Especial nace vertical; Modular y Multigrado nacen apaisados, porque su
// parrilla no cabe de otra forma. Los tres tienen que poder girar igual.
describe('los niveles con generador propio', () => {
  const VERTICAL = { ancho: 11906, alto: 16838 }
  const HORIZONTAL = { ancho: 16838, alto: 11906 }

  const casos = [
    {
      nombre: 'Especial',
      generar: generarDocxEspecialBlob,
      pdc: { areas: [], adaptaciones: null, objetivoHolistico: 'H' },
      propia: VERTICAL,
      otra: HORIZONTAL,
      girada: 'horizontal',
    },
    {
      nombre: 'Modular',
      generar: generarDocxModularBlob,
      pdc: { anios: [], areas: [], num_pdc: 1, semanas_count: 4 },
      propia: HORIZONTAL,
      otra: VERTICAL,
      girada: 'vertical',
    },
    {
      nombre: 'Multigrado',
      generar: generarDocxMultigradoBlob,
      pdc: { columnas: [], num_pdc: 1 },
      propia: HORIZONTAL,
      otra: VERTICAL,
      girada: 'vertical',
    },
  ]

  for (const c of casos) {
    it(`${c.nombre} conserva su hoja de siempre si no se elige nada`, async () => {
      const { blob } = await c.generar(c.pdc)
      const zip = await JSZip.loadAsync(await blob.arrayBuffer())
      expect(pageSize(await zip.file('word/document.xml').async('string'))).toEqual(c.propia)
    })

    it(`${c.nombre} puede girar la hoja`, async () => {
      const { blob } = await c.generar({ ...c.pdc, orientacion: c.girada })
      const zip = await JSZip.loadAsync(await blob.arrayBuffer())
      expect(pageSize(await zip.file('word/document.xml').async('string'))).toEqual(c.otra)
    })
  }
})
