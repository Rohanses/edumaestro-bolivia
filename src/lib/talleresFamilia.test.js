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

describe('talleres por curso (11-12-2026)', () => {
  it('escribe el curso con su nivel', async () => {
    const { cursoTexto } = await import('./talleresFamilia.js')
    expect(cursoTexto({ edad_min: 6, edad_max: 6 })).toBe('1.° de Primaria')
    expect(cursoTexto({ edad_min: 6, edad_max: 9 })).toBe('1.° a 4.° de Primaria')
    expect(cursoTexto({ edad_min: 4, edad_max: 5 })).toBe('4 a 5 años')
    expect(cursoTexto({})).toBe('')
  })
  it('a cada hijo le tocan los de su curso', async () => {
    const { talleresDeLosHijos } = await import('./talleresFamilia.js')
    const l = [
      { id: 'a', edad_min: 6, edad_max: 6 },
      { id: 'b', edad_min: 11, edad_max: 11 },
      { id: 'c' },
    ]
    const ids = (hs) => talleresDeLosHijos(l, hs).map((t) => t.id)
    expect(ids([{ nivel: 'Primaria', grado: 1 }])).toEqual(['a', 'c'])
    expect(ids([{ nivel: 'Primaria', grado: 6 }])).toEqual(['b', 'c'])
    expect(ids([{ nivel: 'Secundaria', grado: 1 }])).toEqual(['c'])
    expect(ids([])).toEqual(['a', 'b', 'c'])
  })
})

describe('catálogo de talleres listos (por niveles)', () => {
  it('cada taller es para toda la Primaria, en 3 niveles de 3 lecciones', async () => {
    const { TALLERES_CATALOGO, filaDelCatalogo, leccionesDelCatalogo, nivelDeLeccion } =
      await import('./talleresCatalogo.js')
    const { cursoTexto, tallerEnCasa } = await import('./talleresFamilia.js')
    expect(new Set(TALLERES_CATALOGO.map((c) => c.titulo)).size).toBe(TALLERES_CATALOGO.length)
    for (const c of TALLERES_CATALOGO) {
      expect(c.niveles).toHaveLength(3)
      for (const ls of c.niveles) {
        expect(ls).toHaveLength(3)
        for (const l of ls) expect(l.titulo && l.texto && l.actividad).toBeTruthy()
      }
      const fila = filaDelCatalogo(c)
      expect(cursoTexto(fila)).toBe('1.° a 6.° de Primaria')
      expect(fila.publicado).toBe(true)
      expect(fila.precio_bs).toBe(0)
      expect(tallerEnCasa(fila)).toBe(true)
      // El nivel viaja en el título y se vuelve a leer igual.
      const ls = leccionesDelCatalogo(c)
      expect(ls).toHaveLength(9)
      expect(ls.map((l) => nivelDeLeccion(l).nivel)).toEqual([1, 1, 1, 2, 2, 2, 3, 3, 3])
      expect(nivelDeLeccion(ls[3]).titulo).toBe(c.niveles[1][0].titulo)
    }
  })
  it('el nivel sale del curso: 1.°-2.° → 1, 3.°-4.° → 2, 5.°-6.° → 3', async () => {
    const { nivelDelGrado, nivelDeLeccion } = await import('./talleresCatalogo.js')
    expect([1, 2, 3, 4, 5, 6].map(nivelDelGrado)).toEqual([1, 1, 2, 2, 3, 3])
    expect(nivelDeLeccion({ titulo: 'Sin nivel' })).toEqual({ nivel: 0, titulo: 'Sin nivel' })
  })
})

describe('arte de los talleres del catálogo', () => {
  it('cada taller del catálogo tiene portada, video e imagen por nivel en public/', async () => {
    const { existsSync } = await import('node:fs')
    const { TALLERES_CATALOGO, arteDelTaller } = await import('./talleresCatalogo.js')
    for (const c of TALLERES_CATALOGO) {
      const a = arteDelTaller({ titulo: c.titulo })
      expect(a).toBeTruthy()
      for (const f of [a.portada, a.video, a.subtitulos, ...a.niveles])
        expect(existsSync(`public${f}`), f).toBe(true)
    }
    expect(arteDelTaller({ titulo: 'Un taller cargado a mano' })).toBeNull()
  })
})
