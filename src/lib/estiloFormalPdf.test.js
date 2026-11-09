import { describe, expect, it } from 'vitest'
import { jsPDF } from 'jspdf'
import { FORMAL, tituloFormal } from './estiloFormalPdf.js'
import {
  fijarIdentidad,
  identidadParaDocumentos,
  normalizarIdentidad,
  olvidarIdentidad,
} from './identidadInstitucional.js'
import { crearListaNeePdf } from './neePdf.js'
import { crearEvaluacionCierrePdf } from './evaluacionCierrePdf.js'
import { evaluacionDeCierre } from './evaluacionCierre.js'
import { crearCredencialesPdf } from './credencialesPdf.js'

const PNG =
  'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg=='
const conMarca = identidadParaDocumentos(normalizarIdentidad({}), { bolivia: PNG, marca: PNG })
const imagenes = (doc) => (doc.output().match(/\/Subtype \/Image/g) ?? []).length
const curso = { id: 'c', label: '5° A', students: [{ name: 'APAZA ANA' }, { name: 'CHOQUE LUIS' }] }

describe('el estilo formal de los PDF del Cuaderno (09-11-2026)', () => {
  it('el título va con serifa y sin bandas de color: gris y negro, que se fotocopian bien', () => {
    const doc = new jsPDF({ unit: 'mm', format: 'letter' })
    const y = tituloFormal(doc, 'EVALUACIÓN DE CIERRE', { y: 14, subtitulo: 'Tercer trimestre' })
    expect(y).toBeGreaterThan(20)
    const pdf = doc.output()
    expect(pdf).toContain('/Times-Bold')
    expect(pdf).toContain('Tercer trimestre')
    for (const c of Object.values(FORMAL)) expect(new Set(c).size).toBe(1)
  })

  it('las evaluaciones y la lista NEE llevan la marca de agua en todas las hojas', () => {
    const nee = crearListaNeePdf({ config: { identidad: conMarca }, grupos: [curso], nee: {} })
    expect(imagenes(nee)).toBeGreaterThan(0)
    const sin = crearListaNeePdf({ config: {}, grupos: [curso], nee: {} })
    expect(imagenes(sin)).toBe(0)

    const mes = { id: 'm1', etiqueta: 'PDC 2', clases: [{ fecha: '2026-10-19', productos: [] }] }
    const plan = { avance: [{ num: 2, contenido: 'Rotación', semana: 1 }], porNumero: { 2: {} } }
    const evaluacion = evaluacionDeCierre({ mes, plan, area: 'Educación Física' })
    const doc = crearEvaluacionCierrePdf({ config: { identidad: conMarca }, curso, mes, evaluacion })
    // Una sola imagen incrustada (más su máscara), aunque el PDF tenga varias hojas.
    expect(doc.getNumberOfPages()).toBeGreaterThan(1)
    expect(imagenes(doc)).toBeLessThanOrEqual(2)
    expect(imagenes(doc)).toBeGreaterThan(0)
  })

  it('sin identidad en la config, toma la ya cargada; al olvidarla, ya no', () => {
    fijarIdentidad(conMarca)
    expect(imagenes(crearListaNeePdf({ config: {}, grupos: [curso], nee: {} }))).toBeGreaterThan(0)
    olvidarIdentidad()
    expect(imagenes(crearListaNeePdf({ config: {}, grupos: [curso], nee: {} }))).toBe(0)
  })

  it('las credenciales no llevan marca de agua (taparía el QR) sino el escudo chico en cada una', async () => {
    const doc = await crearCredencialesPdf({ config: { identidad: conMarca }, grupos: [curso] })
    const pdf = doc.output()
    expect(pdf).toContain('CREDENCIAL DE ASISTENCIA')
    // 2 QR + el escudo una sola vez (mismo alias) y su máscara a lo sumo.
    expect(imagenes(doc)).toBeLessThanOrEqual(4)
    expect(imagenes(doc)).toBeGreaterThanOrEqual(3)
  })
})
