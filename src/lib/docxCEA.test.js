import { describe, it, expect } from 'vitest'
import { generarDocxBlob } from './docxGenerator.js'

/**
 * Los tres formatos de CEA tienen que producir un ARCHIVO, no una lista de
 * párrafos.
 *
 * `documentoModularCEA`, `documentoModularSemestre` y `documentoAulaTaller`
 * devuelven los hijos del documento, y `armarDocxPDC` los retornaba tal cual
 * sin empaquetarlos. Resultado: `generarDocxBlob` entregaba un array, el
 * `const { blob, nombre } = …` sacaba dos `undefined` y la descarga reventaba
 * en `URL.createObjectURL(undefined)`. Como la llamada del editor no esperaba la
 * promesa, el fallo era invisible: el maestro pagaba su crédito, leía
 * «Descargando tu PDC» y no recibía nada. **Ningún documento de CEA se pudo
 * descargar** hasta que se arregló, y la vista previa no lo delataba porque
 * dibuja su propio HTML.
 *
 * Por eso el test mira el blob y su tamaño: comprobar que «no lanza» habría
 * pasado igual de verde con el fallo puesto.
 */
const semana = (titulo, desglose) => ({
  contenido: `${titulo}\n${desglose}`,
  momentos: '',
  recursos: '',
  periodos: '',
})

const planCEA = (formato) => ({
  nivel: 'CEA',
  area: 'Parvularia',
  grado: 'Técnico Básico',
  trimestre: 1,
  formato,
  orientacion: 'horizontal',
  objetivoHolistico: 'Fortalecemos valores sociocomunitarios…',
  objetivoAprendizaje: 'Asumimos la responsabilidad con los primeros años…',
  maestro: 'Facilitadora de prueba',
  unidad_educativa: 'CEA de prueba',
  areas: [
    {
      area: 'Parvularia',
      objetivoAprendizaje: 'Asumimos la responsabilidad…',
      objetivoHolistico: 'Fortalecemos valores…',
      semanas: [
        semana('CUIDADOS DEL NIÑO', '• 1. DESARROLLO PRENATAL\n• 1.1. La fecundación.'),
        semana('TEORÍAS DEL APRENDIZAJE I', '• 1. INTRODUCCIÓN\n• 1.1. Definición del párvulo.'),
      ],
      criterios: { ser: ['Participa'], saber: ['Explica'], hacer: ['Aplica'], decidir: ['Decide'] },
      periodos: 10,
    },
  ],
  semanas: [],
  criterios: { ser: [], saber: [], hacer: [] },
})

describe('descarga de los documentos de CEA', () => {
  for (const formato of ['modulos', 'modular_semestre', 'aula_taller']) {
    it(`«${formato}» produce un .docx con contenido`, async () => {
      const { blob, nombre } = await generarDocxBlob(planCEA(formato))
      expect(blob).toBeTruthy()
      expect(blob.size).toBeGreaterThan(3000)
      expect(nombre).toMatch(/\.docx$/)
    })
  }

  // CEA no entrega un PDC sino una planificación modular, y su documento no
  // lleva «N° de PDC»: el archivo salía como «…_T1_Nundefined.docx».
  it('nombra el archivo como plan modular y sin número de PDC', async () => {
    const { nombre } = await generarDocxBlob(planCEA('modulos'))
    expect(nombre).toBe('Plan-Modular_Parvularia_Tecnico-Basico_T1_Cuidados-Teorias.docx')
    expect(nombre).not.toContain('undefined')
  })

  it('un módulo sin desglose tampoco rompe la descarga', async () => {
    const plan = planCEA('modulos')
    plan.areas[0].semanas = [semana('MODALIDADES DE GRADUACIÓN', '')]
    const { blob } = await generarDocxBlob(plan)
    expect(blob.size).toBeGreaterThan(3000)
  })
})
