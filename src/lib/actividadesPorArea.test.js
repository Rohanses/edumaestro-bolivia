import { describe, it, expect } from 'vitest'
import {
  actividadesDeTema,
  cicloDe,
  familiaDeArea,
  repartirPuntos,
} from './actividadesEvaluativas.js'

/**
 * Las actividades dejaron de ser intercambiables entre temas.
 *
 * La versión anterior producía el mismo texto para «Multiplicación» que para
 * «La Guerra del Pacífico» —sólo cambiaba la palabra entre comillas— y le pedía
 * a un niño de 1° de primaria «un mapa conceptual con cinco conceptos». Ahora
 * la batería depende del ÁREA y del CICLO, y cada ítem trae su puntaje según la
 * RM 0001/2026: Ser 10 · Saber 45 · Hacer 40, con Decidir en la autoevaluación
 * (Art. 29 II), de modo que el instrumento suma 100.
 */

const enunciados = (items) => items.map((i) => i.enunciado).join(' | ')

describe('familiaDeArea', () => {
  it('agrupa por CÓMO se evalúa el área, no por el campo curricular', () => {
    expect(familiaDeArea('Matemática')).toBe('matematica')
    // Física y Química se evalúan resolviendo problemas, como Matemática.
    expect(familiaDeArea('Física')).toBe('matematica')
    expect(familiaDeArea('Comunicación y Lenguajes')).toBe('comunicacion')
    expect(familiaDeArea('Ciencias Naturales')).toBe('naturales')
    expect(familiaDeArea('Ciencias Sociales')).toBe('sociales')
    expect(familiaDeArea('Artes Plásticas y Visuales')).toBe('artes')
    expect(familiaDeArea('Educación Física y Deportes')).toBe('fisica')
    expect(familiaDeArea('Gastronomía')).toBe('tecnica')
  })

  it('un área desconocida cae en la batería general, no se queda sin actividades', () => {
    expect(familiaDeArea('Área nueva del currículo')).toBe('general')
    expect(familiaDeArea(undefined)).toBe('general')
  })
})

describe('cicloDe', () => {
  it('separa primaria baja de alta, que es donde cambia lo exigible', () => {
    expect(cicloDe('Primaria', '2°')).toBe('primaria_baja')
    expect(cicloDe('Primaria', '5°')).toBe('primaria_alta')
    expect(cicloDe('Inicial', '1°')).toBe('inicial')
    expect(cicloDe('Secundaria', '3°')).toBe('secundaria')
  })

  // CEA y BTH son jóvenes y adultos: la exigencia es la de Secundaria.
  it('CEA y BTH se tratan como Secundaria', () => {
    expect(cicloDe('CEA', 'Técnico Básico')).toBe('secundaria')
    expect(cicloDe('BTH', '5°')).toBe('secundaria')
  })
})

describe('las actividades cambian con el área', () => {
  it('Matemática pide resolver y Comunicación pide leer y producir', () => {
    const mate = enunciados(
      actividadesDeTema('la multiplicación', { area: 'Matemática', nivel: 'Primaria', grado: '4°' }),
    )
    const comu = enunciados(
      actividadesDeTema('la carta', {
        area: 'Comunicación y Lenguajes',
        nivel: 'Primaria',
        grado: '4°',
      }),
    )
    expect(mate).toMatch(/ejercicios|procedimiento/i)
    expect(comu).toMatch(/lee o escucha|texto/i)
    // Y no son la misma batería con otra palabra dentro.
    expect(mate).not.toBe(comu)
  })

  it('el taller técnico habla de oficio, seguridad y emprendimiento', () => {
    const items = enunciados(
      actividadesDeTema('el amasado', { area: 'Gastronomía', nivel: 'CEA', grado: 'Técnico Básico' }),
    )
    expect(items).toMatch(/taller/i)
    expect(items).toMatch(/seguridad e higiene/i)
    expect(items).toMatch(/servicio o producto/i)
  })
})

describe('las actividades cambian con el ciclo', () => {
  // A un niño de 1° no se le pide un párrafo argumentado; a 6° de secundaria no
  // se le pide que lo dibuje.
  it('en Inicial se responde dibujando y contando, no escribiendo', () => {
    const items = enunciados(
      actividadesDeTema('los animales', {
        area: 'Ciencias Naturales',
        nivel: 'Inicial',
        grado: '1°',
      }),
    )
    expect(items).toMatch(/Cuéntale a tu maestra/i)
    expect(items).not.toMatch(/fundamenta/i)
  })

  it('en Secundaria se fundamenta', () => {
    const items = enunciados(
      actividadesDeTema('la fotosíntesis', {
        area: 'Ciencias Naturales',
        nivel: 'Secundaria',
        grado: '2°',
      }),
    )
    expect(items).toMatch(/Explica y fundamenta/i)
  })
})

describe('Inicial: valoración cualitativa, sin puntaje', () => {
  // En Educación Inicial la evaluación es cualitativa y permanente
  // (RM 0190/2024). Poner puntos aquí contradiría el aviso que la propia
  // pantalla muestra sobre la misma tabla.
  it('no asigna puntos a las actividades de Inicial', () => {
    const items = actividadesDeTema('los colores', {
      area: 'Cosmos y Pensamiento',
      nivel: 'Inicial',
      grado: '1°',
    })
    expect(items.length).toBeGreaterThanOrEqual(10)
    expect(items.every((i) => i.puntos === null)).toBe(true)
  })

  it('el resto de niveles sí lleva puntaje', () => {
    const items = actividadesDeTema('los colores', {
      area: 'Artes Plásticas',
      nivel: 'Primaria',
      grado: '1°',
    })
    expect(items.every((i) => i.puntos > 0)).toBe(true)
  })
})

describe('puntaje según la RM 0001/2026', () => {
  it('el instrumento suma exactamente 100 puntos', () => {
    const items = actividadesDeTema('el ciclo del agua', {
      area: 'Ciencias Naturales',
      nivel: 'Primaria',
      grado: '5°',
    })
    const total = items.reduce((a, i) => a + i.puntos, 0)
    expect(total).toBe(100)
  })

  it('reparte 45 en Saber, 40 en Hacer y 10 en Ser', () => {
    const items = actividadesDeTema('los decimales', {
      area: 'Matemática',
      nivel: 'Primaria',
      grado: '5°',
    })
    const suma = (dim) =>
      items.filter((i) => i.dimension === dim).reduce((a, i) => a + i.puntos, 0)
    expect(suma('Saber')).toBe(45)
    expect(suma('Hacer')).toBe(40)
    expect(suma('Ser')).toBe(10)
  })

  // En Educación Regular no se trabaja el Decidir (Art. 29 II): esos ítems son
  // la autoevaluación, que vale 5, y se rotulan así.
  it('rotula como Autoevaluación los ítems que valen sus 5 puntos', () => {
    const items = actividadesDeTema('la asamblea comunitaria', {
      area: 'Ciencias Sociales',
      nivel: 'Secundaria',
      grado: '1°',
    })
    expect(items.some((i) => i.dimension === 'Decidir')).toBe(false)
    const auto = items.filter((i) => i.dimension === 'Autoevaluación')
    expect(auto.length).toBeGreaterThan(0)
    expect(auto.every((i) => i.enAutoevaluacion)).toBe(true)
    expect(auto.reduce((a, i) => a + i.puntos, 0)).toBe(5)
  })

  // El recorte a 15 se hace ANTES de repartir: si no, los puntos de las
  // actividades descartadas se perderían y el instrumento no sumaría 100.
  it('no regala puntos a actividades que se quedan fuera', () => {
    const items = actividadesDeTema('tema con criterios', {
      area: 'Matemática',
      nivel: 'Secundaria',
      grado: '1°',
      criterios: { saber: ['Criterio saber'], hacer: ['Criterio hacer'] },
    })
    expect(items.length).toBeLessThanOrEqual(15)
    expect(items.reduce((a, i) => a + i.puntos, 0)).toBe(100)
  })

  it('con una sola actividad por dimensión, esa se lleva todos sus puntos', () => {
    const items = repartirPuntos([
      { dimension: 'Saber', tipo: 'x', enunciado: 'a' },
      { dimension: 'Hacer', tipo: 'x', enunciado: 'b' },
      { dimension: 'Ser', tipo: 'x', enunciado: 'c' },
      { dimension: 'Decidir', tipo: 'x', enunciado: 'd' },
    ])
    expect(items.map((i) => i.puntos)).toEqual([45, 40, 10, 5])
  })
})
