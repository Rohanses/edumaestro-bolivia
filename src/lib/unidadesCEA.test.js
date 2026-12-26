import { describe, it, expect } from 'vitest'
import { familiaDeUnidad, temaDeUnidad, unidadesDelPlan } from './unidadesCEA.js'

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

/**
 * Con una sola plantilla, una ley, un cálculo y una prenda salían con la MISMA
 * metodología cambiando sólo el nombre. La familia de la unidad decide qué tipo
 * de actividad le toca; los contenidos mínimos, de qué trata.
 */
describe('cada unidad se trabaja según lo que es', () => {
  it('reconoce la familia por el título', () => {
    expect(familiaDeUnidad('LEY 2492 CÓDIGO TRIBUTARIO BOLIVIANO')).toBe('normativa')
    expect(familiaDeUnidad('NORMAS DE DIBUJO TÉCNICO')).toBe('dibujo')
    expect(familiaDeUnidad('SEGURIDAD EN LA INDUSTRIA VITIVINICOLA')).toBe('seguridad')
    expect(familiaDeUnidad('PROTECCIÓN DE DATOS')).not.toBe('seguridad')
    expect(familiaDeUnidad('REGLA DE TRES')).toBe('calculo')
    expect(familiaDeUnidad('PROGRAMACIÓN ORIENTADA A OBJETOS')).toBe('digital')
    expect(familiaDeUnidad('DIAGNÓSTICO Y PROCESOS DE REPARACIÓN DEL MOTOR')).toBe('mantenimiento')
    expect(familiaDeUnidad('COSTOS POR PROCESOS')).toBe('gestion')
    expect(familiaDeUnidad('AT THE AIRPORT')).toBe('idioma')
    expect(familiaDeUnidad('ELABORACIÓN DE SALSAS MADRES Y DERIVADAS')).toBe('oficio')
  })

  it('una ley se trabaja con casos y artículos, no «presentando el trabajo»', () => {
    const [fila] = unidadesDelPlan(
      plan(
        'MÓDULO\n• 1. LEY 1606. Y SUS DECRETOS\n• 1.1. Alcance.\n• 1.2. Sanciones.',
        'Contaduría General',
      ),
    )
    expect(fila.momentos.produccion).toMatch(/artículos/)
    expect(fila.criterios).toMatch(/HACER: .*citando el artículo/)
    // Sin el punto del PDF en mitad de la frase y con su artículo.
    expect(fila.momentos.teoria).toContain('Estudiamos la Ley 1606 y sus decretos')
  })

  it('la Teoría y el SABER nombran los contenidos mínimos de la unidad', () => {
    const [fila] = unidadesDelPlan(plan(MODULO_OFICIAL))
    expect(fila.momentos.teoria).toContain(
      'la fecundación, etapas del embarazo, etapa embrionaria y etapa fetal',
    )
    expect(fila.criterios).toContain(
      'SABER: Explica los contenidos de desarrollo prenatal: la fecundación',
    )
  })

  it('sin contenidos mínimos, la Teoría no deja una lista vacía', () => {
    const [fila] = unidadesDelPlan(plan('Ecosistemas', 'Ciencias Naturales'))
    expect(fila.momentos.teoria).not.toMatch(/——|— —/)
    expect(fila.criterios).toContain(
      'SABER: Explica los conceptos y procedimientos de ecosistemas.',
    )
  })

  it('separa el desglose que el PDF pegó en la línea de la unidad', () => {
    const [fila] = unidadesDelPlan(
      plan(
        'MÓDULO\n• 3. BOBINADOS DE MOTORES MONOFÁSICOS 3.1 Definición de un devanado - Tipos de devanados',
        'Electricidad Industrial',
      ),
    )
    expect(fila.titulo).toBe('BOBINADOS DE MOTORES MONOFÁSICOS')
    expect(fila.contenidosMinimos).toBe('Definición de un devanado\nTipos de devanados')
  })

  it('contrae «de el» y «a el» con el lugar de la carrera', () => {
    for (const t of ['LEY 1606', 'MARCO NORMATIVO', 'TARTAS', 'CÁLCULO DE COSTOS']) {
      const [fila] = unidadesDelPlan(plan(`M\n• 1. ${t}`, 'Electricidad Industrial'))
      expect(Object.values(fila.momentos).join(' ')).not.toMatch(/\bde el\b|\ba el\b/)
    }
  })

  it('todas las familias conservan la Valoración metacognitiva', () => {
    for (const t of [
      'LEY 1606',
      'NORMAS DE DIBUJO',
      'REGLA DE TRES',
      'EXCEL',
      'SEGURIDAD',
      'TARTAS',
    ]) {
      const [fila] = unidadesDelPlan(plan(`M\n• 1. ${t}`, 'Gastronomía'))
      expect(fila.momentos.valoracion).toMatch(/qué aprendimos/)
    }
  })
})
