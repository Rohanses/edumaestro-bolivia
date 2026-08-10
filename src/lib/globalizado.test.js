import { describe, it, expect } from 'vitest'
import {
  construirSemanasGlobalizado,
  resumenCampos,
  objetivosGlobalizado,
  perfilDeSalida,
  CAMPOS_INICIAL,
} from './globalizado.js'
import { OBJETIVOS_HOLISTICOS } from '../constants/sep.js'

const semana = (titulo, criterios = []) => ({
  contenido: { id: Math.random(), titulo, descripcion: '' },
  secuencia: { id: 1, titulo: 'Sec', criterios },
  periodos: 2,
})
const area = (nombre, semanas, extra = {}) => ({
  area: nombre,
  objetivo: extra.objetivo ?? null,
  objetivoHolistico: extra.objetivoHolistico ?? '',
  temas: [],
  semanas,
})

describe('construirSemanasGlobalizado', () => {
  it('1 campo → 4 filas (sus 4 semanas con sus temas)', () => {
    const areas = [
      area(CAMPOS_INICIAL[0], [semana('Tema A'), semana('Tema B'), { secuencia: null }, { secuencia: null }]),
    ]
    const filas = construirSemanasGlobalizado(areas, '1°')
    expect(filas).toHaveLength(4)
    expect(filas.every((f) => f.campo === CAMPOS_INICIAL[0])).toBe(true)
    expect(filas[0].contenido).toContain('Tema A')
    expect(filas[1].contenido).toContain('Tema B')
  })

  it('varios campos → 1 fila por campo (la primera con secuencia)', () => {
    const areas = [
      area(CAMPOS_INICIAL[0], [semana('A1'), semana('A2')]),
      area(CAMPOS_INICIAL[1], [{ secuencia: null }, semana('B2')]),
      area(CAMPOS_INICIAL[2], [semana('C1')]),
    ]
    const filas = construirSemanasGlobalizado(areas, '1°')
    expect(filas).toHaveLength(3)
    expect(filas.map((f) => f.campo)).toEqual([CAMPOS_INICIAL[0], CAMPOS_INICIAL[1], CAMPOS_INICIAL[2]])
    // del 2.º campo toma su primera semana CON secuencia (B2, no la vacía)
    expect(filas[1].contenido).toContain('B2')
  })

  it('agrupa criterios por dimensión (cualitativos, sin puntajes)', () => {
    const areas = [
      area(CAMPOS_INICIAL[0], [
        semana('Mi nombre', [
          { dimension: 'SER', texto: 'Demuestra autonomía' },
          { dimension: 'SABER', texto: 'Identifica su nombre' },
          { dimension: 'HACER', texto: 'Realiza trazos' },
        ]),
      ]),
    ]
    const fila = construirSemanasGlobalizado(areas, '1°')[0]
    expect(fila.criterios.ser).toEqual(['Demuestra autonomía'])
    expect(fila.criterios.saber).toEqual(['Identifica su nombre'])
    expect(fila.criterios.hacer).toEqual(['Realiza trazos'])
  })

  it('el perfil de salida mapea el campo a su componente y trae los perfiles del año', () => {
    // Cosmos y Pensamiento → socioafectivo
    const p1 = perfilDeSalida(CAMPOS_INICIAL[0], '1°')
    expect(p1).toContain('Desarrollo socioafectivo')
    expect(p1).toContain('identidad personal')
    // Comunidad y Sociedad → lenguaje; el 2° año difiere del 1°
    const p2 = perfilDeSalida(CAMPOS_INICIAL[1], '2°')
    expect(p2).toContain('Desarrollo del lenguaje')
    expect(p2).toContain('argumentando')
    // campo desconocido → vacío
    expect(perfilDeSalida('Materia inventada', '1°')).toBe('')
  })
})

describe('resumenCampos', () => {
  it('lista cada campo una vez (en mayúsculas) con sus temas, sin repetir', () => {
    const filas = [
      { campo: 'Cosmos y Pensamiento', contenido: 'Tema A' },
      { campo: 'Cosmos y Pensamiento', contenido: 'Tema A' },
      { campo: 'Comunidad y Sociedad', contenido: 'Tema B' },
    ]
    expect(resumenCampos(filas)).toBe('COSMOS Y PENSAMIENTO\nTema A\nCOMUNIDAD Y SOCIEDAD\nTema B')
  })
})

describe('objetivosGlobalizado', () => {
  it('holístico vacío → cae al de nivel de Inicial; objetivo del periodo = primer objetivo', () => {
    const { holistico, periodo } = objetivosGlobalizado([
      area(CAMPOS_INICIAL[0], [], { objetivo: { texto: 'Reconocemos nuestra identidad' } }),
    ])
    expect(holistico).toBe(OBJETIVOS_HOLISTICOS.Inicial)
    expect(periodo).toBe('Reconocemos nuestra identidad')
  })
})
