import { readFile } from 'node:fs/promises'
import { afterEach, describe, expect, it, vi } from 'vitest'
import { generarDocxBlob } from './docxGenerator.js'
import { areaAFormato } from './pdcFormato.js'
import { TITULO_MATERIAL, proponerSesiones } from './estrategiaSecundaria.js'

/**
 * La actividad de la Estrategia en Secundaria tiene que LLEGAR al Word: la
 * línea en su momento, el criterio aparte y, al final, las páginas del
 * documento del Ministerio como imágenes (están en public/estrategia-secundaria).
 */
const area = {
  area: 'Biología-Geografía',
  objetivoAprendizaje: 'Comprendemos la célula…',
  semanas: [0, 1, 2, 3].map((i) => ({
    contenido: { titulo: `La célula ${i + 1}` },
    secuencia: {
      practica: { texto: 'Observamos.' },
      teoria: { texto: 'Explicamos.' },
      criterios: [],
    },
  })),
  estrategia: {
    id: 'sec',
    momento: 'practica',
    minutos: 20,
    sesiones: proponerSesiones('bio', 'lec', [0, 2]),
  },
}
const plan = (fmt) => ({
  nivel: 'Secundaria',
  area: 'Biología-Geografía',
  grado: '3ro',
  trimestre: 3,
  num_pdc: 1,
  formato: 'periodos',
  orientacion: 'horizontal',
  maestro: 'Docente de prueba',
  unidad_educativa: 'U.E. de prueba',
  areas: [fmt],
})

const leer = async (blob) => {
  const JSZip = (await import('jszip')).default
  const zip = await JSZip.loadAsync(await blob.arrayBuffer())
  const xml = await zip.file('word/document.xml').async('string')
  return { zip, plano: xml.replace(/<[^>]+>/g, '') }
}

afterEach(() => vi.unstubAllGlobals())

describe('la Estrategia de Secundaria en el Word', () => {
  it('lleva la actividad, el criterio y las páginas del Ministerio', async () => {
    vi.stubGlobal('fetch', async (url) => {
      const data = await readFile(new URL(`../../public${url}`, import.meta.url))
      return { ok: true, arrayBuffer: async () => data }
    })
    const fmt = areaAFormato(area, { nivel: 'Secundaria', grado: '3ro' })
    const { blob } = await generarDocxBlob(plan(fmt))
    const { zip, plano } = await leer(blob)
    expect(plano).toContain('Actividad de la Estrategia Nacional de Fortalecimiento')
    expect(plano).toContain('(Inicial / En proceso / Logrado)')
    expect(plano).toContain(TITULO_MATERIAL)
    const imagenes = Object.keys(zip.files).filter((f) => f.startsWith('word/media/'))
    expect(imagenes.length).toBeGreaterThan(0)
  })

  it('sin red sale igual y dice dónde están las páginas', async () => {
    vi.stubGlobal('fetch', async () => {
      throw new Error('sin red')
    })
    const fmt = areaAFormato(area, { nivel: 'Secundaria', grado: '3ro' })
    const { blob } = await generarDocxBlob(plan(fmt))
    const { plano } = await leer(blob)
    expect(plano).toContain('No se pudieron adjuntar todas las páginas')
  })
})
