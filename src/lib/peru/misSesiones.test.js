import { describe, it, expect } from 'vitest'
import {
  MAX_SESIONES,
  borrarSesion,
  completar,
  copiaDe,
  guardarBorrador,
  guardarSesion,
  leerBorrador,
  listarSesiones,
  recordarDocente,
  sesionNueva,
} from './misSesiones.js'
import { cargarEjemplo, sesionVacia } from './sesionPeru.js'

function memoria() {
  const m = new Map()
  return {
    getItem: (k) => (m.has(k) ? m.get(k) : null),
    setItem: (k, v) => m.set(k, String(v)),
    m,
  }
}

describe('Mis sesiones (Perú, en el equipo)', () => {
  it('guarda, actualiza sin duplicar y lista la más reciente primero', () => {
    const st = memoria()
    const a = cargarEjemplo('feria-puno')
    guardarSesion('a', a, st, new Date('2027-03-01'))
    guardarSesion('b', sesionVacia(), st, new Date('2027-03-02'))
    guardarSesion('a', { ...a, titulo: 'Otra' }, st, new Date('2027-03-03'))
    const l = listarSesiones(st)
    expect(l.map((e) => e.id)).toEqual(['a', 'b'])
    expect(l[0].titulo).toBe('Otra')
    expect(l[1].titulo).toBe('Sesión sin título')
  })

  it('no pasa del máximo y se puede borrar', () => {
    const st = memoria()
    for (let i = 0; i < MAX_SESIONES + 5; i++) guardarSesion(`s${i}`, sesionVacia(), st)
    expect(listarSesiones(st)).toHaveLength(MAX_SESIONES)
    expect(borrarSesion('s34', st).some((e) => e.id === 's34')).toBe(false)
  })

  it('un almacén roto o lleno no rompe la pantalla', () => {
    const roto = {
      getItem: () => '{no es json',
      setItem: () => {
        throw new Error('QuotaExceeded')
      },
    }
    expect(listarSesiones(roto)).toEqual([])
    expect(leerBorrador(roto)).toBeNull()
    expect(guardarBorrador('x', sesionVacia(), roto)).toBe(false)
  })

  it('el borrador vuelve con los campos de la versión actual', () => {
    const st = memoria()
    const vieja = { datos: { grado: '5.º' }, titulo: 'Vieja', propositos: [{ competencia: 'x' }] }
    guardarBorrador('v', vieja, st)
    const b = leerBorrador(st)
    expect(b.id).toBe('v')
    expect(b.sesion.datos.grado).toBe('5.º')
    expect(b.sesion.eib).toEqual({ lengua: '', grupos: [] })
    expect(b.sesion.propositos[0].criterios).toEqual([''])
    expect(b.sesion.momentos.cierre.minutos).toBe(15)
  })

  it('recuerda IE, UGEL y docente para la siguiente sesión', () => {
    const st = memoria()
    const s = sesionVacia()
    s.datos = { ...s.datos, institucion: 'IE 70001', ugel: 'Puno', docente: 'Rosa', grado: '4.º' }
    recordarDocente(s, st)
    const n = sesionNueva(st)
    expect(n.datos.institucion).toBe('IE 70001')
    expect(n.datos.docente).toBe('Rosa')
    expect(n.datos.grado).toBe('3.º') // el grado no se arrastra: cambia de sesión a sesión
  })

  it('la copia para otra fecha no toca el original', () => {
    const a = cargarEjemplo('feria-puno')
    a.datos.fecha = '2027-03-02'
    const c = copiaDe(a)
    c.titulo = 'cambiado'
    expect(c.datos.fecha).toBe('')
    expect(a.titulo).not.toBe('cambiado')
    expect(completar(null).datos.area).toBe('Matemática')
  })
})
