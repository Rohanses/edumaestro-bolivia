import 'fake-indexeddb/auto'
import { describe, expect, it, vi } from 'vitest'

const respuestas = []
const upload = vi.fn(async () => respuestas.shift() ?? { error: null })
vi.mock('./supabase.js', () => ({
  supabase: { storage: { from: () => ({ upload }) } },
  authReady: Promise.resolve(),
}))

const { cabeEnLaCuenta, esRechazoDeLaFoto, subirPermisosPendientes } = await import('./permisosNube.js')
const { fotosDelTipo } = await import('./fotosCuaderno.js')
const { openDB } = await import('idb')

const jpeg = (bytes = 100_000) => new Blob([new Uint8Array(bytes)], { type: 'image/jpeg' })

/** Guarda la foto tal cual, sin pasar por el lienzo (happy-dom no dibuja). */
async function sembrar(userId, fotos) {
  const db = await openDB(`pdcfaster-fotos-v1-${userId}`, 1, {
    upgrade(d) {
      const s = d.createObjectStore('fotos', { keyPath: 'id' })
      s.createIndex('grupo', 'grupo')
      s.createIndex('tipo', 'tipo')
    },
  })
  for (const f of fotos) {
    await db.put('fotos', { tipo: 'permiso', cursoId: 'c1', grupo: 'permiso:c1', subida: false, ...f })
  }
  db.close()
}

describe('qué fotos acepta la cuenta', () => {
  it('JPG, PNG o WebP de hasta 400 KB; sin tipo va como JPEG', () => {
    expect(cabeEnLaCuenta(jpeg())).toBe(true)
    expect(cabeEnLaCuenta(new Blob([new Uint8Array(10)]))).toBe(true)
    expect(cabeEnLaCuenta(jpeg(500_000))).toBe(false)
    expect(cabeEnLaCuenta(new Blob([new Uint8Array(10)], { type: 'image/heic' }))).toBe(false)
  })

  it('distingue la foto rechazada de la falta de señal o del tope', () => {
    expect(esRechazoDeLaFoto({ statusCode: '413', message: 'Payload too large' })).toBe(true)
    expect(esRechazoDeLaFoto({ status: 400, message: 'mime type image/heic is not supported' })).toBe(true)
    expect(esRechazoDeLaFoto({ status: 403, message: 'new row violates row-level security policy' })).toBe(false)
    expect(esRechazoDeLaFoto({ message: 'Failed to fetch' })).toBe(false)
  })
})

describe('la subida de los permisos', () => {
  it('una foto que la cuenta no acepta no frena a las demás', async () => {
    const userId = 'u-rechazo'
    await sembrar(userId, [
      { id: 'permiso:c1:2026-10-01:a', clave: 'a', fecha: '2026-10-01', blob: new Blob([new Uint8Array(10)], { type: 'image/heic' }) },
      { id: 'permiso:c1:2026-10-02:b', clave: 'b', fecha: '2026-10-02', blob: jpeg() },
      { id: 'permiso:c1:2026-10-03:c', clave: 'c', fecha: '2026-10-03', blob: jpeg() },
    ])
    respuestas.push({ error: { statusCode: '413', message: 'Payload too large' } })

    const r = await subirPermisosPendientes(userId)

    expect(r).toEqual({ subidas: 1, pendientes: 0, rechazadas: 2 })
    const fotos = Object.fromEntries((await fotosDelTipo(userId, 'permiso')).map((f) => [f.clave, f]))
    expect(fotos.a.rechazada).toBe(true)
    expect(fotos.b.rechazada).toBe(true)
    expect(fotos.c.subida).toBe(true)
    // La rechazada no se vuelve a intentar.
    upload.mockClear()
    expect(await subirPermisosPendientes(userId)).toEqual({ subidas: 0, pendientes: 0, rechazadas: 0 })
    expect(upload).not.toHaveBeenCalled()
  })

  it('sin señal corta y deja el resto pendiente, como antes', async () => {
    const userId = 'u-sin-senal'
    await sembrar(userId, [
      { id: 'permiso:c1:2026-10-01:a', clave: 'a', fecha: '2026-10-01', blob: jpeg() },
      { id: 'permiso:c1:2026-10-02:b', clave: 'b', fecha: '2026-10-02', blob: jpeg() },
    ])
    respuestas.push({ error: { message: 'Failed to fetch' } })

    expect(await subirPermisosPendientes(userId)).toEqual({ subidas: 0, pendientes: 2, rechazadas: 0 })
  })
})
