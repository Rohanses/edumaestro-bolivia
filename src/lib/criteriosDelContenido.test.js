import { describe, it, expect, vi } from 'vitest'

/**
 * Inicial no tiene secuencias: sus semanas se arman con los momentos y los
 * criterios del campo. Los criterios del campo no tienen grado y cada uno
 * nombra un tema concreto, así que «los primeros 2·3·3» ponían en el PDC de
 * los animales el criterio del nombre y la familia. Cuando un contenido trae
 * los suyos (`contenido_id`), son ésos los que salen; y uno atado a un
 * contenido nunca entra al reparto del campo.
 */

const ANIMALES = 'uuid-animales'

vi.mock('./supabase.js', () => {
  const DATOS = {
    cat_momentos_formativos: ['Práctica', 'Teoría', 'Valoración', 'Producción'].map((m) => ({
      momento: m,
      texto: `${m} de los animales de la comunidad.`,
      contenido_id: ANIMALES,
      recursos_ids: null,
    })),
    cat_criterios_evaluacion: [
      { dimension: 'SER', texto: 'Respeta a sus compañeros al decir su nombre.', contenido_id: null },
      { dimension: 'SABER', texto: 'Reconoce a los miembros de su familia.', contenido_id: null },
      { dimension: 'HACER', texto: 'Dibuja a su familia.', contenido_id: null },
      { dimension: 'SER', texto: 'Trata con cuidado a los animales.', contenido_id: ANIMALES },
      { dimension: 'SABER', texto: 'Nombra animales de su comunidad.', contenido_id: ANIMALES },
      { dimension: 'HACER', texto: 'Imita cómo se mueven los animales.', contenido_id: ANIMALES },
      { dimension: 'SER', texto: 'Cuida el agua del río.', contenido_id: 'uuid-agua' },
    ],
  }
  const cadena = (tabla) => {
    const c = {
      select: () => c, eq: () => c, neq: () => c, not: () => c, or: () => c,
      order: () => c, limit: () => c, in: () => c,
      maybeSingle: () => Promise.resolve({ data: null, error: null }),
      single: () => Promise.resolve({ data: null, error: null }),
      then: (f) => Promise.resolve({ data: DATOS[tabla] ?? [], error: null }).then(f),
    }
    return c
  }
  return { supabase: { from: cadena }, authReady: Promise.resolve() }
})

const { autoCompletarPorTemas } = await import('./catalogoQueries.js')

const CTX = { nivel: 'Inicial', area: 'Vida Tierra Territorio', grado: '2°', trimestre: 3 }
const criterios = (p) => p.semanas.flatMap((s) => (s.secuencia?.criterios ?? []).map((c) => c.texto))

describe('criterios de un contenido de Inicial', () => {
  it('usa los del contenido y no los del campo', async () => {
    const p = await autoCompletarPorTemas(CTX, [{ id: ANIMALES, titulo: 'Animales de mi comunidad' }])
    const todos = criterios(p)
    expect(todos).toContain('Nombra animales de su comunidad.')
    expect(todos).not.toContain('Reconoce a los miembros de su familia.')
  })

  it('un contenido sin criterios propios cae a los del campo, sin los atados a otro', async () => {
    const p = await autoCompletarPorTemas(CTX, [{ id: 'uuid-sin-nada', titulo: 'La familia' }])
    const todos = criterios(p)
    expect(todos).toContain('Reconoce a los miembros de su familia.')
    expect(todos).not.toContain('Nombra animales de su comunidad.')
    expect(todos).not.toContain('Cuida el agua del río.')
  })
})
