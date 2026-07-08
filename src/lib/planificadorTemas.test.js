import { describe, it, expect } from 'vitest'
import { repartirSemanas, construirSemanas, expandirEnEtapas } from './planificadorTemas.js'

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

describe('expandirEnEtapas', () => {
  it('con n=1 devuelve la secuencia tal cual', () => {
    const sec = secuenciaCompleta()
    expect(expandirEnEtapas(sec, 1)).toEqual([sec])
  })

  it('con n=4 reparte un momento por semana en orden P→T→Pr→V', () => {
    const etapas = expandirEnEtapas(secuenciaCompleta(), 4)
    expect(etapas).toHaveLength(4)
    expect(etapas[0].practica).toBeTruthy()
    expect(etapas[0].teoria).toBeNull()
    expect(etapas[1].teoria).toBeTruthy()
    expect(etapas[1].practica).toBeNull()
    expect(etapas[2].produccion).toBeTruthy()
    expect(etapas[3].valoracion).toBeTruthy()
    expect(etapas[3].produccion).toBeNull()
  })

  it('con n=2 agrupa Práctica+Teoría y Producción+Valoración', () => {
    const [e1, e2] = expandirEnEtapas(secuenciaCompleta(), 2)
    expect(e1.practica && e1.teoria).toBeTruthy()
    expect(e1.produccion).toBeNull()
    expect(e2.produccion && e2.valoracion).toBeTruthy()
    expect(e2.practica).toBeNull()
  })

  it('las etapas rotulan el avance y conservan criterios', () => {
    const etapas = expandirEnEtapas(secuenciaCompleta('Rectas y ángulos.'), 3)
    expect(etapas[0].titulo).toContain('Semana 1 de 3')
    expect(etapas[0].titulo).toContain('Práctica')
    expect(etapas[2].titulo).toContain('Producción y Valoración')
    expect(etapas[1].criterios).toHaveLength(1)
  })
})

describe('construirSemanas — avance cronológico sin repetición', () => {
  it('1 tema con 1 secuencia en 4 semanas: cuatro etapas distintas, no la misma repetida', () => {
    const sec = secuenciaCompleta()
    const semanas = construirSemanas([{ contenido: { id: 'c1', titulo: 'Tema único' }, secuencias: [sec] }], 4)
    expect(semanas).toHaveLength(4)
    // Cada semana tiene contenido y secuencia
    semanas.forEach((s) => expect(s.secuencia).toBeTruthy())
    // Los textos de momentos visibles por semana son DISTINTOS (avance, no repetición)
    const visibles = semanas.map((s) =>
      [s.secuencia.practica, s.secuencia.teoria, s.secuencia.produccion, s.secuencia.valoracion]
        .filter(Boolean)
        .map((m) => m.texto)
        .join('|'),
    )
    expect(new Set(visibles).size).toBe(4)
    expect(semanas[0].secuencia.titulo).toContain('Semana 1 de 4: Práctica')
    expect(semanas[3].secuencia.titulo).toContain('Semana 4 de 4: Valoración')
  })

  it('2 temas (1 secuencia c/u) en 4 semanas: bloques consecutivos de 2 etapas', () => {
    const semanas = construirSemanas(
      [
        { contenido: { id: 'a', titulo: 'Tema A' }, secuencias: [secuenciaCompleta('Sec A.')] },
        { contenido: { id: 'b', titulo: 'Tema B' }, secuencias: [secuenciaCompleta('Sec B.')] },
      ],
      4,
    )
    expect(semanas[0].contenido.id).toBe('a')
    expect(semanas[1].contenido.id).toBe('a')
    expect(semanas[2].contenido.id).toBe('b')
    expect(semanas[3].contenido.id).toBe('b')
    // Dentro del bloque de A: primera etapa P+T, segunda Pr+V (sin repetir)
    expect(semanas[0].secuencia.practica).toBeTruthy()
    expect(semanas[0].secuencia.produccion).toBeNull()
    expect(semanas[1].secuencia.produccion).toBeTruthy()
    expect(semanas[1].secuencia.practica).toBeNull()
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

  it('4 temas en 4 semanas: uno por semana (sin etapas)', () => {
    const temas = ['a', 'b', 'c', 'd'].map((id) => ({
      contenido: { id, titulo: id },
      secuencias: [secuenciaCompleta(`Sec ${id}.`)],
    }))
    const semanas = construirSemanas(temas, 4)
    expect(semanas.map((s) => s.contenido.id)).toEqual(['a', 'b', 'c', 'd'])
    // Sin partir en etapas: cada semana lleva la secuencia completa
    expect(semanas.every((s) => s.secuencia.practica && s.secuencia.valoracion)).toBe(true)
  })
})
