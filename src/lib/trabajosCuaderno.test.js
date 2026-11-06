import { describe, it, expect } from "vitest"

describe('recordatorios y «No presentó» (05-11-2026)', () => {
  it('pone y quita el recordatorio de un estudiante', async () => {
    const { ponerRecordatorio, recordatoriosDe } = await import('./trabajosCuaderno.js')
    const t0 = { c1: [{ id: 't1', titulo: 'Tarea', fecha: '2026-11-05', dimension: 'hacer', medicion: 'entrega' }] }
    const t1 = ponerRecordatorio(t0, 'c1', 't1', 'ana', '  Trae el lunes ')
    expect(t1.c1[0].recordatorios).toEqual({ ana: 'Trae el lunes' })
    expect(recordatoriosDe(t1.c1[0])).toBe(1)
    const t2 = ponerRecordatorio(t1, 'c1', 't1', 'ana', '')
    expect(recordatoriosDe(t2.c1[0])).toBe(0)
  })
  it('NP en un trabajo con puntaje cuenta cero y se ve «NP»', async () => {
    const { fraccion, textoDeMarca } = await import('./notasDeClase.js')
    const { productoDeTrabajo } = await import('./clasesDelMes.js')
    const conPuntaje = productoDeTrabajo({ id: 't', titulo: 'x', dimension: 'hacer', medicion: 'puntaje', sobre: 20 })
    const deEntrega = productoDeTrabajo({ id: 't', titulo: 'x', dimension: 'hacer', medicion: 'entrega' })
    expect(fraccion(conPuntaje, 'NP')).toBe(0)
    expect(textoDeMarca(conPuntaje, 'NP')).toBe('NP')
    expect(fraccion(deEntrega, 'N')).toBe(0)
    expect(textoDeMarca(deEntrega, 'N')).toBe('NP')
    expect(textoDeMarca({ medicion: 'cotejo' }, 'N')).toBe('No')
  })
})
