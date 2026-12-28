import { describe, expect, it, vi } from 'vitest'
import {
  activarAvisos,
  avisosSoportados,
  claveEnBytes,
  datosDeSuscripcion,
  etiquetaHora,
} from './avisosPush.js'
import {
  fechaBolivia,
  horaBolivia,
  juntarNombres,
  mensajeRecordatorio,
  tocaAvisar,
} from '../../supabase/functions/avisos-familia/reglas.js'

describe('Avisos al celular: el recordatorio de CHISPA (28-12-2026)', () => {
  it('usa la hora de Bolivia (UTC−4), también al cambiar de día', () => {
    const t = new Date('2026-12-29T02:30:00Z') // 22:30 del 28 en Bolivia
    expect(horaBolivia(t)).toBe(22)
    expect(fechaBolivia(t)).toBe('2026-12-28')
  })

  it('nombra a los hijos sin repetir', () => {
    expect(juntarNombres(['Ana'])).toBe('Ana')
    expect(juntarNombres(['Ana', 'Luis', 'Ana', 'Sara'])).toBe('Ana, Luis y Sara')
    expect(mensajeRecordatorio(['Ana', 'Luis']).cuerpo).toMatch(/con Ana y Luis hoy/)
    expect(mensajeRecordatorio([]).cuerpo).toMatch(/^¿10 minutos de juego hoy\?/)
  })

  it('el aviso nunca culpa: no dice «no jugó» ni habla de rachas', () => {
    const { cuerpo } = mensajeRecordatorio(['Ana'])
    expect(cuerpo).not.toMatch(/no jug|racha|perdi/i)
  })

  it('avisa a su hora, una vez por día, y no si ya jugaron', () => {
    const sub = { activa: true, hora: 18, ultimo_envio: '2026-12-27' }
    const hoy = '2026-12-28'
    expect(tocaAvisar(sub, { hora: 18, hoy, jugoHoy: false })).toBe(true)
    expect(tocaAvisar(sub, { hora: 17, hoy, jugoHoy: false })).toBe(false)
    expect(tocaAvisar(sub, { hora: 18, hoy, jugoHoy: true })).toBe(false)
    expect(tocaAvisar({ ...sub, ultimo_envio: hoy }, { hora: 18, hoy, jugoHoy: false })).toBe(false)
    expect(tocaAvisar({ ...sub, activa: false }, { hora: 18, hoy, jugoHoy: false })).toBe(false)
  })

  it('convierte la clave pública a bytes y lee la suscripción', () => {
    expect([...claveEnBytes('AQID')]).toEqual([1, 2, 3])
    expect([...claveEnBytes('-_8')]).toEqual([251, 255])
    const sub = { toJSON: () => ({ endpoint: 'https://x', keys: { p256dh: 'p', auth: 'a' } }) }
    expect(datosDeSuscripcion(sub)).toEqual({ endpoint: 'https://x', p256dh: 'p', auth: 'a' })
    expect(datosDeSuscripcion({ endpoint: 'https://x' })).toBeNull()
    expect(etiquetaHora(18)).toBe('6:00 p. m.')
  })

  it('sin soporte o sin clave en el servidor, no pide permiso', async () => {
    expect(avisosSoportados({})).toBe(false)
    const pedir = vi.fn()
    const win = {
      Notification: { requestPermission: pedir },
      PushManager: function () {},
      navigator: { serviceWorker: {} },
    }
    const supabase = { rpc: vi.fn(async () => ({ data: null, error: null })) }
    expect(await activarAvisos(supabase, 18, win)).toBe('no-disponible')
    expect(pedir).not.toHaveBeenCalled()
  })

  it('con permiso, guarda la suscripción en la cuenta a la hora elegida', async () => {
    const sub = {
      toJSON: () => ({
        endpoint: 'https://push/1',
        keys: { p256dh: 'p'.repeat(30), auth: 'a'.repeat(10) },
      }),
    }
    const subscribe = vi.fn(async () => sub)
    const win = {
      Notification: { requestPermission: async () => 'granted' },
      PushManager: function () {},
      navigator: {
        serviceWorker: {
          ready: Promise.resolve({ pushManager: { getSubscription: async () => null, subscribe } }),
        },
      },
    }
    const rpc = vi.fn(async (f) => ({
      data: f === 'push_clave_publica' ? 'AQID' : null,
      error: null,
    }))
    expect(await activarAvisos({ rpc }, 19, win)).toBe('ok')
    expect(subscribe.mock.calls[0][0].userVisibleOnly).toBe(true)
    expect(rpc).toHaveBeenLastCalledWith(
      'push_suscribir',
      expect.objectContaining({ p_endpoint: 'https://push/1', p_hora: 19 }),
    )
  })

  it('si niegan el permiso, no guarda nada', async () => {
    const win = {
      Notification: { requestPermission: async () => 'denied' },
      PushManager: function () {},
      navigator: { serviceWorker: {} },
    }
    const rpc = vi.fn(async () => ({ data: 'AQID', error: null }))
    expect(await activarAvisos({ rpc }, 18, win)).toBe('negado')
    expect(rpc).toHaveBeenCalledTimes(1)
  })
})
