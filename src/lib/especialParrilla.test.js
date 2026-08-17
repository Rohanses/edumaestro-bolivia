import { describe, it, expect } from 'vitest'
import {
  AREAS_ATENCION,
  CONFIG_ATENCION,
  PERIODOS_SEMANA_CEE,
  PROGRAMAS_ESPECIAL,
  anchosParrilla,
  campoDeArea,
  camposParrilla,
  configAtencion,
  etiquetaColumna,
  instrumentosDe,
  periodosSemanaEspecial,
} from '../constants/especial.js'

// Ancho útil de la tabla en A4 vertical con márgenes de 720 dxa (el mismo que
// usa docxGeneratorEspecial). Si la suma de columnas no da exactamente este
// valor, Word desalinea la tabla.
const ANCHO_TABLA = 10466

/** Todas las combinaciones (atención, instrumento) que ofrece el ámbito. */
const todasLasConfigs = () =>
  AREAS_ATENCION.flatMap((atencion) => {
    const instrumentos = instrumentosDe(atencion)
    if (instrumentos.length === 0) return [[atencion, null, configAtencion(atencion)]]
    return instrumentos.map((i) => [atencion, i.id, configAtencion(atencion, i.id)])
  })

describe('anchos de la parrilla del .docx', () => {
  it.each(todasLasConfigs())('%s / %s reparte el ancho exacto', (_atencion, _id, cfg) => {
    const anchos = anchosParrilla(cfg, ANCHO_TABLA)
    const columnas = (cfg.conCampos ? 1 : 0) + 1 + camposParrilla(cfg).length
    expect(anchos).toHaveLength(columnas)
    expect(anchos.reduce((a, b) => a + b, 0)).toBe(ANCHO_TABLA)
    expect(anchos.every((a) => a > 0)).toBe(true)
  })

  it('da más espacio a contenidos y estrategias que a resultados', () => {
    const cfg = configAtencion('Discapacidad Intelectual', 'pdc-trimestral')
    const campos = camposParrilla(cfg)
    const anchos = anchosParrilla(cfg, ANCHO_TABLA)
    const ancho = (campo) => anchos[1 + campos.indexOf(campo)]
    expect(ancho('estrategias')).toBeGreaterThan(ancho('materiales'))
    expect(ancho('contenidos')).toBeGreaterThan(ancho('resultados'))
  })
})

describe('columnas por instrumento', () => {
  it('el PDC del trimestre lleva las cinco columnas', () => {
    const cfg = configAtencion('Discapacidad Intelectual', 'pdc-trimestral')
    expect(camposParrilla(cfg)).toEqual([
      'contenidos',
      'estrategias',
      'materiales',
      'criterios',
      'resultados',
    ])
  })

  it('el Plan Anual omite materiales y resultados (Guía 2026, 1.1.2.2)', () => {
    const cfg = configAtencion('Discapacidad Intelectual', 'plan-anual-di')
    expect(camposParrilla(cfg)).toEqual(['contenidos', 'estrategias', 'criterios'])
  })

  it('la Atención Temprana renombra estrategias y materiales', () => {
    const cfg = configAtencion('Discapacidad Intelectual', 'plan-atencion-temprana')
    expect(etiquetaColumna(cfg, 'estrategias')).toBe('Actividades')
    expect(etiquetaColumna(cfg, 'materiales')).toBe('Recursos')
  })

  it('elegir un instrumento no altera la configuración base de la atención', () => {
    configAtencion('Discapacidad Intelectual', 'plan-anual-di')
    const base = CONFIG_ATENCION['Discapacidad Intelectual']
    expect(base.instrumento).toBe('pdc-trimestral')
    expect(base.columnas).toBeUndefined()
  })
})

describe('campo de saberes por área', () => {
  it('cubre todas las áreas del currículo específico de Discapacidad Intelectual', () => {
    // El IEP anual lleva la columna CAMPOS y se planifica sobre estas áreas:
    // si alguna no está mapeada, la columna saldría vacía en el documento.
    const areas = Object.values(PROGRAMAS_ESPECIAL).flatMap((p) => p.areas)
    for (const area of areas) {
      expect(campoDeArea(area), `falta el campo de «${area}»`).not.toBe('')
    }
  })

  it('devuelve cadena vacía para un área desconocida', () => {
    expect(campoDeArea('Área inventada')).toBe('')
  })
})

describe('carga horaria de los planes de Educación Especial', () => {
  it('usa la jornada del CEE y no los periodos de un área de Regular', () => {
    // En un CEE la jornada son 5 periodos de 45 minutos al día: el plan cubre
    // esa jornada, no la carga semanal de un área suelta como en Regular.
    expect(PERIODOS_SEMANA_CEE).toBe(25)
    const cfg = configAtencion('Discapacidad Intelectual', 'pdc-trimestral')
    expect(periodosSemanaEspecial(cfg, {})).toBe(PERIODOS_SEMANA_CEE)
  })

  it('ningún instrumento hereda los 4 periodos del flujo regular', () => {
    for (const [atencion, instrumento, cfg] of todasLasConfigs()) {
      expect(
        periodosSemanaEspecial(cfg, {}),
        `${atencion} · ${instrumento ?? 'base'} heredó la carga de Regular`,
      ).toBe(PERIODOS_SEMANA_CEE)
    }
  })

  it('el plan por etapas respeta las horas mensuales que declara el docente', () => {
    // Discapacidad Visual es el único instrumento donde el docente escribe la
    // carga del estudiante, y la escribe MENSUAL: 16 h/mes son 4 por semana.
    const cfg = configAtencion('Discapacidad Visual')
    expect(periodosSemanaEspecial(cfg, { horas_mensuales: '16' })).toBe(4)
    expect(periodosSemanaEspecial(cfg, { horas_mensuales: '' })).toBe(PERIODOS_SEMANA_CEE)
  })

  it('nunca guarda cero periodos aunque el docente escriba un número muy bajo', () => {
    const cfg = configAtencion('Discapacidad Visual')
    expect(periodosSemanaEspecial(cfg, { horas_mensuales: '1' })).toBe(1)
  })
})
