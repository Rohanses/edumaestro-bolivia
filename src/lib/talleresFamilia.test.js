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
  it('cada taller es mixto, para toda la Primaria: 3 niveles de 3 lecciones + 1 práctica', async () => {
    const { TALLERES_CATALOGO, filaDelCatalogo, leccionesDelCatalogo, nivelDeLeccion } =
      await import('./talleresCatalogo.js')
    const { cursoTexto, practicaDe } = await import('./talleresFamilia.js')
    expect(new Set(TALLERES_CATALOGO.map((c) => c.titulo)).size).toBe(TALLERES_CATALOGO.length)
    for (const c of TALLERES_CATALOGO.filter((x) => !x.paraTodos)) {
      expect(c.niveles).toHaveLength(3)
      for (const ls of c.niveles) {
        expect(ls).toHaveLength(3)
        for (const l of ls) expect(l.titulo && l.texto && l.actividad).toBeTruthy()
      }
      expect(c.practicas).toHaveLength(3)
      for (const p of c.practicas) expect(p.titulo && p.texto && p.actividad).toBeTruthy()
      const fila = filaDelCatalogo(c)
      expect(cursoTexto(fila)).toBe('1.° a 6.° de Primaria')
      expect(fila.publicado).toBe(true)
      expect(fila.precio_bs).toBe(0)
      // Recién publicado, la práctica está por anunciar: el dueño pone día, lugar o link.
      expect(practicaDe(fila).pendiente).toBe(true)
      // El nivel viaja en el título y se vuelve a leer igual; la práctica cierra cada nivel.
      const todas = leccionesDelCatalogo(c)
      // Después de los 3 niveles, las 4 etapas de la ruta para seguir mejorando.
      expect(todas).toHaveLength(16)
      expect(todas.slice(12).every((l) => nivelDeLeccion(l).ruta)).toBe(true)
      expect(c.siguiente).toBeTruthy()
      const ls = todas.slice(0, 12)
      expect(ls.map((l) => nivelDeLeccion(l).nivel)).toEqual([1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3])
      expect(ls.map((l) => nivelDeLeccion(l).practica)).toEqual(
        [0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1].map(Boolean),
      )
      expect(nivelDeLeccion(ls[4]).titulo).toBe(c.niveles[1][0].titulo)
      expect(nivelDeLeccion(ls[7]).titulo).toBe(c.practicas[1].titulo)
    }
  })
  it('el nivel sale del curso: 1.°-2.° → 1, 3.°-4.° → 2, 5.°-6.° → 3', async () => {
    const { nivelDelGrado, nivelDeLeccion } = await import('./talleresCatalogo.js')
    expect([1, 2, 3, 4, 5, 6].map(nivelDelGrado)).toEqual([1, 1, 2, 2, 3, 3])
    expect(nivelDeLeccion({ titulo: 'Sin nivel' })).toEqual({
      nivel: 0,
      titulo: 'Sin nivel',
      practica: false,
      ruta: false,
    })
  })
})

describe('la práctica del taller: presencial, clase virtual o las dos', () => {
  it('sale del lugar y del link; sin ninguno, por anunciar', async () => {
    const { practicaDe } = await import('./talleresFamilia.js')
    expect(practicaDe({ lugar: 'U.E. Bolívar' })).toMatchObject({
      presencial: true,
      virtual: false,
      modo: 'Presencial',
    })
    const v = practicaDe({ clase_url: ' https://meet.google.com/abc-defg-hij ' })
    expect(v).toMatchObject({ virtual: true, modo: 'Clase virtual' })
    expect(v.link).toBe('https://meet.google.com/abc-defg-hij')
    expect(practicaDe({ lugar: 'Aula 3', clase_url: 'https://zoom.us/j/1' }).modo).toBe(
      'Presencial o virtual',
    )
    // Un texto que no es link no se ofrece para copiar ni abrir.
    expect(practicaDe({ clase_url: 'por confirmar' })).toMatchObject({
      virtual: false,
      pendiente: true,
    })
    expect(practicaDe({ dia_practica: 'Sábados 10:00' }).pendiente).toBe(true)
  })
})

describe('arte de los talleres del catálogo', () => {
  it('cada taller del catálogo tiene portada, video e imagen por nivel en public/', async () => {
    const { existsSync } = await import('node:fs')
    const { TALLERES_CATALOGO, arteDelTaller } = await import('./talleresCatalogo.js')
    for (const c of TALLERES_CATALOGO) {
      const a = arteDelTaller({ titulo: c.titulo })
      expect(a).toBeTruthy()
      for (const f of [a.portada, a.icono, a.video, a.subtitulos, ...a.niveles].filter(Boolean))
        expect(existsSync(`public${f}`), f).toBe(true)
      // Sólo el taller de la plataforma va sin video (una portada basta).
      if (!c.paraTodos) expect(a.video && a.niveles.length === 3).toBeTruthy()
    }
    expect(arteDelTaller({ titulo: 'Un taller cargado a mano' })).toBeNull()
  })
})

describe('taller de manejo de la plataforma (dueño, 17-12-2026)', () => {
  it('es para toda la familia, sin niveles, gratis, virtual el fin de semana por la tarde', async () => {
    const { TALLERES_CATALOGO, filaDelCatalogo, leccionesDelCatalogo, nivelDeLeccion } =
      await import('./talleresCatalogo.js')
    const { tallerParaHijo, cursoTexto } = await import('./talleresFamilia.js')
    const c = TALLERES_CATALOGO.find((x) => x.clave === 'manejo-plataforma')
    expect(TALLERES_CATALOGO[0]).toBe(c)
    const f = filaDelCatalogo(c)
    expect(f.edad_min).toBeNull()
    expect(f.precio_bs).toBe(0)
    expect(f.dia_practica).toMatch(/Sábado 19 de diciembre, 15:00/)
    expect(new Date(`${f.fecha_inicio}T12:00:00Z`).getUTCDay()).toBe(6)
    expect(cursoTexto(f)).toBe('')
    for (const h of [
      { nivel: 'Inicial', grado: 2 },
      { nivel: 'Primaria', grado: 4 },
      { nivel: 'Secundaria', grado: 6 },
    ])
      expect(tallerParaHijo(f, h)).toBe(true)
    const ls = leccionesDelCatalogo(c)
    expect(ls).toHaveLength(4)
    expect(ls.every((l) => nivelDeLeccion(l).nivel === 0)).toBe(true)
    expect(ls.filter((l) => nivelDeLeccion(l).practica)).toHaveLength(1)
    expect(nivelDeLeccion(ls[3]).practica).toBe(true)
    // Las monedas ahora se llaman chispas (dueño, 16-12-2026).
    expect(JSON.stringify(c)).not.toMatch(/moneda/i)
  })
})
