import { describe, it, expect } from 'vitest'
import { readFileSync } from 'node:fs'
import {
  AREAS,
  GRADOS_PRIMARIA,
  competenciasDe,
  desempenosDe,
  desempenosPendientes,
  estandarDe,
} from './cneb.js'

// Lector mínimo de CSV con comillas (el del plan no trae saltos dentro de campos).
function leerCsv(ruta) {
  const [cab, ...filas] = readFileSync(ruta, 'utf8').trim().split('\n')
  const partir = (l) =>
    [...l.matchAll(/("([^"]|"")*"|[^,]*)(,|$)/g)]
      .map((m) => m[1].replace(/^"|"$/g, '').replace(/""/g, '"'))
      .slice(0, -1)
  const k = partir(cab)
  return filas.map((l) => Object.fromEntries(partir(l).map((v, i) => [k[i], v])))
}

const CSV = leerCsv('scripts/peru/cneb-primaria-comunicacion-matematica.csv')

describe('CNEB del plan', () => {
  it('las capacidades del CSV son exactamente las de cneb.js', () => {
    for (const [area, comps] of Object.entries(AREAS))
      for (const c of comps) {
        const delCsv = CSV.filter((f) => f.tipo === 'capacidad' && f.competencia === c.nombre).map(
          (f) => f.texto,
        )
        expect(delCsv).toEqual(c.capacidades)
        expect(area).toBeTruthy()
      }
  })

  it('Matemática tiene desempeños de 1.º a 6.º en regularidad, forma y datos', () => {
    for (const id of ['regularidad', 'forma', 'datos'])
      for (const g of GRADOS_PRIMARIA) expect(desempenosDe(id, g).length).toBeGreaterThan(0)
  })

  it('el desempeño del ejemplo de Puno (pictograma, 3.º) está en la base', () => {
    expect(desempenosDe('datos', '3.º').some((d) => /pictograma/i.test(d.texto))).toBe(true)
  })

  it('lo que falta en el plan queda marcado como pendiente, no inventado', () => {
    expect(desempenosDe('cantidad', '3.º')).toEqual([])
    expect(desempenosPendientes('cantidad', '3.º')).toBe(true)
    expect(desempenosPendientes('datos', '3.º')).toBe(false)
  })

  it('ningún texto se presenta como literal salvo lo que el CSV marca así', () => {
    for (const c of competenciasDe('Matemática'))
      for (const g of GRADOS_PRIMARIA)
        for (const d of desempenosDe(c.id, g)) expect(d.estado).toBe('resumen')
  })

  it('el estándar sale del ciclo del grado', () => {
    expect(estandarDe('datos', '4.º')).toEqual(estandarDe('datos', '3.º'))
    expect(estandarDe('datos', '5.º')).not.toEqual(estandarDe('datos', '3.º'))
  })
})
