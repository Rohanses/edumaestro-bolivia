import { describe, expect, it } from 'vitest'
import { desempaquetarCuaderno, empaquetarCuaderno } from './cuadernoPaquete.js'
import {
  REINICIO_CONFIG,
  abrirCopiaComoUnidad,
  copiaDeGestion,
  cuadernoDeNuevaGestion,
  gestionTerminada,
  hayGestionMasNueva,
  leerCopia,
  mostrarAvisoNuevaGestion,
  nombreCopia,
  siguienteGestion,
} from './nuevaGestion.js'

const rangos2026 = {
  'trimestre-1': { inicio: '2026-02-02', fin: '2026-05-08' },
  'trimestre-2': { inicio: '2026-05-11', fin: '2026-08-31' },
  'trimestre-3': { inicio: '2026-09-01', fin: '2026-12-02' },
}

const cuaderno2026 = {
  data: { institution: { name: 'U.E. Simón Bolívar' }, groups: [{ id: 'c4a', label: '4° A', students: [{ name: 'Ana' }] }] },
  config: {
    gestion: '2026',
    sistema: 'regular',
    institucion: 'U.E. Simón Bolívar',
    codigo: '80730001',
    director: 'Lic. Quispe',
    maestro: 'Prof. Mamani',
    area: 'Matemática',
    diasClase: [1, 3],
    horas: { c4a: { 1: { inicio: '08:00', fin: '09:20' } } },
    hoja: 'oficio',
    rangos: { 'trimestre-3': { fin: '2026-11-27' } },
    diasSinClases: { '2026-10-23': { motivo: 'reunion' } },
    observacionesSer: { c4a: { x: [{ f: '2026-10-01', t: 'ayudo' }] } },
    clasesExtra: { e1: { fecha: '2026-11-07' } },
    ayudaAtendida: { c4a: { x: '2026-11-02' } },
  },
  selectedGroupIds: ['c4a'],
  groupDays: { c4a: [1, 3] },
  marcas: { c4a: { '2026-10-01': { x: 'F' } } },
  notas: { c4a: { '2026-10-01': { x: 3 } } },
  trabajos: { c4a: [{ id: 't1' }] },
  nee: { c4a: { x: { tipo: 'auditiva' } } },
  eleccionesPDC: { 'c4a|trimestre-3|1': 'pdc1' },
  listaPagada: 'c4a',
}

describe('¿terminó la gestión?', () => {
  it('después del último día del 3.er trimestre, sí', () => {
    expect(gestionTerminada({ gestion: '2026', rangos: rangos2026, hoy: '2026-12-03' })).toBe(true)
  })
  it('el mismo último día, todavía no', () => {
    expect(gestionTerminada({ gestion: '2026', rangos: rangos2026, hoy: '2026-12-02' })).toBe(false)
  })
  it('en pleno trimestre, no', () => {
    expect(gestionTerminada({ gestion: '2026', rangos: rangos2026, hoy: '2026-10-15' })).toBe(false)
  })
  it('ya en el año siguiente, sí aunque no haya fechas', () => {
    expect(gestionTerminada({ gestion: '2026', rangos: {}, hoy: '2027-01-10' })).toBe(true)
  })
  it('una gestión que no se entiende no dispara nada', () => {
    expect(gestionTerminada({ gestion: 'abc', rangos: rangos2026, hoy: '2027-01-10' })).toBe(false)
  })
})

describe('el aviso', () => {
  const base = { gestion: '2026', rangos: rangos2026, hoy: '2026-12-25', conLista: true }
  it('sale con lista y la gestión terminada', () => {
    expect(mostrarAvisoNuevaGestion(base)).toBe(true)
  })
  it('sin lista no sale: no hay nada que pasar', () => {
    expect(mostrarAvisoNuevaGestion({ ...base, conLista: false })).toBe(false)
  })
  it('«Todavía no» lo esconde 14 días', () => {
    expect(mostrarAvisoNuevaGestion({ ...base, pospuestoEl: '2026-12-20' })).toBe(false)
    expect(mostrarAvisoNuevaGestion({ ...base, hoy: '2027-01-03', pospuestoEl: '2026-12-20' })).toBe(true)
  })
})

describe('la gestión nueva', () => {
  it('sigue a la anterior', () => {
    expect(siguienteGestion('2026')).toBe('2027')
  })

  it('con listas nuevas: se queda la unidad, el área y el horario; se va todo lo de 2026', () => {
    const n = cuadernoDeNuevaGestion(cuaderno2026, { gestion: '2027', hoy: '2027-01-20' })
    expect(n.config).toEqual({
      gestion: '2027',
      ...REINICIO_CONFIG,
      gestionEmpezadaEl: '2027-01-20',
      sistema: 'regular',
      institucion: 'U.E. Simón Bolívar',
      codigo: '80730001',
      director: 'Lic. Quispe',
      maestro: 'Prof. Mamani',
      area: 'Matemática',
      diasClase: [1, 3],
      horas: { c4a: { 1: { inicio: '08:00', fin: '09:20' } } },
      hoja: 'oficio',
    })
    // Las fechas cambiadas de 2026 no pasan: 2027 tiene las suyas.
    expect(n.config.rangos).toEqual({})
    for (const campo of ['data', 'marcas', 'notas', 'trabajos', 'nee', 'eleccionesPDC', 'listaPagada']) {
      expect(n[campo]).toBeUndefined()
    }
  })

  it('con los mismos estudiantes: también la lista y sus NEE, pero ninguna marca ni nota', () => {
    const n = cuadernoDeNuevaGestion(cuaderno2026, { gestion: '2027', conservarListas: true })
    expect(n.data).toBe(cuaderno2026.data)
    expect(n.selectedGroupIds).toEqual(['c4a'])
    expect(n.nee).toBe(cuaderno2026.nee)
    expect(n.listaPagada).toBe('c4a')
    expect(n.marcas).toBeUndefined()
    expect(n.notas).toBeUndefined()
    expect(n.trabajos).toBeUndefined()
    expect(n.config.diasSinClases).toEqual({})
    expect(n.config.observacionesSer).toEqual({})
    expect(n.config.clasesExtra).toEqual({})
  })
})

describe('la copia de la gestión', () => {
  it('lleva todo el cuaderno y un nombre que se reconoce', () => {
    const copia = copiaDeGestion(cuaderno2026, '2026-12-25T12:00:00.000Z')
    expect(copia.tipo).toBe('copia-cuaderno')
    expect(copia.marcas).toEqual(cuaderno2026.marcas)
    expect(copia.notas).toEqual(cuaderno2026.notas)
    expect(nombreCopia(cuaderno2026)).toBe('cuaderno-2026-u-e-simon-bolivar.json')
  })

  it('sin lista no hay copia', () => {
    expect(copiaDeGestion({ config: { gestion: '2026' } })).toBeNull()
  })

  it('se vuelve a abrir tal cual', () => {
    const texto = JSON.stringify(copiaDeGestion(cuaderno2026))
    const r = leerCopia(texto)
    expect(r.gestion).toBe('2026')
    expect(r.estado.marcas).toEqual(cuaderno2026.marcas)
    expect(r.estado.tipo).toBeUndefined()
  })

  it('un archivo cualquiera no se abre', () => {
    expect(leerCopia('hola').error).toMatch(/no es una copia/)
    expect(leerCopia('{"a":1}').error).toMatch(/no es una copia/)
  })

  it('se abre como otra unidad, sin tocar el cuaderno de ahora', () => {
    const ahora = cuadernoDeNuevaGestion(cuaderno2026, { gestion: '2027' })
    const r = abrirCopiaComoUnidad({ actual: ahora, unidades: { activa: 'u1', otras: {} } }, leerCopia(JSON.stringify(copiaDeGestion(cuaderno2026))).estado)
    expect(r.unidades.activa).toBe('u2')
    expect(r.unidades.otras.u1.estado.config.gestion).toBe('2027')
    expect(r.cargar.config.gestion).toBe('2026')
    // Ya hay una 2027 al lado: en la copia de 2026 no se ofrece empezar otra vez.
    expect(hayGestionMasNueva('2026', r.unidades)).toBe(true)
    expect(hayGestionMasNueva('2027', r.unidades)).toBe(false)
  })
})

describe('la gestión nueva viaja a la cuenta', () => {
  it('sin lista todavía, igual se sube y vuelve: si no, al recargar volvía 2026', () => {
    const n = cuadernoDeNuevaGestion(cuaderno2026, { gestion: '2027', hoy: '2027-01-20' })
    const paquete = empaquetarCuaderno(n)
    expect(paquete).not.toBeNull()
    const vuelta = desempaquetarCuaderno(paquete)
    expect(vuelta.config.gestion).toBe('2027')
    expect(vuelta.data).toBeUndefined()
  })
  it('un cuaderno vacío cualquiera sigue sin subirse', () => {
    expect(empaquetarCuaderno({ config: { gestion: '2026' } })).toBeNull()
  })
})
