import { describe, expect, it } from 'vitest'
import { unzipSync, strFromU8 } from 'fflate'
import {
  bytesDeDataUrl,
  ladosMembrete,
  lineasMembrete,
  llevaMembrete,
  normalizarIdentidad,
} from './identidadInstitucional.js'
import { quitarFondoBlanco, escalaContain } from './escudoImagen.js'
import { generarDocxBlob } from './docxGenerator.js'
import { generarDocxMultigradoBlob } from './docxGeneratorMultigrado.js'
import { crearCuadernoPdf } from './cuadernoPdf.js'

// Un PNG de 1×1: basta para que Word y jsPDF lo acepten como imagen.
const PNG =
  'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg=='

const identidad = (cambios = {}) => ({
  ...normalizarIdentidad({
    lugar: 'La Paz · El Alto',
    lema: 'Disciplina y estudio',
    fundacion: '1978',
  }),
  unidad_educativa: 'U.E. Simón Bolívar',
  distrito: 'El Alto 2',
  imagenes: { ue: PNG, bolivia: PNG },
  ...cambios,
})

describe('la identidad guardada', () => {
  it('se completa aunque venga a medias o de otra versión', () => {
    const n = normalizarIdentidad({
      color1: 'rojo',
      fundacion: 'año 1978',
      membrete: { posicion: 'arriba' },
    })
    expect(n.color1).toMatch(/^#[0-9a-f]{6}$/i)
    expect(n.fundacion).toBe('1978')
    expect(n.membrete).toEqual({ activo: true, posicion: 'ambos', conDatos: true })
  })

  it('sin escudo no hay membrete, y «quitarlo en este PDC» no toca lo guardado', () => {
    expect(llevaMembrete(identidad({ imagenes: { ue: null, bolivia: null } }))).toBe(false)
    const i = identidad()
    expect(llevaMembrete(i)).toBe(true)
    expect(llevaMembrete(i, { sinMembrete: true })).toBe(false)
    expect(i.membrete.activo).toBe(true)
    expect(llevaMembrete({ ...i, membrete: { ...i.membrete, activo: false } })).toBe(false)
  })

  it('el texto no inventa datos ni repite «Distrito»', () => {
    expect(lineasMembrete(identidad())).toEqual({
      nombre: 'U.E. SIMÓN BOLÍVAR',
      datos: 'Distrito Educativo El Alto 2 · La Paz · El Alto · Fundada en 1978',
      lema: '«Disciplina y estudio»',
    })
    expect(lineasMembrete({ distrito: 'Distrito Achacachi' }).datos).toBe('Distrito Achacachi')
    expect(lineasMembrete({}, { unidad_educativa: 'U.E. del PDC' }).nombre).toBe('U.E. DEL PDC')
  })

  it('con un solo escudo no se duplica en el otro lado', () => {
    const soloUE = identidad({ imagenes: { ue: 'UE', bolivia: null } })
    expect(ladosMembrete(soloUE)).toEqual({ izquierda: null, derecha: 'UE', centro: [] })
    expect(ladosMembrete({ ...soloUE, membrete: { posicion: 'izq' } })).toEqual({
      izquierda: 'UE',
      derecha: null,
      centro: [],
    })
    expect(ladosMembrete({ ...soloUE, membrete: { posicion: 'centro' } }).centro).toEqual(['UE'])
  })

  it('pasa la imagen a bytes para el Word', () => {
    const b = bytesDeDataUrl(PNG)
    expect([...b.slice(1, 4)].map((c) => String.fromCharCode(c)).join('')).toBe('PNG')
    expect(bytesDeDataUrl('nada')).toBeNull()
  })
})

describe('el escudo nunca se deforma ni pierde su blanco de adentro', () => {
  it('encaja entero en el cuadrado, sin estirar', () => {
    expect(escalaContain(1200, 600, 600, 1)).toBe(0.5)
    expect(escalaContain(300, 900, 600, 1)).toBeCloseTo(2 / 3)
  })

  it('borra el blanco del borde y deja el blanco encerrado', () => {
    // 5×5: borde blanco, anillo azul, centro blanco.
    const w = 5
    const data = new Uint8ClampedArray(w * w * 4)
    for (let i = 0; i < w * w; i++) {
      const x = i % w
      const y = Math.floor(i / w)
      const anillo = x >= 1 && x <= 3 && y >= 1 && y <= 3 && !(x === 2 && y === 2)
      data.set(anillo ? [30, 58, 138, 255] : [255, 255, 255, 255], i * 4)
    }
    const borrados = quitarFondoBlanco({ data, width: w, height: w })
    expect(borrados).toBe(16)
    expect(data[(2 * w + 2) * 4 + 3]).toBe(255) // el centro blanco sigue
    expect(data[3]).toBe(0) // la esquina ya es transparente
  })
})

const PDC = {
  nivel: 'Primaria',
  area: 'Matemática',
  grado: '4°',
  trimestre: 1,
  num_pdc: 1,
  maestro: 'Docente de prueba',
  unidad_educativa: 'U.E. de prueba',
  objetivoHolistico: 'Fortalecemos valores…',
  objetivoAprendizaje: 'Resolvemos problemas…',
  semanas: [
    { contenido: 'Multiplicación', momentos: 'Práctica…', recursos: 'Textos', periodos: '4' },
  ],
  criterios: { ser: ['Coopera'], saber: ['Reconoce'], hacer: ['Resuelve'] },
}

async function partesDelDocx(blob) {
  const zip = unzipSync(new Uint8Array(await blob.arrayBuffer()))
  const nombres = Object.keys(zip)
  const encabezado = nombres.find((n) => /^word\/header\d*\.xml$/.test(n))
  return {
    imagenes: nombres.filter((n) => n.startsWith('word/media/')).length,
    encabezado: encabezado ? strFromU8(zip[encabezado]) : '',
    cuerpo: strFromU8(zip['word/document.xml']),
  }
}

describe('el membrete en el Word del PDC', () => {
  it('va en el encabezado de la hoja, con los dos escudos y el nombre', async () => {
    const { blob } = await generarDocxBlob({ ...PDC, identidad: identidad() })
    const p = await partesDelDocx(blob)
    expect(p.imagenes).toBe(2)
    expect(p.encabezado).toContain('U.E. SIMÓN BOLÍVAR')
    expect(p.encabezado).toContain('Fundada en 1978')
    // La tabla oficial no se toca: el nombre del colegio del membrete no entra al cuerpo.
    expect(p.cuerpo).not.toContain('SIMÓN BOLÍVAR')
  })

  it('sin identidad, o quitado en este PDC, el documento sale como siempre', async () => {
    for (const d of [PDC, { ...PDC, identidad: identidad(), sinMembrete: true }]) {
      const p = await partesDelDocx((await generarDocxBlob(d)).blob)
      expect(p.imagenes).toBe(0)
      expect(p.encabezado).not.toContain('SIMÓN')
    }
  })

  it('también sale en los otros formatos (multigrado)', async () => {
    const { blob } = await generarDocxMultigradoBlob({
      nivel: 'Primaria',
      anios: ['1°', '2°'],
      areas: [],
      trimestre: 1,
      identidad: identidad({ membrete: { activo: true, posicion: 'centro', conDatos: false } }),
    })
    const p = await partesDelDocx(blob)
    expect(p.imagenes).toBe(2)
    expect(p.encabezado).toContain('U.E. SIMÓN BOLÍVAR')
    expect(p.encabezado).not.toContain('Fundada')
  })
})

describe('la carátula del Cuaderno', () => {
  const curso = {
    id: 'A',
    label: 'Primaria · A',
    level: 'Primaria',
    grade: '5',
    parallel: 'A',
    shift: 'MAÑANA',
    students: [],
  }
  const base = {
    config: {
      gestion: '2026',
      area: 'Matemática',
      maestro: 'Prof. Rosa',
      institucion: 'U.E. Simón Bolívar',
    },
    selectedGroups: [curso],
    calendarMap: { A: { 'trimestre-3': [] } },
    periods: [{ id: 'trimestre-3', label: 'Trimestre 3' }],
    planes: null,
    diasPorCurso: { A: [1] },
    opciones: { hoja: 'carta', horario: false, registro: false, autoevaluacion: false },
  }

  it('lleva los escudos y sigue siendo una sola hoja', () => {
    const doc = crearCuadernoPdf({ ...base, identidad: identidad() })
    expect(doc.getNumberOfPages()).toBe(1)
    const pdf = doc.output()
    expect(pdf).toContain('/Subtype /Image')
    expect(pdf).toContain('(Cuaderno)')
    expect(pdf).toContain('Pedag')
  })

  it('sin identidad sale igual de ordenada, sin imágenes', () => {
    const doc = crearCuadernoPdf(base)
    expect(doc.getNumberOfPages()).toBe(1)
    expect(doc.output()).not.toContain('/Subtype /Image')
  })
})
