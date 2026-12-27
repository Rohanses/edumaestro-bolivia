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
    for (const grado of ['1', '2', '3', '4', '5', '6']) {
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

describe('Comunicación y Lenguajes 1.° a 3.°: qué guía toma cada tema del catálogo', () => {
  // Títulos reales del catálogo: Planes y Programas 2023, Ampliación 2026 y
  // los temas que completan los 12 por trimestre.
  it.each([
    ['1', 'Combinación de las letras fl y fr', 'cl1-grupos-fl'],
    ['1', 'Combinación de las letras tl, tr y dr', 'cl1-grupos-tr'],
    ['1', 'Comprendemos textos cortos que leemos', 'cl1-comprension'],
    ['1', 'Describimos personas y objetos de nuestro entorno', 'cl1-descriptivo'],
    ['1', 'Direccionalidad y trazos previos a la escritura', 'cl1-trazos'],
    ['1', 'El dígrafo ch y las letras z, y en palabras y textos', 'cl1-letras-chzy'],
    ['1', 'El mensaje y la carta sencilla', 'cl1-carta'],
    ['1', 'Escribimos un cuento corto entre todos', 'cl1-narrativo-lectura'],
    ['1', 'Escuchamos y seguimos instrucciones orales', 'cl1-instrucciones'],
    ['1', 'Formamos oraciones con las letras aprendidas', 'cl1-oraciones'],
    ['1', 'La letra y como elemento de enlace entre palabras', 'cl1-letra-y-enlace'],
    ['1', 'Las letras c, q y la combinación ce-ci', 'cl1-c-q'],
    ['1', 'Las letras g, j y los casos gue-gui, ge-gi', 'cl1-g-j'],
    ['1', 'Las letras r y rr: sonidos fuerte y suave', 'cl1-r-rr'],
    ['1', 'Las sílabas güe y güi: la diéresis', 'cl1-dieresis'],
    ['1', 'Las vocales a, e, i, o, u: sonido, trazo y escritura', 'cl1-vocales'],
    ['1', 'Lectura de imágenes y descripción oral', 'cl1-imagenes'],
    ['1', 'Lectura y escritura de palabras con las letras ll, v, k', 'cl1-letras-llvk'],
    ['1', 'Lectura y escritura de palabras con las letras m, p, l', 'cl1-letras-mpl'],
    ['1', 'Lectura y escritura de palabras con las letras s, d, n', 'cl1-letras-sdn'],
    ['1', 'Lectura y escritura de palabras con las letras t, b, f, ñ', 'cl1-letras-tbfn'],
    ['1', 'Lectura y escritura de palabras con las letras x, w, h', 'cl1-letras-xwh'],
    ['1', 'Leemos en voz alta con entonación', 'cl1-voz-alta'],
    ['1', 'Los artículos: el, la, los, las, un, una', 'cl1-articulos'],
    ['1', 'Los grupos con l y r: cl, cr, gl, gr', 'cl1-grupos-cl'],
    ['1', 'Los grupos consonánticos: bl, br, pl, pr', 'cl1-grupos-bl'],
    ['1', 'Texto corto: lectura y escritura de palabras y oraciones', 'cl1-oraciones'],
    [
      '1',
      'Texto descriptivo: lectura comprensiva en los niveles textual, inferencial y crítico, y escritura',
      'cl1-descriptivo',
    ],
    ['1', 'Texto descriptivo: lectura comprensiva y escritura', 'cl1-descriptivo'],
    ['1', 'Texto instructivo: escucha y expresión oral', 'cl1-instrucciones'],
    [
      '1',
      'Texto instructivo: lectura comprensiva en los niveles textual, inferencial y crítico, y escritura',
      'cl1-instrucciones',
    ],
    ['1', 'Texto instructivo: lectura comprensiva y escritura', 'cl1-instrucciones'],
    [
      '1',
      'Texto literario: lectura comprensiva en los niveles textual, inferencial y crítico, y escritura',
      'cl1-literario',
    ],
    ['1', 'Texto literario: lectura comprensiva y escritura', 'cl1-literario'],
    ['1', 'Texto literario: lectura comprensiva y expresión oral', 'cl1-literario'],
    ['1', 'Texto narrativo: escucha comprensiva y expresión oral', 'cl1-narrativo-escucha'],
    [
      '1',
      'Texto narrativo: lectura comprensiva en los niveles textual, inferencial y crítico, y escritura',
      'cl1-narrativo-lectura',
    ],
    ['1', 'Texto narrativo: lectura comprensiva y escritura', 'cl1-narrativo-lectura'],
    ['1', 'Texto narrativo: lectura comprensiva y expresión oral', 'cl1-narrativo-lectura'],
    ['1', 'Trabalenguas, rimas y juegos de palabras', 'cl1-trabalenguas'],
    ['2', 'Artículos determinados e indeterminados', 'cl2-articulos'],
    ['2', 'Concordancia entre sustantivo y adjetivo', 'cl2-adjetivo'],
    ['2', 'Conectores de contraste', 'cl2-conectores-contraste'],
    ['2', 'Conectores de secuencia', 'cl2-conectores-secuencia'],
    ['2', 'El abecedario y el orden alfabético', 'cl2-abecedario'],
    ['2', 'El acento', 'cl2-acento'],
    ['2', 'El acento: palabras agudas y esdrújulas', 'cl2-acento'],
    ['2', 'El adjetivo calificativo y los antónimos', 'cl2-adjetivo'],
    ['2', 'El cuento: Comprensión lectora y producción escrita', 'cl2-cuento'],
    ['2', 'El diálogo: Expresión oral', 'cl2-dialogo'],
    ['2', 'El diálogo: expresión oral y escrita', 'cl2-dialogo'],
    ['2', 'El mapa conceptual', 'cl2-mapa-conceptual'],
    ['2', 'El sustantivo: común, propio, género y número', 'cl2-sustantivo'],
    ['2', 'El uso de la mayúscula', 'cl2-mayuscula'],
    ['2', 'El verbo y su conjugación', 'cl2-verbo'],
    ['2', 'Familia de palabras: primitivas y derivadas', 'cl2-familia-palabras'],
    ['2', 'Homógrafos: palabras iguales, significados distintos', 'cl2-homografos'],
    ['2', 'La autobiografía: Comprensión y producción escrita', 'cl2-autobiografia'],
    ['2', 'La autobiografía: escribo mi historia', 'cl2-autobiografia'],
    ['2', 'La historieta: Comprensión lectora y producción escrita', 'cl2-historieta'],
    ['2', 'La historieta: comprensión y producción', 'cl2-historieta'],
    ['2', 'La invitación: Lectura y escritura', 'cl2-invitacion'],
    ['2', 'La invitación: lectura y escritura', 'cl2-invitacion'],
    ['2', 'La leyenda y la concordancia', 'cl2-leyenda'],
    ['2', 'La leyenda: Comprensión lectora y producción escrita', 'cl2-leyenda'],
    ['2', 'La oración', 'cl2-oracion'],
    ['2', 'La oración: sujeto y predicado', 'cl2-oracion'],
    ['2', 'La poesía: Expresión oral', 'cl2-poesia'],
    ['2', 'La poesía: expresión oral y sentimiento', 'cl2-poesia'],
    ['2', 'La rima en los poemas', 'cl2-rima'],
    ['2', 'Nombre o sustantivo', 'cl2-sustantivo'],
    ['2', 'Palabras graves y su acentuación', 'cl2-graves'],
    ['2', 'Signos de interrogación y exclamación', 'cl2-signos'],
    ['2', 'Sinónimos y analogías', 'cl2-sinonimos'],
    ['2', 'Textos argumentativos', 'cl2-argumentativo'],
    ['2', 'Textos argumentativos: Lectura y escritura', 'cl2-argumentativo-escrito'],
    ['2', 'Textos argumentativos: doy mi opinión', 'cl2-argumentativo'],
    ['2', 'Textos descriptivos', 'cl2-descriptivo'],
    ['2', 'Textos descriptivos: Expresión oral', 'cl2-descriptivo-oral'],
    ['2', 'Textos informativos', 'cl2-informativo'],
    ['2', 'Textos informativos: Lectura y escritura', 'cl2-informativo'],
    ['2', 'Textos instructivos: Lectura y escritura', 'cl2-instructivo'],
    ['2', 'Uso de ce - ci', 'cl2-ce-ci'],
    ['3', 'Clases de oraciones', 'cl3-clases-oraciones'],
    ['3', 'Coherencia entre el artículo y el sustantivo', 'cl3-articulo-sustantivo'],
    ['3', 'Conectores de causa', 'cl3-conectores-causa'],
    ['3', 'El caligrama: poesía con forma', 'cl3-caligrama'],
    ['3', 'El cuento: Comprensión lectora y producción de textos', 'cl3-cuento'],
    ['3', 'El lenguaje: Expresión oral', 'cl3-lenguaje'],
    ['3', 'El lenguaje: verbal, no verbal y sus formas', 'cl3-lenguaje'],
    ['3', 'El mapa semántico: organizo lo que aprendo', 'cl3-mapa-semantico'],
    ['3', 'El mito y la comprensión lectora', 'cl3-mito'],
    ['3', 'El mito: comprensión lectora y producción escrita', 'cl3-mito'],
    ['3', 'El resumen: digo lo mismo en menos palabras', 'cl3-resumen'],
    ['3', 'El subrayado: identificar lo importante', 'cl3-subrayado'],
    ['3', 'El verbo', 'cl3-verbo'],
    ['3', 'Género y número en el adjetivo', 'cl3-adjetivo'],
    ['3', 'La abuela Grillo: leemos para prevenir la violencia', 'cl3-violencia'],
    ['3', 'La anécdota: Comprensión lectora y producción de textos', 'cl3-anecdota'],
    ['3', 'La carta y sus partes', 'cl3-carta'],
    ['3', 'La carta: Lectura y escritura', 'cl3-carta'],
    ['3', 'La coma y el punto y aparte', 'cl3-coma'],
    ['3', 'La comunicación verbal y no verbal', 'cl3-comunicacion'],
    ['3', 'La comunicación: La comunicación verbal y no verbal', 'cl3-comunicacion'],
    ['3', 'La exposición oral', 'cl3-exposicion'],
    ['3', 'La exposición: Expresión oral', 'cl3-exposicion'],
    ['3', 'La historieta: Comprensión lectora y producción de textos', 'cl3-historieta'],
    ['3', 'La historieta: viñetas, globos y secuencia', 'cl3-historieta'],
    ['3', 'La leyenda: Comprensión lectora y producción de textos', 'cl3-leyenda'],
    ['3', 'La leyenda: relatos de nuestra tierra', 'cl3-leyenda'],
    ['3', 'La oración', 'cl3-oracion'],
    ['3', 'La oración y sus clases', 'cl3-clases-oraciones'],
    ['3', 'La tilde: Expresión oral', 'cl3-tilde'],
    ['3', 'La tilde: reglas generales de acentuación', 'cl3-tilde'],
    ['3', 'Los pronombres personales', 'cl3-pronombres'],
    ['3', 'Los tiempos verbales: presente, pasado y futuro', 'cl3-tiempos-verbales'],
    ['3', 'Palabras diminutivas y aumentativas', 'cl3-diminutivos'],
    ['3', 'Palabras trisílabas y tetrasílabas', 'cl3-silabas'],
    ['3', 'Series de palabras: agrupamos por relación', 'cl3-series'],
    ['3', 'Texto científico: Lectura y escritura', 'cl3-cientifico'],
    [
      '3',
      'Texto: Prevención de la violencia: comprensión lectora y producción escrita',
      'cl3-violencia',
    ],
    ['3', 'Textos descriptivos: Lectura y escritura', 'cl3-descriptivo'],
    ['3', 'Textos descriptivos: retratamos con palabras', 'cl3-descriptivo'],
    ['3', 'Textos instructivos: Lectura y escritura', 'cl3-instructivo'],
    ['3', 'Textos instructivos: seguimos y damos instrucciones', 'cl3-instructivo'],
    ['3', 'Textos literarios: Comprensión lectora y producción escrita', 'cl3-literario'],
    ['3', 'Uso de la mp y la mb', 'cl3-mp-mb'],
    ['3', 'Uso de la nv y la nf', 'cl3-nv-nf'],
  ])('%s°: «%s» → %s', (grado, tema, id) => {
    expect(familiaDeTema({ area: CL, grado, tema })?.id).toBe('comunicacion')
    expect(primera(grado, tema)).toBe(id)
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

// Los títulos que completan los 12 temas por trimestre de 4.° a 6.° de
// Primaria (27-12-2026): gramática, ortografía y técnicas de estudio.
const COMPLETAR_12 = [
  ['4', 'El sustantivo: género y número', 'cl4-sustantivo'],
  [
    '4',
    'Clases de sustantivos: comunes, propios, individuales y colectivos',
    'cl4-clases-sustantivo',
  ],
  ['4', 'El punto y las mayúsculas', 'cl4-punto-mayusculas'],
  ['4', 'La noticia: estructura, características y producción', 'cl4-noticia'],
  ['4', 'Sílabas tónicas y sílabas átonas', 'cl4-silabas'],
  ['4', 'Prefijos y sufijos: formamos palabras nuevas', 'cl4-prefijos'],
  ['4', 'La dramatización y la expresión corporal', 'cl4-dramatizacion'],
  ['4', 'Palabras agudas, graves y esdrújulas', 'cl4-acentuacion'],
  ['4', 'Los pronombres relativos', 'cl4-pronombres'],
  ['4', 'Modos del verbo: indicativo, subjuntivo e imperativo', 'cl4-modos-verbo'],
  ['4', 'Palabras parónimas, homónimas y homófonas', 'cl4-homonimas'],
  ['4', 'Los conectores de tiempo', 'cl4-conectores-tiempo'],
  ['4', 'La exposición: expresión oral ante el curso', 'cl4-exposicion'],
  ['4', 'Técnicas de investigación: buscamos información en internet', 'cl4-internet'],
  ['4', 'Las reglas del juego: comprensión y producción', 'cl4-reglas-juego'],
  ['4', 'Las comas enumerativas, vocativas y explicativas', 'cl4-comas'],
  ['4', 'Clases de oraciones según la intención', 'cl4-oraciones-intencion'],
  ['4', 'Sujeto y predicado: núcleos y concordancia', 'cl4-sujeto-predicado'],
  ['4', 'Verbos terminados en -ger y en -gir', 'cl4-ger-gir'],
  ['4', 'Las palabras homógrafas', 'cl4-homonimas'],
  ['4', 'Exposición con apoyo gráfico', 'cl4-exposicion-grafica'],
  ['5', 'Analogías: relación de sinónimos y de función', 'cl5-analogias'],
  ['5', 'Las abreviaturas del diccionario', 'cl5-diccionario'],
  ['5', 'La tilde diacrítica en los monosílabos', 'cl5-tilde-diacritica'],
  [
    '5',
    'Los determinantes: indefinidos, numerales, posesivos y demostrativos',
    'cl5-determinantes',
  ],
  ['5', 'Palabras monosémicas y polisémicas', 'cl5-polisemia'],
  ['5', 'La declamación', 'cl5-declamacion'],
  ['5', 'El debate y el lenguaje formal', 'cl5-debate'],
  ['5', 'La tilde en palabras interrogativas y exclamativas', 'cl5-tilde-interrogativa'],
  ['5', 'El verbo: modos y conjugación', 'cl5-verbo'],
  ['5', 'Uso de la G y la J', 'cl5-g-j'],
  ['5', 'El sujeto: clases y estructura', 'cl5-sujeto'],
  ['5', 'Analogías: relación de ubicación', 'cl5-analogias-ubicacion'],
  ['5', 'Locución, música y efectos de sonido', 'cl5-locucion'],
  ['5', 'Técnicas de estudio: el mapa conceptual', 'cl5-mapa-conceptual'],
  ['5', 'Uso de la H', 'cl5-h'],
  ['5', 'El predicado y su estructura', 'cl5-predicado'],
  ['5', 'El adverbio', 'cl5-adverbio'],
  ['5', 'El punto y coma', 'cl5-punto-coma'],
  ['5', 'Los textos discontinuos', 'cl5-discontinuos'],
  ['5', 'El cómic', 'cl5-comic'],
  ['5', 'El orden en la redacción de textos', 'cl5-orden-redaccion'],
  ['6', 'La canción: ritmo, rima y mensaje', 'cl6-cancion'],
  ['6', 'Los mitos de nuestra comunidad', 'cl6-mito'],
  ['6', 'El sociodrama: representamos la realidad', 'cl6-sociodrama'],
  ['6', 'La tilde diacrítica y los casos especiales de acentuación', 'cl6-tilde-especial'],
  ['6', 'Sinónimos, antónimos y campo semántico', 'cl6-campo-semantico'],
  ['6', 'El resumen y el subrayado como técnicas de estudio', 'cl6-resumen'],
  ['6', 'La descripción literaria de paisajes y personajes', 'cl6-descripcion'],
  ['6', 'El afiche en nuestra comunidad', 'cl6-afiche'],
  ['6', 'La tertulia literaria', 'cl6-tertulia'],
  ['6', 'La novela corta: lectura y comprensión', 'cl6-novela'],
  ['6', 'Los conectores textuales y la cohesión', 'cl6-conectores'],
  ['6', 'El uso de la B y la V', 'cl6-b-v'],
  ['6', 'Los complementos del predicado', 'cl6-complementos'],
  ['6', 'La entrevista periodística', 'cl6-entrevista'],
  ['6', 'El testimonio', 'cl6-testimonio'],
  ['6', 'El texto dramático y el teatro', 'cl6-texto-dramatico'],
  ['6', 'El paréntesis, el guion y las comillas', 'cl6-signos'],
  ['6', 'El verbo: los modos verbales', 'cl6-modos-verbales'],
  ['6', 'Interjecciones y onomatopeyas', 'cl6-interjecciones'],
  ['6', 'El plan de redacción de textos', 'cl6-plan-redaccion'],
  ['6', 'La síntesis argumental', 'cl6-sintesis'],
]

describe('Comunicación 4.° a 6.°: los temas que completan los 12 por trimestre', () => {
  it.each(COMPLETAR_12)('%s°: %s → %s', (grado, tema, id) => {
    expect(
      guiasDelMes({ clases: [{ tema }], area: 'Comunicación y Lenguajes', grado })[0]?.id,
    ).toBe(id)
  })
})
