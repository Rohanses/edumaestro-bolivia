// @vitest-environment happy-dom
import { beforeEach, describe, expect, it } from 'vitest'
import { Packer } from 'docx'
import {
  ACCIONES_SUGERIDAS,
  AMBITOS,
  RIESGOS_SUGERIDOS,
  accionVacia,
  armarObjetivo,
  cronograma,
  enlaceParaMaestros,
  faltantes,
  guardarDelColegio,
  leerDelColegio,
  leerEnlace,
  normalizar,
  objetivoParaPdc,
  paraMaestros,
  poaVacio,
} from './poa.js'
import { armarDocumentoPoa, nombreArchivoPoa, textoSeguimiento } from './docxPoa.js'

function poaCompleto() {
  const p = poaVacio(2027)
  p.colegio = { ...p.colegio, nombre: 'Simón Bolívar', niveles: ['Primaria', 'Secundaria'], director: 'Ana Quispe' }
  p.diagnostico.pedagogico = 'La mitad de 2.° de Primaria no lee con fluidez.'
  p.objetivo = armarObjetivo(p)
  p.acciones = ACCIONES_SUGERIDAS.map((a) => ({ ...accionVacia(), ...a }))
  p.riesgos = [{ ...RIESGOS_SUGERIDOS[0], id: 'r1' }]
  return p
}

beforeEach(() => localStorage.clear())

describe('POA según la RM 0001/2026, Art. 5', () => {
  it('nace con las tres prioridades del Art. 5 marcadas', () => {
    expect(poaVacio().diagnostico.prioridades).toEqual(['lectura', 'escritura', 'matematica'])
  })

  it('el objetivo armado nombra las prioridades, los niveles, las tres gestiones y la gestión', () => {
    const o = poaCompleto().objetivo
    expect(o).toMatch(/^Fortalecer la comprensión lectora, la escritura y el pensamiento lógico-matemático/)
    expect(o).toContain('de Primaria y Secundaria de la Unidad Educativa Simón Bolívar')
    expect(o).toContain('pedagógicas, administrativas y sociocomunitarias')
    expect(o).toContain('gestión 2027')
    expect(o).not.toMatch(/\s,|\s{2}/)
  })

  it('las acciones sugeridas cubren las tres gestiones y el cierre del Art. 61', () => {
    const ambitos = new Set(ACCIONES_SUGERIDAS.map((a) => a.ambito))
    for (const a of AMBITOS) expect(ambitos.has(a.valor)).toBe(true)
    expect(ACCIONES_SUGERIDAS.some((a) => a.accion.includes('Art. 61'))).toBe(true)
    for (const a of ACCIONES_SUGERIDAS) expect(a.hasta).toBeGreaterThanOrEqual(a.desde)
  })

  it('avisa lo que falta, incluida la contingencia de riesgos', () => {
    const f = faltantes(poaVacio())
    expect(f).toContain('el objetivo general')
    expect(f).toContain('las acciones de contingencia de riesgos')
    expect(faltantes(poaCompleto())).toEqual([])
  })

  it('el cronograma ordena las acciones por mes y deja fuera las vacías', () => {
    const p = poaCompleto()
    p.acciones.push(accionVacia())
    const c = cronograma(p)
    expect(c.every((a) => a.accion.trim())).toBe(true)
    expect(c.map((a) => a.desde)).toEqual([...c.map((a) => a.desde)].sort((a, b) => a - b))
  })

  it('un borrador viejo o incompleto no rompe', () => {
    const n = normalizar({ gestion: 2027, colegio: { nombre: 'X' }, acciones: [{ accion: 'A' }] })
    expect(n.colegio.niveles).toEqual([])
    expect(n.acciones[0].ambito).toBe('pedagogico')
    expect(normalizar(null).gestion).toBe(2027)
  })
})

describe('el enlace para los maestros', () => {
  it('lleva el objetivo y los eventos, nada del diagnóstico', () => {
    const p = poaCompleto()
    const m = paraMaestros(p)
    expect(JSON.stringify(m)).not.toContain('fluidez')
    expect(m.e.length).toBeGreaterThan(0)
    const enlace = enlaceParaMaestros(p, 'https://pdcfaster.com')
    expect(enlace.startsWith('https://pdcfaster.com/poa/recibir#')).toBe(true)
    const leido = leerEnlace(enlace.slice(enlace.indexOf('#')))
    expect(leido.objetivo).toBe(p.objetivo)
    expect(leido.colegio).toBe('Simón Bolívar')
    expect(leido.eventos[0]).toHaveProperty('nombre')
  })

  it('un enlace roto o sin objetivo devuelve null', () => {
    expect(leerEnlace('#basura')).toBeNull()
    expect(leerEnlace('')).toBeNull()
  })

  it('sin sesión queda pendiente y lo adopta la cuenta que entre', () => {
    guardarDelColegio(null, { gestion: 2027, colegio: 'X', objetivo: 'Fortalecer…', eventos: [] })
    expect(leerDelColegio('u1').objetivo).toBe('Fortalecer…')
    expect(leerDelColegio(null)).toBeNull()
    expect(leerDelColegio('u1').objetivo).toBe('Fortalecer…')
  })

  it('el PDC sólo toma el objetivo de la gestión en curso o la que empieza', () => {
    guardarDelColegio('u1', { gestion: 2027, colegio: 'X', objetivo: 'Obj', eventos: [] })
    expect(objetivoParaPdc('u1', new Date('2026-12-29'))).toBe('Obj')
    expect(objetivoParaPdc('u1', new Date('2027-06-01'))).toBe('Obj')
    expect(objetivoParaPdc('u1', new Date('2029-02-01'))).toBe('')
    expect(objetivoParaPdc('otro', new Date('2027-02-01'))).toBe('')
  })
})

describe('el Word del POA', () => {
  it('se arma con todas sus partes', async () => {
    const p = poaCompleto()
    const blob = await Packer.toBlob(armarDocumentoPoa(p))
    expect(blob.size).toBeGreaterThan(5000)
    expect(nombreArchivoPoa(p)).toBe('POA-2027-Simon-Bolivar.docx')
    expect(textoSeguimiento(p)).toContain('Art. 61')
  })
})
