import { describe, expect, it } from 'vitest'
import { familiaDeTema, guiaPorId, guiasDelMes, productosDeGuia } from './index.js'
import { GUIAS_CIENCIAS_NATURALES } from './cienciasNaturales.js'
import { MOLDES, repartoDe } from './moldes.js'
import { momentoDelTramo, enCanchaDe } from './enCancha.js'
import { deportesDelGrado } from '../armarTrimestre.js'
import { clasesDelPeriodo } from '../clasesDelMes.js'
import { crearCuadernilloPdf, crearGuiaMaestroPdf } from '../cuadernilloPdf.js'

const CN = 'Ciencias Naturales'
const primera = (grado, tema) => guiasDelMes({ clases: [{ tema }], area: CN, grado })[0]?.id

describe('Ciencias Naturales: qué guía toma cada tema del catálogo', () => {
  // Todos los títulos de 4.° a 6.° de Primaria: Planes y Programas 2023,
  // Ampliación 2026 y los que completan los 12 temas por trimestre.
  it.each([
    ['4', 'Adaptación de animales y plantas a los ecosistemas', 'cn4-adaptacion'],
    ['4', 'Adaptación de las plantas al clima y a la sequía', 'cn4-adaptacion'],
    ['4', 'Adaptación de los animales a su ecosistema', 'cn4-adaptacion'],
    ['4', 'Alimentos naturales, procesados y transgénicos', 'cn4-nutricion'],
    ['4', 'Animales vertebrados e invertebrados', 'cn4-vertebrados'],
    [
      '4',
      'Bosques, origen, clasificación, importancia y características según contexto',
      'cn4-bosques',
    ],
    ['4', 'Calentamiento global y resiliencia al cambio climático', 'cn4-cambio-climatico'],
    [
      '4',
      'Cambios de estado de la materia: fusión, evaporación, solidificación y condensación',
      'cn4-estados-materia',
    ],
    [
      '4',
      'Clasificación de plantas y animales de acuerdo a criterios establecidos',
      'cn4-clasificacion',
    ],
    ['4', 'Clasificación de residuos y contenedores por color', 'cn4-residuos'],
    [
      '4',
      'Cuidado y protección del cuerpo humano frente a todo tipo de violencia: pedir y brindar ayuda',
      'cn4-cuidado-cuerpo',
    ],
    ['4', 'Cuidado y protección del cuerpo: pedir y brindar ayuda', 'cn4-cuidado-cuerpo'],
    ['4', 'Efectos del alcohol y otras sustancias en el sistema nervioso', 'cn4-sistema-nervioso'],
    ['4', 'El Sol: fuente de luz, calor y vida', 'cn4-sol'],
    ['4', 'El agua segura, cualidades y sus beneficios en la vida', 'cn4-agua-segura'],
    ['4', 'El agua segura: purificación y consumo saludable', 'cn4-agua-segura'],
    ['4', 'El autocuidado y el cuidado del otro', 'cn4-cuidado-cuerpo'],
    ['4', 'El cuidado de los bosques y la reforestación', 'cn4-reforestacion'],
    ['4', 'El mapa de amenazas de nuestro municipio', 'cn4-amenazas'],
    ['4', 'El saneamiento básico y el cuidado del agua', 'cn4-saneamiento'],
    ['4', 'El sistema nervioso: estructura y funcionamiento', 'cn4-sistema-nervioso'],
    [
      '4',
      'Energía hidráulica (agua), energía sonora (sonido) y energía lumínica (luz): Noción, características',
      'cn4-energia-formas',
    ],
    [
      '4',
      'Estabilidad de los componentes de la Madre Tierra y acciones para su mantenimiento en el departamento',
      'cn4-madre-tierra',
    ],
    ['4', 'Fenómenos internos y externos de la Tierra', 'cn4-geosfera'],
    ['4', 'Fenómenos naturales, antrópicos y sociales', 'cn4-amenazas'],
    [
      '4',
      'Fenómenos naturales, antrópicos y sociales en el municipio, departamento y Bolivia (Mapa de amenazas)',
      'cn4-amenazas',
    ],
    [
      '4',
      'Importancia del saneamiento básico: cuidado de la salud, uso de contenedores por color, control de',
      'cn4-saneamiento',
    ],
    ['4', 'La Tierra: la geósfera y sus capas', 'cn4-geosfera'],
    ['4', 'La energía hidráulica: fuentes, uso y cuidado', 'cn4-energia-hidraulica'],
    ['4', 'La energía térmica, solar y eólica', 'cn4-energia-termica'],
    ['4', 'La nutrición y el manejo higiénico de los alimentos', 'cn4-nutricion'],
    [
      '4',
      'La nutrición: alimentos naturales, transgénicos y sus consecuencias en la salud',
      'cn4-nutricion',
    ],
    ['4', 'La tierra: geósfera, características, fenómenos internos y externos', 'cn4-geosfera'],
    ['4', 'Las hidroeléctricas y el aprovechamiento del agua en Bolivia', 'cn4-energia-hidraulica'],
    ['4', 'Los bosques de Bolivia: origen, clasificación e importancia', 'cn4-bosques'],
    ['4', 'Los componentes de la Madre Tierra: sol, agua, aire y suelo', 'cn4-madre-tierra'],
    ['4', 'Los movimientos de la Tierra: rotación y traslación', 'cn4-movimientos'],
    [
      '4',
      'Normas vinculadas al cuidado de la salud y normas sociales de prevención de enfermedades contagiosas',
      'cn4-enfermedades',
    ],
    ['4', 'Prevención de enfermedades contagiosas', 'cn4-enfermedades'],
    ['4', 'Sistema locomotor y medidas de cuidado en la actividad física', 'cn4-locomotor'],
    ['4', 'Sistema nervioso: estructura, función, efectos del alcohol', 'cn4-sistema-nervioso'],
    ['4', 'Uso responsable de la energía en el hogar y la escuela', 'cn4-uso-energia'],
    ['5', 'Biodiversidad: recuperación y cuidado de especies en extinción', 'cn5-extincion'],
    [
      '5',
      'Clasificación de los alimentos: energéticos, reguladores, formadores y dieta equilibrada',
      'cn5-dieta',
    ],
    ['5', 'Dieta equilibrada y clasificación de los alimentos', 'cn5-dieta'],
    ['5', 'El Sol, la Luna y la Tierra: solsticios y equinoccios', 'cn5-sol-luna'],
    ['5', 'El agua dulce: reservas y consumo responsable', 'cn5-agua-planeta'],
    ['5', 'El agua en el planeta Tierra', 'cn5-agua-planeta'],
    [
      '5',
      'El agua en el planeta tierra: distribución del agua dulce y salada, fenómenos',
      'cn5-agua-planeta',
    ],
    ['5', 'El bosque en equilibrio con la biodiversidad', 'cn5-bosque-equilibrio'],
    [
      '5',
      'El bosque está en equilibrio con la biodiversidad de la Madre Tierra',
      'cn5-bosque-equilibrio',
    ],
    ['5', 'El ciclo integral del agua', 'cn5-ciclo-agua'],
    ['5', 'El cuidado del corazón y la actividad física', 'cn5-circulatorio'],
    ['5', 'El saneamiento básico y la reducción de riesgos', 'cn5-saneamiento'],
    [
      '5',
      'El saneamiento básico y su aporte a la reducción de riesgos de acuerdo con el contexto social',
      'cn5-saneamiento',
    ],
    ['5', 'El sistema circulatorio', 'cn5-circulatorio'],
    ['5', 'El sistema digestivo', 'cn5-digestivo'],
    ['5', 'El sistema respiratorio y los daños del cigarrillo', 'cn5-respiratorio'],
    [
      '5',
      'El sol, la luna y la tierra características, relaciones, influencia e incidencia en los sistemas',
      'cn5-sol-luna',
    ],
    [
      '5',
      'Energía radiante (rayos x, luz), energía magnética (imán) y energía mecánica (trabajo): noción',
      'cn5-energias',
    ],
    [
      '5',
      'Erosión del suelo por la acción natural y artificial y sus efectos en la biodiversidad',
      'cn5-erosion',
    ],
    ['5', 'Especies en extinción y el cuidado de la biodiversidad', 'cn5-extincion'],
    ['5', 'Etapas y procesos que forman el ciclo integral del agua', 'cn5-ciclo-agua'],
    ['5', 'La contaminación del agua y su tratamiento', 'cn5-contaminacion-agua'],
    ['5', 'La energía magnética: construimos una brújula', 'cn5-brujula'],
    ['5', 'La erosión del suelo y su prevención', 'cn5-erosion'],
    ['5', 'La fotosíntesis: proceso e importancia', 'cn5-fotosintesis'],
    ['5', 'La fotosíntesis: su proceso e importancia', 'cn5-fotosintesis'],
    ['5', 'La higiene de los alimentos y la salud digestiva', 'cn5-digestivo'],
    ['5', 'Las cuencas hidrográficas de Bolivia', 'cn5-cuencas'],
    ['5', 'Las fases de la Luna y los eclipses', 'cn5-fases-luna'],
    ['5', 'Las plantas medicinales de nuestra comunidad', 'cn5-plantas-medicinales'],
    ['5', 'Las áreas protegidas de Bolivia', 'cn5-areas-protegidas'],
    ['5', 'Los pisos ecológicos de Bolivia', 'cn5-pisos'],
    ['5', 'Los sistemas reproductores y la gestión menstrual digna', 'cn5-reproductor'],
    [
      '5',
      'Los sistemas reproductores, sus funciones y cuidado: Gestión Menstrual Digna',
      'cn5-reproductor',
    ],
    ['5', 'Medicina natural y convencional: definición, efectos colaterales', 'cn5-medicina'],
    ['5', 'Medicina natural y medicina convencional', 'cn5-medicina'],
    ['5', 'Métodos de separación de mezclas', 'cn5-separacion'],
    [
      '5',
      'Normas de actuación en emergencias (incendios, inundaciones, sismos y deslizamientos) y evacuación',
      'cn5-emergencias',
    ],
    ['5', 'Normas de actuación en emergencias y evacuación', 'cn5-emergencias'],
    [
      '5',
      'Pisos ecológicos: las cuencas y su relación con el clima, flora y fauna en Bolivia',
      'cn5-pisos',
    ],
    ['5', 'Sistema circulatorio: estructura, función y hábitos de cuidado', 'cn5-circulatorio'],
    ['5', 'Sistema digestivo: estructura, función y trastornos alimenticios', 'cn5-digestivo'],
    [
      '5',
      'Sistema respiratorio, estructura, función, efectos del cigarrillo y contaminación del aire',
      'cn5-respiratorio',
    ],
    ['5', 'Sustancias puras y mezclas', 'cn5-mezclas'],
    ['5', 'Sustancias puras y mezclas homogéneas y heterogéneas', 'cn5-mezclas'],
    ['6', 'Biodiversidad en el Abya Yala', 'cn6-biodiversidad'],
    [
      '6',
      'Cadena trófica en la transferencia de sistemas de vida entre seres vivos',
      'cn6-cadena-trofica',
    ],
    ['6', 'Ciencia y tecnología al servicio de la comunidad', 'cn6-ciencia-tecnologia'],
    ['6', 'El agua y el suelo: recursos que sostienen la vida', 'cn6-agua-suelo'],
    ['6', 'El sistema glandular y las hormonas', 'cn6-glandular'],
    ['6', 'El sistema solar y el lugar de la Tierra', 'cn6-sistema-solar'],
    ['6', 'El sistema solar y sus características', 'cn6-sistema-solar'],
    ['6', 'Elementos de la materia: tabla periódica', 'cn6-tabla-periodica'],
    [
      '6',
      'Energía eléctrica (electricidad), energía química y energía nuclear: Noción, características, propiedades',
      'cn6-energia-electrica',
    ],
    [
      '6',
      'Gestión integral de los residuos orgánicos e inorgánicos en el cuidado y protección de la Madre Tierra y sus',
      'cn6-residuos',
    ],
    ['6', 'Gestión integral de residuos orgánicos e inorgánicos', 'cn6-residuos'],
    ['6', 'La atmósfera: composición, capas y fenómenos', 'cn6-atmosfera'],
    ['6', 'La biodiversidad del Abya Yala', 'cn6-biodiversidad'],
    ['6', 'La cadena trófica y el equilibrio de los sistemas de vida', 'cn6-cadena-trofica'],
    ['6', 'La conservación de la energía y las energías renovables', 'cn6-renovables'],
    ['6', 'La cuenca como productora y reservorio de agua', 'cn6-cuenca'],
    ['6', 'La energía eléctrica, química y nuclear', 'cn6-energia-electrica'],
    ['6', 'La pubertad y el sistema glandular', 'cn6-glandular'],
    ['6', 'La pubertad: cambios en el cuerpo y la vida', 'cn6-pubertad'],
    [
      '6',
      'La pubertad: cambios fisiológicos, anatómicos y conductuales, educación integral en sexualidad',
      'cn6-pubertad',
    ],
    ['6', 'La reproducción humana y la salud sexual', 'cn6-reproduccion-humana'],
    ['6', 'La tabla periódica y los elementos de la materia', 'cn6-tabla-periodica'],
    ['6', 'Las capas de la atmósfera y los fenómenos del clima', 'cn6-atmosfera'],
    ['6', 'Las drogas: efectos nocivos en las personas', 'cn6-drogas'],
    ['6', 'Los circuitos eléctricos: conductores y aislantes', 'cn6-circuitos'],
    ['6', 'Los desastres no son naturales: amenaza, vulnerabilidad y riesgo', 'cn6-desastres'],
    [
      '6',
      'Los desastres no son naturales: amenaza, vulnerabilidad, riesgo y desastres (mapa de amenazas y plan de',
      'cn6-desastres',
    ],
    ['6', 'Los microorganismos y la salud', 'cn6-microorganismos'],
    [
      '6',
      'Los microorganismos y los virus y sus efectos en la salud integral',
      'cn6-microorganismos',
    ],
    ['6', 'Los microorganismos, los virus y la salud', 'cn6-microorganismos'],
    ['6', 'Los tipos de cobertura vegetal y el cuidado del suelo', 'cn6-cobertura'],
    ['6', 'Niveles de organización biológica', 'cn6-niveles'],
    ['6', 'Niveles de organización biológica: célula, tejido, órgano y sistema', 'cn6-niveles'],
    ['6', 'Nutrición para la salud integral', 'cn6-nutricion'],
    [
      '6',
      'Nutrición para la salud integral según contextos culturales: Proteínas, carbohidratos, grasas, vitaminas y',
      'cn6-nutricion',
    ],
    [
      '6',
      'Pisos ecológicos: la cuenca como productora, reservorio y fuente de agua para los sistemas de vida',
      'cn6-cuenca',
    ],
    [
      '6',
      'Reproducción de plantas, semillas certificadas y agricultura orgánica',
      'cn6-reproduccion-plantas',
    ],
    [
      '6',
      'Reproducción de plantas: semillas certificadas, agricultura orgánica',
      'cn6-reproduccion-plantas',
    ],
    ['6', 'Sistema glandular y producción de hormonas', 'cn6-glandular'],
    ['6', 'Sistema solar: constitución y características', 'cn6-sistema-solar'],
    ['6', 'Sistemas de agua convencionales y alternativos', 'cn6-sistemas-agua'],
    [
      '6',
      'Tipos de cobertura vegetal y su importancia en el cuidado del suelo, según contexto',
      'cn6-cobertura',
    ],
  ])('%s°: «%s» → %s', (grado, tema, id) => {
    expect(familiaDeTema({ area: CN, grado, tema })?.id).toBe('ciencias-naturales')
    expect(primera(grado, tema)).toBe(id)
  })

  it('cada guía la elige al menos un título del catálogo', () => {
    const usadas = new Set(
      [
        ['4', 'Adaptación de animales y plantas a los ecosistemas', 'cn4-adaptacion'],
        ['4', 'Adaptación de las plantas al clima y a la sequía', 'cn4-adaptacion'],
        ['4', 'Adaptación de los animales a su ecosistema', 'cn4-adaptacion'],
        ['4', 'Alimentos naturales, procesados y transgénicos', 'cn4-nutricion'],
        ['4', 'Animales vertebrados e invertebrados', 'cn4-vertebrados'],
        [
          '4',
          'Bosques, origen, clasificación, importancia y características según contexto',
          'cn4-bosques',
        ],
        ['4', 'Calentamiento global y resiliencia al cambio climático', 'cn4-cambio-climatico'],
        [
          '4',
          'Cambios de estado de la materia: fusión, evaporación, solidificación y condensación',
          'cn4-estados-materia',
        ],
        [
          '4',
          'Clasificación de plantas y animales de acuerdo a criterios establecidos',
          'cn4-clasificacion',
        ],
        ['4', 'Clasificación de residuos y contenedores por color', 'cn4-residuos'],
        [
          '4',
          'Cuidado y protección del cuerpo humano frente a todo tipo de violencia: pedir y brindar ayuda',
          'cn4-cuidado-cuerpo',
        ],
        ['4', 'Cuidado y protección del cuerpo: pedir y brindar ayuda', 'cn4-cuidado-cuerpo'],
        [
          '4',
          'Efectos del alcohol y otras sustancias en el sistema nervioso',
          'cn4-sistema-nervioso',
        ],
        ['4', 'El Sol: fuente de luz, calor y vida', 'cn4-sol'],
        ['4', 'El agua segura, cualidades y sus beneficios en la vida', 'cn4-agua-segura'],
        ['4', 'El agua segura: purificación y consumo saludable', 'cn4-agua-segura'],
        ['4', 'El autocuidado y el cuidado del otro', 'cn4-cuidado-cuerpo'],
        ['4', 'El cuidado de los bosques y la reforestación', 'cn4-reforestacion'],
        ['4', 'El mapa de amenazas de nuestro municipio', 'cn4-amenazas'],
        ['4', 'El saneamiento básico y el cuidado del agua', 'cn4-saneamiento'],
        ['4', 'El sistema nervioso: estructura y funcionamiento', 'cn4-sistema-nervioso'],
        [
          '4',
          'Energía hidráulica (agua), energía sonora (sonido) y energía lumínica (luz): Noción, características',
          'cn4-energia-formas',
        ],
        [
          '4',
          'Estabilidad de los componentes de la Madre Tierra y acciones para su mantenimiento en el departamento',
          'cn4-madre-tierra',
        ],
        ['4', 'Fenómenos internos y externos de la Tierra', 'cn4-geosfera'],
        ['4', 'Fenómenos naturales, antrópicos y sociales', 'cn4-amenazas'],
        [
          '4',
          'Fenómenos naturales, antrópicos y sociales en el municipio, departamento y Bolivia (Mapa de amenazas)',
          'cn4-amenazas',
        ],
        [
          '4',
          'Importancia del saneamiento básico: cuidado de la salud, uso de contenedores por color, control de',
          'cn4-saneamiento',
        ],
        ['4', 'La Tierra: la geósfera y sus capas', 'cn4-geosfera'],
        ['4', 'La energía hidráulica: fuentes, uso y cuidado', 'cn4-energia-hidraulica'],
        ['4', 'La energía térmica, solar y eólica', 'cn4-energia-termica'],
        ['4', 'La nutrición y el manejo higiénico de los alimentos', 'cn4-nutricion'],
        [
          '4',
          'La nutrición: alimentos naturales, transgénicos y sus consecuencias en la salud',
          'cn4-nutricion',
        ],
        [
          '4',
          'La tierra: geósfera, características, fenómenos internos y externos',
          'cn4-geosfera',
        ],
        [
          '4',
          'Las hidroeléctricas y el aprovechamiento del agua en Bolivia',
          'cn4-energia-hidraulica',
        ],
        ['4', 'Los bosques de Bolivia: origen, clasificación e importancia', 'cn4-bosques'],
        ['4', 'Los componentes de la Madre Tierra: sol, agua, aire y suelo', 'cn4-madre-tierra'],
        ['4', 'Los movimientos de la Tierra: rotación y traslación', 'cn4-movimientos'],
        [
          '4',
          'Normas vinculadas al cuidado de la salud y normas sociales de prevención de enfermedades contagiosas',
          'cn4-enfermedades',
        ],
        ['4', 'Prevención de enfermedades contagiosas', 'cn4-enfermedades'],
        ['4', 'Sistema locomotor y medidas de cuidado en la actividad física', 'cn4-locomotor'],
        ['4', 'Sistema nervioso: estructura, función, efectos del alcohol', 'cn4-sistema-nervioso'],
        ['4', 'Uso responsable de la energía en el hogar y la escuela', 'cn4-uso-energia'],
        ['5', 'Biodiversidad: recuperación y cuidado de especies en extinción', 'cn5-extincion'],
        [
          '5',
          'Clasificación de los alimentos: energéticos, reguladores, formadores y dieta equilibrada',
          'cn5-dieta',
        ],
        ['5', 'Dieta equilibrada y clasificación de los alimentos', 'cn5-dieta'],
        ['5', 'El Sol, la Luna y la Tierra: solsticios y equinoccios', 'cn5-sol-luna'],
        ['5', 'El agua dulce: reservas y consumo responsable', 'cn5-agua-planeta'],
        ['5', 'El agua en el planeta Tierra', 'cn5-agua-planeta'],
        [
          '5',
          'El agua en el planeta tierra: distribución del agua dulce y salada, fenómenos',
          'cn5-agua-planeta',
        ],
        ['5', 'El bosque en equilibrio con la biodiversidad', 'cn5-bosque-equilibrio'],
        [
          '5',
          'El bosque está en equilibrio con la biodiversidad de la Madre Tierra',
          'cn5-bosque-equilibrio',
        ],
        ['5', 'El ciclo integral del agua', 'cn5-ciclo-agua'],
        ['5', 'El cuidado del corazón y la actividad física', 'cn5-circulatorio'],
        ['5', 'El saneamiento básico y la reducción de riesgos', 'cn5-saneamiento'],
        [
          '5',
          'El saneamiento básico y su aporte a la reducción de riesgos de acuerdo con el contexto social',
          'cn5-saneamiento',
        ],
        ['5', 'El sistema circulatorio', 'cn5-circulatorio'],
        ['5', 'El sistema digestivo', 'cn5-digestivo'],
        ['5', 'El sistema respiratorio y los daños del cigarrillo', 'cn5-respiratorio'],
        [
          '5',
          'El sol, la luna y la tierra características, relaciones, influencia e incidencia en los sistemas',
          'cn5-sol-luna',
        ],
        [
          '5',
          'Energía radiante (rayos x, luz), energía magnética (imán) y energía mecánica (trabajo): noción',
          'cn5-energias',
        ],
        [
          '5',
          'Erosión del suelo por la acción natural y artificial y sus efectos en la biodiversidad',
          'cn5-erosion',
        ],
        ['5', 'Especies en extinción y el cuidado de la biodiversidad', 'cn5-extincion'],
        ['5', 'Etapas y procesos que forman el ciclo integral del agua', 'cn5-ciclo-agua'],
        ['5', 'La contaminación del agua y su tratamiento', 'cn5-contaminacion-agua'],
        ['5', 'La energía magnética: construimos una brújula', 'cn5-brujula'],
        ['5', 'La erosión del suelo y su prevención', 'cn5-erosion'],
        ['5', 'La fotosíntesis: proceso e importancia', 'cn5-fotosintesis'],
        ['5', 'La fotosíntesis: su proceso e importancia', 'cn5-fotosintesis'],
        ['5', 'La higiene de los alimentos y la salud digestiva', 'cn5-digestivo'],
        ['5', 'Las cuencas hidrográficas de Bolivia', 'cn5-cuencas'],
        ['5', 'Las fases de la Luna y los eclipses', 'cn5-fases-luna'],
        ['5', 'Las plantas medicinales de nuestra comunidad', 'cn5-plantas-medicinales'],
        ['5', 'Las áreas protegidas de Bolivia', 'cn5-areas-protegidas'],
        ['5', 'Los pisos ecológicos de Bolivia', 'cn5-pisos'],
        ['5', 'Los sistemas reproductores y la gestión menstrual digna', 'cn5-reproductor'],
        [
          '5',
          'Los sistemas reproductores, sus funciones y cuidado: Gestión Menstrual Digna',
          'cn5-reproductor',
        ],
        ['5', 'Medicina natural y convencional: definición, efectos colaterales', 'cn5-medicina'],
        ['5', 'Medicina natural y medicina convencional', 'cn5-medicina'],
        ['5', 'Métodos de separación de mezclas', 'cn5-separacion'],
        [
          '5',
          'Normas de actuación en emergencias (incendios, inundaciones, sismos y deslizamientos) y evacuación',
          'cn5-emergencias',
        ],
        ['5', 'Normas de actuación en emergencias y evacuación', 'cn5-emergencias'],
        [
          '5',
          'Pisos ecológicos: las cuencas y su relación con el clima, flora y fauna en Bolivia',
          'cn5-pisos',
        ],
        ['5', 'Sistema circulatorio: estructura, función y hábitos de cuidado', 'cn5-circulatorio'],
        ['5', 'Sistema digestivo: estructura, función y trastornos alimenticios', 'cn5-digestivo'],
        [
          '5',
          'Sistema respiratorio, estructura, función, efectos del cigarrillo y contaminación del aire',
          'cn5-respiratorio',
        ],
        ['5', 'Sustancias puras y mezclas', 'cn5-mezclas'],
        ['5', 'Sustancias puras y mezclas homogéneas y heterogéneas', 'cn5-mezclas'],
        ['6', 'Biodiversidad en el Abya Yala', 'cn6-biodiversidad'],
        [
          '6',
          'Cadena trófica en la transferencia de sistemas de vida entre seres vivos',
          'cn6-cadena-trofica',
        ],
        ['6', 'Ciencia y tecnología al servicio de la comunidad', 'cn6-ciencia-tecnologia'],
        ['6', 'El agua y el suelo: recursos que sostienen la vida', 'cn6-agua-suelo'],
        ['6', 'El sistema glandular y las hormonas', 'cn6-glandular'],
        ['6', 'El sistema solar y el lugar de la Tierra', 'cn6-sistema-solar'],
        ['6', 'El sistema solar y sus características', 'cn6-sistema-solar'],
        ['6', 'Elementos de la materia: tabla periódica', 'cn6-tabla-periodica'],
        [
          '6',
          'Energía eléctrica (electricidad), energía química y energía nuclear: Noción, características, propiedades',
          'cn6-energia-electrica',
        ],
        [
          '6',
          'Gestión integral de los residuos orgánicos e inorgánicos en el cuidado y protección de la Madre Tierra y sus',
          'cn6-residuos',
        ],
        ['6', 'Gestión integral de residuos orgánicos e inorgánicos', 'cn6-residuos'],
        ['6', 'La atmósfera: composición, capas y fenómenos', 'cn6-atmosfera'],
        ['6', 'La biodiversidad del Abya Yala', 'cn6-biodiversidad'],
        ['6', 'La cadena trófica y el equilibrio de los sistemas de vida', 'cn6-cadena-trofica'],
        ['6', 'La conservación de la energía y las energías renovables', 'cn6-renovables'],
        ['6', 'La cuenca como productora y reservorio de agua', 'cn6-cuenca'],
        ['6', 'La energía eléctrica, química y nuclear', 'cn6-energia-electrica'],
        ['6', 'La pubertad y el sistema glandular', 'cn6-glandular'],
        ['6', 'La pubertad: cambios en el cuerpo y la vida', 'cn6-pubertad'],
        [
          '6',
          'La pubertad: cambios fisiológicos, anatómicos y conductuales, educación integral en sexualidad',
          'cn6-pubertad',
        ],
        ['6', 'La reproducción humana y la salud sexual', 'cn6-reproduccion-humana'],
        ['6', 'La tabla periódica y los elementos de la materia', 'cn6-tabla-periodica'],
        ['6', 'Las capas de la atmósfera y los fenómenos del clima', 'cn6-atmosfera'],
        ['6', 'Las drogas: efectos nocivos en las personas', 'cn6-drogas'],
        ['6', 'Los circuitos eléctricos: conductores y aislantes', 'cn6-circuitos'],
        ['6', 'Los desastres no son naturales: amenaza, vulnerabilidad y riesgo', 'cn6-desastres'],
        [
          '6',
          'Los desastres no son naturales: amenaza, vulnerabilidad, riesgo y desastres (mapa de amenazas y plan de',
          'cn6-desastres',
        ],
        ['6', 'Los microorganismos y la salud', 'cn6-microorganismos'],
        [
          '6',
          'Los microorganismos y los virus y sus efectos en la salud integral',
          'cn6-microorganismos',
        ],
        ['6', 'Los microorganismos, los virus y la salud', 'cn6-microorganismos'],
        ['6', 'Los tipos de cobertura vegetal y el cuidado del suelo', 'cn6-cobertura'],
        ['6', 'Niveles de organización biológica', 'cn6-niveles'],
        ['6', 'Niveles de organización biológica: célula, tejido, órgano y sistema', 'cn6-niveles'],
        ['6', 'Nutrición para la salud integral', 'cn6-nutricion'],
        [
          '6',
          'Nutrición para la salud integral según contextos culturales: Proteínas, carbohidratos, grasas, vitaminas y',
          'cn6-nutricion',
        ],
        [
          '6',
          'Pisos ecológicos: la cuenca como productora, reservorio y fuente de agua para los sistemas de vida',
          'cn6-cuenca',
        ],
        [
          '6',
          'Reproducción de plantas, semillas certificadas y agricultura orgánica',
          'cn6-reproduccion-plantas',
        ],
        [
          '6',
          'Reproducción de plantas: semillas certificadas, agricultura orgánica',
          'cn6-reproduccion-plantas',
        ],
        ['6', 'Sistema glandular y producción de hormonas', 'cn6-glandular'],
        ['6', 'Sistema solar: constitución y características', 'cn6-sistema-solar'],
        ['6', 'Sistemas de agua convencionales y alternativos', 'cn6-sistemas-agua'],
        [
          '6',
          'Tipos de cobertura vegetal y su importancia en el cuidado del suelo, según contexto',
          'cn6-cobertura',
        ],
      ].map(([g, t]) => primera(g, t)),
    )
    for (const g of Object.values(GUIAS_CIENCIAS_NATURALES).flat())
      expect(usadas.has(g.id), g.id).toBe(true)
  })

  it('un tema de 6° no recibe guía en 4°', () => {
    expect(
      familiaDeTema({
        area: CN,
        grado: '4',
        tema: 'La tabla periódica y los elementos de la materia',
      }),
    ).toBeNull()
  })

  it('«Armar mi trimestre» no la ofrece como deporte', () => {
    expect(deportesDelGrado({ area: CN, grado: '5' })).toEqual([])
  })
})

// Un curso de Secundaria con la misma área y el mismo número de grado no debe
// recibir la clase de Primaria.
describe('las guías de aula son de Primaria', () => {
  it.each([
    ['Ciencias Naturales', '4', 'El sistema nervioso: estructura y funcionamiento'],
    ['Matemática', '1', 'Números naturales'],
    ['Comunicación y Lenguajes', '4', 'La noticia: compresión lectora y producción escrita'],
  ])('%s %s° de Secundaria: sin guía', (area, grado, tema) => {
    expect(familiaDeTema({ area, grado, tema, nivel: 'Primaria' })).not.toBeNull()
    expect(familiaDeTema({ area, grado, tema, nivel: 'Secundaria' })).toBeNull()
    expect(guiasDelMes({ clases: [{ tema }], area, grado, nivel: 'Secundaria' })).toEqual([null])
  })

  it('Educación Física sigue igual en Secundaria', () => {
    const tema = 'Voleibol: fundamentos técnicos'
    const ef = familiaDeTema({ area: 'Educación Física y Deportes', grado: '4', tema })
    expect(
      familiaDeTema({ area: 'Educación Física y Deportes', grado: '4', tema, nivel: 'Secundaria' })
        ?.id,
    ).toBe(ef?.id)
  })

  it('el Cuaderno pasa el nivel del curso', () => {
    const plan = {
      avance: [
        {
          fechas: ['2026-03-02'],
          num: 1,
          semana: 1,
          contenido: 'La fotosíntesis: proceso e importancia',
          tienePdc: true,
        },
      ],
    }
    const args = { plan, fechas: ['2026-03-02'], area: CN }
    const prim = clasesDelPeriodo({ ...args, curso: { id: 'a', grade: '5', level: 'Primaria' } })
    const sec = clasesDelPeriodo({ ...args, curso: { id: 'b', grade: '5', level: 'Secundaria' } })
    expect(prim[0].guia?.id).toBe('cn5-fotosintesis')
    expect(sec[0].guia ?? null).toBeNull()
  })
})

describe('Ciencias Naturales: la clase es de aula', () => {
  it('el molde dura 80 minutos, no sale a la cancha y cada tramo cae en un momento del PDC', () => {
    expect(MOLDES.ciencias.reduce((t, x) => t + x.min, 0)).toBe(80)
    expect(repartoDe(MOLDES.ciencias).cancha).toBe(0)
    for (const tramo of MOLDES.ciencias.filter((t) => t.campo))
      expect(momentoDelTramo(tramo), tramo.parte).not.toBe('')
  })

  it('lo que se califica se hace en el aula y trae su material de experimento', () => {
    const guia = guiaPorId('cn5-fotosintesis')
    expect(guia.lugar).toBe('aula')
    expect(productosDeGuia(guia).map((p) => p.donde)).toEqual([
      'aula',
      'aula',
      'cuadernillo',
      'aula',
    ])
    const c = enCanchaDe(guia, 32)
    expect(c.material[0]).toMatch(/^8 juegos/)
    expect(c.seguridad.join(' ')).not.toMatch(/charcos|silbato/)
  })

  it('cada guía trae la clave de su página', () => {
    for (const g of Object.values(GUIAS_CIENCIAS_NATURALES).flat())
      expect(g.clave?.length, g.id).toBeGreaterThan(0)
  })
})

describe('Ciencias Naturales: los PDF', () => {
  const curso = {
    id: 'c1',
    label: '6° A',
    grade: '6',
    students: [
      { name: 'ANA QUISPE', rude: '1' },
      { name: 'LUIS MAMANI', rude: '2' },
    ],
  }
  const temas = [
    'Niveles de organización biológica',
    'La cadena trófica y el equilibrio de los sistemas de vida',
    'El sistema solar y sus características',
    'Los circuitos eléctricos: conductores y aislantes',
  ]
  const mes = temas.map((tema, i) => ({ numero: i + 1, fecha: `2026-03-0${i + 2}`, tema }))
  const guias = guiasDelMes({ clases: mes, area: CN, grado: '6' })

  it('cada clase del PDC con su guía, ninguna repetida', () => {
    expect(guias.map((g) => g.id)).toEqual([
      'cn6-niveles',
      'cn6-cadena-trofica',
      'cn6-sistema-solar',
      'cn6-circuitos',
    ])
  })

  it('cuadernillo: instrucciones + 4 clases con su reverso + bitácora', async () => {
    const doc = await crearCuadernilloPdf({
      config: { area: CN },
      curso,
      clases: mes,
      guias,
      mes: 'PDC 1',
    })
    expect(doc.getNumberOfPages()).toBe(1 + 4 * 2 + 1)
  })

  it('guía del maestro: cada clase en su hoja, a lo más dos', async () => {
    const doc = await crearGuiaMaestroPdf({ config: { area: CN }, curso, clases: mes, guias })
    expect(doc.getNumberOfPages()).toBeGreaterThanOrEqual(4)
    expect(doc.getNumberOfPages()).toBeLessThanOrEqual(8)
  })
})
