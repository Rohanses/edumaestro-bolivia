import { describe, expect, it } from 'vitest'
import { jsPDF } from 'jspdf'
import { FORMAL, tituloFormal } from './estiloFormalPdf.js'
import { GRISES, paletaDe } from './paletaDocumentos.js'
import { generarDocxBlob } from './docxGenerator.js'
import { unzipSync, strFromU8 } from 'fflate'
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

  it('a color: los títulos y cabeceras toman el color del colegio; en blanco y negro, grises', () => {
    expect(paletaDe(null)).toBe(GRISES)
    expect(paletaDe(normalizarIdentidad({ color1: '#1e3a8a' }))).toBe(GRISES)
    const p = paletaDe(normalizarIdentidad({ documentos: 'color', color1: '#1e3a8a', color2: '#ffd700' }))
    expect(p.tinta).toEqual([30, 58, 138])
    // La cabecera es un tono claro: la letra negra se sigue leyendo encima.
    expect(Math.min(...p.cabecera)).toBeGreaterThan(200)
    // Un color claro (amarillo) se oscurece para que el adorno se vea sobre blanco.
    expect(Math.max(...p.adorno)).toBeLessThan(255)

    fijarIdentidad(normalizarIdentidad({ documentos: 'color', color1: '#7a1f1f' }))
    expect(FORMAL.tinta).toEqual([122, 31, 31])
    olvidarIdentidad()
    expect(FORMAL.tinta).toEqual(GRISES.tinta)
  })

  it('el PDC en Word también: cabeceras grises o del color del colegio', async () => {
    const datos = { area: 'Matemática', nivel: 'Primaria', gestion: '2026', sinMembrete: true }
    const xml = async (identidad) =>
      strFromU8(unzipSync(new Uint8Array(await (await generarDocxBlob({ ...datos, identidad })).blob.arrayBuffer()))['word/document.xml'])
    expect(await xml(normalizarIdentidad({}))).toContain('w:fill="E3E3E3"')
    const color = await xml(normalizarIdentidad({ documentos: 'color', color1: '#1e3a8a' }))
    expect(color).not.toContain('w:fill="E3E3E3"')
    expect(color).toContain('w:fill="DBDFEC"')
  })

  it('lo elegido al descargar el PDC gana sobre lo de Perfil, en los dos sentidos', async () => {
    const datos = { area: 'Matemática', nivel: 'Primaria', gestion: '2026', sinMembrete: true }
    const xml = async (identidad, documentos) =>
      strFromU8(unzipSync(new Uint8Array(await (await generarDocxBlob({ ...datos, identidad, documentos })).blob.arrayBuffer()))['word/document.xml'])
    const bn = normalizarIdentidad({ color1: '#1e3a8a' })
    const color = normalizarIdentidad({ documentos: 'color', color1: '#1e3a8a' })
    expect(await xml(bn, 'color')).toContain('w:fill="DBDFEC"')
    expect(await xml(color, 'bn')).toContain('w:fill="E3E3E3"')
    expect(await xml(color, 'bn')).not.toContain('w:fill="DBDFEC"')
    // Sin elegir nada al descargar, manda Perfil.
    expect(await xml(color, null)).toContain('w:fill="DBDFEC"')
  })
})
