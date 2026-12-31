import { describe, it, expect } from 'vitest'
import {
  ALBUM,
  albumDe,
  avanzar,
  bienAprendido,
  numeroDeRepaso,
  repasosDeHoy,
  repasosHechos,
  monedasCasa,
  enTemporadaNavidad,
  minutosConMonedas,
  rondaSinMonedas,
  monedasRonda,
  chispasPorAciertos,
  totalMonedas,
  cambiarNivel,
  cerrarCasa,
  cerrarRonda,
  cerrarPractica,
  nivelConDificultad,
  dificultadPosible,
  clasificar,
  comparacionRonda,
  diasDeLaSemana,
  informe,
  listaTablas,
  modoDe,
  progresoVacio,
  resumenSemana,
  siguienteDe,
  sumarDias,
  tocaRepaso,
  ultimasRondas,
  umbral,
} from './escalera.js'

const D1 = '2026-10-18'
const D2 = '2026-10-19'
const pr = (nivel, extra = {}) => ({ ...progresoVacio(), nivel, ...extra })
const ronda = (solo, ayuda = 0, no = 0) => [
  ...Array(solo).fill('solo'),
  ...Array(ayuda).fill('ayuda'),
  ...Array(no).fill('no'),
]

describe('escalera 🌱 → 🌿 → ⭐ → ✅', () => {
  it('sube con 5 de 6 resueltas SOLO; con ayuda no alcanza para subir', () => {
    expect(umbral(6)).toBe(5)
    expect(umbral(3)).toBe(3)
    expect(cerrarRonda(pr('N'), ronda(5, 1), D1).pr.nivel).toBe('P')
    const r = cerrarRonda(pr('N'), ronda(4, 2), D1)
    expect(r.tipo).toBe('falta')
    expect(r.pr.nivel).toBe('N')
    expect(r.msg).toContain('le faltan 1')
  })

  it('en ⭐ hacen falta dos días DISTINTOS para quedar «Superado en casa»', () => {
    const d1 = avanzar(pr('L'), true, D1)
    expect(d1.tipo).toBe('dia1')
    const mismoDia = avanzar(d1.pr, true, D1)
    expect(mismoDia.tipo).toBe('dia1')
    expect(mismoDia.pr.dias).toEqual([D1])
    const d2 = avanzar(mismoDia.pr, true, D2)
    expect(d2.tipo).toBe('super')
    expect(d2.pr.nivel).toBe('OK')
    expect(d2.pr.repasoEn).toBe('2026-10-22') // primer repaso a los 3 días
  })

  it('el día del repaso toca; si no le sale, vuelve a ⭐ sin perder lo demás', () => {
    const sup = pr('OK', { repasoEn: '2026-10-26' })
    expect(tocaRepaso(sup, '2026-10-25')).toBe(false)
    expect(tocaRepaso(sup, '2026-10-26')).toBe(true)
    const bien = cerrarRonda(sup, ronda(6), '2026-10-26')
    expect(bien.tipo).toBe('repaso')
    expect(bien.pr.nivel).toBe('OK')
    expect(bien.pr.repasoEn).toBe('2026-11-02') // el siguiente, a los 7 días
    const mal = cerrarRonda(sup, ronda(2, 2, 2), '2026-10-26')
    expect(mal.tipo).toBe('baja')
    expect(mal.pr.nivel).toBe('L')
    expect(mal.pr.dias).toEqual([])
  })

  it('jugar otra vez algo superado antes del repaso es práctica: no lo baja ni gasta el repaso', () => {
    const sup = pr('OK', { repasoEn: '2026-10-26', dias: [D1, D2] })
    const mal = cerrarRonda(sup, ronda(2, 2, 2), '2026-10-20')
    expect(mal.tipo).toBe('practica')
    expect(mal.pr.nivel).toBe('OK')
    expect(mal.pr.repasoEn).toBe('2026-10-26')
    expect(mal.pr.dias).toEqual([D1, D2])
    expect(mal.bajar).toBe(false)
    expect(mal.pr.historial.at(-1).nivel).toBe('OK')
    const bien = cerrarRonda(sup, ronda(6), '2026-10-20')
    expect(bien.pr.repasoEn).toBe('2026-10-26')
    // Lo mismo si el papá cuenta «Le costó» en casa.
    expect(cerrarCasa(sup, 'costo', '2026-10-20').pr.nivel).toBe('OK')
    // Ya hecho el repaso, seguir jugando nunca lo baja.
    expect(cerrarRonda(pr('OK', { repasoEn: null }), ronda(0, 0, 6), '2026-11-30').pr.nivel).toBe(
      'OK',
    )
  })

  it('repasos espaciados: a los 3, 7 y 21 días, y después queda bien aprendido', () => {
    let p = cerrarRonda(pr('L', { dias: [D1] }), ronda(6), D2).pr
    expect(p.repasoEn).toBe('2026-10-22')
    expect(numeroDeRepaso(p)).toBe('Repaso 1 de 3')
    p = cerrarRonda(p, ronda(6), '2026-10-22').pr
    expect(repasosHechos(p)).toBe(1)
    expect(p.repasoEn).toBe('2026-10-29')
    // Practicar antes de la fecha no cuenta como repaso.
    p = cerrarRonda(p, ronda(6), '2026-10-25').pr
    expect(repasosHechos(p)).toBe(1)
    p = cerrarRonda(p, ronda(6), '2026-10-30').pr // un día tarde también vale
    expect(p.repasoEn).toBe('2026-11-20')
    expect(numeroDeRepaso(p)).toBe('Repaso 3 de 3')
    const fin = cerrarRonda(p, ronda(6), '2026-11-20')
    expect(fin.msg).toContain('bien aprendido')
    expect(fin.pr.repasoEn).toBe(null)
    expect(bienAprendido(fin.pr)).toBe(true)
    expect(tocaRepaso(fin.pr, '2027-01-01')).toBe(false)
  })

  it('si falla un repaso y lo vuelve a superar, los repasos empiezan de nuevo', () => {
    let p = cerrarRonda(pr('L', { dias: [D1] }), ronda(6), D2).pr
    p = cerrarRonda(p, ronda(6), '2026-10-22').pr
    p = cerrarRonda(p, ronda(1, 1, 4), '2026-10-29').pr
    expect(p.nivel).toBe('L')
    p = cerrarRonda(p, ronda(6), '2026-10-30').pr
    p = cerrarRonda(p, ronda(6), '2026-10-31').pr
    expect(p.nivel).toBe('OK')
    expect(repasosHechos(p)).toBe(0)
    expect(p.repasoEn).toBe('2026-11-03')
  })

  it('los repasos de hoy salen en el orden del camino', () => {
    const lista = [{ id: 'a' }, { id: 'b' }, { id: 'c' }]
    const prog = {
      a: pr('OK', { repasoEn: '2026-11-07' }),
      b: pr('OK', { repasoEn: '2026-11-06' }),
      c: pr('L'),
    }
    expect(repasosDeHoy(lista, prog, '2026-11-06').map((x) => x.id)).toEqual(['b'])
  })

  it('si casi nada le salió solo, se ofrece bajar un escalón (nunca en 🌱)', () => {
    expect(cerrarRonda(pr('P'), ronda(2, 2, 2), D1).bajar).toBe(true)
    expect(cerrarRonda(pr('P'), ronda(3, 3), D1).bajar).toBe(false)
    expect(cerrarRonda(pr('N'), ronda(0, 0, 6), D1).bajar).toBe(false)
  })

  it('el historial guarda cada ronda y se corta en 15 (22-12-2026: antes 30)', () => {
    let p = pr('N')
    for (let i = 0; i < 35; i++) p = cerrarRonda(p, ronda(1, 0, 5), D1).pr
    expect(p.historial).toHaveLength(15)
    expect(p.historial[14]).toMatchObject({ fecha: D1, nivel: 'N', solo: 1, ayuda: 0, no: 5 })
  })

  it('al recortar no se pierde el día en que lo superó, y el escalón no cambia', () => {
    const superado = { fecha: '2026-10-01', nivel: 'OK', tipo: 'super' }
    const rondas = Array.from({ length: 30 }, (_, i) => ({
      fecha: `2026-11-${String(1 + (i % 28)).padStart(2, '0')}`,
      nivel: 'OK',
      solo: 6,
      tipo: 'repaso',
    }))
    let p = { ...pr('OK'), historial: [superado, ...rondas] }
    p = cerrarRonda(p, ronda(6, 0, 0), D1).pr
    expect(p.historial[0]).toBe(superado)
    expect(p.historial.length).toBeLessThanOrEqual(16)
    expect(p.nivel).toBe('OK')
  })

  it('no modifica el progreso que recibe', () => {
    const p = pr('L', { dias: [D1] })
    avanzar(p, true, D2)
    expect(p).toEqual(pr('L', { dias: [D1] }))
  })
})

describe('paradas «en casa»', () => {
  it('expresión oral, producción de textos y fluidez se hacen en casa, no en pantalla (Art. 52)', () => {
    expect(modoDe('cyl-3-eo-f0')).toBe('casa')
    expect(modoDe('cyl-3-pt-f0')).toBe('casa')
    expect(modoDe('cyl-3-fl-f0')).toBe('casa')
    expect(modoDe('mat-3-n-f0')).toBe('juego')
  })

  it('«Lo hicimos» en su nivel sube como 5 de 6 en el juego; «Le costó» no', () => {
    expect(cerrarCasa(pr('N'), 'si', D1).pr.nivel).toBe('P')
    const costo = cerrarCasa(pr('N'), 'costo', D1)
    expect(costo.tipo).toBe('falta')
    expect(costo.pr.historial[0]).toMatchObject({ casa: true, resultado: 'costo' })
  })
})

describe('informe para el papá', () => {
  it('reconoce el tipo de error con el número que eligió', () => {
    const mul = { op: 'mul', a: 3, b: 4, p: 12 }
    expect(clasificar(mul, 7)).toBe('suma')
    expect(clasificar(mul, 16)).toBe('vecina')
    expect(clasificar(mul, 13)).toBe('tabla')
    const div = { op: 'div', a: 3, b: 4, p: 12 }
    expect(clasificar(div, 9)).toBe('resta')
    expect(clasificar(div, 5)).toBe('reparto')
    expect(clasificar({ tipo: 'lectura' }, 'x')).toBe(null)
  })

  it('pone su propio ejemplo y la tabla difícil sólo con dos errores o más', () => {
    const uno = [{ tipo: 'suma', x: 7, pregunta: '3 × 4 = ?', op: 'mul', a: 3, b: 4 }]
    const inf1 = informe('mat-3-n-f0', uno, { solo: 5, ayuda: 0, no: 1 })
    expect(inf1.que[0]).toContain('en 3 × 4 respondió 7')
    expect(inf1.tablas).toEqual([])
    expect(inf1.consejos).toHaveLength(1)
    const dos = [...uno, { tipo: 'reparto', x: 5, pregunta: '42 ÷ 6 = ?', op: 'div', a: 6, b: 7 }]
    expect(informe('mat-3-n-f0', dos, { solo: 4, ayuda: 0, no: 2 }).tablas).toEqual([4, 6])
    expect(listaTablas([4, 6, 9])).toBe('del 4, del 6 y del 9')
  })
})

describe('camino y semana', () => {
  const lista = [{ id: 'mat-3-n-f0' }, { id: 'mat-3-n-f1' }, { id: 'mat-3-g-f0' }]
  it('«Siguiente» es el primero no superado, en el orden del Anexo 1', () => {
    expect(siguienteDe(lista, { 'mat-3-n-f0': pr('OK') }).id).toBe('mat-3-n-f1')
    expect(siguienteDe(lista, {}).id).toBe('mat-3-n-f0')
    expect(siguienteDe(lista, Object.fromEntries(lista.map((a) => [a.id, pr('OK')])))).toBe(null)
  })

  it('las fechas cruzan de mes sin problema', () => {
    expect(sumarDias('2026-10-28', 7)).toBe('2026-11-04')
    expect(sumarDias('2026-01-03', -6)).toBe('2025-12-28')
  })

  it('el resumen cuenta sólo los últimos 7 días', () => {
    const prog = {
      'mat-3-n-f0': pr('P', {
        historial: [
          { fecha: '2026-10-01', tipo: 'sube', solo: 6, ayuda: 0 },
          { fecha: D1, tipo: 'sube', solo: 5, ayuda: 1 },
          { fecha: D2, tipo: 'falta', solo: 3, ayuda: 2 },
        ],
      }),
    }
    const s = resumenSemana(lista, prog, D2)
    expect(s).toMatchObject({ dias: 2, subio: 1, solo: 8, ayuda: 3 })
  })
})

describe('que el avance se note', () => {
  it('compara con la ronda anterior del mismo nivel, aunque hoy haya subido', () => {
    let p = pr('N')
    p = cerrarRonda(p, ronda(2, 1, 3), D1).pr
    const c = cerrarRonda(p, ronda(5, 1), D2)
    expect(c.tipo).toBe('sube')
    expect(comparacionRonda(c.pr, c.cuenta)).toMatchObject({ antes: 2, hoy: 5, dif: 3 })
    expect(comparacionRonda(c.pr, c.cuenta).msg).toContain('3 más')
  })

  it('no compara un 🌿 con un 🌱, ni la primera ronda con nada', () => {
    let p = pr('N')
    p = cerrarRonda(p, ronda(5, 1), D1).pr
    const c = cerrarRonda(p, ronda(2, 0, 4), D2)
    expect(comparacionRonda(c.pr, c.cuenta)).toBe(null)
    const primera = cerrarRonda(pr('N'), ronda(1, 0, 5), D1)
    expect(comparacionRonda(primera.pr, primera.cuenta)).toBe(null)
  })

  it('si hoy le fue peor no dice «bajó»', () => {
    let p = pr('P')
    p = cerrarRonda(p, ronda(4, 0, 2), D1).pr
    const c = cerrarRonda(p, ronda(2, 0, 4), D2)
    const r = comparacionRonda(c.pr, c.cuenta)
    expect(r.msg).toBe('Sigue practicando: la vez pasada resolvió 4 solo.')
    expect(r.msg).not.toMatch(/baj/i)
  })

  it('la semana del papá son los últimos 7 días con su letra, juego o casa', () => {
    const lista = [{ id: 'mat-3-n-f0' }, { id: 'cyl-3-fl-f0' }]
    const prog = {
      'mat-3-n-f0': pr('P', { historial: [{ fecha: D1, solo: 3, ayuda: 0, no: 3 }] }),
      'cyl-3-fl-f0': pr('N', { historial: [{ fecha: '2026-10-14', casa: true, resultado: 'si' }] }),
    }
    const d = diasDeLaSemana(lista, prog, D2)
    expect(d).toHaveLength(7)
    expect(d.at(-1)).toMatchObject({ fecha: D2, letra: 'L', hoy: true, jugo: false })
    expect(d.filter((x) => x.jugo).map((x) => x.fecha)).toEqual(['2026-10-14', D1])
  })

  it('el gráfico muestra el último aprendizaje jugado, sin las paradas en casa', () => {
    const lista = [{ id: 'mat-3-n-f0' }, { id: 'mat-3-n-f1' }]
    const h = (fecha, solo) => ({ fecha, nivel: 'N', solo, ayuda: 0, no: 6 - solo })
    const prog = {
      'mat-3-n-f0': pr('N', { historial: [h('2026-10-10', 1), h('2026-10-11', 2)] }),
      'mat-3-n-f1': pr('N', {
        historial: [h(D1, 2), { fecha: D1, casa: true, resultado: 'si' }, h(D2, 4)],
      }),
    }
    const u = ultimasRondas(lista, prog)
    expect(u.a.id).toBe('mat-3-n-f1')
    expect(u.rondas.map((r) => r.solo)).toEqual([2, 4])
    expect(ultimasRondas(lista, { 'mat-3-n-f0': pr('N', { historial: [h(D1, 1)] }) })).toBe(null)
  })
})

describe('monedas y álbum', () => {
  it('las chispas son por aciertos solito y por superar su récord, no por terminar', () => {
    let p = pr('N')
    p = monedasRonda(cerrarRonda(p, ronda(2, 1, 3), D1)).pr
    expect(p.monedas).toBe(1) // 2 solo: una chispa por cada 2 aciertos; con ayuda no suma
    const c = monedasRonda(cerrarRonda(p, ronda(6), D2), { miniReto: true })
    // 6 solo (3) + mini reto + nuevo récord (antes 2) + subió de escalón
    expect(c.monedas.ganadas).toBe(3 + 1 + 2 + 5)
    expect(c.pr.monedas).toBe(12)
    expect(c.monedas.record).toEqual({ antes: 2, nuevo: true })
    expect(c.monedas.detalle.map(([t]) => t)).toContain('¡Subió de escalón!')
  })

  it('una ronda sin ningún acierto solito no da chispas (antes daba 1 por terminar)', () => {
    const c = monedasRonda(cerrarRonda(pr('N'), ronda(0, 3, 3), D1))
    expect(c.monedas.ganadas).toBe(0)
    expect(chispasPorAciertos(0)).toBe(0)
    expect(chispasPorAciertos(1)).toBe(1)
    expect(chispasPorAciertos(5)).toBe(3)
  })

  it('el récord se compara sólo con rondas del mismo escalón y no se gana igualándolo', () => {
    let p = pr('N')
    p = monedasRonda(cerrarRonda(p, ronda(3, 0, 3), D1)).pr
    const igual = monedasRonda(cerrarRonda(p, ronda(3, 0, 3), D2))
    expect(igual.monedas.record).toEqual({ antes: 3, nuevo: false })
    expect(igual.monedas.ganadas).toBe(2)
    // La primera ronda no tiene récord que superar.
    expect(monedasRonda(cerrarRonda(pr('N'), ronda(4, 0, 2), D1)).monedas.record.antes).toBeNull()
  })

  it('en la temporada navideña (hasta el 31-12) da monedas hasta 30 minutos; después, 10', () => {
    expect(enTemporadaNavidad('2026-11-17')).toBe(false)
    expect(enTemporadaNavidad('2026-11-18')).toBe(true)
    expect(enTemporadaNavidad('2026-12-31')).toBe(true)
    expect(enTemporadaNavidad('2027-01-01')).toBe(false)
    expect(minutosConMonedas('2026-12-10')).toBe(30)
    expect(minutosConMonedas('2027-02-10')).toBe(10)
    expect(rondaSinMonedas(12, '2026-12-10')).toBe(false)
    expect(rondaSinMonedas(31, '2026-12-10')).toBe(true)
    expect(rondaSinMonedas(12, '2027-02-10')).toBe(true)
  })
  it('pasados los 10 minutos del día la ronda cuenta para la escalera pero no da monedas', () => {
    const c = monedasRonda(cerrarRonda(pr('N', { monedas: 7 }), ronda(6), D1), { sinMonedas: true })
    expect(c.pr.nivel).toBe('P')
    expect(c.pr.monedas).toBe(7)
    expect(c.monedas).toMatchObject({ ganadas: 0, sinMonedas: true })
  })

  it('en casa, intentarlo también cuenta: 3, 2 o 1', () => {
    expect(monedasCasa(cerrarCasa(pr('P'), 'si', D1), 'si').monedas.ganadas).toBe(3 + 5)
    expect(monedasCasa(cerrarCasa(pr('P'), 'costo', D1), 'costo').monedas.ganadas).toBe(2)
    expect(monedasCasa(cerrarCasa(pr('P'), 'no', D1), 'no').monedas.ganadas).toBe(1)
  })

  it('las monedas nunca se pierden: ni al bajar de escalón ni al corregir el nivel', () => {
    const p = pr('OK', { monedas: 30, repasoEn: D1 })
    const baja = monedasRonda(cerrarRonda(p, ronda(1, 0, 5), D2))
    expect(baja.tipo).toBe('baja')
    expect(baja.pr.monedas).toBeGreaterThanOrEqual(30)
    expect(cambiarNivel(baja.pr, 'N').monedas).toBe(baja.pr.monedas)
  })

  it('el total suma todos los aprendizajes y el álbum da una figurita cada 20', () => {
    expect(
      totalMonedas({ a: pr('N', { monedas: 12 }), b: pr('P', { monedas: 35 }), c: pr('N') }),
    ).toBe(47)
    expect(albumDe(47)).toMatchObject({ ganadas: 2, faltan: 13, completo: false })
    expect(albumDe(0)).toMatchObject({ ganadas: 0, faltan: 20 })
    expect(albumDe(20 * ALBUM.length + 5)).toMatchObject({
      ganadas: ALBUM.length,
      completo: true,
      faltan: 0,
    })
  })
})

describe('Que el niño elija: fácil, normal o difícil', () => {
  it('fácil baja un escalón y difícil sube uno, sin salirse de 🌱 a ⭐', () => {
    expect(nivelConDificultad('P', 'facil')).toBe('N')
    expect(nivelConDificultad('P', 'dificil')).toBe('L')
    expect(nivelConDificultad('N', 'facil')).toBe('N')
    expect(nivelConDificultad('OK', 'dificil')).toBe('L')
    expect(dificultadPosible('N', 'facil')).toBe(false)
    expect(dificultadPosible('L', 'dificil')).toBe(false)
    expect(dificultadPosible('P', 'dificil')).toBe(true)
  })
  it('una ronda fácil da sus chispas pero no mueve la escalera', () => {
    const c = monedasRonda(cerrarPractica(pr('P'), ronda(6), D1, 'facil'))
    expect(c.tipo).toBe('practica')
    expect(c.pr.nivel).toBe('P')
    expect(c.pr.historial.at(-1)).toMatchObject({ nivel: 'N', solo: 6, dif: 'facil' })
    expect(c.monedas.ganadas).toBeGreaterThan(0)
  })
  it('ganar el difícil (5 de 6 solo) sube a ese escalón; perderlo no lo baja', () => {
    const gana = cerrarPractica(pr('N'), ronda(5, 1), D1, 'dificil')
    expect(gana.tipo).toBe('sube')
    expect(gana.pr.nivel).toBe('P')
    const pierde = cerrarPractica(pr('P'), ronda(1, 0, 5), D1, 'dificil')
    expect(pierde.tipo).toBe('practica')
    expect(pierde.pr.nivel).toBe('P')
    expect(pierde.bajar).toBe(false)
  })
  it('normal (o una dificultad que no cambia nada) es la ronda de siempre', () => {
    expect(cerrarPractica(pr('N'), ronda(6), D1, 'normal').tipo).toBe(
      cerrarRonda(pr('N'), ronda(6), D1).tipo,
    )
    expect(cerrarPractica(pr('L'), ronda(6), D1, 'dificil').tipo).not.toBe('practica')
  })
})
