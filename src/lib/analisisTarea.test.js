import { describe, it, expect } from 'vitest'
import { MIN_PASOS_TAREA, RUTINAS_SUGERIDAS } from '../constants/analisisTarea.js'
import { HABILIDADES_LINEA_BASE, SIN_OPORTUNIDAD } from '../constants/evaluacionEspecial.js'
import {
  avanceDeTarea,
  criterioDesdeTarea,
  esPasoObservable,
  nivelApoyoDeTarea,
  pasoCritico,
  tareaDesdeRutina,
  tareaVacia,
  validarAnalisisTarea,
} from './analisisTarea.js'
import { indicadorSugerido } from './evaluacionEspecial.js'

/** Rutina con los niveles de apoyo dados, un paso por nivel. */
const rutina = (...niveles) => ({
  tarea: 'Lavado de manos',
  pasos: niveles.map((nivelApoyo, i) => ({
    paso: `Paso ${i + 1}`,
    nivelApoyo,
    observacion: '',
  })),
})

const avisos = (obs) => obs.filter((o) => o.tipo === 'aviso')
const errores = (obs) => obs.filter((o) => o.tipo === 'error')

describe('apoyo de la rutina completa', () => {
  it('es el del paso que más ayuda necesita, no el promedio', () => {
    // Ocho pasos sin ayuda y uno con ayuda física total: la rutina NO se hace
    // sola. Promediar daría «casi independiente» y sustentaría un A.O.S.A. que
    // la R.M. 0186/2024 no permite.
    expect(nivelApoyoDeTarea(rutina(0, 0, 0, 0, 0, 0, 0, 0, 6))).toBe(6)
  })

  it('un solo paso con apoyo impide que el criterio derivado sea A.O.S.A.', () => {
    const criterio = criterioDesdeTarea(rutina(0, 0, 0, 3))
    expect(criterio.logrado).toBe(true)
    // Aunque se declarara generalizado, con apoyo el código es A.O.C.A.
    expect(indicadorSugerido({ ...criterio, contextos: 3, personas: 3 })).toBe('A.O.C.A.')
  })

  it('sin ningún paso observado no inventa un nivel', () => {
    expect(nivelApoyoDeTarea(tareaVacia('Vestido'))).toBe(SIN_OPORTUNIDAD)
    expect(nivelApoyoDeTarea(rutina(SIN_OPORTUNIDAD, SIN_OPORTUNIDAD))).toBe(SIN_OPORTUNIDAD)
  })

  it('ignora los pasos que todavía no se escribieron', () => {
    const t = rutina(0, 6)
    t.pasos.push({ paso: '   ', nivelApoyo: 6, observacion: '' })
    expect(avanceDeTarea(t).total).toBe(2)
  })
})

describe('avance de la cadena', () => {
  it('separa observados de independientes', () => {
    const a = avanceDeTarea(rutina(0, 0, 4, SIN_OPORTUNIDAD))
    expect(a).toEqual({ total: 4, observados: 3, independientes: 2 })
  })
})

describe('paso crítico', () => {
  it('señala el primer paso con el apoyo más intenso', () => {
    const critico = pasoCritico(rutina(0, 5, 3, 5))
    expect(critico).toMatchObject({ numero: 2, nivelApoyo: 5 })
  })

  it('no señala ninguno cuando la rutina ya es independiente', () => {
    expect(pasoCritico(rutina(0, 0, 0))).toBeNull()
  })

  it('no señala ninguno mientras no haya observación', () => {
    expect(pasoCritico(rutina(SIN_OPORTUNIDAD, SIN_OPORTUNIDAD))).toBeNull()
  })
})

describe('pasos observables', () => {
  it('acepta acciones que se ven hacer', () => {
    expect(esPasoObservable('Abre la llave')).toBe(true)
    expect(esPasoObservable('Reconoce el derecho y el revés de la chompa')).toBe(true)
    expect(esPasoObservable('Identifica su cepillo')).toBe(true)
  })

  it('rechaza procesos internos, con o sin tilde y sin importar la conjugación', () => {
    expect(esPasoObservable('Comprende la consigna')).toBe(false)
    expect(esPasoObservable('valorar la limpieza personal')).toBe(false)
    expect(esPasoObservable('Reflexiona sobre su higiene')).toBe(false)
  })

  it('avisa del paso no observable sin bloquear el plan', () => {
    const obs = validarAnalisisTarea([rutina(0, 0, 0)])
    expect(obs).toHaveLength(0)

    const conInterno = rutina(0, 0, 0)
    conInterno.pasos[1].paso = 'Comprende para qué sirve el jabón'
    const conObs = validarAnalisisTarea([conInterno])
    expect(errores(conObs)).toHaveLength(0)
    expect(avisos(conObs).some((o) => o.mensaje.includes('no se observa'))).toBe(true)
  })
})

describe('validación del análisis de tarea', () => {
  it('bloquea una rutina con nombre y sin pasos', () => {
    const obs = validarAnalisisTarea([{ tarea: 'Cepillado de dientes', pasos: [] }])
    expect(errores(obs)).toHaveLength(1)
    expect(obs[0].indice).toBe(0)
  })

  it('ignora las rutinas completamente vacías: el bloque es opcional', () => {
    expect(validarAnalisisTarea([tareaVacia()])).toHaveLength(0)
    expect(validarAnalisisTarea([])).toHaveLength(0)
  })

  it('avisa cuando la rutina no está desglosada', () => {
    const obs = validarAnalisisTarea([rutina(0, 0)])
    expect(errores(obs)).toHaveLength(0)
    expect(avisos(obs).some((o) => o.mensaje.includes(`menos de ${MIN_PASOS_TAREA}`))).toBe(true)
  })

  it('avisa de los pasos que faltan observar', () => {
    const obs = validarAnalisisTarea([rutina(0, 3, SIN_OPORTUNIDAD)])
    expect(avisos(obs).some((o) => o.mensaje.includes('1 de 3 pasos sin observar'))).toBe(true)
  })

  it('avisa cuando toda la cadena se registró con el mismo apoyo', () => {
    const obs = validarAnalisisTarea([rutina(4, 4, 4, 4)])
    expect(avisos(obs).some((o) => o.mensaje.includes('el mismo apoyo'))).toBe(true)
  })

  it('no llama «sin analizar» a una rutina íntegramente independiente', () => {
    // Todos los pasos en 0 también es un solo nivel, pero ahí no hay nada que
    // desglosar: el estudiante hace la rutina solo.
    const obs = validarAnalisisTarea([rutina(0, 0, 0, 0)])
    expect(obs).toHaveLength(0)
  })

  it('cada observación apunta a su rutina', () => {
    const obs = validarAnalisisTarea([rutina(0, 0, 0), { tarea: 'Vestido', pasos: [] }])
    expect(errores(obs)[0].indice).toBe(1)
  })
})

describe('criterio derivado de la rutina', () => {
  it('no da por lograda una cadena a medio observar', () => {
    const criterio = criterioDesdeTarea(rutina(0, 0, SIN_OPORTUNIDAD))
    expect(criterio.logrado).toBe(false)
    // Sin observación completa el indicador queda pendiente, no en N.A.O.
    expect(criterio.indicador).toBe('')
  })

  it('deja el indicador al maestro y nombra el instrumento', () => {
    const criterio = criterioDesdeTarea(rutina(0, 0, 0))
    expect(criterio.indicador).toBe('')
    expect(criterio.instrumento).toBe('Análisis de tarea por pasos')
    expect(criterio.dimension).toBe('Hacer')
    expect(criterio.criterio).toContain('lavado de manos')
  })

  it('la generalización arranca en cero: no se hereda de la rutina', () => {
    const criterio = criterioDesdeTarea(rutina(0, 0, 0))
    expect(criterio.contextos).toBe(0)
    expect(criterio.personas).toBe(0)
    expect(indicadorSugerido(criterio)).toBe('A.O.C.A.')
  })
})

describe('rutinas sugeridas', () => {
  it('todas traen pasos observables y suficientes para analizar', () => {
    for (const r of RUTINAS_SUGERIDAS) {
      expect(r.pasos.length, `«${r.tarea}» está poco desglosada`).toBeGreaterThanOrEqual(
        MIN_PASOS_TAREA,
      )
      for (const paso of r.pasos) {
        expect(esPasoObservable(paso), `«${paso}» no es observable`).toBe(true)
      }
    }
  })

  it('cada rutina corresponde a una habilidad de la línea de base', () => {
    // Lo que se observó al inicio es lo que después se desglosa paso a paso: si
    // la habilidad no existe, la rutina queda suelta del resto del instrumento.
    const ids = HABILIDADES_LINEA_BASE.map((h) => h.id)
    for (const r of RUTINAS_SUGERIDAS) {
      expect(ids, `«${r.tarea}» no enlaza con la línea de base`).toContain(r.habilidad)
    }
  })

  it('al insertarse quedan listas para observar, sin apoyos inventados', () => {
    const t = tareaDesdeRutina(RUTINAS_SUGERIDAS[0])
    expect(t.pasos.every((p) => p.nivelApoyo === SIN_OPORTUNIDAD)).toBe(true)
    expect(validarAnalisisTarea([t])).toHaveLength(0)
  })
})
