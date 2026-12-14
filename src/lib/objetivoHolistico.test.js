import { describe, it, expect } from 'vitest'
import {
  holisticoParaTemas,
  componerHolisticoConTema,
  evaluarObjetivoHolistico,
} from './objetivoHolistico.js'

// Holístico real del catálogo (Secundaria · Matemática · 1° · T1)
const BASE_MAT =
  'Desarrollamos el pensamiento lógico y los valores de responsabilidad, comprendiendo los conjuntos numéricos, los números naturales y enteros, la divisibilidad con el MCM y el MCD, y la potenciación y radicación, mediante la resolución práctica de problemas del contexto productivo, para tomar decisiones fundamentadas con sentido crítico en la comunidad.'

describe('holisticoParaTemas — el borrador nombra SOLO los temas del plan', () => {
  it('con 1 tema recorta la enumeración trimestral a ese tema', () => {
    const r = holisticoParaTemas(BASE_MAT, ['El plano cartesiano y los pares ordenados'])
    expect(r).toContain('comprendiendo el plano cartesiano y los pares ordenados,')
    expect(r).not.toContain('divisibilidad')
    expect(r).not.toContain('potenciación')
    // conserva apertura (Ser) y cierre (Hacer + Decidir)
    expect(r).toMatch(/^Desarrollamos el pensamiento lógico/)
    expect(r).toContain('mediante la resolución práctica')
    expect(r).toContain('para tomar decisiones')
  })

  it('con varios temas los enumera con comas e "y"', () => {
    const r = holisticoParaTemas(BASE_MAT, [
      'Los números enteros (Z)',
      'Divisibilidad: múltiplos, divisores, MCM y MCD',
      'Potenciación y radicación',
    ])
    // Los dos puntos del título pasan a paréntesis y cada tema lleva su artículo.
    expect(r).toContain(
      'comprendiendo los números enteros (Z), la divisibilidad (múltiplos, divisores, MCM y MCD) y la potenciación y radicación,',
    )
  })

  it('el resultado pasa el checklist de la app (persona, evaluable, temas, 3 dimensiones)', () => {
    const temas = ['Geometría plana: rectas, segmentos y ángulos']
    const r = holisticoParaTemas(BASE_MAT, temas)
    const ev = evaluarObjetivoHolistico(r, { temas })
    const regla = (id) => ev.reglas.find((x) => x.id === id).estado
    expect(regla('persona')).toBe('ok')
    expect(regla('evaluable')).toBe('ok')
    expect(regla('tema')).toBe('ok')
    expect(ev.dimensionesCount).toBe(3)
    expect(regla('dimensiones')).toBe('ok')
  })

  it('respeta siglas y nombres propios al bajar la inicial del título', () => {
    const r = holisticoParaTemas(BASE_MAT, [
      'Laboratorio matemático: GeoGebra y juegos de razonamiento',
    ])
    expect(r).toContain('comprendiendo el laboratorio matemático (GeoGebra y juegos')
  })

  it('sin estructura reconocible cae al anexado clásico', () => {
    const libre = 'Fortalecemos nuestros valores para vivir bien en comunidad.'
    const r = holisticoParaTemas(libre, ['El plano cartesiano y los pares ordenados'])
    expect(r).toBe(componerHolisticoConTema(libre, ['El plano cartesiano y los pares ordenados']))
    expect(r).toContain('a partir del contenido «El plano cartesiano')
  })

  it('sin temas o sin base devuelve lo mismo que el anexado clásico', () => {
    expect(holisticoParaTemas(BASE_MAT, [])).toBe(componerHolisticoConTema(BASE_MAT, []))
    expect(holisticoParaTemas('', ['Tema'])).toBe(componerHolisticoConTema('', ['Tema']))
  })
})

describe('holisticoParaTemas — los títulos se leen como parte de una oración', () => {
  // Holísticos reales de los seeds del catálogo.
  const BASE_EF =
    'Fortalecemos la disciplina y el respeto por el equipo, practicando el voleibol, la gimnasia y el atletismo con sus técnicas, para decidir cuidar el cuerpo y convivir con juego limpio en la comunidad.'
  const BASE_CYL =
    'Fortalecemos la comunicación con valores de escucha y respeto, leyendo palabras, sílabas y oraciones, mediante juegos y prácticas de lectura y escritura, para expresarnos con decisión en la familia, la escuela y la comunidad.'
  const BASE_CN =
    'Fortalecemos valores de cuidado y respeto por la vida, conociendo las partes del cuerpo y los sentidos, mediante la observación y la práctica de hábitos saludables, para asumir decisiones de cuidado de nuestra salud.'

  it('agrupa los títulos con la misma cabeza: «voleibol (a; b)»', () => {
    const r = holisticoParaTemas(BASE_EF, [
      'Voleibol: rotación y juego de tres toques',
      'Voleibol: sistemas de juego',
      'Gimnasia artística: rutina combinada de suelo',
    ])
    expect(r).toContain(
      'el voleibol (rotación y juego de tres toques; sistemas de juego) y la gimnasia artística (rutina combinada de suelo)',
    )
    expect(r).not.toContain('Voleibol:')
  })

  it('si al recortar se pierde el Saber, el gerundio lo recupera (RM 0001/2026: Ser · Saber · Hacer)', () => {
    const temas = ['Voleibol: sistemas de juego']
    const r = holisticoParaTemas(BASE_EF, temas)
    expect(r).toContain('comprendiendo y practicando el voleibol')
    const ev = evaluarObjetivoHolistico(r, { temas })
    expect(ev.dimensiones).toEqual({ ser: true, saber: true, hacer: true })
  })

  it('un título con verbo conjugado no queda pegado a otro gerundio', () => {
    const temas = ['Formamos oraciones con las letras aprendidas', 'Leemos palabras y oraciones']
    const r = holisticoParaTemas(BASE_CYL, temas)
    expect(r).not.toMatch(/leyendo formamos/i)
    expect(r).toContain(
      ', formando oraciones con las letras aprendidas y leyendo palabras y oraciones, mediante',
    )
    // y el checklist sigue reconociendo los dos temas
    expect(evaluarObjetivoHolistico(r, { temas }).tema.temasFaltantes).toEqual([])
  })

  it('mezcla temas con y sin verbo: los nominales siguen al gerundio, los verbales van aparte', () => {
    const r = holisticoParaTemas(BASE_CYL, [
      'La lectura de palabras',
      'Escuchamos y seguimos instrucciones orales',
    ])
    expect(r).toContain(
      'leyendo la lectura de palabras, escuchando y siguiendo instrucciones orales, mediante',
    )
  })

  it('pasa «mi» a «nuestro/a»: el holístico va en 1.ª persona del plural', () => {
    const r = holisticoParaTemas(BASE_CN, [
      'El cuidado de mi cuerpo',
      'Mis derechos en mi comunidad',
    ])
    expect(r).toContain('el cuidado de nuestro cuerpo')
    expect(r).toContain('nuestros derechos en nuestra comunidad')
    expect(r).not.toMatch(/\bmis?\b/)
  })

  it('usa punto y coma cuando un tema ya trae comas', () => {
    const r = holisticoParaTemas(BASE_CN, [
      'El Sol, la Luna y la Tierra: solsticios y equinoccios',
      'Los sentidos',
    ])
    expect(r).toContain('el Sol, la Luna y la Tierra (solsticios y equinoccios); y los sentidos,')
  })

  it('respeta nombres propios y pone el artículo que corresponde', () => {
    const r = holisticoParaTemas(BASE_CN, [
      'Genoveva Ríos y Juancito Pinto: el heroísmo',
      'Platón: la idea del bien',
      'Estado Plurinacional y descolonización',
      'Costumbres de la comunidad',
      'Salud e higiene',
      'Del Bicentenario a la memoria histórica',
    ])
    expect(r).toContain('Genoveva Ríos y Juancito Pinto (el heroísmo)')
    expect(r).toContain('Platón (la idea del bien)')
    expect(r).toContain('el Estado Plurinacional y descolonización')
    expect(r).toContain('las costumbres de la comunidad')
    expect(r).toContain('la salud e higiene')
    expect(r).toContain('del Bicentenario a la memoria histórica')
  })

  it('el anexado con varios temas usa «de los contenidos» y una sola «y»', () => {
    const libre = 'Fortalecemos nuestros valores para vivir bien en comunidad.'
    const r = componerHolisticoConTema(libre, ['Tema uno', 'Tema dos', 'Tema tres'])
    expect(r).toContain('a partir de los contenidos «Tema uno», «Tema dos» y «Tema tres»')
  })
})

describe('dimensiones del objetivo holístico', () => {
  // RM 0001/2026, Art. 29 II: en Regular se evalúan Ser · Saber · Hacer. El
  // Decidir no se pide ni se cuenta; sí en EPJA (CEA), con su propia norma.
  const texto =
    'Fortalecemos el respeto analizando los números y aplicando lo aprendido para la comunidad.'

  it('en Regular pide tres dimensiones y nunca nombra Decidir', () => {
    const ev = evaluarObjetivoHolistico(texto)
    const regla = ev.reglas.find((r) => r.id === 'dimensiones')
    expect(Object.keys(ev.dimensiones)).toEqual(['ser', 'saber', 'hacer'])
    expect(regla.etiqueta).toBe('Integra las 3 dimensiones (3/3)')
    expect(regla.estado).toBe('ok')
    expect(JSON.stringify(ev.reglas)).not.toMatch(/decidir/i)
  })

  it('en CEA sigue pidiendo las cuatro', () => {
    const ev = evaluarObjetivoHolistico('Fortalecemos el respeto analizando los números.', {
      conDecidir: true,
    })
    const regla = ev.reglas.find((r) => r.id === 'dimensiones')
    expect(Object.keys(ev.dimensiones)).toContain('decidir')
    expect(regla.ayuda).toMatch(/Ser, Saber, Hacer y Decidir/)
  })
})

describe('seeds del catálogo — cada holístico trimestral se puede recortar a los temas del PDC', () => {
  // Si la base no tiene «…, <gerundio> <temas>, mediante/para …», el PDC conserva
  // los temas de otras semanas y anexa «a partir de los contenidos …» al final.
  it('los 72 holísticos de Primaria (CyL, Mat, CN, CS) tienen la estructura de enumeración', async () => {
    const { readFileSync } = await import('node:fs')
    const sql = readFileSync(
      new URL('../../supabase/seeds/holisticos-primaria-core.sql', import.meta.url),
      'utf8',
    )
    const textos = [
      ...sql.matchAll(/\('Primaria',\s*'[^']+',\s*'\d°',\s*\d,\s*'((?:[^']|'')*)'/g),
    ].map((m) => m[1])
    expect(textos).toHaveLength(72)
    const sinEstructura = textos.filter((t) =>
      holisticoParaTemas(t, ['Tema de prueba']).includes('a partir de'),
    )
    expect(sinEstructura).toEqual([])
  })
})
