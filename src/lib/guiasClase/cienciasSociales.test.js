import { describe, expect, it } from 'vitest'
import { familiaDeTema, guiaPorId, guiasDelMes, productosDeGuia } from './index.js'
import { GUIAS_CIENCIAS_SOCIALES } from './cienciasSociales.js'
import { MOLDES, repartoDe } from './moldes.js'
import { momentoDelTramo, enCanchaDe } from './enCancha.js'
import { deportesDelGrado } from '../armarTrimestre.js'
import { crearCuadernilloPdf, crearGuiaMaestroPdf } from '../cuadernilloPdf.js'

const CS = 'Ciencias Sociales'
const primera = (grado, tema) => guiasDelMes({ clases: [{ tema }], area: CS, grado })[0]?.id

// Todos los títulos de 4.° a 6.° de Primaria: Planes y Programas 2023,
// Ampliación 2026 y los que completan los 12 temas por trimestre.
const TITULOS = [
  ['4', 'Actividades económicas primarias, secundarias y terciarias', 'cs4-actividades-economicas'],
  ['4', 'Aprovechamiento sustentable de los recursos naturales', 'cs4-recursos'],
  [
    '4',
    'Aprovechamiento sustentable de los recursos naturales y respeto a la Madre Tierra',
    'cs4-recursos',
  ],
  ['4', 'Causas y consecuencias de la migración en Bolivia', 'cs4-migracion'],
  ['4', 'Centros o espacios turísticos del departamento', 'cs4-turismo'],
  ['4', 'Centros y espacios turísticos de nuestro departamento', 'cs4-turismo'],
  ['4', 'Complementariedad y reciprocidad en la vida comunitaria', 'cs4-complementariedad'],
  ['4', 'Derecho de la niña y el niño a vivir una vida libre de violencia', 'cs4-derechos-ninez'],
  ['4', 'Derechos reconocidos a favor de la Madre Tierra', 'cs4-derechos-madre-tierra'],
  [
    '4',
    'Despatriarcalización en las relaciones de personas y ejercicio del poder',
    'cs4-despatriarcalizacion',
  ],
  ['4', 'El aniversario de nuestro departamento y las efemérides locales', 'cs4-aniversario'],
  ['4', 'El ejercicio del poder y la toma de decisiones en la comunidad', 'cs4-poder'],
  ['4', 'El gobierno departamental y las actividades económicas', 'cs4-gobernacion'],
  ['4', 'El respeto a la diversidad y el rechazo a toda discriminación', 'cs4-discriminacion'],
  ['4', 'El turismo como actividad económica de nuestra región', 'cs4-turismo'],
  ['4', 'Fechas cívicas del Estado Plurinacional', 'cs4-fechas-civicas'],
  ['4', 'Fechas cívicas en el Estado Plurinacional', 'cs4-fechas-civicas'],
  [
    '4',
    'Gobierno Autónomo Departamental: Gobernación, Asamblea Departamental y su organización',
    'cs4-gobernacion',
  ],
  [
    '4',
    'Identidad cultural. Danzas y otras manifestaciones identitarias de la región',
    'cs4-identidad',
  ],
  ['4', 'Identidad cultural: danzas y manifestaciones de nuestra región', 'cs4-identidad'],
  [
    '4',
    'Información y prevención de la trata de personas a través de las TICS y seguridad de las niñas y los niños',
    'cs4-trata',
  ],
  ['4', 'Intolerancia a todo acto de corrupción', 'cs4-corrupcion'],
  ['4', 'La contaminación ambiental y el cambio climático', 'cs4-contaminacion'],
  ['4', 'La deforestación y los derechos de la Madre Tierra', 'cs4-derechos-madre-tierra'],
  ['4', 'La despatriarcalización en las relaciones entre personas', 'cs4-despatriarcalizacion'],
  ['4', 'La diversidad cultural y el sentido de pertenencia', 'cs4-diversidad'],
  ['4', 'La migración en Bolivia: causas y consecuencias', 'cs4-migracion'],
  ['4', 'La prevención de la trata y el uso seguro de las TIC', 'cs4-trata'],
  ['4', 'La transparencia y la honestidad en el manejo de lo público', 'cs4-corrupcion'],
  ['4', 'Las luchas sociales: Guerra del Agua y del Gas', 'cs4-luchas'],
  ['4', 'Las naciones y pueblos indígenas de tierras altas y bajas', 'cs4-pueblos'],
  ['4', 'Las organizaciones indígena originario campesinas', 'cs4-organizaciones'],
  ['4', 'Las organizaciones sociales y la vida democrática', 'cs4-organizaciones'],
  ['4', 'Los derechos de la niñez y de la Madre Tierra', 'cs4-derechos-ninez'],
  ['4', 'Los órganos del Gobierno Autónomo Departamental', 'cs4-gobernacion'],
  [
    '4',
    'Luchas sociales e indígena originarios: “Guerra del Gas”, “Guerra del Agua” y “1ra Marcha Indígena por el',
    'cs4-luchas',
  ],
  ['4', 'Naciones y pueblos indígena originarios de tierras bajas y tierras altas', 'cs4-pueblos'],
  [
    '4',
    'Organizaciones indígena originario campesinos y sociales departamentales',
    'cs4-organizaciones',
  ],
  ['4', 'Roles y funciones compartidas entre mujeres y hombres', 'cs4-despatriarcalizacion'],
  ['4', 'Ubicación geográfica de Bolivia (Sud América)', 'cs4-ubicacion'],
  ['4', 'Ubicación geográfica de Bolivia en Sudamérica', 'cs4-ubicacion'],
  ['5', 'Asamblea Constituyente y la fundación del Estado Plurinacional', 'cs5-constituyente'],
  ['5', 'Consecuencias contra la vida, cultura y economía de la invasión española', 'cs5-invasion'],
  [
    '5',
    'Constitución Política del Estado Plurinacional: modelo de Estado y derechos fundamentales',
    'cs5-constitucion',
  ],
  ['5', 'Construcción', 'cs5-sociedad-plural'],
  ['5', 'Culturas antes de la colonia, en el territorio nacional', 'cs5-culturas'],
  ['5', 'El aporte histórico de los pueblos indígenas al nuevo Estado', 'cs5-lucha-estado'],
  ['5', 'El tributo indígena en la República', 'cs5-tributo'],
  [
    '5',
    'El tributo indígena, resistencia y principales rebeliones de los pueblos indígenas en la República colonial',
    'cs5-tributo',
  ],
  ['5', 'Genoveva Ríos y Juancito Pinto: el heroísmo en la defensa del Litoral', 'cs5-litoral'],
  ['5', 'Guerra del Chaco', 'cs5-chaco'],
  ['5', 'La Asamblea Constituyente y el Estado Plurinacional', 'cs5-constituyente'],
  ['5', 'La Constitución Política del Estado: la Ley de leyes', 'cs5-constitucion'],
  ['5', 'La Guerra Federal entre liberales y conservadores', 'cs5-federal'],
  ['5', 'La Marcha por el Territorio y la Dignidad', 'cs5-marcha'],
  ['5', 'La construcción de una sociedad plural', 'cs5-sociedad-plural'],
  ['5', 'La demanda marítima y el Día del Mar', 'cs5-demanda-maritima'],
  ['5', 'La economía colonial: la plata de Potosí', 'cs5-potosi'],
  ['5', 'La encomienda, la mita y el trabajo forzado', 'cs5-mita'],
  ['5', 'La invasión española y sus consecuencias', 'cs5-invasion'],
  ['5', 'La lucha de los pueblos indígenas por el Estado Plurinacional', 'cs5-lucha-estado'],
  ['5', 'La organización política de la Colonia', 'cs5-organizacion-colonial'],
  ['5', 'La pérdida del Acre y el auge de la goma', 'cs5-acre'],
  ['5', 'La sociedad colonial: castas y estratificación', 'cs5-castas'],
  ['5', 'Las autonomías y los derechos colectivos', 'cs5-autonomias'],
  ['5', 'Las culturas del territorio nacional antes de la Colonia', 'cs5-culturas'],
  ['5', 'Las mujeres lideresas en la historia de Bolivia', 'cs5-lideresas'],
  ['5', 'Las pérdidas territoriales de Bolivia', 'cs5-perdidas'],
  ['5', 'Las rebeliones indígenas en la República colonial', 'cs5-rebeliones'],
  ['5', 'Las republiquetas y los movimientos independentistas', 'cs5-independencia'],
  ['5', 'Los derechos fundamentales en la Constitución', 'cs5-constitucion'],
  ['5', 'Los líderes y héroes de los pueblos indígenas', 'cs5-heroes-indigenas'],
  ['5', 'Los pueblos de las tierras bajas antes de la Colonia', 'cs5-tierras-bajas'],
  ['5', 'Los saberes ancestrales y la reciprocidad con la Madre Tierra', 'cs5-saberes'],
  [
    '5',
    'Lucha de las naciones y pueblos indígena originario campesinos y afrobolivianos en la construcción del Estado',
    'cs5-lucha-estado',
  ],
  [
    '5',
    'Líderes y héroes de las naciones y pueblos indígena originario campesinos',
    'cs5-heroes-indigenas',
  ],
  ['5', 'Mapa de pérdidas territoriales de Bolivia', 'cs5-perdidas'],
  [
    '5',
    'Movimientos independentistas en el Alto Perú y creación de la República de Bolivia',
    'cs5-independencia',
  ],
  ['5', 'Mujeres lideresas y sus aportes en la historia de Bolivia', 'cs5-lideresas'],
  [
    '5',
    'Organización política y social en la época colonial y resistencia de los pueblos indígenas',
    'cs5-organizacion-colonial',
  ],
  ['5', 'Tiwanaku: organización, arte y legado', 'cs5-tiwanaku'],
  [
    '5',
    'Usurpación del Litoral por parte de Chile y acciones heroicas de Genoveva Ríos y Juancito Pinto',
    'cs5-litoral',
  ],
  ['5', '“Guerra Federal” entre liberales y conservadores', 'cs5-federal'],
  ['6', 'Concepción de la política como servicio al pueblo', 'cs6-politica-servicio'],
  ['6', 'Derecho universal al agua potable en nuestro Estado Plurinacional', 'cs6-agua'],
  ['6', 'Ejercicio de la democracia representativa, participativa y comunitaria', 'cs6-democracia'],
  ['6', 'El derecho al agua y el modelo económico', 'cs6-agua'],
  ['6', 'El derecho universal al agua potable', 'cs6-agua'],
  ['6', 'El modelo económico boliviano de redistribución', 'cs6-modelo-economico'],
  ['6', 'El presupuesto y la economía de la comunidad', 'cs6-presupuesto'],
  ['6', 'El rol de la Iglesia en la época colonial', 'cs6-iglesia'],
  ['6', 'El vínculo de los pueblos originarios con la naturaleza', 'cs6-naturaleza'],
  [
    '6',
    'Historia territorial de Bolivia, pérdidas por guerras y por vía diplomática',
    'cs6-territorio',
  ],
  ['6', 'La Revolución Nacional de 1952 y los períodos dictatoriales', 'cs6-revolucion'],
  ['6', 'La convivencia democrática en las instituciones', 'cs6-convivencia-instituciones'],
  ['6', 'La cultura tributaria y el bien común', 'cs6-tributaria'],
  ['6', 'La democracia representativa, participativa y comunitaria', 'cs6-democracia'],
  ['6', 'La evangelización y el rol de la Iglesia en la Colonia', 'cs6-iglesia'],
  ['6', 'La historia territorial de Bolivia: pérdidas por guerras', 'cs6-territorio'],
  [
    '6',
    'La libertad, el diálogo, la inclusión, la participación, la igualdad y el respeto en las instituciones',
    'cs6-convivencia-instituciones',
  ],
  ['6', 'La memoria histórica y los derechos conquistados', 'cs6-memoria'],
  ['6', 'La organización política y social de los pueblos del Abya Yala', 'cs6-abya-yala'],
  ['6', 'La política como servicio al pueblo', 'cs6-politica-servicio'],
  ['6', 'La prevención del bullying y la violencia', 'cs6-bullying'],
  ['6', 'La seguridad vial y la prevención de accidentes', 'cs6-seguridad-vial'],
  ['6', 'Las conquistas de la Revolución Nacional de 1952', 'cs6-revolucion'],
  ['6', 'Las formas de democracia en Bolivia', 'cs6-democracia'],
  ['6', 'Las pérdidas territoriales por vía diplomática', 'cs6-territorio'],
  ['6', 'Los Barones del Estaño y la Revolución de 1952', 'cs6-barones'],
  ['6', 'Los barones del estaño y el saqueo de los minerales', 'cs6-barones'],
  ['6', 'Los movimientos de resistencia contra el sometimiento colonial', 'cs6-resistencia'],
  ['6', 'Los períodos dictatoriales y el retorno a la democracia', 'cs6-dictaduras'],
  ['6', 'Los pilares del desarrollo: Bolivia digna y soberana', 'cs6-pilares'],
  ['6', 'Los principios de convivencia de los pueblos originarios', 'cs6-invasion-europea'],
  ['6', 'Los pueblos del Abya Yala y la invasión europea', 'cs6-invasion-europea'],
  ['6', 'Los tipos de violencia, sus causas y consecuencias', 'cs6-violencia'],
  ['6', 'Los “Barones del Estaño” y saqueo de nuestros minerales', 'cs6-barones'],
  [
    '6',
    'Mecanismos para prevenir el bullyng en la escuela, la familia, y la comunidad',
    'cs6-bullying',
  ],
  ['6', 'Modelo Económico boliviano de redistribución', 'cs6-modelo-economico'],
  [
    '6',
    'Movimientos de resistencia de los Pueblos Originarios del Abya Yala, contra la exclusión y sometimiento',
    'cs6-resistencia',
  ],
  [
    '6',
    'Organización política y social de las naciones y pueblos originarios del Norte, Centro y Sur del Abya Yala',
    'cs6-abya-yala',
  ],
  ['6', 'Pilares del desarrollo: Bolivia Digna y Soberana', 'cs6-pilares'],
  [
    '6',
    'Principios de convivencia de los diferentes pueblos del Abya Yala y las consecuencias de la invasión europea',
    'cs6-invasion-europea',
  ],
  ['6', 'Rol de la Iglesia Católica en el proceso colonial', 'cs6-iglesia'],
  [
    '6',
    'Seguridad Vial en ámbito regional y nacional. Análisis de estadísticas, formas de prevención de accidentes',
    'cs6-seguridad-vial',
  ],
  ['6', 'Tipos de violencia, sus causas y consecuencias', 'cs6-violencia'],
]

describe('Ciencias Sociales: qué guía toma cada tema del catálogo', () => {
  it.each(TITULOS)('%s°: %s → %s', (grado, tema, id) => {
    expect(primera(grado, tema)).toBe(id)
  })

  it('todas las guías se usan con algún título del catálogo', () => {
    const usadas = new Set(TITULOS.map(([, , id]) => id))
    for (const g of Object.values(GUIAS_CIENCIAS_SOCIALES).flat())
      expect(usadas.has(g.id), g.id).toBe(true)
  })

  it('un tema de 6° no recibe guía en 4°', () => {
    expect(
      familiaDeTema({
        area: CS,
        grado: '4',
        tema: 'Los barones del estaño y el saqueo de los minerales',
      }),
    ).toBeNull()
  })

  it('Secundaria no recibe la guía de Primaria', () => {
    const tema = 'La Guerra del Chaco'
    expect(familiaDeTema({ area: CS, grado: '5', tema, nivel: 'Primaria' })).not.toBeNull()
    expect(familiaDeTema({ area: CS, grado: '5', tema, nivel: 'Secundaria' })).toBeNull()
  })

  it('«Armar mi trimestre» no la ofrece como deporte', () => {
    expect(deportesDelGrado({ area: CS, grado: '5' })).toEqual([])
  })
})

describe('Ciencias Sociales: la clase es de aula', () => {
  it('el molde dura 80 minutos, no sale a la cancha y cada tramo cae en un momento del PDC', () => {
    expect(MOLDES.sociales.reduce((t, x) => t + x.min, 0)).toBe(80)
    expect(repartoDe(MOLDES.sociales).cancha).toBe(0)
    for (const tramo of MOLDES.sociales.filter((t) => t.campo))
      expect(momentoDelTramo(tramo), tramo.parte).not.toBe('')
  })

  it('lo que se califica se hace en el aula y trae mapas', () => {
    const guia = guiaPorId('cs5-chaco')
    expect(guia.lugar).toBe('aula')
    expect(productosDeGuia(guia).map((p) => p.donde)).toEqual([
      'aula',
      'aula',
      'cuadernillo',
      'aula',
    ])
    const c = enCanchaDe(guia, 32)
    expect(c.material[0]).toMatch(/^8 mapas/)
    expect(c.seguridad.join(' ')).not.toMatch(/charcos|silbato/)
  })

  it('cada guía trae la clave de su página', () => {
    for (const g of Object.values(GUIAS_CIENCIAS_SOCIALES).flat())
      expect(g.clave?.length, g.id).toBeGreaterThan(0)
  })

  it('los temas de violencia y trata dicen a quién pedir ayuda', () => {
    for (const id of ['cs4-trata', 'cs4-derechos-ninez', 'cs6-violencia', 'cs6-bullying'])
      expect(JSON.stringify(guiaPorId(id)), id).toMatch(/ayuda|avis|adulto|Defensor/i)
  })
})

describe('Ciencias Sociales: los PDF', () => {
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
    'Tiwanaku: organización, arte y legado',
    'La economía colonial: la plata de Potosí',
    'Las republiquetas y los movimientos independentistas',
    'Guerra del Chaco',
  ]
  const mes = temas.map((tema, i) => ({ numero: i + 1, fecha: `2026-03-0${i + 2}`, tema }))
  const guias = guiasDelMes({ clases: mes, area: CS, grado: '5' })

  it('cada clase del PDC con su guía, ninguna repetida', () => {
    expect(guias.map((g) => g.id)).toEqual([
      'cs5-tiwanaku',
      'cs5-potosi',
      'cs5-independencia',
      'cs5-chaco',
    ])
  })

  it('cuadernillo: instrucciones + 4 clases con su reverso + bitácora', async () => {
    const doc = await crearCuadernilloPdf({
      config: { area: CS },
      curso,
      clases: mes,
      guias,
      mes: 'PDC 1',
    })
    expect(doc.getNumberOfPages()).toBe(1 + 4 * 2 + 1)
  })

  it('guía del maestro: cada clase en su hoja, a lo más dos', async () => {
    const doc = await crearGuiaMaestroPdf({ config: { area: CS }, curso, clases: mes, guias })
    expect(doc.getNumberOfPages()).toBeGreaterThanOrEqual(4)
    expect(doc.getNumberOfPages()).toBeLessThanOrEqual(8)
  })
})
