import { describe, it, expect } from 'vitest'
import { repartirSemanas, construirSemanas, expandirEnEspiral } from './planificadorTemas.js'

const mom = (momento, texto) => ({ momento, texto, duracion_aprox: '2 períodos' })

function secuenciaCompleta(titulo = 'Secuencia base.') {
  return {
    id: `sec-${titulo}`,
    titulo,
    duracion_periodos: 6,
    practica: mom('Práctica', 'Partimos de la experiencia.'),
    teoria: mom('Teoría', 'Sistematizamos los saberes.'),
    produccion: mom('Producción', 'Elaboramos el producto.'),
    valoracion: mom('Valoración', '¿Qué aprendí? ¿Cómo lo aprendí?'),
    criterios: [{ dimension: 'SER', texto: 'Valora.' }],
  }
}

const CLAVES = ['practica', 'teoria', 'produccion', 'valoracion']

describe('expandirEnEspiral', () => {
  it('con n=1 devuelve la secuencia tal cual', () => {
    const sec = secuenciaCompleta()
    expect(expandirEnEspiral(sec, 1)).toEqual([sec])
  })

  it('con n=4 cada semana lleva los 4 momentos COMPLETOS (clase MESCP entera)', () => {
    const semanas = expandirEnEspiral(secuenciaCompleta(), 4, 'Voleo de dedos')
    expect(semanas).toHaveLength(4)
    for (const s of semanas) for (const k of CLAVES) expect(s[k]?.texto).toBeTruthy()
  })

  it('el momento propio de cada fase conserva el texto redactado; el resto se sintetiza', () => {
    const sec = secuenciaCompleta()
    const [s1, s2, s3, s4] = expandirEnEspiral(sec, 4, 'Voleo de dedos')
    // Fase natural: Exploración←práctica, Desarrollo←teoría, Aplicación←producción, Cierre←valoración
    expect(s1.practica.texto).toBe(sec.practica.texto)
    expect(s2.teoria.texto).toBe(sec.teoria.texto)
    expect(s3.produccion.texto).toBe(sec.produccion.texto)
    expect(s4.valoracion.texto).toBe(sec.valoracion.texto)
    // Los demás son sintéticos, anclados al título del tema
    expect(s1.teoria.sintetico).toBe(true)
    expect(s1.teoria.texto).toContain('«Voleo de dedos»')
    expect(s4.produccion.sintetico).toBe(true)
  })

  it('ninguna semana repite los textos de otra', () => {
    const semanas = expandirEnEspiral(secuenciaCompleta(), 4, 'Tema X')
    const firmas = semanas.map((s) => CLAVES.map((k) => s[k].texto).join('|'))
    expect(new Set(firmas).size).toBe(4)
  })

  it('con n=2 agrupa fases y usa los 4 textos redactados repartidos', () => {
    const sec = secuenciaCompleta()
    const [e1, e2] = expandirEnEspiral(sec, 2, 'Tema X')
    // Semana 1 (Exploración y desarrollo): práctica y teoría redactadas
    expect(e1.practica.texto).toBe(sec.practica.texto)
    expect(e1.teoria.texto).toBe(sec.teoria.texto)
    expect(e1.produccion.sintetico).toBe(true)
    // Semana 2 (Aplicación y cierre): producción y valoración redactadas
    expect(e2.produccion.texto).toBe(sec.produccion.texto)
    expect(e2.valoracion.texto).toBe(sec.valoracion.texto)
    expect(e2.practica.sintetico).toBe(true)
  })

  it('las semanas rotulan la fase y conservan criterios', () => {
    const semanas = expandirEnEspiral(secuenciaCompleta('Rectas y ángulos.'), 3, 'Rectas')
    expect(semanas[0].titulo).toContain('Semana 1 de 3: Exploración')
    expect(semanas[1].titulo).toContain('Desarrollo')
    expect(semanas[2].titulo).toContain('Aplicación y cierre')
    expect(semanas[1].criterios).toHaveLength(1)
    expect(semanas[0].etapa).toMatchObject({ numero: 1, total: 3, fase: 'Exploración' })
  })

  it('si falta el título del tema usa el de la secuencia o un genérico', () => {
    const [s1] = expandirEnEspiral(secuenciaCompleta('Mi secuencia.'), 4)
    expect(s1.teoria.texto).toContain('«Mi secuencia»')
  })
})

describe('construirSemanas — avance en espiral sin repetición', () => {
  it('1 tema con 1 secuencia en 4 semanas: cuatro clases completas y distintas', () => {
    const sec = secuenciaCompleta()
    const semanas = construirSemanas(
      [{ contenido: { id: 'c1', titulo: 'Tema único' }, secuencias: [sec] }],
      4,
    )
    expect(semanas).toHaveLength(4)
    // Cada semana tiene contenido, secuencia y los 4 momentos (clase completa)
    semanas.forEach((s) => {
      expect(s.secuencia).toBeTruthy()
      for (const k of CLAVES) expect(s.secuencia[k]?.texto).toBeTruthy()
    })
    // Las semanas son DISTINTAS entre sí (avance, no repetición)
    const firmas = semanas.map((s) => CLAVES.map((k) => s.secuencia[k].texto).join('|'))
    expect(new Set(firmas).size).toBe(4)
    // Las plantillas nombran el TEMA elegido (no el título de la secuencia)
    expect(semanas[0].secuencia.teoria.texto).toContain('«Tema único»')
    expect(semanas[0].secuencia.titulo).toContain('Semana 1 de 4: Exploración')
    expect(semanas[3].secuencia.titulo).toContain('Semana 4 de 4: Cierre y demostración')
  })

  it('2 temas (1 secuencia c/u) en 4 semanas: bloques consecutivos de 2 fases', () => {
    const semanas = construirSemanas(
      [
        { contenido: { id: 'a', titulo: 'Tema A' }, secuencias: [secuenciaCompleta('Sec A.')] },
        { contenido: { id: 'b', titulo: 'Tema B' }, secuencias: [secuenciaCompleta('Sec B.')] },
      ],
      4,
    )
    expect(semanas.map((s) => s.contenido.id)).toEqual(['a', 'a', 'b', 'b'])
    // Cada semana del bloque es una clase completa con fase distinta
    expect(semanas[0].secuencia.titulo).toContain('Exploración y desarrollo')
    expect(semanas[1].secuencia.titulo).toContain('Aplicación y cierre')
    for (const s of semanas) for (const k of CLAVES) expect(s.secuencia[k]?.texto).toBeTruthy()
  })

  it('si el tema trae secuencias DISTINTAS suficientes, se usan tal cual (conducta previa)', () => {
    const s1 = secuenciaCompleta('Una.')
    const s2 = secuenciaCompleta('Dos.')
    const semanas = construirSemanas(
      [{ contenido: { id: 'c', titulo: 'Tema' }, secuencias: [s1, s2] }],
      2,
    )
    expect(semanas[0].secuencia).toBe(s1)
    expect(semanas[1].secuencia).toBe(s2)
  })

  it('tema sin secuencias: semanas con secuencia null y contenido presente', () => {
    const semanas = construirSemanas(
      [{ contenido: { id: 'c', titulo: 'Sin catálogo' }, secuencias: [], periodos: 4 }],
      4,
    )
    expect(semanas.every((s) => s.secuencia === null)).toBe(true)
    expect(semanas.every((s) => s.contenido?.id === 'c')).toBe(true)
    expect(semanas[0].periodos).toBe(4)
  })

  it('4 temas en 4 semanas: uno por semana (sin espiral)', () => {
    const temas = ['a', 'b', 'c', 'd'].map((id) => ({
      contenido: { id, titulo: id },
      secuencias: [secuenciaCompleta(`Sec ${id}.`)],
    }))
    const semanas = construirSemanas(temas, 4)
    expect(semanas.map((s) => s.contenido.id)).toEqual(['a', 'b', 'c', 'd'])
    // Sin partir en fases: cada semana lleva la secuencia completa original
    expect(semanas.every((s) => s.secuencia.practica && s.secuencia.valoracion)).toBe(true)
    expect(semanas.every((s) => !s.secuencia.etapa)).toBe(true)
  })
})
