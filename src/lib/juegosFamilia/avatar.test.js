import { describe, expect, it } from 'vitest'
import { existsSync } from 'node:fs'
import { MASCOTAS_PERFIL, guardarAvatar, leerAvatar, recorteCentrado } from './avatar.js'

const almacen = () => {
  const d = {}
  return {
    getItem: (k) => (k in d ? d[k] : null),
    setItem: (k, v) => (d[k] = String(v)),
    removeItem: (k) => delete d[k],
  }
}

describe('la cara de cada niño (dueño, 17-12-2026)', () => {
  it('cada mascota tiene su dibujo 3D en la app', () => {
    for (const m of MASCOTAS_PERFIL) {
      expect(existsSync(`public/familia/3d/${m.id}.webp`), m.id).toBe(true)
    }
  })

  it('guarda una mascota por niño y se puede volver a la letra', () => {
    const a = almacen()
    expect(leerAvatar('h1', a)).toBeNull()
    guardarAvatar('h1', { tipo: 'mascota', id: 'condor' }, a)
    expect(leerAvatar('h1', a)).toMatchObject({ tipo: 'mascota', src: '/familia/3d/condor.webp' })
    expect(leerAvatar('h2', a)).toBeNull()
    guardarAvatar('h1', null, a)
    expect(leerAvatar('h1', a)).toBeNull()
  })

  it('guarda la foto achicada, y sólo acepta imágenes', () => {
    const a = almacen()
    guardarAvatar('h1', { tipo: 'foto', src: 'data:image/jpeg;base64,AAAA' }, a)
    expect(leerAvatar('h1', a)?.tipo).toBe('foto')
    a.setItem('familia-avatar:h2', JSON.stringify({ tipo: 'foto', src: 'javascript:alert(1)' }))
    expect(leerAvatar('h2', a)).toBeNull()
    a.setItem('familia-avatar:h3', JSON.stringify({ tipo: 'mascota', id: 'dragon' }))
    expect(leerAvatar('h3', a)).toBeNull()
  })

  it('si el celular no tiene espacio lo dice en vez de fingir', () => {
    const lleno = {
      setItem: () => {
        throw new Error('QuotaExceeded')
      },
    }
    expect(guardarAvatar('h1', { tipo: 'mascota', id: 'llama' }, lleno)).toBe(false)
  })

  it('de una foto alargada usa el centro cuadrado', () => {
    expect(recorteCentrado(4000, 3000)).toEqual({ x: 500, y: 0, lado: 3000 })
    expect(recorteCentrado(1080, 1920)).toEqual({ x: 0, y: 420, lado: 1080 })
  })
})
