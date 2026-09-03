import { describe, it, expect } from 'vitest'
import { expandirModulos, temasDeModulo, titular, esModular } from './contenidosModulares.js'

/**
 * En BTH y CEA la unidad del catálogo es el MÓDULO, y un trimestre tiene uno o
 * dos: el maestro de Turismo abría la ventana de temas y veía dos opciones donde
 * el de Matemática ve doce. Eso se reportó como «algunas carreras salen vacías».
 * Pero el contenido está: dentro de cada módulo, el desglose oficial trae sus
 * temas numerados. Esto prueba que se abren bien y sin inventar nada.
 */

// Un módulo real de Turismo y Hotelería 4°, tal como está cargado.
const MODULO = {
  id: 4321,
  nivel: 'BTH',
  area: 'Turismo y Hotelería',
  grado: '4°',
  trimestre: 1,
  titulo: 'SEGURIDAD TURÍSTICA Y PRIMEROS AUXILIOS',
  eje_articulador: 'Educación para la producción',
  descripcion: [
    '• 1. SEGURIDAD EN TURISMO',
    '• 1.1. Principios básicos de la seguridad turística',
    '• 1.2. Variables generales de inseguridad',
    '• 1.3. Gestión de riesgo de la actividad turística',
    '• 2. EL GUÍA DE TURISMO Y LOS RIESGOS DE SU PROFESIÓN',
    '• 2.1. Preparación',
    '• 4. DERECHO LABORAL',
    '• 4.1. Derecho al trabajo y al empleo',
    '• 5. SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001',
    '• 5.1. Consumo y uso responsable de los recursos naturales',
  ].join('\n'),
}

describe('abrir un módulo en sus temas', () => {
  it('saca los temas de primer nivel, no los subtemas', () => {
    const temas = temasDeModulo(MODULO)
    expect(temas.map((t) => t.titulo)).toEqual([
      'Seguridad en turismo',
      'El guía de turismo y los riesgos de su profesión',
      'Derecho laboral',
      'Sistemas de gestión ambiental ISO 14001',
    ])
  })

  it('cada tema se queda con SUS subtemas', () => {
    const [primero, segundo] = temasDeModulo(MODULO)
    expect(primero.descripcion.split('\n')).toHaveLength(3)
    expect(primero.descripcion).toContain('Principios básicos')
    expect(segundo.descripcion).toBe('Preparación')
  })

  // El tema no existe en la base: su id compone el del módulo para poder
  // identificarlo y saber de dónde salió.
  it('el tema recuerda de qué módulo viene', () => {
    for (const t of temasDeModulo(MODULO)) {
      expect(t.idModulo).toBe(4321)
      expect(t.modulo).toBe('SEGURIDAD TURÍSTICA Y PRIMEROS AUXILIOS')
      expect(String(t.id).startsWith('4321#')).toBe(true)
      expect(t.area).toBe('Turismo y Hotelería')
      expect(t.grado).toBe('4°')
      expect(t.trimestre).toBe(1)
    }
  })

  // La numeración del PDF salta (1, 2, 4, 5): son los temas que la norma pone,
  // y rellenar el hueco sería inventar.
  it('respeta la numeración del documento aunque salte', () => {
    expect(temasDeModulo(MODULO).map((t) => t.id)).toEqual([
      '4321#1',
      '4321#2',
      '4321#4',
      '4321#5',
    ])
  })

  // 113 módulos (19 de BTH y 94 de CEA) tienen un tercer nivel de numeración.
  // Sin su patrón no casaban con nada y se perdían; en un documento normativo
  // eso es peor que sobrar.
  it('recoge el tercer nivel de numeración en vez de perderlo', () => {
    const conProfundos = {
      id: 7,
      titulo: 'GEOGRAFÍA TURÍSTICA I',
      descripcion: [
        '• 1. INTRODUCCIÓN A LA GEOGRAFÍA',
        '• 1.1. ¿Qué es geografía?',
        '• 1.2. División geográfica',
        '• 1.2.1. Geografía física',
        '• 1.2.2. Geografía humana',
        '• 2. GEOGRAFÍA TURÍSTICA',
      ].join('\n'),
    }
    const [primero, segundo] = temasDeModulo(conProfundos)
    expect(primero.descripcion.split('\n')).toHaveLength(4)
    expect(primero.descripcion).toContain('Geografía física')
    // Y sin renumerar: «1.2.1» dentro del tema 1 no puede salir como «2.1»,
    // que parecería del tema 2.
    expect(primero.descripcion).not.toMatch(/^2\.1/m)
    expect(segundo.titulo).toBe('Geografía turística')
  })

  it('un módulo sin desglose numerado se queda como está', () => {
    expect(temasDeModulo({ id: 1, titulo: 'X', descripcion: 'Un texto corrido' })).toEqual([])
    expect(temasDeModulo({ id: 1, titulo: 'X' })).toEqual([])
  })
})

describe('la lista que ve el maestro', () => {
  it('en BTH pone el módulo y debajo sus temas', () => {
    const lista = expandirModulos([MODULO], 'BTH')
    expect(lista).toHaveLength(5)
    expect(lista[0].esModulo).toBe(true)
    expect(lista[0].temasDentro).toBe(4)
    expect(lista.slice(1).every((t) => t.idModulo === 4321)).toBe(true)
  })

  // En Educación Regular el catálogo ya trae un contenido por semana: abrirlo
  // no tendría sentido y rompería la propuesta por defecto.
  it('en Primaria y Secundaria no toca nada', () => {
    expect(expandirModulos([MODULO], 'Primaria')).toEqual([MODULO])
    expect(expandirModulos([MODULO], 'Secundaria')).toEqual([MODULO])
    expect(esModular('BTH')).toBe(true)
    expect(esModular('CEA')).toBe(true)
    expect(esModular('Primaria')).toBe(false)
  })

  it('no rompe con la lista vacía', () => {
    expect(expandirModulos([], 'BTH')).toEqual([])
    expect(expandirModulos(undefined, 'BTH')).toEqual([])
  })
})

describe('los títulos se leen', () => {
  it('baja la caja alta del documento pero respeta siglas y números', () => {
    expect(titular('SEGURIDAD EN TURISMO')).toBe('Seguridad en turismo')
    expect(titular('SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001')).toBe(
      'Sistemas de gestión ambiental ISO 14001',
    )
    expect(titular('MÓDULO II DE PANADERÍA')).toBe('Módulo II de panadería')
  })

  it('lo que no viene en caja alta se respeta tal cual', () => {
    expect(titular('Marketing digital')).toBe('Marketing digital')
    expect(titular('')).toBe('')
  })
})
