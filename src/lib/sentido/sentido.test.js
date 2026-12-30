import { describe, expect, it } from 'vitest'
import { SENTIDO_MATEMATICA_SECUNDARIA as BANCO } from './matematicaSecundaria.js'
import { SENTIDO_FISICA_SECUNDARIA as BANCO_FISICA } from './fisicaSecundaria.js'
import { SENTIDO_QUIMICA_SECUNDARIA as BANCO_QUIMICA } from './quimicaSecundaria.js'
import { SENTIDO_BIOLOGIA_SECUNDARIA as BANCO_BIOLOGIA } from './biologiaSecundaria.js'
import { SENTIDO_SOCIALES_SECUNDARIA as BANCO_SOCIALES } from './socialesSecundaria.js'
import { SENTIDO_LENGUAJE_SECUNDARIA as BANCO_LENGUAJE } from './lenguajeSecundaria.js'
import { SENTIDO_INGLES_SECUNDARIA as BANCO_INGLES } from './inglesSecundaria.js'
import { SENTIDO_EDUCACION_FISICA_SECUNDARIA as BANCO_EF } from './educacionFisicaSecundaria.js'
import { SENTIDO_MUSICA_SECUNDARIA as BANCO_MUSICA } from './musicaSecundaria.js'
import { SENTIDO_ARTES_SECUNDARIA as BANCO_ARTES } from './artesSecundaria.js'
import { SENTIDO_TECNICA_SECUNDARIA as BANCO_TECNICA } from './tecnicaSecundaria.js'
import { SENTIDO_COSMOVISIONES_SECUNDARIA as BANCO_COSMOVISIONES } from './cosmovisionesSecundaria.js'
import { SENTIDO_VALORES_SECUNDARIA as BANCO_VALORES } from './valoresSecundaria.js'
import {
  PREFIJO_CIERRE,
  PREFIJO_RETO,
  PREFIJO_SITUACION,
  llevaSentido,
  sentidoDeArea,
  sinLineasSentido,
  temaConSentido,
} from './index.js'
import { areaAFormato, semanaAFormato } from '../pdcFormato.js'
import { clonarPDCComoBorrador } from '../clonarPDC.js'

const id = (titulo, descripcion) => temaConSentido({ titulo, descripcion }, BANCO)?.id ?? null
const idFisica = (titulo) => temaConSentido({ titulo }, BANCO_FISICA)?.id ?? null
const idQuimica = (titulo) => temaConSentido({ titulo }, BANCO_QUIMICA)?.id ?? null

describe.each([
  ['Matemática', BANCO],
  ['Física', BANCO_FISICA],
  ['Química', BANCO_QUIMICA],
  // Los temas sensibles casan para NO llevar bloque: no tienen textos.
  ['Biología-Geografía', BANCO_BIOLOGIA.filter((t) => !t.sinBloque)],
  ['Ciencias Sociales', BANCO_SOCIALES],
  ['Comunicación y Lenguajes', BANCO_LENGUAJE],
  ['Lengua Extranjera', BANCO_INGLES],
  ['Educación Física y Deportes', BANCO_EF.filter((t) => !t.sinBloque)],
  ['Educación Musical', BANCO_MUSICA],
  ['Artes Plásticas y Visuales', BANCO_ARTES],
  ['Técnica Tecnológica General', BANCO_TECNICA],
  ['Cosmovisiones, Filosofía y Psicología', BANCO_COSMOVISIONES.filter((t) => !t.sinBloque)],
  ['Valores, Espiritualidades y Religiones', BANCO_VALORES.filter((t) => !t.sinBloque)],
])('el banco «¿Para qué me sirve?» de %s de Secundaria', (_, BANCO) => {
  it('cada tema trae situación, oficios, reto con respuesta y escritura de cierre', () => {
    for (const t of BANCO) {
      expect(t.situacion.length).toBeGreaterThan(60)
      expect(t.oficios.length).toBeGreaterThanOrEqual(3)
      // El reto trae la respuesta para el maestro: sin ella, abrir la clase
      // con una pregunta que el maestro no puede comprobar no sirve.
      // En temas de opinión la respuesta es abierta, pero igual se dice qué esperar.
      expect(t.reto).toMatch(/\(Respuesta( abierta)?: .+\)$/)
      expect(t.yAMi.length).toBeGreaterThan(30)
    }
  })

  it('sólo usa letras que el PDF del PDC sabe dibujar (Helvetica de jsPDF, WinAnsi)', () => {
    // «√», «≈», «π» o los exponentes «⁴» salen como basura en el PDF: se escriben
    // «raíz de», «unos», «pi» y «elevado a».
    const winAnsi = /^[\x20-\x7e¡-ÿ€‚ƒ„…†‡ˆ‰Š‹ŒŽ‘’“”•–—˜™š›œžŸ]*$/
    for (const t of BANCO) {
      for (const texto of [t.situacion, t.reto, t.yAMi, ...t.oficios])
        expect(texto).toMatch(winAnsi)
    }
  })

  it('los ids no se repiten', () => {
    expect(new Set(BANCO.map((t) => t.id)).size).toBe(BANCO.length)
  })

  it('no inventa: los montos se dicen de ejemplo y no nombra tarifas reales de empresas', () => {
    for (const t of BANCO)
      expect(`${t.situacion} ${t.reto}`).not.toMatch(/Entel|Tigo|Viva|DELAPAZ|ELFEC/)
  })
})

describe('qué tema reconoce cada contenido del catálogo', () => {
  it.each([
    ['Progresiones geométricas e interés compuesto', 'interes-compuesto'],
    ['Relaciones y funciones: la función lineal', 'funcion-lineal'],
    ['El círculo trigonométrico y las funciones de cualquier ángulo', 'funciones-trigonometricas'],
    ['Círculo y circunferencia', 'perimetro-area'],
    ['Ecuaciones de la circunferencia', 'circunferencia-analitica'],
    ['Eje radial entre circunferencias', 'circunferencia-analitica'],
    ['Ángulos y su medida: sistemas sexagesimal y radial', 'medida-angulos'],
    ['Los números irracionales y su clasificación', 'numeros-reales'],
    ['Simplificación de fracciones y fracciones equivalentes', 'fracciones'],
    ['Divisibilidad: múltiplos, divisores, MCM y MCD', 'divisibilidad'],
    ['Factorización de Polinomios (Ruffini)', 'factorizacion'],
    ['Modelización y optimización con la función cuadrática', 'cuadratica'],
    ['Suma de ángulos internos de un triángulo cualquiera', 'angulos'],
    ['Resolución de triángulos rectángulos y oblicuángulos', 'oblicuangulos'],
    ['Las sucesiones y su límite', 'sucesiones'],
    ['Taller de pensamiento lógico', 'razonamiento'],
    ['La lógica proposicional y las tablas de verdad', 'logica'],
    ['Operaciones con segmentos y punto medio', 'segmentos-rectas'],
    ['Distancia entre dos puntos y punto medio en el plano cartesiano', 'distancia-coordenadas'],
    ['Estadística y probabilidad', 'estadistica'],
    ['Sistemas de ecuaciones de primer grado con dos incógnitas', 'sistemas-ecuaciones'],
    ['Ecuaciones e inecuaciones con valor absoluto', 'inecuaciones'],
  ])('«%s» → %s', (titulo, esperado) => {
    expect(id(titulo)).toBe(esperado)
  })

  it.each([
    ['Las leyes de Kirchhoff y el análisis de circuitos', 'kirchhoff'],
    ['Ley de Ohm', 'circuitos'],
    ['La inducción electromagnética', 'induccion-motores'],
    ['Espectro electromagnético', 'ondas-electromagneticas'],
    ['El electroimán y el electromagnetismo', 'magnetismo'],
    ['El principio de Pascal y la prensa hidráulica', 'pascal'],
    ['Principio de Arquímedes', 'arquimedes'],
    ['La ecuación de Bernoulli y el teorema de Torricelli', 'hidrodinamica'],
    ['Las gráficas del MRUV y la seguridad vial', 'mruv'],
    ['El movimiento rectilíneo uniforme (MRU)', 'mru'],
    ['El lanzamiento vertical hacia arriba', 'caida-libre'],
    ['El tiro parabólico y el movimiento de proyectiles', 'tiro-parabolico'],
    ['Las curvas peraltadas y el peralte de las vías', 'dinamica-circular'],
    ['La tercera ley de Newton: acción y reacción', 'newton'],
    [
      'Producción de energía Eólica y Fotovoltaica en Bolivia: Parques y Plantas',
      'energia-renovable',
    ],
    ['Conservación de la energía mecánica', 'trabajo-energia'],
    ['La palanca y sus géneros', 'maquinas-simples'],
    ['Escalas termométricas y dilatación', 'dilatacion'],
    ['Las escalas termométricas y sus conversiones', 'temperatura'],
    ['La transmisión del calor: conducción, convección y radiación', 'transmision-calor'],
    [
      'El satélite TKSAT-1 (Túpac Katari) y las telecomunicaciones en Bolivia',
      'telecomunicaciones',
    ],
    ['Las cifras significativas y el redondeo en la medición', 'medicion'],
  ])('Física: «%s» → %s', (titulo, esperado) => {
    expect(idFisica(titulo)).toBe(esperado)
  })

  it.each([
    // Química tiene trampas de palabras: el orden del banco las resuelve.
    ['Hidróxidos o bases', 'hidroxidos'], // «hidróxido» contiene «óxido»
    ['Las reacciones de óxido-reducción', 'redox'],
    ['Nomenclatura química inorgánica', 'nomenclatura'], // «inorgánica» contiene «orgánica»
    ['Propiedades del átomo del carbono', 'carbono-organica'],
    ['Número atómico, número másico e iones', 'atomo'],
    [
      'Propiedades periódicas: Radio atómico, radio iónico, afinidad electrónica',
      'tabla-periodica',
    ],
    ['El litio y los recursos evaporíticos del salar de Uyuni', 'litio-pilas'],
    ['La urea y su aplicación en la producción agroindustrial', 'urea-fertilizantes'],
    ['Los derivados del petróleo y el índice de octanos', 'petroleo'],
    ['Los alquenos: hidrocarburos con doble enlace', 'hidrocarburos'],
    ['Los ésteres: aromas, esencias y la industria alimentaria', 'organica-oxigenada'],
    ['El reactivo limitante y el reactivo en exceso', 'estequiometria'],
    ['La presión osmótica y la ósmosis en la vida', 'coligativas'],
    ['La preparación y dilución de soluciones', 'soluciones'],
    ['Las constantes de equilibrio y el principio de Le Chatelier', 'equilibrio'],
    ['El pH, los indicadores y la neutralización', 'ph-acidos-bases'],
    ['Las oxisales ácidas', 'sales'],
    ['Métodos de separación de mezclas', 'mezclas'],
    ['Experiencia práctica productiva', 'industria-bolivia'],
  ])('Química: «%s» → %s', (titulo, esperado) => {
    expect(idQuimica(titulo)).toBe(esperado)
  })

  it('un título vago usa la descripción, y uno sin tema no trae nada', () => {
    expect(id('Propiedades', 'Propiedades de los logaritmos y cambio de base')).toBe('logaritmos')
    expect(id('Problemas aplicados al contexto y la tecnología')).toBeNull()
    expect(id('')).toBeNull()
  })
})

const secuencia = {
  practica: { texto: 'Medimos la factura de luz de la casa.' },
  teoria: { texto: 'Estudiamos la función lineal.' },
  produccion: { texto: 'Graficamos.' },
  valoracion: { texto: 'Reflexionamos: ¿Qué aprendí?' },
  criterios: [],
}
const semana = (titulo, extra = {}) => ({
  contenido: { id: titulo, titulo },
  secuencia,
  periodos: 6,
  ...extra,
})
const area = (semanas, a = 'Matemática') => ({ area: a, semanas })
const sec = { nivel: 'Secundaria Comunitaria Productiva', grado: '3°' }

describe('el bloque en el PDC', () => {
  it('sólo en Secundaria y en las áreas con banco', () => {
    expect(llevaSentido({ nivel: 'Secundaria', area: 'Matemática' })).toBe(true)
    expect(llevaSentido({ nivel: 'Primaria Comunitaria Vocacional', area: 'Matemática' })).toBe(
      false,
    )
    expect(llevaSentido({ nivel: 'Secundaria', area: 'Física' })).toBe(true)
    // «Educación Física» tiene banco propio: no el de Física (ver abajo).
    expect(llevaSentido({ nivel: 'Secundaria', area: 'Educación Física y Deportes' })).toBe(true)
    expect(llevaSentido({ nivel: 'Secundaria', area: 'Química' })).toBe(true)
    expect(llevaSentido({ nivel: 'Secundaria', area: 'Biología-Geografía' })).toBe(true)
    expect(llevaSentido({ nivel: 'Secundaria', area: 'Ciencias Sociales' })).toBe(true)
    expect(llevaSentido({ nivel: 'Secundaria', area: 'Comunicación y Lenguajes' })).toBe(true)
    expect(llevaSentido({ nivel: 'Secundaria', area: 'Lengua Extranjera' })).toBe(true)
    expect(
      llevaSentido({ nivel: 'Secundaria', area: 'Cosmovisiones, Filosofía y Psicología' }),
    ).toBe(true)
    expect(
      llevaSentido({ nivel: 'Secundaria', area: 'Valores, Espiritualidades y Religiones' }),
    ).toBe(true)
    expect(llevaSentido({ nivel: 'Primaria Comunitaria Vocacional', area: 'Física' })).toBe(false)
    expect(sentidoDeArea(area([semana('La función lineal')]), { nivel: 'Primaria' })).toBeNull()
  })

  it('abre la Práctica con situación, oficios y reto, y cierra la Valoración con la escritura', () => {
    const f = areaAFormato(area([semana('Relaciones y funciones: la función lineal')]), sec)
    const m = f.semanas[0].momentos
    expect(m.startsWith(PREFIJO_SITUACION)).toBe(true)
    expect(m).toContain(PREFIJO_RETO)
    expect(m.indexOf(PREFIJO_RETO)).toBeLessThan(m.indexOf('Medimos la factura'))
    expect(m.trim().split('\n').at(-1)).toMatch(
      new RegExp(`^${PREFIJO_CIERRE.replace(/[?¿]/g, '.')}`),
    )
    expect(m).toContain('Reflexionamos: ¿Qué aprendí?')
  })

  it('dos semanas del mismo tema: el reto en la primera, la escritura en la última', () => {
    const f = areaAFormato(
      area([semana('La función lineal'), semana('Relaciones y funciones: la función lineal')]),
      sec,
    )
    const [a, b] = f.semanas.map((s) => s.momentos)
    expect(a).toContain(PREFIJO_RETO)
    expect(a).not.toContain(PREFIJO_CIERRE)
    expect(b).not.toContain(PREFIJO_RETO)
    expect(b).toContain(PREFIJO_CIERRE)
  })

  it('no se duplica en un PDC reabierto y se puede quitar', () => {
    const una = areaAFormato(area([semana('Notación científica')]), sec).semanas[0]
    const reabierta = semana('Notación científica', {
      secuencia: { practica: { texto: una.momentos }, valoracion: { texto: '' } },
    })
    const otraVez = areaAFormato(area([reabierta]), sec).semanas[0].momentos
    expect(otraVez.split(PREFIJO_RETO).length).toBe(2)
    expect(otraVez.split(PREFIJO_CIERRE).length).toBe(2)

    const quitada = areaAFormato(area([{ ...reabierta, sinSentido: 'Notación científica' }]), sec)
      .semanas[0]
    expect(quitada.momentos).not.toContain(PREFIJO_RETO)
    expect(quitada.momentos).not.toContain(PREFIJO_CIERRE)
    expect(quitada.sinSentido).toBe(true)
  })

  it('quitarlo en una semana no lo quita si después cambia el tema', () => {
    const f = areaAFormato(area([semana('Porcentaje', { sinSentido: 'Otro tema' })]), sec)
    expect(f.semanas[0].momentos).toContain(PREFIJO_RETO)
  })

  it('lo quitado se conserva al reabrir el PDC guardado', () => {
    const guardada = areaAFormato(area([semana('Porcentaje', { sinSentido: 'Porcentaje' })]), sec)
    const datos = new Map()
    globalThis.localStorage = {
      setItem: (k, v) => datos.set(k, v),
      getItem: (k) => datos.get(k) ?? null,
      removeItem: (k) => datos.delete(k),
    }
    clonarPDCComoBorrador({ pdc_areas: [guardada], nivel: sec.nivel, grado: sec.grado })
    const { pdc } = JSON.parse([...datos.values()][0])
    const otraVez = areaAFormato(pdc.areas[0], sec).semanas[0].momentos
    expect(otraVez).not.toContain(PREFIJO_RETO)
    // Y uno que no se quitó vuelve con su bloque, una sola vez.
    const conBloque = areaAFormato(area([semana('Porcentaje')]), sec)
    datos.clear()
    clonarPDCComoBorrador({ pdc_areas: [conBloque], nivel: sec.nivel, grado: sec.grado })
    const reabierto = areaAFormato(JSON.parse([...datos.values()][0]).pdc.areas[0], sec)
    expect(reabierto.semanas[0].momentos.split(PREFIJO_RETO).length).toBe(2)
    expect(reabierto.semanas[0].momentos.split(PREFIJO_CIERRE).length).toBe(2)
  })

  it('sinLineasSentido quita también las líneas con viñeta del documento', () => {
    expect(sinLineasSentido(`• ${PREFIJO_RETO} x\nOtra cosa`)).toBe('Otra cosa')
  })

  it('en Física toma el banco de Física, no el de Matemática', () => {
    const { momentos } = areaAFormato(area([semana('Ley de Ohm')], 'Física'), sec).semanas[0]
    expect(momentos).toContain(BANCO_FISICA.find((t) => t.id === 'circuitos').situacion)
    expect(momentos).toContain(PREFIJO_RETO)
    expect(momentos).toContain(PREFIJO_CIERRE)
  })

  it('las demás semanas y áreas quedan como estaban', () => {
    const s = semana('La célula y sus partes')
    expect(semanaAFormato(s).momentos).toBe(
      areaAFormato(area([s], 'Lengua Originaria'), sec).semanas[0].momentos,
    )
  })
})

describe('bancos que se bajan aparte', () => {
  it('mientras el banco no llega, el texto impreso se conserva tal cual', async () => {
    const { semanaAFormato } = await import('../pdcFormato.js')
    const { PREFIJO_RETO } = await import('./prefijos.js')
    const s = {
      contenido: { id: 1, titulo: 'Ecuaciones' },
      secuencia: { practica: { texto: `${PREFIJO_RETO} ¿Cuánto?\nResuelven.` } },
    }
    const conservado = semanaAFormato(s, null, null, { conservarSentido: true })
    expect(conservado.momentos).toContain(PREFIJO_RETO)
    const limpio = semanaAFormato(s, null, null)
    expect(limpio.momentos).not.toContain(PREFIJO_RETO)
  })
})

describe('Biología-Geografía', () => {
  const idBio = (titulo) => temaConSentido({ titulo }, BANCO_BIOLOGIA)?.id ?? null

  it.each([
    ['La sangre: composición, grupos sanguíneos y donación', 'circulatorio'],
    ['Enfermedades endémicas de Bolivia y su prevención', 'enfermedades-infecciosas'],
    ['El cuadro de Punnett y la resolución de cruzamientos', 'genetica-herencia'],
    ['La biotecnología y la ingeniería genética', 'biotecnologia'],
    ['Observación de tejidos vegetales', 'plantas'],
    ['Escalas termométricas', 'calor-temperatura'],
    ['División de la Química', 'quimica-basica'],
    ['Propiedades de la materia: generales y particulares', 'materia'],
    ['La contaminación del agua y el caso del Lago Poopó', 'agua'],
  ])('«%s» → %s', (titulo, id) => expect(idBio(titulo)).toBe(id))

  it.each([
    'El aborto: aspectos biológicos, psicológicos, sociales, culturales, éticos y legales',
    'Consentimiento Sexual y violencia sexual',
    'Violencia sexual comercial y prostitución',
    'Conductas sexuales de riesgo y sus efectos en la salud mental: pornografía, cyber sexo y acoso sexual',
    'Consecuencias de la violencia en la salud integral',
  ])('«%s» no lleva bloque', (titulo) => expect(idBio(titulo)).toBeNull())

  it('Educación Física no toma el banco de Biología ni el de Física', async () => {
    const { bancoSentido } = await import('./index.js')
    expect(bancoSentido({ nivel: 'Secundaria', area: 'Educación Física y Deportes' })).toBe(
      BANCO_EF,
    )
    expect(bancoSentido({ nivel: 'Secundaria', area: 'Biología-Geografía' })).toBe(BANCO_BIOLOGIA)
  })
})

describe('Ciencias Sociales', () => {
  const idCs = (titulo) => temaConSentido({ titulo }, BANCO_SOCIALES)?.id ?? null

  // Cada caso es una trampa que se vio al cruzar el banco con los 769 títulos
  // del catálogo: una palabra suelta llevaba el tema a otra época.
  it.each([
    ['La rosca minero feudal', 'estano-mineria'], // «feudal» no es Edad Media
    ['Aislamiento y fragmentación de la unidad familiar', null], // «aIslamiento»
    ['La independencia de la India. Movimiento de lucha pacífica Gandhi', 'guerras-mundiales'],
    ['La invasión soviética de Afganistán y la resistencia muyahidín', 'guerras-mundiales'],
    ['La rebelión de las 13 colonias', 'ilustracion-revoluciones'],
    ['El Decreto Supremo 21060: neoliberalismo, relocalización y capitalización', 'economia'],
    ['Se proclama el Socialismo Militar', 'revolucion-1952'],
    ['La guerra Civil de 1949', 'revolucion-1952'],
    ['La Guerra Civil', 'eeuu'],
    ['Las bifurcaciones y diversidades del género Homo', 'prehistoria'],
    ['Estructura social de la sociedad incaica: los yanaconas', 'tawantinsuyu'],
    ['Tupak Katari y el cerco a La Paz', 'rebeliones-indigenas'],
    ['La Guerra del Pacífico: la campaña de Atacama y la marítima', 'guerra-pacifico'],
    ['La Ley 263 contra la trata y tráfico de personas', 'trata'],
  ])('«%s» → %s', (titulo, id) => expect(idCs(titulo)).toBe(id))
})

describe('Comunicación y Lenguajes', () => {
  const idCyl = (titulo) => temaConSentido({ titulo }, BANCO_LENGUAJE)?.id ?? null

  // Trampas vistas al cruzar con los 346 títulos del catálogo.
  it.each([
    ['Los signos de puntuación que indican pausa', 'puntuacion'], // no «signo lingüístico»
    ['Los conectores textuales y los marcadores del discurso', 'texto-redaccion'],
    ['Tradición oral', 'literatura-originaria'], // «tRADIción» no es radio
    ['La voz activa y la voz pasiva', 'gramatica'],
    ['La violencia digital: identificarla y prevenirla', 'violencia-digital'],
    ['La hoja de vida', 'textos-administrativos'],
    ['La literatura de la Guerra del Chaco', 'literatura-chaco'],
    ['Taller de razonamiento verbal: analogías', 'razonamiento-verbal'],
    ['Acentuación: agudas, graves y esdrújulas', 'acentuacion'],
  ])('«%s» → %s', (titulo, id) => expect(idCyl(titulo)).toBe(id))
})

describe('Lengua Extranjera', () => {
  const idLe = (titulo) => temaConSentido({ titulo }, BANCO_INGLES)?.id ?? null

  // El tema de la vida gana a la estructura gramatical que lo acompaña.
  it.each([
    ['Uyuni: el salar más grande del mundo (Uyuni: The Largest Salt Flat)', 'turismo-bolivia'],
    ['Ciberacoso y el past perfect (Cyberbullying and Past Perfect)', 'ciberacoso'],
    ['Saludos e información personal (Greetings & Personal Information)', 'saludos'], // no «salud»
    ['Los falsos amigos en la traducción (False Friends)', 'traduccion'], // no «friends»
    ['El estilo indirecto (Reported Speech)', 'gramatica'],
    ['El presente continuo (The Present Continuous)', 'presente'],
    ['El condicional tipo 1 (First Conditional)', 'futuro-condicional'],
  ])('«%s» → %s', (titulo, id) => expect(idLe(titulo)).toBe(id))
})

describe('Educación Física y Deportes', () => {
  const idEf = (titulo) => temaConSentido({ titulo }, BANCO_EF)?.id ?? null

  it.each([
    [
      'Capacidades condicionales (fuerza, resistencia, velocidad, flexibilidad)',
      'condicion-fisica',
    ],
    ['Voleibol: remate y bloqueo', 'voleibol'], // «remate» no es sólo fútbol
    ['Fútbol: remate al arco', 'futbol'],
    ['Baloncesto: rebote y bloqueo defensivo', 'baloncesto'],
    ['Primeros auxilios en la actividad física', 'primeros-auxilios'],
    ['Doping y sus consecuencias', 'drogas-doping'],
    ['Atletismo con equidad de género', 'equidad-valores'],
  ])('«%s» → %s', (titulo, id) => expect(idEf(titulo)).toBe(id))

  it.each([
    'Conocimiento del propio cuerpo, la sexualidad y las relaciones entre hombres y mujeres',
    'Las relaciones de pareja y la responsabilidad afectiva, la prevención de noviazgos violentos',
  ])('«%s» no lleva bloque', (titulo) => expect(idEf(titulo)).toBeNull())
})

describe('Educación Musical', () => {
  const idMu = (titulo) => temaConSentido({ titulo }, BANCO_MUSICA)?.id ?? null

  it.each([
    ['El solfeo entonado por grados conjuntos', 'ritmo-lectura'], // no «conjuntos folclóricos»
    ['Compás simple y valores', 'ritmo-lectura'], // valores de las figuras, no éticos
    ['La estructura del Himno Nacional: verso y coro', 'himnos'],
    ['Música y danza de Brasil, Paraguay y Argentina', 'folclore-bolivia'],
    ['Origen del charango y su importancia en la música boliviana', 'charango-instrumentos'],
    ['Los formatos de audio y partitura: PDF, MP3 y MIDI', 'tecnologia-musical'],
    ['Contaminación acústica y cuidado auditivo', 'acustica-audicion'],
  ])('«%s» → %s', (titulo, id) => expect(idMu(titulo)).toBe(id))
})

describe('Artes Plásticas y Visuales', () => {
  const idAr = (titulo) => temaConSentido({ titulo }, BANCO_ARTES)?.id ?? null

  it.each([
    ['Técnica témperas: Producción de pintura artística (plantas, animales, paisaje)', 'pintura'], // «plantas» no es planta arquitectónica
    ['Artistas plásticos nacionales en dibujo, arquitectura, pintura y escultura', 'historia-arte'],
    ['La planta arquitectónica', 'arquitectura'],
    ['La síntesis sustractiva del color CMYK', 'color'],
    ['El barroco mestizo boliviano', 'historia-arte'],
    ['Serigrafía (aplicación de recursos caseros de la región)', 'diseno-grafico'],
    ['El sistema isométrico', 'perspectiva-sistemas'],
  ])('«%s» → %s', (titulo, id) => expect(idAr(titulo)).toBe(id))
})

describe('Técnica Tecnológica General', () => {
  const idTt = (titulo) => temaConSentido({ titulo }, BANCO_TECNICA)?.id ?? null

  it.each([
    ['Herramientas de marketing digital para emprendimientos productivos', 'marketing'], // no mecanismos
    ['Servicios financieros: Cuenta de ahorro, cuenta corriente, créditos', 'finanzas'], // no «corriente eléctrica»
    ['Crédito, microcrédito y medios de pago electrónicos', 'finanzas'], // no electrónica
    ['Sistemas programables en las empresas y fábricas', 'robotica'],
    ['Formularios tributarios: IVA, IT, IUE, RC-IVA', 'tributos'],
    ['Punto de equilibrio y precio de venta del producto', 'costos'],
  ])('«%s» → %s', (titulo, id) => expect(idTt(titulo)).toBe(id))
})

describe('Cosmovisiones, Filosofía y Psicología', () => {
  const idCo = (titulo) => temaConSentido({ titulo }, BANCO_COSMOVISIONES)?.id ?? null

  it.each([
    // Sexualidad, violencia y suicidio no llevan bloque: los arma el maestro.
    ['Métodos anticonceptivos (Naturales, barrera, hormonales, quirúrgicos)', null],
    ['Feminicidio, consecuencias y señales de la violencia', null],
    ['Identidad de género y diversidad sexual', null], // no «género» de estereotipos
    [
      'Problemas y desajustes sociales en la adolescencia (suicidio, anorexia, bulimia, drogadicción, alcoholismo',
      null,
    ],
    ['Fisiología del cerebro en relación con las emociones', 'emociones'],
    ['Imre Lakatos y los programas de investigación', 'conocimiento'],
    ['Juan José Bautista y su pensamiento sobre la descolonización', 'filosofia-bolivia'],
    ['Carácter trivalente de la lógica aymara', 'cosmovisiones'], // no lógica clásica
    ['Noción de la antropología filosófica', 'antropologia'],
    ['Problemáticas de género en la filosofía', 'genero'],
  ])('«%s» → %s', (titulo, id) => expect(idCo(titulo)).toBe(id))
})

describe('Valores, Espiritualidades y Religiones', () => {
  const idVa = (titulo) => temaConSentido({ titulo }, BANCO_VALORES)?.id ?? null

  it.each([
    ['La sexualidad: concepto y sus dimensiones', null],
    ['Ley 348: una vida libre de violencia', null],
    ['Dilemas bioéticos actuales: eutanasia, clonación, aborto y experimentación', null],
    ['Advocaciones marianas en los pueblos de Bolivia', 'dialogo-interreligioso'], // «advocaciones» contiene «vocacion»
    ['Desarrollo espiritual para una vida armoniosa: cuerpo, alma y espíritu', 'espiritualidad'], // «espiritual» contiene «ritual»
    ['Derecho a la vida, la libertad y la salud', 'derechos'],
    ['Presentación de proyectos de vida y compromisos en familia', 'vocacion'],
    [
      'Principios de convivencia de nuestros pueblos ancestrales (relacionalidad, reciprocidad complementariedad y',
      'cosmovision-pueblos',
    ],
    [
      'Autoridades religiosas: líderes, pastores y sacerdotes del contexto',
      'dialogo-interreligioso',
    ],
    ['El confucianismo: Confucio y su enseñanza', 'religiones-mundo'],
  ])('«%s» → %s', (titulo, id) => expect(idVa(titulo)).toBe(id))

  it('ningún texto toma partido por una religión', () => {
    for (const t of BANCO_VALORES.filter((x) => !x.sinBloque)) {
      expect(`${t.situacion} ${t.reto} ${t.yAMi}`).not.toMatch(
        /verdadera religion|el unico dios|debes creer/i,
      )
    }
  })
})
