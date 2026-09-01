import { describe, it, expect } from 'vitest'
import { temaDeUnidad, unidadesDelPlan } from './unidadesCEA.js'

/**
 * El desglose de un módulo de CEA llega en DOS formatos y el documento tiene que
 * salir bien con los dos.
 *
 * Entender sólo el de las Guías de Trabajo dejó **23 de las 24 áreas de CEA**
 * con una fila por módulo y la columna «Contenidos mínimos» en blanco, con el
 * desglose entero guardado en la base. Se descubrió en una demostración de
 * Parvularia: «pocos temas» y un hueco vacío en el documento.
 */

// Como lo guarda el catálogo desde el PDF de Planes y Programas: el título del
// módulo encabeza y el desglose va en viñetas numeradas.
const MODULO_OFICIAL = [
  'CUIDADOS DEL NIÑO EN SUS PRIMEROS AÑOS DE VIDA',
  '• 1. DESARROLLO PRENATAL',
  '• 1.1. La fecundación, etapas del embarazo.',
  '• 1.2. Etapa embrionaria.',
  '• 1.3. Etapa fetal.',
  '• 2. PARTO Y SUS INCIDENCIAS EN EL RECIÉN NACIDO',
  '• 2.1. Tipos de parto.',
].join('\n')

// Como lo dan las Guías de Trabajo (sólo cuatro módulos de Gastronomía).
const MODULO_GUIA = [
  'INOCUIDAD, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE',
  'Unidad temática N° 1. Infraestructura adecuada :: Categorías de los restaurantes | Cocina fría',
  'Unidad temática N° 2. Normas técnicas de seguridad :: Medio ambiente',
].join('\n')

const plan = (contenido, area = 'Parvularia') => ({ area, semanas: [{ contenido }] })

describe('unidadesDelPlan · desglose oficial en viñetas', () => {
  it('abre una fila por unidad y le cuelga sus contenidos mínimos', () => {
    const filas = unidadesDelPlan(plan(MODULO_OFICIAL))
    expect(filas.map((f) => f.titulo)).toEqual([
      'DESARROLLO PRENATAL',
      'PARTO Y SUS INCIDENCIAS EN EL RECIÉN NACIDO',
    ])
    expect(filas[0].contenidosMinimos.split('\n')).toEqual([
      'La fecundación, etapas del embarazo.',
      'Etapa embrionaria.',
      'Etapa fetal.',
    ])
    expect(filas[1].contenidosMinimos).toBe('Tipos de parto.')
  })

  // El título del módulo no va numerado: si abriera unidad, cada módulo traería
  // una fila fantasma sin contenidos mínimos delante de las de verdad.
  it('no confunde el título del módulo con una unidad temática', () => {
    const filas = unidadesDelPlan(plan(MODULO_OFICIAL))
    expect(filas.some((f) => f.titulo.startsWith('CUIDADOS DEL NIÑO'))).toBe(false)
  })

  it('cuelga los sub-subniveles de la unidad que los abrió', () => {
    const filas = unidadesDelPlan(
      plan(['MÓDULO', '• 1. BASES', '• 1.3. Factores', '• 1.3.1. Socio-ambientales.'].join('\n')),
    )
    expect(filas).toHaveLength(1)
    expect(filas[0].contenidosMinimos).toBe('Factores\nSocio-ambientales.')
  })
})

describe('unidadesDelPlan · formato de la Guía de Trabajo', () => {
  it('sigue partiendo por :: y por |, como antes', () => {
    const filas = unidadesDelPlan(plan(MODULO_GUIA, 'Gastronomía'))
    expect(filas.map((f) => f.titulo)).toEqual([
      'Unidad temática N° 1. Infraestructura adecuada',
      'Unidad temática N° 2. Normas técnicas de seguridad',
    ])
    expect(filas[0].contenidosMinimos).toBe('Categorías de los restaurantes\nCocina fría')
  })
})

describe('unidadesDelPlan · módulos sin desglose', () => {
  // EMERGENTE y MODALIDADES DE GRADUACIÓN no traen desglose: los define el
  // centro. Mejor una fila con el módulo que una tabla vacía.
  it('usa el módulo como única fila', () => {
    const filas = unidadesDelPlan(plan('MODALIDADES DE GRADUACIÓN'))
    expect(filas).toHaveLength(1)
    expect(filas[0].titulo).toBe('MODALIDADES DE GRADUACIÓN')
    expect(filas[0].contenidosMinimos).toBe('')
  })

  it('una semana sin tema no aporta filas', () => {
    expect(unidadesDelPlan(plan(''))).toEqual([])
  })
})

describe('temaDeUnidad', () => {
  it('quita la viñeta y la numeración del desglose oficial', () => {
    expect(temaDeUnidad('• 1. DESARROLLO PRENATAL')).toBe('desarrollo prenatal')
  })

  it('quita el rótulo de las Guías de Trabajo', () => {
    expect(temaDeUnidad('Unidad temática N° 3. Carnes pescados y mariscos')).toBe(
      'carnes pescados y mariscos',
    )
  })

  // Va dentro de una frase: «…lo que ya sabemos sobre X». Bajar sólo la inicial
  // dejaba «sobre dESARROLLO PRENATAL».
  it('baja el título entero cuando viene todo en mayúsculas', () => {
    expect(temaDeUnidad('PARTO Y SUS INCIDENCIAS')).toBe('parto y sus incidencias')
  })

  it('respeta los nombres propios de un título normal', () => {
    expect(temaDeUnidad('Cocina de Bolivia')).toBe('cocina de Bolivia')
  })
})

describe('vocabulario de la carrera', () => {
  it('cada carrera habla de su propio lugar de trabajo', () => {
    const [parvularia] = unidadesDelPlan(plan(MODULO_OFICIAL, 'Parvularia'))
    expect(parvularia.momentos.practica).toContain('el centro infantil')
    expect(parvularia.recursos).toContain('Material didáctico')

    const [turismo] = unidadesDelPlan(plan(MODULO_OFICIAL, 'Turismo'))
    expect(turismo.momentos.practica).toContain('la ruta turística')
  })

  it('una carrera sin vocabulario propio no rompe nada', () => {
    const [fila] = unidadesDelPlan(plan(MODULO_OFICIAL, 'Carrera que no existe'))
    expect(fila.momentos.practica).toContain('el aula taller')
  })
})
