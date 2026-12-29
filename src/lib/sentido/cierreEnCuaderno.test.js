import { describe, expect, it } from 'vitest'
import {
  TITULO_ESCRITURA,
  cierreDeMomentos,
  datosEscritura,
  escrituraRegistrada,
} from './cierreEnCuaderno.js'
import { areaAFormato } from '../pdcFormato.js'
import { planDelTrimestre } from '../cuadernoPDC.js'
import { agregarTrabajo } from '../trabajosCuaderno.js'

const secuencia = {
  practica: { texto: 'Leemos la factura de luz.' },
  teoria: { texto: 'Estudiamos la función lineal.' },
  valoracion: { texto: 'Reflexionamos.' },
  criterios: [],
}
const formato = areaAFormato(
  {
    area: 'Matemática',
    semanas: [1, 2, 3, 4].map((i) => ({
      contenido: {
        id: `c${i}`,
        titulo: i <= 2 ? 'La función lineal' : 'Ecuaciones de primer grado',
      },
      secuencia,
      periodos: 4,
    })),
  },
  { nivel: 'Secundaria', grado: '3ro' },
)

describe('la escritura de cierre en el Cuaderno', () => {
  it('reconoce la pregunta en la semana del PDC guardado, y nada si no la trae', () => {
    expect(cierreDeMomentos(formato.semanas[0].momentos)).toBeNull() // el cierre va en la última del tema
    expect(cierreDeMomentos(formato.semanas[1].momentos)).toMatch(/\S/)
    expect(cierreDeMomentos(formato.semanas[1].momentos)).not.toContain('Y a mí')
    expect(cierreDeMomentos('Reflexionamos: ¿Qué aprendí?')).toBeNull()
    expect(cierreDeMomentos(undefined)).toBeNull()
  })

  it('el avance del trimestre dice qué clases traen la escritura', () => {
    const pdc = { id: 'p1', num_pdc: 1, trimestre: 1, area: 'Matemática', pdc_areas: [formato] }
    const curso = { id: 'g1', level: 'Secundaria', grade: '3ro', area: 'Matemática' }
    const fechas = Array.from({ length: 12 }, (_, i) => `2026-02-${String(2 + i).padStart(2, '0')}`)
    const plan = planDelTrimestre({ curso, fechas, area: 'Matemática', elegidos: { 1: pdc } })
    const conCierre = plan.avance.filter((t) => t.cierre).map((t) => `${t.num}-${t.semana}`)
    expect(conCierre).toEqual(['1-2', '1-4'])
  })

  it('se registra como trabajo de Ser «entregó o no», una vez por clase', () => {
    const datos = datosEscritura({ fecha: '2026-02-05', tema: 'La función lineal' })
    expect(datos).toMatchObject({ dimension: 'ser', medicion: 'entrega' })
    expect(datos.titulo.startsWith(TITULO_ESCRITURA)).toBe(true)
    const { trabajos } = agregarTrabajo({}, 'g1', datos)
    expect(trabajos.g1[0]).toMatchObject({
      dimension: 'ser',
      medicion: 'entrega',
      fecha: '2026-02-05',
    })
    expect(escrituraRegistrada(trabajos, 'g1', '2026-02-05')).toBe(true)
    expect(escrituraRegistrada(trabajos, 'g1', '2026-02-06')).toBe(false)
    expect(escrituraRegistrada({}, 'g1', '2026-02-05')).toBe(false)
  })
})
