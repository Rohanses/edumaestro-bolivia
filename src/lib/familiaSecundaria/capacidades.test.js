import { describe, expect, it } from 'vitest'
import {
  CAPACIDADES_FAMILIA,
  LUGARES,
  TOTAL_RONDA,
  actividadSecundaria,
  capacidadFamilia,
  caminoGeneral,
  informeSecundaria,
  pasosDe,
  siguientePaso,
} from './capacidades.js'
import { armarRonda } from './rondasSecundaria.js'
import { CASA } from './casa.js'
import { LECTURAS } from './lecturas.js'
import { PROBLEMAS } from './problemas.js'
import {
  albumDe,
  cerrarCasa,
  cerrarRonda,
  monedasCasa,
  monedasRonda,
  progresoVacio,
} from '../juegosFamilia/escalera.js'
import { cursoDelHijo, erroresHijo, filaHijo } from '../familiaHijos.js'

// El mismo patrón que acepta la base (migración 2026-10-20-familia-secundaria.sql).
const EN_BASE = /^sec-(lec|esc|ora|log|ind)$/
const NIVELES = ['N', 'P', 'L']
const unicas = (xs) => new Set(xs).size === xs.length

describe('las cinco capacidades', () => {
  it('son las del documento, con un id que la base acepta', () => {
    expect(CAPACIDADES_FAMILIA.map((c) => c.k).sort()).toEqual(['esc', 'ind', 'lec', 'log', 'ora'])
    for (const c of CAPACIDADES_FAMILIA) {
      expect(c.id).toMatch(EN_BASE)
      expect(c.criterios).toHaveLength(4)
    }
    expect(capacidadFamilia('sec-log').modo).toBe('juego')
    expect(capacidadFamilia('esc').modo).toBe('casa')
    expect(capacidadFamilia('mat-3-n-f0')).toBeNull()
  })
})

describe('el contenido escrito a mano', () => {
  it('Lectura: al menos 4 textos por nivel, cada uno con localiza, infiere y evalúa', () => {
    for (const n of NIVELES)
      expect(LECTURAS.filter((l) => l.nivel === n).length).toBeGreaterThanOrEqual(4)
    expect(unicas(LECTURAS.map((l) => l.id))).toBe(true)
    for (const l of LECTURAS) {
      expect(l.texto.length).toBeGreaterThan(200)
      expect(l.preguntas.map((p) => p.tipo)).toEqual(['localiza', 'infiere', 'evalua'])
      for (const p of l.preguntas) {
        expect(unicas(p.ops)).toBe(true)
        expect(p.ops[p.ok]).toBeTruthy()
        expect(p.pista).toBeTruthy()
      }
    }
  })

  it('Lógico: al menos 8 problemas por nivel, con 4 opciones distintas y su solución', () => {
    for (const n of NIVELES)
      expect(PROBLEMAS.filter((p) => p.nivel === n).length).toBeGreaterThanOrEqual(8)
    expect(unicas(PROBLEMAS.map((p) => p.id))).toBe(true)
    for (const p of PROBLEMAS) {
      expect(p.ops).toHaveLength(4)
      expect(unicas(p.ops)).toBe(true)
      expect(p.pista && p.como).toBeTruthy()
    }
  })

  it('una actividad en casa por capacidad y nivel, con la forma de Primaria', () => {
    for (const c of CAPACIDADES_FAMILIA)
      for (const n of NIVELES) {
        const a = CASA[c.k][n]
        expect(a.titulo && a.decir && a.logro && a.sinMateriales && a.seFrustro).toBeTruthy()
        expect(a.minutos).toBeLessThanOrEqual(15)
        expect(a.explicar.length && a.practicar.length && a.ayuda.length).toBeTruthy()
        expect(a.comprobar.tipo).toBe('observar')
        expect(a.fuente).toContain('No es una actividad del Ministerio')
      }
    // Superada, repasa con la del nivel más alto.
    expect(actividadSecundaria('sec-esc', 'OK').titulo).toBe(CASA.esc.L.titulo)
  })

  it('doce lugares de Bolivia, uno cada 20 monedas', () => {
    expect(LUGARES).toHaveLength(12)
    expect(albumDe(45, LUGARES)).toMatchObject({ ganadas: 2, faltan: 15 })
    expect(albumDe(1000, LUGARES).completo).toBe(true)
  })
})

describe('la ronda', () => {
  // Azar fijo para que la prueba no dependa de la suerte.
  const azar = () => {
    let x = 7
    return () => (x = (x * 9301 + 49297) % 233280) / 233280
  }

  it('Lectura: dos textos del nivel con sus tres preguntas, y la correcta entre las opciones', () => {
    const r = armarRonda('sec-lec', 'P', { azar: azar() })
    expect(r).toHaveLength(TOTAL_RONDA)
    expect(new Set(r.map((e) => e.origen)).size).toBe(2)
    for (const e of r) {
      expect(e.ops).toContain(e.correcta)
      expect(LECTURAS.find((l) => l.id === e.origen).nivel).toBe('P')
    }
  })

  it('no repite los textos de la vez anterior si hay otros', () => {
    const a = armarRonda('sec-lec', 'N', { azar: azar() })
    const usados = [...new Set(a.map((e) => e.origen))]
    const b = armarRonda('sec-lec', 'N', { azar: azar(), evitar: usados })
    expect(b.some((e) => usados.includes(e.origen))).toBe(false)
  })

  it('Lógico: seis problemas distintos; superado, juega el nivel más alto', () => {
    const r = armarRonda('sec-log', 'OK', { azar: azar() })
    expect(r).toHaveLength(TOTAL_RONDA)
    expect(unicas(r.map((e) => e.id))).toBe(true)
    expect(r.every((e) => e.ops.includes(e.correcta) && e.id.startsWith('l-'))).toBe(true)
  })

  it('las capacidades de casa no tienen ronda', () => {
    expect(armarRonda('sec-ora', 'N')).toEqual([])
  })
})

describe('la misma recompensa que Primaria', () => {
  it('5 de 6 solo sube de escalón y da sus monedas', () => {
    const c = monedasRonda(
      cerrarRonda(progresoVacio(), ['solo', 'solo', 'solo', 'solo', 'solo', 'ayuda'], '2026-10-20'),
    )
    expect(c.pr.nivel).toBe('P')
    // 5 de 6 solo (una chispa cada 2 aciertos: 3) + 5 por subir.
    expect(c.monedas.ganadas).toBe(3 + 5)
  })

  it('en casa, «Lo hicimos» mueve la escalera y «No pudimos» igual da una moneda', () => {
    const si = monedasCasa(cerrarCasa(progresoVacio(), 'si', '2026-10-20'), 'si')
    expect(si.pr.nivel).toBe('P')
    const no = monedasCasa(cerrarCasa(progresoVacio(), 'no', '2026-10-20'), 'no')
    expect(no.pr.nivel).toBe('N')
    expect(no.monedas.ganadas).toBe(1)
  })

  it('el informe dice qué tipo de pregunta le costó, sin repetir', () => {
    const inf = informeSecundaria([{ clase: 'infiere' }, { clase: 'infiere' }, {}])
    expect(inf.que).toHaveLength(2)
    expect(inf.consejos[0]).toContain('por qué')
  })
})

describe('el hijo de Secundaria', () => {
  const f = {
    apodo: 'Lucía',
    nivel: 'Secundaria',
    grado: '5',
    paralelo: 'b',
    departamento: 'La Paz',
    municipio: 'El Alto',
    unidad_educativa: 'UE Prueba',
    acepto: true,
  }
  it('se guarda como Secundaria, de 1.° a 6.°', () => {
    expect(erroresHijo(f)).toEqual({})
    expect(filaHijo(f)).toMatchObject({ nivel: 'Secundaria', grado: 5, paralelo: 'B' })
    expect(cursoDelHijo(filaHijo(f))).toBe('5.° B de Secundaria')
  })
})

describe('el camino se nota', () => {
  const lec = capacidadFamilia('sec-lec')
  const esc = capacidadFamilia('sec-esc')
  const hoy = '2026-10-20'
  const seis = (n) => [...Array(n).fill('solo'), ...Array(6 - n).fill('no')]

  it('cada logro mueve el camino, también el primer día en ⭐', () => {
    let pr = progresoVacio()
    const vistos = [pasosDe(pr)]
    pr = cerrarRonda(pr, seis(5), hoy).pr
    vistos.push(pasosDe(pr))
    pr = cerrarRonda(pr, seis(6), hoy).pr
    vistos.push(pasosDe(pr))
    pr = cerrarRonda(pr, seis(5), hoy).pr
    vistos.push(pasosDe(pr))
    pr = cerrarRonda(pr, seis(5), '2026-10-21').pr
    vistos.push(pasosDe(pr))
    expect(vistos).toEqual([0, 1, 2, 3, 4])
    expect(pr.nivel).toBe('OK')
  })

  it('una ronda que no alcanza no mueve el camino', () => {
    const pr = cerrarRonda(progresoVacio(), seis(4), hoy).pr
    expect(pasosDe(pr)).toBe(0)
  })

  it('el camino de las cinco capacidades son 20 pasos', () => {
    const prog = { 'sec-lec': { nivel: 'OK' }, 'sec-log': { nivel: 'L', dias: [hoy] } }
    expect(caminoGeneral(CAPACIDADES_FAMILIA, prog)).toEqual({ pasos: 7, total: 20 })
    expect(caminoGeneral(CAPACIDADES_FAMILIA, {})).toEqual({ pasos: 0, total: 20 })
  })

  it('dice qué falta para el siguiente paso, con la regla real', () => {
    expect(siguientePaso(lec, progresoVacio(), hoy).detalle).toContain('5 de 6 resueltas solo')
    expect(siguientePaso(esc, progresoVacio(), hoy).detalle).toContain('«Lo hicimos»')
    const enEstrella = siguientePaso(lec, { nivel: 'L', dias: [] }, hoy)
    expect(enEstrella).toMatchObject({ hecho: 0, de: 2 })
    expect(enEstrella.detalle).toContain('2 días distintos')
    const hoyYa = siguientePaso(lec, { nivel: 'L', dias: [hoy] }, hoy)
    expect(hoyYa).toMatchObject({ hecho: 1, de: 2 })
    expect(hoyYa.detalle).toContain('otro día')
  })

  it('superada: avisa del repaso y, cuando toca, lo pide', () => {
    const pr = { nivel: 'OK', repasoEn: '2026-10-27' }
    expect(siguientePaso(lec, pr, hoy).detalle).toContain('27 oct')
    expect(siguientePaso(lec, pr, '2026-10-27').meta).toContain('repaso')
  })
})
