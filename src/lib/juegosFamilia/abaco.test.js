import { describe, expect, it } from 'vitest'
import {
  APRENDIZAJE_ABACO,
  dedoHacia,
  formaDe,
  armarRonda,
  llevaOPresta,
  modosDelGrado,
  pista,
  pistaLlevar,
  ponerNumero,
  usaAmigosDel5,
  valorDe,
  varillasDe,
} from './abaco.js'
import { APRENDIZAJES } from '../familiaAprendizajesIndice.js'

describe('el soroban', () => {
  it('pone y lee números: la cuenta de arriba vale 5 y las de abajo 1', () => {
    const e = ponerNumero(307, 3)
    expect(e).toEqual([
      { cinco: false, unos: 3 },
      { cinco: false, unos: 0 },
      { cinco: true, unos: 2 },
    ])
    expect(valorDe(e)).toBe(307)
    expect(valorDe(ponerNumero(98765, 5))).toBe(98765)
  })

  it('tiene varillas para los números del grado y cabe en el celular', () => {
    expect(varillasDe(1)).toBe(3)
    expect(varillasDe(4)).toBe(4)
    expect(varillasDe(6)).toBe(5)
  })
})

describe('cada modo cuenta para un aprendizaje de números del Anexo 1', () => {
  it('todos los aprendizajes existen y son de números y operaciones', () => {
    for (const [g, modos] of Object.entries(APRENDIZAJE_ABACO))
      for (const id of Object.values(modos)) {
        const a = APRENDIZAJES.find((x) => x.id === id)
        expect(a, id).toBeTruthy()
        expect(a.grado).toBe(Number(g))
        expect(id).toMatch(/^mat-\d-n-/)
      }
  })

  it('en 1.° formar números y sumar son aprendizajes distintos', () => {
    expect(APRENDIZAJE_ABACO[1].formar).toBe('mat-1-n-f0')
    expect(APRENDIZAJE_ABACO[1].sumar).toBe('mat-1-n-f1')
  })

  it('multiplicar sumando sólo en 3.° y 4.°', () => {
    expect(modosDelGrado(3)).toContain('multiplicar')
    expect(modosDelGrado(1)).not.toContain('multiplicar')
    expect(modosDelGrado(6)).not.toContain('multiplicar')
  })
})

describe('los retos siguen el escalón', () => {
  const muchas = (modo, g, n) => Array.from({ length: 30 }, () => armarRonda(modo, g, n)).flat()

  it('🌱 suma sin llevar y sin cruzar el 5; 🌿 con amigos del 5; ⭐ llevando', () => {
    for (const r of muchas('sumar', 2, 'N')) {
      expect(llevaOPresta(r.inicio, r.sumando, r.signo)).toBe(false)
      expect(usaAmigosDel5(r.inicio, r.sumando, r.signo)).toBe(false)
    }
    for (const r of muchas('sumar', 2, 'P')) {
      expect(llevaOPresta(r.inicio, r.sumando, r.signo)).toBe(false)
      expect(usaAmigosDel5(r.inicio, r.sumando, r.signo)).toBe(true)
    }
    for (const r of muchas('sumar', 2, 'L'))
      expect(llevaOPresta(r.inicio, r.sumando, r.signo)).toBe(true)
  })

  it('nunca da resultados negativos ni más grandes que el ábaco', () => {
    for (const g of [1, 2, 3, 4, 5, 6])
      for (const n of ['N', 'P', 'L'])
        for (const m of modosDelGrado(g))
          for (const r of muchas(m, g, n))
            for (const p of r.pasos) {
              expect(p).toBeGreaterThanOrEqual(0)
              expect(String(p).length).toBeLessThanOrEqual(varillasDe(g))
            }
  })

  it('multiplicar es sumar el mismo número una vez tras otra', () => {
    const [r] = armarRonda('multiplicar', 3, 'P')
    expect(r.pasos).toEqual(Array.from({ length: r.veces }, (_, k) => r.sumando * (k + 1)))
  })
})

describe('las pistas enseñan a los amigos del 5 y del 10', () => {
  it('amigos del 5 al sumar y al restar', () => {
    expect(pista({ tipo: 'sumar' }, 3, 7)).toBe(
      'En las unidades suma 4: amigos del 5, baja el 5 y quita 1.',
    )
    expect(pista({ tipo: 'sumar' }, 6, 3)).toBe(
      'En las unidades quita 3: amigos del 5, sube el 5 y añade 2.',
    )
  })

  it('amigos del 10 cuando hay que llevar o prestar', () => {
    expect(pistaLlevar({ tipo: 'sumar', inicio: 27, sumando: 8, signo: 1 })).toContain(
      'Sube 1 en las decenas y quita 2',
    )
    expect(pistaLlevar({ tipo: 'sumar', inicio: 32, sumando: 7, signo: -1 })).toContain(
      'Quita 1 en las decenas y añade 3',
    )
  })

  it('al formar, dice la varilla de la izquierda primero', () => {
    expect(pista({ tipo: 'formar' }, 0, 270)).toBe(
      'En las centenas va un 2: la cuenta de 5 queda arriba y sube 2 de abajo.',
    )
  })
})

describe('la mano del tutorial', () => {
  it('señala la cuenta que falta y hacia dónde moverla', () => {
    expect(dedoHacia(ponerNumero(0, 2), 1)).toEqual({ k: 1, cielo: false, b: 0, sube: true })
    expect(dedoHacia(ponerNumero(4, 2), 5)).toEqual({ k: 1, cielo: true, sube: false })
    expect(dedoHacia(ponerNumero(9, 2), 5)).toEqual({ k: 1, cielo: false, b: 0, sube: false })
    expect(dedoHacia(ponerNumero(7, 2), 12)).toMatchObject({ k: 0, b: 0, sube: true })
    expect(dedoHacia(ponerNumero(12, 2), 12)).toBeNull()
  })
})

describe('cómo se forma el número', () => {
  it('dice cuánto vale cada varilla y con qué cuentas', () => {
    expect(formaDe(ponerNumero(17, 2))).toBe('17 = 1 decena + 7 unidades (5 + 1 + 1)')
    expect(formaDe(ponerNumero(205, 3))).toBe('205 = 2 centenas (1 + 1) + 5 unidades')
    expect(formaDe(ponerNumero(0, 2))).toContain('ninguna cuenta')
  })
})
