import { describe, expect, it } from 'vitest'
import { jsPDF } from 'jspdf'
import { FAMILIAS } from '../guiasClase/index.js'
import { claseIlustrada, idsIlustrados } from './clases/index.js'
import { ANCLAS, OBJETOS, existePose } from './figuras.js'
import { hojaRegistro, paginaClase } from './paginaClase.js'

/**
 * Las clases ilustradas del cuadernillo de Educación Física. Lo que se fija
 * aquí es que la página ENTRE en una hoja (los largos) y que cada dibujo use
 * poses y material que existen: un nombre mal escrito no se ve hasta que una
 * maestra imprime 40 copias de un dibujo vacío.
 */

const guiasEF = FAMILIAS.filter((f) => f.lugar !== 'aula').flatMap((f) =>
  Object.values(f.guias).flatMap((lista) =>
    lista.map((g) => ({ ...g, familia: f.nombre, familiaId: f.id })),
  ),
)

const LARGO = {
  concepto: 230,
  clave: 26,
  pasoTitulo: 24,
  pasoTexto: 90,
  cancha: 72,
  juego: 120,
  marca: 60,
  casaTexto: 160,
  casaRegistro: 40,
  casaPregunta: 75,
  registro: 64,
}

const revisarDibujo = (d, donde) => {
  const errores = []
  if (!d) return [`${donde}: sin dibujo`]
  if (d.tablero) {
    const cas = /^[a-h][1-8]$/
    for (const p of d.tablero.piezas ?? [])
      if (!cas.test(p.c)) errores.push(`${donde}: casilla ${p.c}`)
    return errores
  }
  const personas = d.personas ?? (d.pose ? [{ pose: d.pose }] : [])
  if (!personas.length) errores.push(`${donde}: sin persona ni tablero`)
  for (const p of personas)
    if (!existePose(p.pose)) errores.push(`${donde}: pose «${p.pose}» no existe`)
  for (const o of [...(d.objetos ?? []), ...(d.extras ?? [])])
    if (!OBJETOS.includes(o.tipo)) errores.push(`${donde}: objeto «${o.tipo}» no existe`)
  for (const b of [d.balon, ...(d.balones ?? [])].filter(Boolean)) {
    if (!OBJETOS.includes(b.tipo ?? 'balon')) errores.push(`${donde}: balón «${b.tipo}» no existe`)
    if (typeof b.en === 'string' && !ANCLAS.includes(b.en))
      errores.push(`${donde}: ancla «${b.en}»`)
  }
  return errores
}

describe('clases ilustradas de Ed. Física', () => {
  // Todas las de Ed. Física 4°-6° (13-10-2026): una guía nueva sin su clase
  // ilustrada sale con la página de antes, y eso tiene que ser a propósito.
  it('cada guía de Ed. Física tiene su clase ilustrada', () => {
    expect(guiasEF.filter((g) => !claseIlustrada(g.id)).map((g) => g.id)).toEqual([])
  })

  it('cada id ilustrado es de una guía que existe', () => {
    const ids = new Set(guiasEF.map((g) => g.id))
    expect(idsIlustrados().filter((id) => !ids.has(id))).toEqual([])
  })

  it('cada clase trae todo y cabe en su hoja', () => {
    const errores = []
    for (const id of idsIlustrados()) {
      const c = claseIlustrada(id)
      const largo = (v, max, que) => {
        if (!v || !String(v).trim()) errores.push(`${id}: falta ${que}`)
        else if (String(v).length > max)
          errores.push(`${id}: ${que} largo (${String(v).length} > ${max})`)
      }
      largo(c.concepto, LARGO.concepto, 'concepto')
      if (!(c.claves?.length >= 2 && c.claves.length <= 4)) errores.push(`${id}: 2 a 4 claves`)
      for (const k of c.claves ?? []) largo(k, LARGO.clave, 'clave')
      if (c.pasos?.length !== 3) errores.push(`${id}: deben ser 3 pasos`)
      ;(c.pasos ?? []).forEach((p, i) => {
        largo(p.titulo, LARGO.pasoTitulo, `paso ${i + 1} título`)
        largo(p.texto, LARGO.pasoTexto, `paso ${i + 1} texto`)
        errores.push(...revisarDibujo(p.dibujo, `${id} paso ${i + 1}`))
      })
      if (!(c.cancha?.length >= 3 && c.cancha.length <= 5))
        errores.push(`${id}: 3 a 5 líneas de cancha`)
      for (const l of c.cancha ?? []) largo(l, LARGO.cancha, 'línea de cancha')
      largo(c.juego, LARGO.juego, 'juego')
      if (c.marca) largo(c.marca, LARGO.marca, 'marca')
      largo(c.casa?.texto, LARGO.casaTexto, 'casa')
      if (c.casa?.registro) largo(c.casa.registro, LARGO.casaRegistro, 'registro de casa')
      largo(c.casa?.pregunta, LARGO.casaPregunta, 'pregunta de casa')
      largo(c.registro?.ser, LARGO.registro, 'registro SER')
      largo(c.registro?.saber, LARGO.registro, 'registro SABER')
      largo(c.registro?.hacer, LARGO.registro, 'registro HACER')
    }
    expect(errores).toEqual([])
  })

  it('la página del estudiante y la hoja de registro salen en una hoja cada una', () => {
    for (const id of idsIlustrados()) {
      const guia = guiasEF.find((g) => g.id === id)
      const doc = new jsPDF({ unit: 'mm', format: 'letter' })
      paginaClase(doc, {
        clase: { numero: 1, fecha: '2026-03-02' },
        guia,
        curso: { grado: '4' },
        total: 12,
        pie: '',
      })
      expect(doc.getNumberOfPages()).toBe(1)
    }
  })

  // Con un curso de 35 la lista entra en una hoja; con más, sigue en otra.
  it('la hoja de registro: 35 estudiantes en una hoja', () => {
    const guia = guiasEF.find((g) => g.id === idsIlustrados()[0])
    const curso = (n) => ({
      label: '4° A',
      students: Array.from({ length: n }, (_, i) => ({ name: `Estudiante ${i + 1}` })),
    })
    const hojas = (n) => {
      const doc = new jsPDF({ unit: 'mm', format: 'letter' })
      hojaRegistro(doc, { clase: { numero: 1 }, guia, curso: curso(n) })
      return doc.getNumberOfPages()
    }
    expect(hojas(35)).toBe(1)
    expect(hojas(45)).toBe(2)
  })
})
