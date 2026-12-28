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

  it('las 7 competencias tienen desempeños literales de 1.º a 6.º y estándar por ciclo', () => {
    for (const area of Object.keys(AREAS))
      for (const c of competenciasDe(area))
        for (const g of GRADOS_PRIMARIA) {
          const ds = desempenosDe(c.id, g)
          expect(ds.length, `${c.id} ${g}`).toBeGreaterThanOrEqual(3)
          for (const d of ds) {
            expect(d.estado).toBe('literal')
            expect(d.pagina).toBeGreaterThan(140)
            // Sin restos de maquetación: viñetas, pies de página ni palabras cortadas.
            expect(d.texto).not.toMatch(/•|Ministerio|Currículo Nacional|\w- \w|\s\d{3}$/)
          }
          expect(estandarDe(c.id, g)?.estado).toBe('literal')
        }
  })

  it('los desempeños de un grado no son copia del grado siguiente', () => {
    for (const area of Object.keys(AREAS))
      for (const c of competenciasDe(area)) {
        const uno = desempenosDe(c.id, '1.º').map((d) => d.texto)
        const seis = desempenosDe(c.id, '6.º').map((d) => d.texto)
        expect(uno).not.toEqual(seis)
      }
  })

  it('texto literal verificado a mano contra el PDF (1.º, oral, pág. 151)', () => {
    expect(desempenosDe('oral', '1.º')[0].texto).toBe(
      'Recupera información explícita de los textos orales que escucha (nombres de personas y personajes, hechos y lugares) y que presentan vocabulario de uso frecuente.',
    )
    expect(desempenosDe('oral', '1.º')[0].pagina).toBe(151)
    expect(desempenosDe('escribe', '1.º')).toHaveLength(3)
  })

  it('el desempeño del ejemplo de Puno (pictograma, 3.º) está en la base', () => {
    expect(desempenosDe('datos', '3.º').some((d) => /pictograma/i.test(d.texto))).toBe(true)
  })

  it('ya no queda nada pendiente', () => {
    for (const area of Object.keys(AREAS))
      for (const c of competenciasDe(area))
        for (const g of GRADOS_PRIMARIA) expect(desempenosPendientes(c.id, g)).toBe(false)
  })

  it('el estándar sale del ciclo del grado', () => {
    expect(estandarDe('datos', '4.º')).toEqual(estandarDe('datos', '3.º'))
    expect(estandarDe('datos', '5.º')).not.toEqual(estandarDe('datos', '3.º'))
  })
})
