import { Buffer } from 'node:buffer'
import JSZip from 'jszip'
import { describe, it, expect, vi } from 'vitest'

/**
 * Los materiales que el maestro pone en la columna «Recursos».
 *
 * BTH y CEA no tienen ninguna secuencia didáctica, así que sus semanas se
 * arman con los momentos y criterios del área y los materiales salen del banco
 * `cat_recursos_didacticos`. Esto fija que lleguen —y que lleguen bien—:
 *
 * el reparto en trozos iguales dejaba la última semana sin nada y el respaldo
 * le devolvía los de la primera, así que el PDC de Contaduría repetía
 * «facturas, recibos y notas» en la semana 1 y en la 4. Con seis materiales y
 * cuatro semanas ahora salen 2·2·1·1, sin repetir uno solo.
 */

// Los materiales reales de BTH · Contaduría General.
const MATERIALES = [
  { titulo: 'Documentos comerciales reales: facturas, recibos y notas', tipo: 'material' },
  { titulo: 'Libros contables: diario, mayor e inventarios', tipo: 'material' },
  { titulo: 'Plan y manual de cuentas', tipo: 'material' },
  { titulo: 'Formularios de declaración impositiva', tipo: 'material' },
  { titulo: 'Calculadora', tipo: 'material' },
  { titulo: 'Planilla electrónica para registros y estados financieros', tipo: 'digital' },
]

const banco = { materiales: MATERIALES }

vi.mock('./supabase.js', () => {
  const DATOS = () => ({
    cat_momentos_formativos: ['Práctica', 'Teoría', 'Valoración', 'Producción'].flatMap((m) => [
      { id: `${m}-1`, momento: m, texto: `${m}: primera opción del área`, recursos_ids: null },
      { id: `${m}-2`, momento: m, texto: `${m}: segunda opción del área`, recursos_ids: null },
    ]),
    cat_criterios_evaluacion: [
      { dimension: 'SER', texto: 'Asume la honestidad en el manejo de recursos que son de otros.' },
      { dimension: 'SABER', texto: 'Identifica la cuenta que corresponde a cada hecho económico.' },
      { dimension: 'HACER', texto: 'Registra las transacciones en los libros.' },
    ],
    cat_recursos_didacticos: banco.materiales,
  })
  const cadena = (tabla) => {
    const c = {
      select: () => c,
      eq: () => c,
      neq: () => c,
      not: () => c,
      or: () => c,
      order: () => c,
      limit: () => c,
      in: () => c,
      maybeSingle: () => Promise.resolve({ data: null, error: null }),
      single: () => Promise.resolve({ data: null, error: null }),
      then: (f) => Promise.resolve({ data: DATOS()[tabla] ?? [], error: null }).then(f),
    }
    return c
  }
  return { supabase: { from: cadena }, authReady: Promise.resolve() }
})

const { autoCompletarPorTemas } = await import('./catalogoQueries.js')
const { generarDocxBlob } = await import('./docxGenerator.js')
const { areaAFormato } = await import('./pdcFormato.js')
const { formatoPorDefecto } = await import('../constants/formatosPDC.js')

const CTX = { nivel: 'BTH', area: 'Contaduría General', grado: '5°', trimestre: 2 }
const TEMAS = [
  { id: 'a', titulo: 'MANUAL Y PLAN DE CUENTAS' },
  { id: 'b', titulo: 'REGISTRO CONTABLES' },
]
const recursosDe = (plan) => plan.semanas.map((s) => (s.secuencia?.recursos ?? []).map((r) => r.titulo))

describe('los materiales del área llegan a las semanas', () => {
  it('ninguna semana se queda sin recursos', async () => {
    const plan = await autoCompletarPorTemas(CTX, TEMAS)
    for (const [i, r] of recursosDe(plan).entries()) {
      expect(r.length, `la semana ${i + 1} salió sin recursos`).toBeGreaterThan(0)
    }
  })

  it('no repite mientras haya materiales sin usar', async () => {
    const plan = await autoCompletarPorTemas(CTX, TEMAS)
    const todos = recursosDe(plan).flat()
    expect(todos).toHaveLength(MATERIALES.length)
    expect(new Set(todos).size, `se repitió alguno: ${todos.join(' · ')}`).toBe(todos.length)
  })

  it('el resto se reparte en las primeras semanas, no se pierde', async () => {
    const plan = await autoCompletarPorTemas(CTX, TEMAS)
    expect(recursosDe(plan).map((r) => r.length)).toEqual([2, 2, 1, 1])
  })

  // Un área con pocos materiales: repetir es inevitable, dejar una casilla en
  // blanco no lo es.
  it('con menos materiales que semanas, ninguna queda en blanco', async () => {
    banco.materiales = MATERIALES.slice(0, 2)
    try {
      const plan = await autoCompletarPorTemas(CTX, TEMAS)
      for (const r of recursosDe(plan)) expect(r.length).toBeGreaterThan(0)
    } finally {
      banco.materiales = MATERIALES
    }
  })

  // Matemática de Primaria tiene 41 materiales y llegó a meter once en una
  // casilla; la columna tiene que listar lo de esa semana, no vaciar el banco.
  it('nunca pone más de cuatro en una semana', async () => {
    banco.materiales = Array.from({ length: 41 }, (_, i) => ({
      titulo: `Material ${i + 1}`,
      tipo: 'material',
    }))
    try {
      const plan = await autoCompletarPorTemas(CTX, TEMAS)
      for (const r of recursosDe(plan)) expect(r.length).toBeLessThanOrEqual(4)
    } finally {
      banco.materiales = MATERIALES
    }
  })

  it('salen impresos en el documento que se descarga', async () => {
    const plan = await autoCompletarPorTemas(CTX, TEMAS)
    const af = areaAFormato({ area: CTX.area, temas: TEMAS, semanas: plan.semanas }, CTX)
    const { blob } = await generarDocxBlob({
      ...CTX,
      num_pdc: 1,
      formato: formatoPorDefecto('BTH'),
      maestro: 'Prof. Rosa Mamani',
      unidad_educativa: 'U.E. Simón Bolívar',
      semanas: af.semanas,
      criterios: af.criterios,
      areas: [af],
    })
    const zip = await JSZip.loadAsync(Buffer.from(await blob.arrayBuffer()))
    const texto = (await zip.file('word/document.xml').async('string'))
      .replace(/<[^>]+>/g, ' ')
      .replace(/\s+/g, ' ')
    expect(texto).toContain('Recursos')
    for (const m of MATERIALES) {
      expect(texto, `falta «${m.titulo}» en la columna Recursos`).toContain(
        m.titulo.split(':')[0],
      )
    }
  })
})
