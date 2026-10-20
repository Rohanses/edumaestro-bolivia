import { describe, it, expect, vi } from 'vitest'

/**
 * El momento del CONTENIDO manda; el del área respalda.
 *
 * BTH y CEA no tienen secuencias didácticas, así que sus semanas se arman con
 * los momentos del área. Y un momento del área tiene que servir a los 36
 * módulos de la carrera, así que habla en abstracto: «registramos las
 * operaciones DEL CONTENIDO DE LA SEMANA». El maestro de Contaduría veía la
 * misma práctica en «Manual y plan de cuentas» y en «Tratamiento contable de
 * los impuestos».
 *
 * `cat_momentos_formativos.contenido_id` ya existía y estaba sin usar. Cuando
 * un módulo tiene los suyos, son los que salen; si le falta alguno de los
 * cuatro, ése se toma del área. Y los `recursos_ids` del momento —que tampoco
 * se leían— llegan a la columna Recursos.
 */

const MOD = 'uuid-manual-plan-cuentas'

const GENERICOS = ['Práctica', 'Teoría', 'Valoración', 'Producción'].map((m) => ({
  momento: m,
  texto: `${m} del área: trabajamos el contenido de la semana.`,
  contenido_id: null,
  recursos_ids: null,
}))

// El módulo trae los suyos, salvo la Producción: ésa debe caer al área.
const DEL_MODULO = [
  {
    momento: 'Práctica',
    texto: 'Clasificamos las cuentas del plan de un negocio real en reales y nominales.',
    contenido_id: MOD,
    recursos_ids: ['r-plan'],
  },
  {
    momento: 'Teoría',
    texto: 'Recorremos el plan de cuentas y ubicamos dónde entra cada hecho económico.',
    contenido_id: MOD,
    recursos_ids: null,
  },
  {
    momento: 'Valoración',
    texto: 'Evaluamos qué aprendimos al ubicar cada cuenta y por qué el orden importa.',
    contenido_id: MOD,
    recursos_ids: null,
  },
]

// De OTRO módulo: no debe aparecer nunca aquí.
const DE_OTRO = [
  {
    momento: 'Práctica',
    texto: 'Llenamos el formulario del IVA con las facturas del mes.',
    contenido_id: 'uuid-impuestos',
    recursos_ids: null,
  },
]

// Lo escribió un maestro al guardar SU secuencia: vive en la misma tabla, pero
// no es del catálogo y no puede salir en el PDC de otro.
const DE_UN_MAESTRO = [
  {
    momento: 'Práctica',
    texto: 'Mi práctica personal con el cuaderno de la profe Ana.',
    contenido_id: MOD,
    recursos_ids: null,
    created_by: 'uuid-otro-maestro',
  },
]

vi.mock('./supabase.js', () => {
  const DATOS = {
    cat_momentos_formativos: [...GENERICOS, ...DEL_MODULO, ...DE_OTRO, ...DE_UN_MAESTRO],
    cat_criterios_evaluacion: [
      { dimension: 'SER', texto: 'Asume la honestidad en el manejo de recursos ajenos.' },
      { dimension: 'SABER', texto: 'Identifica la cuenta de cada hecho económico.' },
      { dimension: 'HACER', texto: 'Registra las transacciones en los libros.' },
    ],
    cat_recursos_didacticos: [
      { id: 'r-plan', titulo: 'Plan y manual de cuentas', tipo: 'material' },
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

const CTX = { nivel: 'BTH', area: 'Contaduría General', grado: '5°', trimestre: 2 }
const plan = async (temas) => await autoCompletarPorTemas(CTX, temas)
const textos = (p, momento) =>
  p.semanas.map((s) => s.secuencia?.[momento]?.texto ?? '').filter(Boolean)

describe('un módulo con momentos propios', () => {
  it('usa los suyos y no los del área', async () => {
    const p = await plan([{ id: MOD, titulo: 'MANUAL Y PLAN DE CUENTAS' }])
    for (const t of textos(p, 'practica')) {
      expect(t).toContain('Clasificamos las cuentas del plan')
      expect(t).not.toContain('del área')
    }
    expect(textos(p, 'teoria').every((t) => t.includes('Recorremos el plan de cuentas'))).toBe(true)
  })

  it('cae al área sólo en el momento que le falta', async () => {
    const p = await plan([{ id: MOD, titulo: 'MANUAL Y PLAN DE CUENTAS' }])
    // El módulo no tiene Producción propia.
    expect(textos(p, 'produccion').every((t) => t.includes('Producción del área'))).toBe(true)
  })

  it('nunca trae los momentos de otro módulo', async () => {
    const p = await plan([{ id: MOD, titulo: 'MANUAL Y PLAN DE CUENTAS' }])
    const todo = JSON.stringify(p.semanas)
    expect(todo).not.toContain('formulario del IVA')
  })

  it('nunca trae lo que escribió otro maestro en su secuencia', async () => {
    const p = await plan([{ id: MOD, titulo: 'MANUAL Y PLAN DE CUENTAS' }])
    expect(JSON.stringify(p.semanas)).not.toContain('profe Ana')
  })

  it('trae los recursos que engancha el momento', async () => {
    const p = await plan([{ id: MOD, titulo: 'MANUAL Y PLAN DE CUENTAS' }])
    const titulos = p.semanas.flatMap((s) => (s.secuencia?.practica?.recursos ?? []).map((r) => r.titulo))
    expect(titulos).toContain('Plan y manual de cuentas')
  })

  // Un tema abierto del módulo lleva id compuesto («4321#2») y su módulo va en
  // `idModulo`: los momentos del módulo tienen que alcanzarle igual.
  it('un tema abierto hereda los momentos de su módulo', async () => {
    const p = await plan([{ id: `${MOD}#2`, idModulo: MOD, titulo: 'Partes de una cuenta' }])
    expect(textos(p, 'practica').every((t) => t.includes('Clasificamos las cuentas'))).toBe(true)
  })
})

describe('un módulo sin momentos propios', () => {
  it('sigue armando su plan con los del área, como hasta ahora', async () => {
    const p = await plan([{ id: 'uuid-sin-momentos', titulo: 'REGISTRO CONTABLES' }])
    expect(p.semanas).toHaveLength(4)
    for (const s of p.semanas) {
      expect(s.secuencia?.practica?.texto).toContain('del área')
      expect(s.secuencia?.criterios?.length).toBeGreaterThan(0)
    }
  })
})
