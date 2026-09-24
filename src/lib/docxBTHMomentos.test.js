import { describe, it, expect } from 'vitest'
import { generarDocxBlob } from './docxGenerator.js'

/**
 * El momento atado a su módulo tiene que LLEGAR al documento que se entrega.
 *
 * En BTH los momentos eran del ÁREA y hablaban en abstracto («del contenido de
 * la semana»), porque uno solo servía a los 18 módulos de la carrera. Desde
 * 2026-09-12 Mecánica Automotriz tiene los suyos por módulo (`contenido_id`),
 * y esto comprueba sobre el .docx generado —no sobre la base— que el texto
 * llega entero, con su etiqueta, sus tildes y el recurso que engancha.
 *
 * La lección de CEA: la vista previa dibuja su propio HTML y NO prueba la
 * descarga. Ahí los tres formatos entregaban un array sin empaquetar, el
 * maestro pagaba su crédito y no recibía nada.
 */
const plan = {
  nivel: 'BTH',
  area: 'Mecánica Automotriz',
  grado: '6°',
  trimestre: 1,
  num_pdc: 1,
  formato: 'periodos',
  orientacion: 'horizontal',
  objetivoHolistico: 'Asumimos responsabilidad…',
  objetivoAprendizaje: 'Diagnosticamos el estado del motor…',
  maestro: 'Docente de prueba',
  unidad_educativa: 'U.E. de prueba',
  areas: [
    {
      area: 'Mecánica Automotriz',
      objetivoHolistico: 'Asumimos responsabilidad…',
      objetivoAprendizaje: 'Diagnosticamos el estado del motor…',
      semanas: [
        {
          contenido: 'MOTORES A GASOLINA III\n• 1. DESGASTE Y AVERÍAS DEL MOTOR',
          momentos:
            'Medimos la compresión de cada cilindro de un motor y registramos el consumo de aceite para diagnosticar su desgaste. (Práctica)\n' +
            'Valoramos el diagnóstico honesto que no inventa averías, y evaluamos qué aprendimos al medir la compresión. (Valoración)',
          recursos: 'Instrumentos de medición: calibrador, micrómetro y multímetro',
          periodos: '4',
        },
      ],
    },
  ],
}

describe('el momento del módulo llega al documento', () => {
  it('se empaqueta y conserva el texto con su etiqueta', async () => {
    const { blob, nombre } = await generarDocxBlob(plan)
    expect(blob).toBeTruthy()
    expect(blob.size).toBeGreaterThan(5000)
    expect(nombre).not.toContain('undefined')

    const JSZip = (await import('jszip')).default
    const zip = await JSZip.loadAsync(await blob.arrayBuffer())
    const xml = await zip.file('word/document.xml').async('string')
    const plano = xml.replace(/<[^>]+>/g, '')
    // Con el tema al final: dos PDC del mismo N° ya no se confunden en descargas.
    expect(nombre).toBe('PDC_Mecanica-Automotriz_6_BTH_T1_N1_Motores.docx')
    // El momento llega entero, con su etiqueta y sus tildes.
    expect(plano).toContain('registramos el consumo de aceite para diagnosticar su desgaste. (Práctica)')
    // La Valoración lleva las dos caras: el juicio y la metacognición.
    expect(plano).toContain('no inventa averías, y evaluamos qué aprendimos')
    // El momento nombra su módulo en vez de hablar en abstracto.
    expect(plano).toContain('MOTORES A GASOLINA III')
    // El recurso que engancha el propio momento.
    expect(plano).toContain('calibrador, micrómetro y multímetro')
    // DECIDIR es de CEA, no de BTH.
    expect(plano).not.toContain('DECIDIR')
    expect(plano).toContain('(Práctica)')
  })

  it('sin N° de PDC el nombre no dice «undefined»', async () => {
    // `_N${d.num_pdc}` dejaba «PDC_…_T1_Nundefined.docx». Los 992 PDC guardados
    // traen su número, así que nunca llegó a un maestro, pero es la misma forma
    // de fallar que ya se había arreglado para CEA.
    const { num_pdc: _sin, ...planSinNumero } = plan
    const { nombre } = await generarDocxBlob(planSinNumero)
    expect(nombre).not.toContain('undefined')
    expect(nombre).toBe('PDC_Mecanica-Automotriz_6_BTH_T1_Motores.docx')
  })
})
