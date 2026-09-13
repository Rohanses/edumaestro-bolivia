import { describe, it, expect } from 'vitest'
import { generarDocxBlob } from './docxGenerator.js'

/**
 * Las adaptaciones curriculares en el documento entregable.
 *
 * La RM 0001/2026 (art. 5.I.b) obliga a incorporar las adaptaciones pertinentes
 * en el PDC cuando hay necesidades o potencialidades educativas. La guía de
 * 2026 añade que una adaptación sin BARRERA y sin INDICADOR no se puede evaluar
 * —es «una lista genérica copiada», su primer error frecuente—, y que debe
 * decirse en qué momento entra y quién la prepara.
 *
 * Estos tests miran el .docx generado, que es lo que la maestra firma y
 * entrega: comprobar el estado del formulario no diría nada del documento.
 */
const base = {
  nivel: 'Primaria',
  area: 'Matemática',
  grado: '4°',
  trimestre: 1,
  num_pdc: 1,
  orientacion: 'vertical',
  objetivoHolistico: 'Fortalecemos…',
  objetivoAprendizaje: 'Resolvemos…',
  maestro: 'Docente de prueba',
  semanas: [{ contenido: 'Multiplicación', momentos: '', recursos: '', periodos: '4' }],
  criterios: { ser: ['Coopera'], saber: ['Reconoce'], hacer: ['Resuelve'] },
}

async function textoDelDocx(datos) {
  const { blob } = await generarDocxBlob(datos)
  const { unzipSync, strFromU8 } = await import('fflate')
  const zip = unzipSync(new Uint8Array(await blob.arrayBuffer()))
  const xml = strFromU8(zip['word/document.xml'])
  return [...xml.matchAll(/<w:t[^>]*>([^<]*)<\/w:t>/g)].map((m) => m[1]).join(' ')
}

describe('adaptaciones curriculares en el documento', () => {
  it('lleva la barrera, el momento, el responsable y el indicador', async () => {
    const texto = await textoDelDocx({
      ...base,
      adaptaciones: {
        general: '',
        significativas: [
          {
            contenido: 'Multiplicación',
            tipo: 'TEA',
            adaptacion: 'Consigna dividida en tres pasos con apoyo visual.',
            criterio: 'Selecciona y aplica una estrategia de multiplicación.',
            barrera: 'Pierde pasos cuando la consigna es larga y sólo oral.',
            momento: 'Producción',
            responsable: 'Maestra de área',
            indicador: 'Ejecuta los tres pasos con una sola señal de apoyo.',
          },
        ],
      },
    })
    expect(texto).toContain('Barrera: Pierde pasos cuando la consigna es larga')
    expect(texto).toContain('Momento: Producción')
    expect(texto).toContain('Responsable: Maestra de área')
    expect(texto).toContain('Indicador: Ejecuta los tres pasos')
  })

  // Los PDC guardados antes de este cambio no tienen los campos nuevos: tienen
  // que seguir generando su documento exactamente igual que antes.
  it('un PDC anterior, sin los campos nuevos, sale igual que siempre', async () => {
    const texto = await textoDelDocx({
      ...base,
      adaptaciones: {
        general: '',
        significativas: [
          {
            contenido: 'Multiplicación',
            tipo: 'Discapacidad',
            adaptacion: 'Material en macrotipo.',
            criterio: 'Resuelve el problema.',
          },
        ],
      },
    })
    expect(texto).toContain('Material en macrotipo.')
    expect(texto).not.toContain('Barrera:')
    expect(texto).not.toContain('Momento:')
    expect(texto).not.toContain('Indicador:')
  })

  // Una ficha donde SÓLO se escribió la barrera es trabajo del maestro a medias,
  // no una fila vacía: antes se descartaba y su observación se perdía.
  it('no descarta una ficha en la que sólo se anotó la barrera', async () => {
    const texto = await textoDelDocx({
      ...base,
      adaptaciones: {
        general: '',
        significativas: [{ barrera: 'No alcanza el material desde su silla.' }],
      },
    })
    expect(texto).toContain('No alcanza el material desde su silla.')
  })

  it('sin estudiantes no imprime la tabla vacía, que se llevaba una hoja casi en blanco', async () => {
    const texto = await textoDelDocx(base)
    expect(texto).not.toContain('ADAPTACIONES CURRICULARES SIGNIFICATIVAS')
    expect(texto).not.toContain('Estudiante 1:')
    // Un estudiante sin nada escrito tampoco cuenta: es una tarjeta abierta y abandonada.
    const conVacio = { ...base, adaptaciones: { general: '', significativas: [{ contenido: '' }] } }
    expect(await textoDelDocx(conVacio)).not.toContain('ADAPTACIONES CURRICULARES SIGNIFICATIVAS')
  })
})

describe('la necesidad con su subtipo', () => {
  it('el documento dice «Discapacidad visual», no sólo «Discapacidad»', async () => {
    const datos = {
      ...base,
      adaptaciones: {
        general: '',
        significativas: [{ tipo: 'Discapacidad', subtipo: 'Visual', adaptacion: 'Material en braille.' }],
      },
    }
    expect(await textoDelDocx(datos)).toContain('Discapacidad visual')
  })

  it('una tarjeta con sólo los temas marcados no se imprime como estudiante', async () => {
    const datos = {
      ...base,
      adaptaciones: { general: '', significativas: [{ contenido: 'Multiplicación', tipo: '' }] },
    }
    expect(await textoDelDocx(datos)).not.toContain('ADAPTACIONES CURRICULARES SIGNIFICATIVAS')
  })
})
