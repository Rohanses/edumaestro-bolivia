import { describe, expect, it } from 'vitest'
import { PRUEBAS } from './diagnosticoInicioDatos.js'
import {
  PERIODO_DIAG,
  conDiagnostico,
  cursosConRefuerzo,
  guardarHoja,
  indicesDe,
  juntarResumenes,
  nivelDePuntaje,
  nivelacionSugerida,
  objetivosDeNivelacion,
  ponerPuntaje,
  pruebaDelCurso,
  resultadoDe,
  resumenDelCurso,
  textoDiagnostico,
  totalesDe,
} from './diagnosticoInicio.js'
import { disenoDePrueba, MAX_PREGUNTAS } from './hojaRespuestas.js'
import { claveDeMateria } from './bancoFortalecimiento.js'
import { BANCO_FORTALECIMIENTO } from './bancoFortalecimientoDatos.js'
import { aNube } from './estrategiaRespaldo.js'
import { reclavar } from './editarLista.js'

const claveDe = (s) => `N:${s.name}`
const curso = (level, g, n = 10) => ({
  id: `c-${level}-${g}`,
  level,
  grade: `${g}°`,
  parallel: 'A',
  label: `${g}° A`,
  students: Array.from({ length: n }, (_, i) => ({ name: `EST ${i + 1}` })),
})

// jsPDF con Helvetica sólo dibuja WinAnsi (cp1252): lo demás sale como basura.
const WIN_ANSI = /^[\x20-\x7E\u00A0-\u00FF\u2013\u2014\u2018\u2019\u201C\u201D\u2026\u20AC\n]*$/

describe('las pruebas del diagnóstico de inicio 2027', () => {
  const todas = ['Primaria', 'Secundaria'].flatMap((l) => [1, 2, 3, 4, 5, 6].map((g) => [l, g]))

  it('hay una prueba para cada año de Primaria y de Secundaria, y no para Inicial', () => {
    for (const [l, g] of todas) expect(conDiagnostico(curso(l, g))).toBe(true)
    expect(conDiagnostico(curso('Inicial', 1))).toBe(false)
  })

  it.each(todas)('%s %i.°: las tres partes, clave válida y entra en una hoja', (l, g) => {
    const { prueba } = pruebaDelCurso(curso(l, g))
    const idx = indicesDe(prueba)
    expect(idx.lec.length).toBeGreaterThan(0)
    expect(idx.esc.length).toBeGreaterThan(0)
    expect(idx.mat.length).toBeGreaterThan(0)
    expect(prueba.preguntas.length).toBeLessThanOrEqual(MAX_PREGUNTAS)
    for (const p of prueba.preguntas) {
      expect(WIN_ANSI.test(p.texto)).toBe(true)
      if (p.tipo === 'abierta') continue
      expect(p.opciones).toHaveLength(4)
      expect(p.correcta).toBeGreaterThanOrEqual(0)
      expect(p.correcta).toBeLessThan(4)
      expect(new Set(p.opciones).size).toBe(4)
      p.opciones.forEach((o) => expect(WIN_ANSI.test(o)).toBe(true))
    }
    // La hoja de burbujas de siempre: media carta, como las pruebas del cuaderno.
    expect(disenoDePrueba(prueba).preguntas).toHaveLength(prueba.preguntas.length)
  })

  it('los textos de lectura y las consignas sólo usan caracteres que jsPDF puede imprimir', () => {
    for (const nivel of Object.values(PRUEBAS))
      for (const d of Object.values(nivel)) {
        if (d.lectura.texto) expect(WIN_ANSI.test(d.lectura.texto)).toBe(true)
        if (d.escritura.consigna) expect(WIN_ANSI.test(d.escritura.consigna)).toBe(true)
        expect(WIN_ANSI.test(d.mide)).toBe(true)
      }
  })

  it('las respuestas correctas no caen siempre en la misma letra', () => {
    for (const [l, g] of todas.filter(([, g]) => g > 1 || true)) {
      const { prueba } = pruebaDelCurso(curso(l, g))
      const letras = new Set(prueba.preguntas.filter((p) => p.tipo !== 'abierta').map((p) => p.correcta))
      if (l === 'Primaria' && g === 1) continue
      expect(letras.size).toBeGreaterThan(1)
    }
  })

  it('1.° de Primaria es individual: el maestro anota 0 o 1 en cada tarea', () => {
    const { prueba, datos } = pruebaDelCurso(curso('Primaria', 1))
    expect(datos.individual).toBe(true)
    expect(prueba.preguntas.every((p) => p.tipo === 'abierta' && p.opciones.length === 2)).toBe(true)
  })

  it('la escritura es la rúbrica de 4 criterios, 0 a 2 cada uno', () => {
    const { prueba } = pruebaDelCurso(curso('Primaria', 4))
    expect(totalesDe(prueba).esc).toBe(8)
  })
})

describe('niveles', () => {
  it('70 % o más es Logrado, 40 % En proceso, menos No logrado', () => {
    expect(nivelDePuntaje(7, 10)).toBe('L')
    expect(nivelDePuntaje(6, 10)).toBe('P')
    expect(nivelDePuntaje(4, 10)).toBe('P')
    expect(nivelDePuntaje(3, 10)).toBe('N')
    expect(nivelDePuntaje(null, 10)).toBe('')
  })
})

describe('registrar y agrupar', () => {
  const c = curso('Primaria', 3, 4)
  const { prueba } = pruebaDelCurso(c)
  const idx = indicesDe(prueba)

  it('una hoja leída da las tres partes y su nivel, y no toca otros periodos', () => {
    const respuestas = prueba.preguntas.map((p, i) =>
      idx.lec.includes(i) ? p.correcta : idx.esc.includes(i) ? 2 : idx.mat.indexOf(i) < 3 ? p.correcta : null,
    )
    const antes = { [c.id]: { t1: { x: { 'd:a': 'N' } } } }
    const { refuerzo, puntajes } = guardarHoja(antes, { curso: c, clave: 'N:EST 1', prueba, respuestas })
    expect(puntajes.lec.aciertos).toBe(puntajes.lec.total)
    expect(puntajes.esc.aciertos).toBe(8)
    expect(puntajes.mat.aciertos).toBe(3)
    const r = resultadoDe(refuerzo, c, 'N:EST 1')
    expect(r.lec.nivel).toBe('L')
    expect(r.mat.nivel).toBe('N')
    expect(refuerzo[c.id].t1).toEqual(antes[c.id].t1)
    expect(refuerzo[c.id][PERIODO_DIAG]['N:EST 1']['r:mat']).toBe('1110000000')
  })

  it('a mano: el puntaje se limita a la parte y borrarlo borra el nivel', () => {
    let r = ponerPuntaje({}, { curso: c, clave: 'N:EST 2', parte: 'mat', puntos: 99, total: 10 })
    expect(resultadoDe(r, c, 'N:EST 2').mat).toEqual({ puntos: 10, nivel: 'L' })
    r = ponerPuntaje(r, { curso: c, clave: 'N:EST 2', parte: 'mat', puntos: '', total: 10 })
    expect(resultadoDe(r, c, 'N:EST 2').mat).toEqual({ puntos: null, nivel: '' })
  })

  it('el resumen separa al curso por nivel y encuentra el dominio flojo de Matemática', () => {
    let r = {}
    c.students.forEach((s, i) => {
      const respuestas = prueba.preguntas.map((p, k) =>
        idx.lec.includes(k) ? (i < 3 ? null : p.correcta) : idx.esc.includes(k) ? 1 : p.dominio === 'n' ? p.correcta : null,
      )
      r = guardarHoja(r, { curso: c, clave: claveDe(s), prueba, respuestas }).refuerzo
    })
    const res = resumenDelCurso(r, c, claveDe)
    expect(res.evaluados).toBe(4)
    expect(res.partes.lec.N).toHaveLength(3)
    expect(res.partes.lec.L).toEqual(['EST 4'])
    expect(res.partes.esc.P).toHaveLength(4)
    expect(res.dominioDebil).not.toBe('n')

    const sug = nivelacionSugerida(res)
    // Lectura y Escritura necesitan nivelación; se buscan en el banco del grado ANTERIOR.
    expect(sug.map((s) => s.parte)).toEqual(expect.arrayContaining(['lec', 'esc']))
    expect(sug.every((s) => s.grado === 2)).toBe(true)
    const texto = textoDiagnostico(res, 'lec')
    expect(texto).toBe('Diagnóstico de inicio 2027, Lectura: 3 de 4 estudiantes en No logrado y 0 en En proceso.')
    expect(texto).not.toMatch(/EST/)
  })

  it('un curso que logró casi todo no recibe nivelación', () => {
    let r = {}
    const t = totalesDe(prueba)
    for (const s of c.students)
      for (const k of ['lec', 'esc', 'mat']) r = ponerPuntaje(r, { curso: c, clave: claveDe(s), parte: k, puntos: t[k], total: t[k] })
    expect(nivelacionSugerida(resumenDelCurso(r, c, claveDe))).toEqual([])
  })

  it('viaja con el cuaderno: sube a la cuenta sin nombres y sigue al estudiante si se corrige su nombre', () => {
    const r = ponerPuntaje({}, { curso: c, clave: 'N:EST 1', parte: 'lec', puntos: 2, total: 5 })
    const nube = aNube(r, c.id, new Map([['N:EST 1', 'abc123']]))
    expect(JSON.stringify(nube)).not.toMatch(/EST/)
    expect(nube.periodos[PERIODO_DIAG].abc123['d:lec']).toBe('P')
    const movido = reclavar({ refuerzo: r }, c.id, [['N:EST 1', 'N:EST UNO']]).refuerzo
    expect(resultadoDe(movido, c, 'N:EST UNO').lec.nivel).toBe('P')
  })
})

describe('nivelación en el PDC', () => {
  const vacio = (escolar, grado) => ({
    escolar,
    grado,
    estudiantes: 10,
    evaluados: 10,
    dominioDebil: 'g',
    partes: {
      lec: { N: ['a', 'b', 'c'], P: ['d'], L: ['e', 'f', 'g', 'h', 'i', 'j'], sin: [] },
      esc: { N: [], P: ['a'], L: Array(9).fill('x'), sin: [] },
      mat: { N: Array(5).fill('x'), P: Array(3).fill('y'), L: ['z', 'w'], sin: [] },
    },
  })

  it('Primaria: cada parte que lo necesita encuentra su objetivo en el banco, en todos los años', () => {
    for (let g = 1; g <= 6; g += 1) {
      const sug = nivelacionSugerida(vacio('primaria', g))
      expect(sug.map((s) => s.parte)).toEqual(['mat', 'lec'])
      const con = objetivosDeNivelacion(BANCO_FORTALECIMIENTO, sug)
      expect(con).toHaveLength(2)
      expect(con[0].objetivo.dominio).toBe('Geometría y medida')
      expect(con[0].objetivo.grado).toBe(Math.max(1, g - 1))
      expect(con[1].objetivo.dominio).toBe('Comprensión lectora')
    }
    // Las claves del banco son las que el PDC de Primaria ya ofrece.
    expect(claveDeMateria({ nivel: 'Primaria', area: 'Matemática' })).toBe('mat')
  })

  it('Secundaria: la capacidad de la Estrategia que corresponde a cada parte', () => {
    expect(nivelacionSugerida(vacio('secundaria', 2)).map((s) => s.capacidad)).toEqual(['log', 'lec'])
  })

  it('junta los paralelos de un PDC sin paralelo', () => {
    const j = juntarResumenes([vacio('primaria', 3), vacio('primaria', 3)])
    expect(j.estudiantes).toBe(20)
    expect(j.partes.lec.N).toHaveLength(6)
  })

  it('encuentra los cursos también en las otras unidades educativas del cuaderno', () => {
    const a = curso('Primaria', 3)
    const b = curso('Secundaria', 2)
    const estado = { data: { groups: [a] }, refuerzo: { x: 1 }, unidades: { otras: { u: { estado: { data: { groups: [b] }, refuerzo: { y: 2 } } } } } }
    expect(cursosConRefuerzo(estado).map((x) => [x.curso.id, x.refuerzo])).toEqual([
      [a.id, { x: 1 }],
      [b.id, { y: 2 }],
    ])
  })
})
