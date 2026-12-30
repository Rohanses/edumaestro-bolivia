import { describe, expect, it } from 'vitest'
import { avisoFinIlimitado, claveDescartado, fechaCorta } from './avisoFinIlimitado.js'

const maestro = {
  plan: 'pro',
  plan_vence: '2026-12-31',
  rol: 'docente',
  tipo_cuenta: 'docente',
  creditos: 7,
}
const en = (iso) => Date.parse(iso)

describe('aviso de que el acceso ilimitado termina (revisión del 30-12-2026)', () => {
  it('avisa los últimos días, con la hora de Bolivia', () => {
    expect(avisoFinIlimitado(maestro, en('2026-12-27T12:00:00-04:00'))).toBeNull()
    expect(avisoFinIlimitado(maestro, en('2026-12-30T12:00:00-04:00'))).toEqual({
      fase: 'antes',
      dias: 1,
      vence: '2026-12-31',
    })
    // 31-12 a las 21:00 en Bolivia ya es 1-1 en Greenwich, pero sigue siendo su último día.
    expect(avisoFinIlimitado(maestro, en('2026-12-31T21:00:00-04:00'))).toEqual({
      fase: 'antes',
      dias: 0,
      vence: '2026-12-31',
    })
  })
  it('después avisa tres semanas y se retira solo', () => {
    expect(avisoFinIlimitado(maestro, en('2027-01-01T08:00:00-04:00'))?.fase).toBe('despues')
    expect(avisoFinIlimitado(maestro, en('2027-01-21T08:00:00-04:00'))?.fase).toBe('despues')
    expect(avisoFinIlimitado(maestro, en('2027-01-22T08:00:00-04:00'))).toBeNull()
  })
  it('no avisa a quien no tiene un plan que vence', () => {
    const t = en('2026-12-30T12:00:00-04:00')
    expect(avisoFinIlimitado({ ...maestro, plan: 'free' }, t)).toBeNull()
    expect(avisoFinIlimitado({ ...maestro, plan: 'institucional', plan_vence: null }, t)).toBeNull()
    expect(avisoFinIlimitado({ ...maestro, rol: 'admin' }, t)).toBeNull()
    expect(avisoFinIlimitado({ ...maestro, tipo_cuenta: 'familia' }, t)).toBeNull()
  })
  it('cerrar el de antes no esconde el de después', () => {
    expect(claveDescartado({ fase: 'antes', vence: '2026-12-31' })).not.toBe(
      claveDescartado({ fase: 'despues', vence: '2026-12-31' }),
    )
    expect(fechaCorta('2026-12-31')).toBe('31 de diciembre')
  })
})
