import { Buffer } from 'node:buffer'
import JSZip from 'jszip'
import { describe, it, expect } from 'vitest'
import { temasDeAdaptacion, alternarTemaAdaptado } from './adaptacionesTemas.js'
import { generarDocxBlob } from './docxGenerator.js'

/**
 * Un estudiante con necesidad educativa no adapta un solo tema del trimestre.
 *
 * La ventana dejaba elegir UNO: el maestro que trabaja cuatro temas tenía que
 * repetir al estudiante cuatro veces, o dejar fuera tres cuartas partes de su
 * plan. Ahora son casillas.
 *
 * Los temas viajan como texto con saltos de línea y no como arreglo: es lo que
 * ya imprimen el documento y la vista previa, y así los PDC guardados —todos
 * los de hasta hoy, con un tema— siguen abriéndose sin migrar nada. Eso es lo
 * que fijan estas pruebas.
 */

const PLAN = [
  { area: 'Matemática', titulo: 'La multiplicación' },
  { area: 'Matemática', titulo: 'La división' },
  { area: 'Matemática', titulo: 'Fracciones' },
]

describe('los temas que adapta un estudiante', () => {
  it('un PDC guardado con un solo tema se sigue leyendo igual', () => {
    expect(temasDeAdaptacion({ contenido: 'La multiplicación' })).toEqual(['La multiplicación'])
  })

  it('sin tema elegido devuelve la lista vacía, no una con texto en blanco', () => {
    expect(temasDeAdaptacion({ contenido: '' })).toEqual([])
    expect(temasDeAdaptacion({ contenido: '  \n \n ' })).toEqual([])
    expect(temasDeAdaptacion({})).toEqual([])
    expect(temasDeAdaptacion()).toEqual([])
  })

  it('marca y desmarca', () => {
    const e = { contenido: '' }
    const uno = alternarTemaAdaptado(e, 'La división', PLAN)
    expect(temasDeAdaptacion({ contenido: uno })).toEqual(['La división'])
    const dos = alternarTemaAdaptado({ contenido: uno }, 'Fracciones', PLAN)
    expect(temasDeAdaptacion({ contenido: dos })).toEqual(['La división', 'Fracciones'])
    const otra = alternarTemaAdaptado({ contenido: dos }, 'La división', PLAN)
    expect(temasDeAdaptacion({ contenido: otra })).toEqual(['Fracciones'])
  })

  // La celda del documento se lee junto a las semanas: una lista en otro orden
  // obliga a buscar.
  it('conserva el orden del plan, no el de los clics', () => {
    let c = ''
    for (const t of ['Fracciones', 'La multiplicación', 'La división']) {
      c = alternarTemaAdaptado({ contenido: c }, t, PLAN)
    }
    expect(temasDeAdaptacion({ contenido: c })).toEqual([
      'La multiplicación',
      'La división',
      'Fracciones',
    ])
  })

  // Un PDC clonado, o un tema que se quitó del plan después de adaptarlo: se
  // conserva al final para poder desmarcarlo, no desaparece solo.
  it('no pierde un tema que ya no está en el plan', () => {
    const e = { contenido: 'Un tema viejo' }
    const c = alternarTemaAdaptado(e, 'La división', PLAN)
    expect(temasDeAdaptacion({ contenido: c })).toEqual(['La división', 'Un tema viejo'])
  })
})

describe('el documento que se entrega', () => {
  it('imprime los tres temas adaptados, no solo el primero', async () => {
    const { blob } = await generarDocxBlob({
      nivel: 'Primaria',
      grado: '4°',
      area: 'Matemática',
      trimestre: 1,
      num_pdc: 1,
      maestro: 'Prof. Rosa Mamani',
      unidad_educativa: 'U.E. Simón Bolívar',
      semanas: [{ contenido: 'La multiplicación', momentos: 'Práctica…', recursos: '', periodos: '4' }],
      criterios: { ser: [], saber: [], hacer: [] },
      adaptaciones: {
        general: '',
        significativas: [
          {
            contenido: 'La multiplicación\nLa división\nFracciones',
            tipo: 'Dificultad de aprendizaje',
            barrera: 'Pierde pasos cuando la consigna es larga y sólo oral.',
            adaptacion: 'Consigna escrita paso a paso y apoyo con material concreto.',
            criterio: 'Resuelve con el material a la vista.',
          },
        ],
      },
    })
    const zip = await JSZip.loadAsync(Buffer.from(await blob.arrayBuffer()))
    const texto = (await zip.file('word/document.xml').async('string'))
      .replace(/<[^>]+>/g, ' ')
      .replace(/\s+/g, ' ')
    for (const t of ['La multiplicación', 'La división', 'Fracciones']) {
      expect(texto, `falta «${t}» en la tabla de adaptaciones`).toContain(t)
    }
  })
})
