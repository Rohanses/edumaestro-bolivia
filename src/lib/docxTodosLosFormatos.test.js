import { Buffer } from 'node:buffer'
import { describe, it, expect } from 'vitest'
import { generarDocxBlob } from './docxGenerator.js'
import { generarDocxEspecialBlob } from './docxGeneratorEspecial.js'
import { generarDocxModularBlob } from './docxGeneratorModular.js'
import { generarDocxMultigradoBlob } from './docxGeneratorMultigrado.js'

/**
 * Que TODOS los documentos se puedan descargar. Uno por formato, sin excepción.
 * Los once .docx y, desde que existen las hojas de trabajo de Primaria, también
 * el único material que sale en PDF.
 *
 * POR QUÉ EXISTE ESTE ARCHIVO. Los tres formatos de CEA estuvieron rotos sin que
 * nadie lo notara: devolvían la lista de párrafos en vez del archivo, la
 * descarga moría en `URL.createObjectURL(undefined)` y —como la llamada no se
 * esperaba ni se atrapaba— el maestro veía «⬇️ Descargando tu PDC» con el
 * crédito ya cobrado y no recibía nada. La vista previa no lo delataba porque
 * dibuja su propio HTML.
 *
 * Por eso este test mira el BLOB y su tamaño en todos los caminos a la vez:
 * comprobar que «no lanza» pasaba verde con el fallo puesto, y probar sólo el
 * formato de siempre habría dejado escapar exactamente el que falló.
 */

// Un .docx vacío ronda los 8 KB; con una tabla y datos pasa de 9. Por debajo de
// eso el archivo existe pero no lleva el plan dentro.
const MINIMO_BYTES = 8000

const semana = (contenido) => ({ contenido, momentos: 'Práctica…', recursos: 'Textos', periodos: '4' })

const REGULAR = {
  nivel: 'Primaria',
  area: 'Matemática',
  grado: '4°',
  trimestre: 1,
  num_pdc: 1,
  maestro: 'Docente de prueba',
  unidad_educativa: 'U.E. de prueba',
  objetivoHolistico: 'Fortalecemos valores…',
  objetivoAprendizaje: 'Resolvemos problemas…',
  semanas: [semana('Multiplicación'), semana('División')],
  criterios: { ser: ['Coopera'], saber: ['Reconoce'], hacer: ['Resuelve'] },
  areas: [
    {
      area: 'Matemática',
      objetivoAprendizaje: 'Resolvemos problemas…',
      objetivoHolistico: 'Fortalecemos valores…',
      semanas: [semana('Multiplicación')],
      criterios: { ser: ['Coopera'], saber: ['Reconoce'], hacer: ['Resuelve'] },
      periodos: 4,
    },
  ],
}

const CEA = (formato) => ({
  ...REGULAR,
  nivel: 'CEA',
  area: 'Parvularia',
  grado: 'Técnico Básico',
  formato,
  orientacion: 'horizontal',
  areas: [
    {
      ...REGULAR.areas[0],
      area: 'Parvularia',
      semanas: [semana('CUIDADOS DEL NIÑO\n• 1. DESARROLLO PRENATAL\n• 1.1. La fecundación.')],
      criterios: { ser: ['Participa'], saber: ['Explica'], hacer: ['Aplica'], decidir: ['Decide'] },
    },
  ],
})

describe('todos los formatos producen un archivo descargable', () => {
  const casos = [
    ['PDC regular vertical', () => generarDocxBlob({ ...REGULAR, orientacion: 'vertical' })],
    ['PDC regular horizontal', () => generarDocxBlob({ ...REGULAR, orientacion: 'horizontal' })],
    ['Secundaria', () => generarDocxBlob({ ...REGULAR, nivel: 'Secundaria', grado: '1°' })],
    ['BTH', () => generarDocxBlob({ ...REGULAR, nivel: 'BTH', grado: '4°', area: 'Gastronomía' })],
    ['CEA · planificación modular', () => generarDocxBlob(CEA('modulos'))],
    ['CEA · modular por semestre', () => generarDocxBlob(CEA('modular_semestre'))],
    ['CEA · aula taller', () => generarDocxBlob(CEA('aula_taller'))],
    [
      'Inicial · tabla globalizada',
      () =>
        generarDocxBlob({
          ...REGULAR,
          nivel: 'Inicial',
          grado: '1°',
          esGlobalizado: true,
          semanasGlobalizado: [
            {
              campo: 'Cosmos y Pensamiento',
              contenido: 'Valores',
              momentos: 'Práctica…',
              recursos: 'Material',
              periodos: '5',
              criterios: { ser: ['Comparte'], saber: ['Nombra'], hacer: ['Representa'] },
            },
          ],
          camposGlobalizado: 'Cosmos y Pensamiento',
        }),
    ],
    [
      'Educación Especial',
      () =>
        generarDocxEspecialBlob({
          estudiante: 'A.M.',
          programa: 'Discapacidad Intelectual',
          instrumento: 'pdc',
          gestion: '2026',
          semestre: 1,
          areas: [
            {
              area: 'Comunicación y Lenguajes',
              filas: [{ contenido: 'Rutina de saludo', apoyo: 'Física parcial' }],
            },
          ],
        }),
    ],
    [
      'Modular (Secundaria por campos)',
      () =>
        generarDocxModularBlob({
          num_pdc: 1,
          gestion: '2026',
          anios: [
            {
              anio: '1°',
              areas: [{ area: 'Matemática', semanas: [semana('Números')] }],
            },
          ],
          semanas_count: 5,
        }),
    ],
    [
      'Multigrado',
      () =>
        generarDocxMultigradoBlob({
          num_pdc: 1,
          nucleo: 'El agua en la comunidad',
          // La forma real que arma `columnasDeAnios`: cada columna agrupa uno
          // o más años bajo una etiqueta.
          columnas: [
            { etiqueta: '1°', anios: ['1°'] },
            { etiqueta: '2° y 3°', anios: ['2°', '3°'] },
          ],
          porColumna: {
            '1°': { objetivo: 'Observa y nombra', filas: [{ contenido: 'El agua' }] },
            '2° y 3°': { objetivo: 'Explica el ciclo', filas: [{ contenido: 'El agua' }] },
          },
        }),
    ],
  ]

  for (const [nombre, generar] of casos) {
    it(`${nombre} entrega un .docx con contenido`, async () => {
      const { blob, nombre: archivo } = await generar()
      expect(blob, `${nombre}: no devolvió blob`).toBeTruthy()
      expect(blob.size, `${nombre}: el archivo salió vacío`).toBeGreaterThan(MINIMO_BYTES)
      expect(archivo).toMatch(/\.docx$/)
      // El nombre viaja al disco del maestro: un `undefined` ahí ya pasó una vez.
      expect(archivo).not.toContain('undefined')
      // Y un hueco vacío también: el PDC de Inicial no tiene un área única
      // —la tabla globalizada junta los cuatro campos— y salía «PDC__2_…».
      expect(archivo, `${nombre}: hueco vacío en el nombre`).not.toMatch(/__|_\./)
    })
  }
})

/**
 * Las dinámicas de Primaria son el único material del PDC en PDF. Se prueba
 * aparte porque no es un .docx: lo que se mira es que el archivo empiece por
 * %PDF- y pese lo que pesa una hoja con sus dibujos.
 */
describe('las hojas de trabajo de Primaria', () => {
  it('entregan un PDF con contenido y un nombre limpio', async () => {
    const { construirDinamicas, nombreDinamicas } = await import('./dinamicasPrimariaPDF.js')
    const doc = await construirDinamicas(REGULAR, REGULAR.areas, {
      area: 'Matemática',
      maestro: 'Docente de prueba',
      unidad_educativa: 'U.E. de prueba',
    })
    const bytes = Buffer.from(doc.output('arraybuffer'))
    expect(bytes.subarray(0, 5).toString()).toBe('%PDF-')
    expect(bytes.length, 'el PDF salió vacío').toBeGreaterThan(20000)

    const archivo = nombreDinamicas({ area: 'Matemática', grado: REGULAR.grado })
    expect(archivo).toMatch(/\.pdf$/)
    // El nombre viaja al disco del maestro: un `undefined` ahí ya pasó una vez.
    expect(archivo).not.toContain('undefined')
  })
})
