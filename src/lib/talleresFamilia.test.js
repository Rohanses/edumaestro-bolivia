import { describe, expect, it } from 'vitest'
import {
  avanceDelTaller,
  edadTexto,
  enlaceInscripcion,
  fechasTexto,
  idYoutube,
  precioTexto,
  talleresVigentes,
  tallerVencido,
} from './talleresFamilia.js'

describe('talleres para niños', () => {
  it('el precio 0 se muestra «Gratis»: así lo pidió el dueño', () => {
    expect(precioTexto(0)).toBe('Gratis')
    expect(precioTexto(null)).toBe('Gratis')
    expect(precioTexto(20)).toBe('Bs 20')
    expect(precioTexto('7.5')).toBe('Bs 7.50')
  })

  it('la edad se lee como la dice un papá', () => {
    expect(edadTexto({ edad_min: 6, edad_max: 9 })).toBe('6 a 9 años')
    expect(edadTexto({ edad_min: 10 })).toBe('Desde 10 años')
    expect(edadTexto({})).toBe('')
  })

  it('las fechas del mismo mes no repiten el mes', () => {
    expect(fechasTexto({ fecha_inicio: '2026-12-06', fecha_fin: '2026-12-27' })).toBe(
      'Del 6 al 27 de diciembre',
    )
    expect(fechasTexto({ fecha_inicio: '2026-11-29', fecha_fin: '2026-12-20' })).toBe(
      'Del 29 de noviembre al 20 de diciembre',
    )
    expect(fechasTexto({ fecha_inicio: '2026-12-06' })).toBe('Desde el 6 de diciembre')
  })

  it('un taller vencido no se ofrece; el último día todavía sí', () => {
    const hoy = new Date(2026, 11, 27, 18, 0)
    expect(tallerVencido({ fecha_fin: '2026-12-27' }, hoy)).toBe(false)
    expect(tallerVencido({ fecha_fin: '2026-12-26' }, hoy)).toBe(true)
    expect(tallerVencido({}, hoy)).toBe(false)
  })

  it('los gratis van primero y los ocultos no se ven', () => {
    const lista = [
      { id: 'a', precio_bs: 20, publicado: true },
      { id: 'b', precio_bs: 0, publicado: true },
      { id: 'c', precio_bs: 0, publicado: false },
    ]
    expect(talleresVigentes(lista).map((t) => t.id)).toEqual(['b', 'a'])
  })

  it('WhatsApp con 591 delante de un número local y el mensaje listo', () => {
    const url = enlaceInscripcion({ titulo: 'Huerto en casa', whatsapp: '7123 4567' }, 'Lucía')
    expect(url.startsWith('https://wa.me/59171234567?text=')).toBe(true)
    expect(decodeURIComponent(url)).toContain('inscribir a Lucía al taller «Huerto en casa»')
    expect(enlaceInscripcion({ titulo: 'x', whatsapp: '123' })).toBe('')
  })

  it('reconoce los enlaces de YouTube que se suelen pegar', () => {
    expect(idYoutube('https://www.youtube.com/watch?v=dQw4w9WgXcQ')).toBe('dQw4w9WgXcQ')
    expect(idYoutube('https://youtu.be/dQw4w9WgXcQ?si=abc')).toBe('dQw4w9WgXcQ')
    expect(idYoutube('https://youtube.com/shorts/dQw4w9WgXcQ')).toBe('dQw4w9WgXcQ')
    expect(idYoutube('https://drive.google.com/x')).toBe('')
  })

  it('la lección que sigue es la primera sin hacer, en orden', () => {
    const lecciones = [
      { id: 'l2', orden: 2 },
      { id: 'l1', orden: 1 },
      { id: 'l3', orden: 3 },
    ]
    const a = avanceDelTaller(lecciones, ['l1'])
    expect(a.hechas).toBe(1)
    expect(a.total).toBe(3)
    expect(a.sigue.id).toBe('l2')
    expect(avanceDelTaller(lecciones, ['l1', 'l2', 'l3']).sigue).toBe(null)
  })
})
