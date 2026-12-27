import { describe, expect, it } from 'vitest'
import { familiaDeTema, guiaPorId, guiasDelMes, productosDeGuia } from './index.js'
import { GUIAS_COMUNICACION } from './comunicacion.js'
import { MOLDES, repartoDe } from './moldes.js'
import { momentoDelTramo, enCanchaDe } from './enCancha.js'
import { deportesDelGrado } from '../armarTrimestre.js'
import { crearCuadernilloPdf, crearGuiaMaestroPdf } from '../cuadernilloPdf.js'

const CL = 'Comunicación y Lenguajes'
const primera = (grado, tema) => guiasDelMes({ clases: [{ tema }], area: CL, grado })[0]?.id

describe('Comunicación y Lenguajes: qué guía toma cada tema del catálogo', () => {
  // Títulos reales: Planes y Programas 2023 (RM 1040/2022) y Ampliación 2026.
  it.each([
    [
      '4',
      'El cuento fantástico: comprensión lectora y producción escrita',
      'cl4-cuento-fantastico',
    ],
    ['4', 'El cuento fantástico y los hiperónimos', 'cl4-cuento-fantastico'],
    ['4', 'La noticia: compresión lectora y producción escrita', 'cl4-noticia'],
    ['4', 'La leyenda: compresión lectora y producción escrita', 'cl4-leyenda'],
    ['4', 'El correo electrónico', 'cl4-correo'],
    ['4', 'La receta y los grados del adjetivo', 'cl4-receta'],
    ['4', 'La fábula: comprensión lectora y producción escrita', 'cl4-fabula'],
    ['4', 'La exposición: expresión oral', 'cl4-exposicion'],
    ['4', 'Reglas de juego: compresión lectora y producción escrita', 'cl4-reglas-juego'],
    ['4', 'La portada de revista y el lenguaje figurado', 'cl4-portada-revista'],
    ['4', 'Exposición con apoyo gráfico: expresión oral', 'cl4-exposicion-grafica'],
    ['4', 'La comunicación y su intencionalidad', 'cl4-comunicacion'],
    ['5', 'El folleto: diptongo e hiato', 'cl5-folleto'],
    ['5', 'La poesía: compresión lectora y producción escrita', 'cl5-poesia'],
    ['5', 'La declamación: expresión oral', 'cl5-declamacion'],
    ['5', 'El artículo informativo y la síntesis', 'cl5-articulo'],
    ['5', 'El debate: expresión oral', 'cl5-debate'],
    ['5', 'La entrevista: compresión lectora y producción escrita', 'cl5-entrevista'],
    ['5', 'La entrevista: Expresión oral', 'cl5-entrevista-oral'],
    ['5', 'La cuña radial y el uso de B y V', 'cl5-cuna-radial'],
    ['5', 'La cuña radial: expresión oral', 'cl5-cuna-oral'],
    ['5', 'El reportaje y los conectores', 'cl5-reportaje'],
    ['5', 'El reportaje: expresión oral', 'cl5-reportaje-oral'],
    ['5', 'Los refranes, el símil y la metáfora', 'cl5-refranes'],
    ['5', 'El diálogo: expresión oral', 'cl5-dialogo'],
    ['5', 'El cómic: compresión lectora y producción escrita', 'cl5-comic'],
    ['5', 'La narración: expresión oral', 'cl5-narracion'],
    ['5', 'El lenguaje, la lengua y el habla', 'cl5-lengua-habla'],
    ['6', 'La canción: compresión lectora y producción escrita', 'cl6-cancion'],
    ['6', 'El cuento de miedo y el uso de c, s, z', 'cl6-cuento-miedo'],
    ['6', 'La mesa redonda: expresión oral', 'cl6-mesa-redonda'],
    ['6', 'El mito: compresión lectora y producción escrita', 'cl6-mito'],
    ['6', 'El sociodrama: expresión oral', 'cl6-sociodrama'],
    ['6', 'El texto expositivo-científico y el parafraseo', 'cl6-expositivo'],
    ['6', 'El afiche: compresión lectora y producción escrita', 'cl6-afiche'],
    ['6', 'El discurso y hablar en público', 'cl6-discurso'],
    ['6', 'La novela corta: comprensión lectora y producción escrita', 'cl6-novela'],
    ['6', 'La tertulia: expresión oral', 'cl6-tertulia'],
    ['6', 'La autobiografía y las interjecciones', 'cl6-autobiografia'],
    ['6', 'El testimonio: escritura y expresión oral', 'cl6-testimonio'],
    ['6', 'El texto dramático: comprensión lectora y producción escrita', 'cl6-texto-dramatico'],
    ['6', 'El teatro: expresión oral', 'cl6-teatro'],
    ['6', 'Plan de redacción para la escritura de textos', 'cl6-plan-redaccion'],
    ['6', 'Las redes sociales y la seguridad digital', 'cl6-redes-sociales'],
  ])('%s°: «%s» → %s', (grado, tema, id) => {
    expect(familiaDeTema({ area: CL, grado, tema })?.id).toBe('comunicacion')
    expect(primera(grado, tema)).toBe(id)
  })

  // Cada unidad educativa enseña otra lengua: no hay una guía que sirva a todas.
  it('Lengua Originaria y Lengua Extranjera no reciben guía', () => {
    for (const grado of ['4', '5', '6']) {
      expect(familiaDeTema({ area: CL, grado, tema: 'Lengua Originaria (LO)' })).toBeNull()
      expect(familiaDeTema({ area: CL, grado, tema: 'Lengua Extranjera (LE)' })).toBeNull()
    }
  })

  it('un tema de 5° no recibe guía en 4°', () => {
    expect(familiaDeTema({ area: CL, grado: '4', tema: 'El folleto: diptongo e hiato' })).toBeNull()
  })

  it('«Armar mi trimestre» no la ofrece como deporte', () => {
    expect(deportesDelGrado({ area: CL, grado: '5' })).toEqual([])
  })
})

describe('Comunicación y Lenguajes: la clase es de aula', () => {
  it('el molde dura 80 minutos, no sale a la cancha y cada tramo cae en un momento del PDC', () => {
    expect(MOLDES.lenguaje.reduce((t, x) => t + x.min, 0)).toBe(80)
    expect(repartoDe(MOLDES.lenguaje).cancha).toBe(0)
    for (const tramo of MOLDES.lenguaje.filter((t) => t.campo))
      expect(momentoDelTramo(tramo), tramo.parte).not.toBe('')
  })

  it('lo que se califica se hace en el aula y trae su material de aula', () => {
    const guia = guiaPorId('cl4-fabula')
    expect(guia.lugar).toBe('aula')
    expect(productosDeGuia(guia).map((p) => p.donde)).toEqual([
      'aula',
      'aula',
      'cuadernillo',
      'aula',
    ])
    const c = enCanchaDe(guia, 30)
    expect(c.material[0]).toMatch(/^30 copias/)
    expect(c.seguridad.join(' ')).not.toMatch(/charcos|silbato/)
  })

  it('cada guía trae la clave de su página', () => {
    for (const g of Object.values(GUIAS_COMUNICACION).flat())
      expect(g.clave?.length, g.id).toBeGreaterThan(0)
  })
})

describe('Comunicación y Lenguajes: los PDF', () => {
  const curso = {
    id: 'c1',
    label: '5° A',
    grade: '5',
    students: [
      { name: 'ANA QUISPE', rude: '1' },
      { name: 'LUIS MAMANI', rude: '2' },
    ],
  }
  const temas = [
    'El folleto: comprensión lectora y producción escrita',
    'La poesía: compresión lectora y producción escrita',
    'La declamación: expresión oral',
    'El debate: expresión oral',
  ]
  const mes = temas.map((tema, i) => ({ numero: i + 1, fecha: `2026-03-0${i + 2}`, tema }))
  const guias = guiasDelMes({ clases: mes, area: CL, grado: '5' })

  it('cada clase del PDC con su guía, ninguna repetida', () => {
    expect(guias.map((g) => g.id)).toEqual([
      'cl5-folleto',
      'cl5-poesia',
      'cl5-declamacion',
      'cl5-debate',
    ])
  })

  it('cuadernillo: instrucciones + 4 clases con su reverso + bitácora', async () => {
    const doc = await crearCuadernilloPdf({
      config: { area: CL },
      curso,
      clases: mes,
      guias,
      mes: 'PDC 1',
    })
    expect(doc.getNumberOfPages()).toBe(1 + 4 * 2 + 1)
  })

  it('guía del maestro: cada clase en su hoja, a lo más dos', async () => {
    const doc = await crearGuiaMaestroPdf({ config: { area: CL }, curso, clases: mes, guias })
    expect(doc.getNumberOfPages()).toBeGreaterThanOrEqual(4)
    expect(doc.getNumberOfPages()).toBeLessThanOrEqual(8)
  })
})
