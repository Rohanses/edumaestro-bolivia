import { Buffer } from 'node:buffer'
import { describe, it, expect } from 'vitest'
import {
  construirFichaDiagnostico,
  nombreFichaDiagnostico,
} from './fichaDiagnosticoInicial.js'

/**
 * La ficha de diagnóstico de Inicial, en PDF.
 *
 * Va en la Biblioteca y NO sale del PDC: el plan de Inicial se organiza por los
 * cuatro campos del MESCP y el diagnóstico se mira por ámbitos de desarrollo,
 * que son ocho y los mismos para toda maestra. Exigir un PDC hecho para poder
 * imprimirla habría sido un peaje sin sentido.
 *
 * El test mira el PDF de verdad —bytes y contenido— porque la lección de esta
 * semana fue justo esa: comprobar que «no lanza» pasaba verde con la descarga
 * de CEA rota.
 */
const texto = (doc) => {
  const bruto = doc.output('arraybuffer')
  return Buffer.from(bruto).toString('latin1')
}

describe('ficha de diagnóstico de Inicial', () => {
  it('produce un PDF con las ocho tarjetas y sus iconos', async () => {
    const doc = await construirFichaDiagnostico({ grado: '1.er' })
    const bytes = Buffer.from(doc.output('arraybuffer'))
    // Un PDF con ocho imágenes incrustadas pesa; vacío rondaría los 2 KB.
    expect(bytes.length).toBeGreaterThan(100000)
    expect(bytes.subarray(0, 5).toString()).toBe('%PDF-')
  })

  it('escribe los ámbitos y la escala cualitativa', async () => {
    const t = texto(await construirFichaDiagnostico({ grado: '1.er' }))
    // jsPDF guarda el texto en el flujo del documento; basta con buscar las
    // palabras que no pueden faltar.
    expect(t).toContain('EVALUACI')
    expect(t).toContain('IDENTIDAD Y AUTONOM')
    expect(t).toContain('MOTRICIDAD FINA')
    expect(t).toContain('Logrado')
    expect(t).toContain('Requiere apoyo')
  })

  // Es una hoja de observación: si apareciera un puntaje contradiría la norma
  // que el propio pie de la ficha cita.
  it('no lleva puntaje ni nota numérica', async () => {
    const t = texto(await construirFichaDiagnostico({ grado: '1.er' }))
    expect(t).not.toContain('puntos')
    expect(t).not.toContain('Pts')
    expect(t).toContain('sin calificar ni comparar')
  })

  it('imprime el nombre de la maestra y su unidad educativa', async () => {
    const t = texto(
      await construirFichaDiagnostico({
        grado: '2.do',
        maestro: 'Prof. Rosa Mamani',
        unidad_educativa: 'U.E. Simon Bolivar',
      }),
    )
    expect(t).toContain('Rosa Mamani')
    expect(t).toContain('Simon Bolivar')
  })

  it('nombra el archivo sin acentos ni espacios', () => {
    expect(nombreFichaDiagnostico({ grado: '2.do' })).toBe('Ficha-diagnostica-Inicial-2.pdf')
    expect(nombreFichaDiagnostico({})).toBe('Ficha-diagnostica-Inicial-1.pdf')
  })
})
