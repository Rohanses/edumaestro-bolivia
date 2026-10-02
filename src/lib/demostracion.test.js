import { describe, expect, it } from 'vitest'
import {
  ESTILOS,
  apoyoEnLaDemostracion,
  armarCoreografia,
  ensayosDelProyecto,
  paraElPdc,
  segundosDe,
} from './demostracion.js'
import { crearDemostracionPdf } from './demostracionPdf.js'

const semanal = (inicio, n) =>
  Array.from({ length: n }, (_, i) => {
    const d = new Date(`${inicio}T12:00:00`)
    d.setDate(d.getDate() + 7 * i)
    return d.toISOString().slice(0, 10)
  })

describe('el proyecto de demostración', () => {
  // Pedido del usuario (02-10-2026): unas 8 clases en los dos meses previos.
  it('los 8 ensayos son las últimas clases antes de la fecha, dentro de dos meses', () => {
    const fechas = semanal('2026-08-03', 20)
    const e = ensayosDelProyecto({ fechas, fecha: '2026-11-20' })
    expect(e).toHaveLength(8)
    expect(e.at(-1).fecha < '2026-11-20').toBe(true)
    expect(e[0].fecha >= '2026-09-18').toBe(true)
    expect(e[0].objetivo).toBe('La música y el conteo')
    expect(e.at(-1).objetivo).toBe('Ensayo en el lugar de la demostración')
  })

  it('con menos clases, el plan se comprime sin perder pasos', () => {
    const e = ensayosDelProyecto({ fechas: semanal('2026-10-30', 3), fecha: '2026-11-20' })
    expect(e).toHaveLength(3)
    const todo = e.map((x) => x.objetivo).join(' + ')
    for (const paso of ['La música y el conteo', 'Bloque A', 'Ensayo general'])
      expect(todo).toContain(paso)
  })

  it('la coreografía dura lo pedido, repitiendo bloques en lugar de sumar nuevos', () => {
    for (const minutos of [2, 3, 4]) {
      const c = armarCoreografia({ estilo: 'basquet', minutos })
      expect(Math.abs(segundosDe(c) / 60 - minutos)).toBeLessThanOrEqual(0.2)
      const nuevos = c.filter((s) => /^[ABC]$/.test(s.parte) && !s.repite)
      expect(nuevos.length).toBeLessThanOrEqual(3)
    }
  })

  it('cada movimiento de cada estilo tiene su versión fácil', () => {
    for (const e of ESTILOS)
      for (const b of Object.values(e.bloques))
        for (const f of b.frases) expect(f.facil, `${e.id}: ${f.texto}`).toBeTruthy()
  })

  it('todos en escena: cada necesidad tiene cómo participar', () => {
    expect(apoyoEnLaDemostracion('Discapacidad intelectual')).toMatch(/pareja guía/i)
    expect(apoyoEnLaDemostracion('Discapacidad física o motora')).toMatch(/grupo se desplaza/i)
    expect(apoyoEnLaDemostracion('TEA')).toMatch(/Mismo lugar/)
    expect(apoyoEnLaDemostracion('algo raro')).toBeTruthy()
  })

  it('para el PDC: el producto con su fecha y criterios en las dimensiones', () => {
    const p = paraElPdc({ estilo: 'basquet', nombre: 'Demo', fecha: '2026-11-20' })
    expect(p.producto).toBe('Demo, presentada el 20/11.')
    expect(p.criterios.map((c) => c.split(':')[0])).toEqual(['Ser', 'Saber', 'Hacer', 'Hacer'])
  })

  it('el PDF sale con los ensayos de cada curso, sin caracteres fuera de WinAnsi', () => {
    const doc = crearDemostracionPdf({
      proyecto: { nombre: 'Demo', fecha: '2026-11-20', estilo: 'voley', minutos: 3, ensayos: 8 },
      cursos: [{ id: 'a', label: '5° A' }],
      ensayosDe: () =>
        ensayosDelProyecto({ fechas: semanal('2026-09-14', 12), fecha: '2026-11-20' }),
      neeDe: () => [{ nombre: 'QUISPE ANA', necesidad: 'TEA' }],
    })
    const texto = doc.output()
    expect(texto).toContain('PROYECTO DE DEMOSTRACI')
    expect(texto).toContain('QUISPE ANA')
    expect(JSON.stringify(ESTILOS)).not.toMatch(/[→←⇒]|\p{Extended_Pictographic}/u)
  })
})
