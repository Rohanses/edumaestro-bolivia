import { describe, expect, it } from 'vitest'
import { PDFDocument } from 'pdf-lib'
import { crearPruebaEnCursos, evaluacionesDelCuaderno, planDeImpresion } from './evaluacionesCuaderno.js'
import { armarImpresion } from './evaluacionesPdf.js'

const curso = (id, parallel, n) => ({
  id,
  grade: 3,
  parallel,
  label: `3° ${parallel}`,
  students: Array.from({ length: n }, (_, i) => ({ name: `Apaza ${id}${i}`, rude: `${id}${i}` })),
})
const CURSOS = [curso('a', 'A', 3), curso('b', 'B', 2)]

function evaluaciones() {
  const { trabajos } = crearPruebaEnCursos(
    {},
    [
      { cursoId: 'a', fecha: '2026-11-06' },
      { cursoId: 'b', fecha: '2026-11-06' },
    ],
    { titulo: 'Fracciones', preguntas: 5 },
  )
  const conTexto = Object.fromEntries(
    Object.entries(trabajos).map(([c, l]) => [
      c,
      l.map((t) => ({
        ...t,
        prueba: { ...t.prueba, preguntas: t.prueba.preguntas.map((p, i) => ({ ...p, texto: `Pregunta ${i + 1}`, correcta: 0 })) },
      })),
    ]),
  )
  return evaluacionesDelCuaderno({ cursos: CURSOS, trabajos: conTexto })
}

const paginas = async (blob) => (await PDFDocument.load(await blob.arrayBuffer())).getPageCount()

describe('imprimir varias pruebas', () => {
  it('un solo PDF: cuestionario, cada curso con su separador, y la clave al final', async () => {
    const que = { hojas: true, cuestionario: true, clave: true, resultados: true }
    const plan = planDeImpresion(evaluaciones(), que)
    const r = await armarImpresion({ plan, que, titulo: 'Evaluaciones' })
    expect(r.tipo).toBe('pdf')
    // 1 cuestionario + (separador + 2 hojas + 1 resultados) + (separador + 1 hoja + 1 resultados) + 1 clave
    expect(await paginas(r.blob)).toBe(1 + 4 + 3 + 1)
  })

  it('en .zip: un PDF por curso y otro con cuestionarios y claves', async () => {
    const que = { hojas: true, clave: true }
    const plan = { ...planDeImpresion(evaluaciones(), que), enZip: true }
    const r = await armarImpresion({ plan, que, titulo: 'Evaluaciones' })
    expect(r.tipo).toBe('zip')
    expect(r.archivos.map((a) => a.nombre)).toEqual(['0 - Cuestionarios y claves.pdf', '3° A.pdf', '3° B.pdf'])
    const n = await Promise.all(r.archivos.map((a) => paginas(new Blob([a.datos]))))
    expect(n).toEqual([1, 2, 1])
  })

  it('notas del trimestre: una tabla por curso con todas sus pruebas', async () => {
    const que = { notas: true }
    const plan = planDeImpresion(evaluaciones(), que)
    const r = await armarImpresion({ plan, que, titulo: 'Notas' })
    // separador + tabla de 3.° A, separador + tabla de 3.° B
    expect(await paginas(r.blob)).toBe(4)
  })

  it('con versiones A y B: dos cuestionarios y la clave de las dos en una hoja', async () => {
    const ev = evaluaciones().map((e) => ({
      ...e,
      items: e.items.map((i) => ({
        ...i,
        trabajo: { ...i.trabajo, prueba: { ...i.trabajo.prueba, versiones: 2, semilla: 's1' } },
      })),
    }))
    const que = { cuestionario: true, clave: true, hojas: true }
    const plan = planDeImpresion(ev, que)
    const r = await armarImpresion({ plan, que, titulo: 'AB' })
    // 2 cuestionarios + (sep + 2 hojas) + (sep + 1 hoja) + 1 clave
    expect(await paginas(r.blob)).toBe(2 + 3 + 2 + 1)
  })
})
