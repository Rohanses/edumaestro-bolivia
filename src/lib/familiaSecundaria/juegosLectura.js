/**
 * Más juegos de Comprensión lectora para Secundaria (dueño, 31-10-2026: «20
 * juegos por área y curso»). Se suman al de siempre («Lecturas con
 * preguntas»). Escritos a mano, sin IA.
 *
 * Como en Lógico, no hay lista por año: hay dos tramos, 1.° a 3.° ('a') y 4.°
 * a 6.° ('b'), con vocabulario y textos de distinta exigencia. Cada juego
 * trabaja uno de los tres criterios del punto 5.1 de las Orientaciones
 * (localiza, infiere, evalúa), que es lo que después lee el informe de la
 * mamá o el papá.
 *
 * Cada banco va de lo más fácil a lo más difícil: Inicial toma los dos
 * primeros tercios, Logrado los dos últimos y En proceso, todo.
 */

const rnd = (a, b) => a + Math.floor(Math.random() * (b - a + 1))
const pick = (xs) => xs[rnd(0, xs.length - 1)]
const mezclar = (xs) => {
  const a = [...xs]
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1))
    ;[a[i], a[j]] = [a[j], a[i]]
  }
  return a
}

/** La parte del banco que va con cada nivel. */
function tramoDelNivel(banco, n) {
  if (n === 'N') return banco.slice(0, Math.ceil((banco.length * 2) / 3))
  if (n === 'L') return banco.slice(Math.floor(banco.length / 3))
  return banco
}

/**
 * Un juego de banco. Cada entrada es [pregunta, buena, [trampas], como]; si el
 * juego trae `pregunta`, la entrada empieza por el texto que se lee.
 */
function deBanco(clave, nombre, clase, pista, bancos, { pregunta, titulo } = {}) {
  const una = (n, t) => {
    const [a, buena, trampas, como] = pick(tramoDelNivel(bancos[t] ?? bancos.ab, n))
    return {
      ...(pregunta ? { titulo, texto: a, pregunta } : { pregunta: a }),
      correcta: buena,
      ops: mezclar([buena, ...trampas]),
      pista,
      como,
      clase,
    }
  }
  return {
    clave,
    nombre,
    gen: { N: (t) => una('N', t), P: (t) => una('P', t), L: (t) => una('L', t) },
  }
}

const sin = (o, p) => `«${o}» ¿Qué palabra puede reemplazar a «${p}» sin cambiar el sentido?`
const ant = (o, p) => `«${o}» ¿Cuál es lo contrario de «${p}»?`
const ana = (a, b, c) => `«${a}» es a «${b}» como «${c}» es a…`
const exc = (xs) => `¿Qué palabra NO pertenece al grupo? ${xs.join(' · ')}`
const com = (o) => `Completa: «${o}»`

const SINONIMOS = deBanco(
  'lec-sinonimo',
  'Sinónimos en la oración',
  'infiere',
  'Cambia la palabra por cada opción y lee la oración otra vez: la buena dice lo mismo.',
  {
    a: [
      [
        sin('El camino al colegio era ANGOSTO y lleno de piedras.', 'angosto'),
        'estrecho',
        ['largo', 'ancho', 'oscuro'],
        'Angosto quiere decir estrecho, de poco ancho.',
      ],
      [
        sin('La abuela CONSERVA las fotos en una caja de lata.', 'conserva'),
        'guarda',
        ['vende', 'rompe', 'pinta'],
        'Conservar es guardar algo para que dure.',
      ],
      [
        sin('El equipo quedó EXHAUSTO después del partido.', 'exhausto'),
        'agotado',
        ['contento', 'enojado', 'despierto'],
        'Exhausto es muy cansado: agotado.',
      ],
      [
        sin('Mi hermano es muy HÁBIL para armar rompecabezas.', 'hábil'),
        'diestro',
        ['lento', 'torpe', 'alto'],
        'Hábil y diestro: que hace algo con facilidad.',
      ],
      [
        sin('La plaza estaba REPLETA de gente en la entrada folklórica.', 'repleta'),
        'llena',
        ['vacía', 'limpia', 'cerrada'],
        'Repleta quiere decir muy llena.',
      ],
      [
        sin('El perro se mostró DÓCIL con los niños.', 'dócil'),
        'manso',
        ['bravo', 'cansado', 'hambriento'],
        'Dócil es manso, que se deja guiar.',
      ],
      [
        sin('Fue una decisión ACERTADA llevar paraguas.', 'acertada'),
        'correcta',
        ['rápida', 'costosa', 'extraña'],
        'Acertada: que salió bien, correcta.',
      ],
      [
        sin('El río CRECIÓ con las lluvias de febrero.', 'creció'),
        'aumentó',
        ['bajó', 'sonó', 'paró'],
        'Crecer el río es que aumenta su caudal.',
      ],
      [
        sin('La maestra nos pidió una respuesta CONCISA.', 'concisa'),
        'breve',
        ['lenta', 'alegre', 'ruidosa'],
        'Concisa es breve, sin palabras de más.',
      ],
    ],
    b: [
      [
        sin('La sequía tuvo un efecto NEFASTO en las cosechas del Chaco.', 'nefasto'),
        'desastroso',
        ['favorable', 'pasajero', 'curioso'],
        'Nefasto es muy dañino, desastroso.',
      ],
      [
        sin('Es un tema CONTROVERSIAL: genera opiniones opuestas.', 'controversial'),
        'polémico',
        ['sencillo', 'antiguo', 'divertido'],
        'Controversial y polémico: que provoca discusión. La oración misma lo explica.',
      ],
      [
        sin('Los datos del censo son FIDEDIGNOS.', 'fidedignos'),
        'confiables',
        ['dudosos', 'antiguos', 'secretos'],
        'Fidedigno es digno de fe: confiable.',
      ],
      [
        sin('La oradora fue ELOCUENTE y convenció al público.', 'elocuente'),
        'persuasiva',
        ['tímida', 'confusa', 'aburrida'],
        'Si convenció al público, habló con fuerza para persuadir: elocuente.',
      ],
      [
        sin('El ministro dio una respuesta AMBIGUA.', 'ambigua'),
        'imprecisa',
        ['clara', 'breve', 'ofensiva'],
        'Ambiguo es lo que se puede entender de varias maneras: impreciso.',
      ],
      [
        sin('El investigador fue METICULOSO al anotar los datos.', 'meticuloso'),
        'minucioso',
        ['descuidado', 'rápido', 'famoso'],
        'Meticuloso: que cuida cada detalle, minucioso.',
      ],
      [
        sin('Su actitud INDOLENTE molestó al grupo.', 'indolente'),
        'perezosa',
        ['amable', 'valiente', 'nerviosa'],
        'Indolente es quien no se esfuerza ni le importa: perezoso.',
      ],
      [
        sin('La moda fue EFÍMERA: duró solo un mes.', 'efímera'),
        'pasajera',
        ['eterna', 'costosa', 'popular'],
        'Efímero es lo que dura poco: pasajero.',
      ],
      [
        sin('La Asamblea RATIFICÓ el acuerdo firmado el año pasado.', 'ratificó'),
        'confirmó',
        ['anuló', 'discutió', 'olvidó'],
        'Ratificar es confirmar algo que ya se había hecho.',
      ],
    ],
  },
)

const ANTONIMOS = deBanco(
  'lec-antonimo',
  'Lo contrario',
  'infiere',
  'Busca la palabra que diga justo lo opuesto, no una parecida.',
  {
    a: [
      [
        ant('El agua es ESCASA en el altiplano durante el invierno.', 'escasa'),
        'abundante',
        ['poca', 'fría', 'limpia'],
        'Escasa es poca; lo contrario es abundante.',
      ],
      [
        ant('La calle de mi casa es ANCHA.', 'ancha'),
        'estrecha',
        ['larga', 'grande', 'alta'],
        'Lo contrario de ancha es estrecha.',
      ],
      [
        ant('Mi tío es muy GENEROSO con sus vecinos.', 'generoso'),
        'tacaño',
        ['amable', 'rico', 'alegre'],
        'Generoso comparte; tacaño no quiere dar nada.',
      ],
      [
        ant('El tostado es un refresco SALUDABLE.', 'saludable'),
        'dañino',
        ['fresco', 'rico', 'natural'],
        'Saludable hace bien; dañino hace mal.',
      ],
      [
        ant('El director ACEPTÓ nuestra propuesta.', 'aceptó'),
        'rechazó',
        ['recibió', 'pidió', 'firmó'],
        'Aceptar es decir que sí; rechazar es decir que no.',
      ],
      [
        ant('El bombero fue VALIENTE.', 'valiente'),
        'cobarde',
        ['fuerte', 'joven', 'callado'],
        'Lo contrario de valiente es cobarde.',
      ],
      [
        ant('Visitamos una iglesia muy ANTIGUA en Potosí.', 'antigua'),
        'moderna',
        ['vieja', 'bonita', 'grande'],
        'Antigua es de hace mucho; moderna es de ahora. «Vieja» es un sinónimo, no lo contrario.',
      ],
      [
        ant('La firma era VISIBLE desde lejos.', 'visible'),
        'oculta',
        ['clara', 'lejana', 'pequeña'],
        'Lo que no se ve está oculto.',
      ],
      [
        ant('El examen fue SENCILLO.', 'sencillo'),
        'complicado',
        ['corto', 'fácil', 'largo'],
        'Sencillo y fácil son parecidos; lo contrario es complicado.',
      ],
    ],
    b: [
      [
        ant('Fue una alegría EFÍMERA.', 'efímera'),
        'duradera',
        ['breve', 'grande', 'bella'],
        'Efímero dura poco; lo contrario es duradero.',
      ],
      [
        ant('Mi compañero es muy LOCUAZ.', 'locuaz'),
        'callado',
        ['hablador', 'alegre', 'sabio'],
        'Locuaz es el que habla mucho; lo contrario es callado.',
      ],
      [
        ant('El público se mostró HOSTIL con el visitante.', 'hostil'),
        'acogedor',
        ['agresivo', 'frío', 'lejano'],
        'Hostil es agresivo; lo contrario es acogedor.',
      ],
      [
        ant('El científico es ESCÉPTICO ante esa noticia.', 'escéptico'),
        'crédulo',
        ['dudoso', 'enojado', 'sabio'],
        'El escéptico duda; el crédulo cree todo.',
      ],
      [
        ant('Es un cambio TRANSITORIO.', 'transitorio'),
        'permanente',
        ['pasajero', 'rápido', 'breve'],
        'Transitorio es pasajero; permanente es lo contrario.',
      ],
      [
        ant('La minería vivió su AUGE en el siglo XVII.', 'auge'),
        'decadencia',
        ['éxito', 'inicio', 'cumbre'],
        'Auge es el mejor momento; decadencia, cuando se viene abajo.',
      ],
      [
        ant('La norma lo dice de forma EXPLÍCITA.', 'explícita'),
        'implícita',
        ['clara', 'escrita', 'directa'],
        'Explícito está dicho; implícito se entiende sin decirlo.',
      ],
      [
        ant('Era un estudiante SUMISO.', 'sumiso'),
        'rebelde',
        ['obediente', 'tranquilo', 'tímido'],
        'Sumiso obedece sin protestar; rebelde se opone.',
      ],
      [
        ant('Los precios se mantuvieron ESTABLES.', 'estables'),
        'variables',
        ['firmes', 'bajos', 'altos'],
        'Estable no cambia; variable cambia seguido.',
      ],
    ],
  },
)

const ANALOGIAS = deBanco(
  'lec-analogia',
  'Analogías',
  'infiere',
  'Primero di en una frase qué relación hay entre las dos primeras palabras. Luego aplica la misma frase.',
  {
    a: [
      [
        ana('Zapato', 'pie', 'guante'),
        'mano',
        ['dedo', 'brazo', 'uña'],
        'El zapato cubre el pie; el guante cubre la mano.',
      ],
      [
        ana('Pez', 'agua', 'ave'),
        'aire',
        ['nido', 'pluma', 'árbol'],
        'El pez se mueve en el agua; el ave, en el aire.',
      ],
      [
        ana('Pan', 'panadero', 'mesa'),
        'carpintero',
        ['madera', 'comedor', 'mesero'],
        'El panadero hace el pan; el carpintero hace la mesa.',
      ],
      [
        ana('Lápiz', 'escribir', 'tijera'),
        'cortar',
        ['papel', 'filo', 'coser'],
        'El lápiz sirve para escribir; la tijera, para cortar.',
      ],
      [
        ana('Ojo', 'ver', 'oído'),
        'oír',
        ['oreja', 'sonido', 'hablar'],
        'Con el ojo se ve; con el oído se oye.',
      ],
      [
        ana('Semilla', 'planta', 'huevo'),
        'pollito',
        ['gallina', 'nido', 'cáscara'],
        'De la semilla nace la planta; del huevo, el pollito.',
      ],
      [
        ana('Médico', 'hospital', 'maestro'),
        'colegio',
        ['libro', 'alumno', 'pizarra'],
        'El médico trabaja en el hospital; el maestro, en el colegio.',
      ],
      [
        ana('Lago Titicaca', 'La Paz', 'Salar de Uyuni'),
        'Potosí',
        ['Oruro', 'Tarija', 'Beni'],
        'El lago está en La Paz; el salar de Uyuni, en Potosí.',
      ],
      [
        ana('Frío', 'invierno', 'calor'),
        'verano',
        ['sol', 'otoño', 'fuego'],
        'El frío es propio del invierno; el calor, del verano.',
      ],
    ],
    b: [
      [
        ana('Termómetro', 'temperatura', 'balanza'),
        'peso',
        ['kilo', 'mercado', 'altura'],
        'El termómetro mide la temperatura; la balanza mide el peso.',
      ],
      [
        ana('Cuadrado', 'cubo', 'círculo'),
        'esfera',
        ['cilindro', 'radio', 'triángulo'],
        'El cubo es el cuadrado en tres dimensiones; la esfera, el círculo.',
      ],
      [
        ana('Autor', 'novela', 'compositor'),
        'sinfonía',
        ['músico', 'orquesta', 'piano'],
        'El autor crea la novela; el compositor crea la sinfonía.',
      ],
      [
        ana('Sequía', 'agua', 'hambruna'),
        'alimento',
        ['hambre', 'cosecha', 'lluvia'],
        'La sequía es falta de agua; la hambruna, falta de alimento.',
      ],
      [
        ana('Humo', 'fuego', 'fiebre'),
        'infección',
        ['termómetro', 'médico', 'calor'],
        'El humo es señal de fuego; la fiebre es señal de una infección.',
      ],
      [
        ana('Efímero', 'duradero', 'escaso'),
        'abundante',
        ['poco', 'raro', 'breve'],
        'Son contrarios: efímero y duradero; escaso y abundante.',
      ],
      [
        ana('Mapa', 'territorio', 'plano'),
        'casa',
        ['arquitecto', 'regla', 'calle'],
        'El mapa representa un territorio; el plano representa una casa.',
      ],
      [
        ana('Ley', 'Asamblea Legislativa', 'sentencia'),
        'tribunal',
        ['cárcel', 'abogado', 'multa'],
        'La Asamblea dicta las leyes; el tribunal dicta las sentencias.',
      ],
      [
        ana('Prólogo', 'libro', 'obertura'),
        'ópera',
        ['final', 'telón', 'cantante'],
        'El prólogo abre el libro; la obertura abre la ópera.',
      ],
    ],
  },
)

const EXCLUIDO = deBanco(
  'lec-excluido',
  'La que no va',
  'infiere',
  'Busca qué tienen en común tres de ellas. La que no lo tiene es la respuesta.',
  {
    a: [
      [
        exc(['mango', 'papaya', 'plátano', 'zanahoria']),
        'zanahoria',
        ['mango', 'papaya', 'plátano'],
        'Las otras son frutas; la zanahoria es una verdura.',
      ],
      [
        exc(['lunes', 'marzo', 'viernes', 'domingo']),
        'marzo',
        ['lunes', 'viernes', 'domingo'],
        'Marzo es un mes; los otros son días.',
      ],
      [
        exc(['correr', 'saltar', 'nadar', 'rápido']),
        'rápido',
        ['correr', 'saltar', 'nadar'],
        'Rápido no es una acción: no es verbo.',
      ],
      [
        exc(['nariz', 'oreja', 'ojo', 'guante']),
        'guante',
        ['nariz', 'oreja', 'ojo'],
        'El guante no es parte del cuerpo.',
      ],
      [
        exc(['sumar', 'restar', 'multiplicar', 'escribir']),
        'escribir',
        ['sumar', 'restar', 'multiplicar'],
        'Escribir no es una operación matemática.',
      ],
      [
        exc(['triángulo', 'cuadrado', 'cubo', 'rombo']),
        'cubo',
        ['triángulo', 'cuadrado', 'rombo'],
        'El cubo es un cuerpo; las otras son figuras planas.',
      ],
      [
        exc(['Illimani', 'Huayna Potosí', 'Sajama', 'Titicaca']),
        'Titicaca',
        ['Illimani', 'Huayna Potosí', 'Sajama'],
        'El Titicaca es un lago; los otros son montañas.',
      ],
      [
        exc(['llama', 'vicuña', 'alpaca', 'cóndor']),
        'cóndor',
        ['llama', 'vicuña', 'alpaca'],
        'El cóndor es un ave; los otros son camélidos.',
      ],
      [
        exc(['quena', 'zampoña', 'pinkillo', 'charango']),
        'charango',
        ['quena', 'zampoña', 'pinkillo'],
        'El charango es de cuerda; los otros son de viento.',
      ],
    ],
    b: [
      [
        exc(['Mercurio', 'Venus', 'Marte', 'Luna']),
        'Luna',
        ['Mercurio', 'Venus', 'Marte'],
        'La Luna es un satélite; los otros son planetas.',
      ],
      [
        exc(['hidrógeno', 'oxígeno', 'carbono', 'agua']),
        'agua',
        ['hidrógeno', 'oxígeno', 'carbono'],
        'El agua es un compuesto; los otros son elementos.',
      ],
      [
        exc(['2', '3', '5', '9']),
        '9',
        ['2', '3', '5'],
        '9 se divide entre 3: no es primo. Los otros sí.',
      ],
      [
        exc(['sustantivo', 'adjetivo', 'verbo', 'párrafo']),
        'párrafo',
        ['sustantivo', 'adjetivo', 'verbo'],
        'El párrafo es parte de un texto; los otros son clases de palabras.',
      ],
      [
        exc(['soneto', 'oda', 'elegía', 'novela']),
        'novela',
        ['soneto', 'oda', 'elegía'],
        'La novela es narrativa; los otros son poemas.',
      ],
      [
        exc(['Bolívar', 'Sucre', 'Juana Azurduy', 'Colón']),
        'Colón',
        ['Bolívar', 'Sucre', 'Juana Azurduy'],
        'Colón no luchó por la independencia.',
      ],
      [
        exc(['democracia', 'monarquía', 'dictadura', 'municipio']),
        'municipio',
        ['democracia', 'monarquía', 'dictadura'],
        'El municipio es una unidad territorial, no una forma de gobierno.',
      ],
      [
        exc(['lírico', 'épico', 'dramático', 'periodístico']),
        'periodístico',
        ['lírico', 'épico', 'dramático'],
        'Lo periodístico no es un género literario.',
      ],
      [
        exc(['quechua', 'aymara', 'guaraní', 'latín']),
        'latín',
        ['quechua', 'aymara', 'guaraní'],
        'El latín no es idioma oficial de Bolivia.',
      ],
    ],
  },
)

const INCOMPLETAS = deBanco(
  'lec-incompleta',
  'Completa la oración',
  'infiere',
  'Lee la oración entera antes de elegir: las otras palabras te dicen qué falta.',
  {
    a: [
      [
        com('Llovió tanto que el río se ___ y cubrió la carretera.'),
        'desbordó',
        ['secó', 'calmó', 'congeló'],
        'Si cubrió la carretera, el agua salió de su cauce: se desbordó.',
      ],
      [
        com('Para no olvidar la fecha del examen, la ___ en mi agenda.'),
        'anoté',
        ['borré', 'perdí', 'olvidé'],
        'Para no olvidarla, la anoté.',
      ],
      [
        com('El pan recién salido del horno estaba ___.'),
        'caliente',
        ['congelado', 'duro', 'viejo'],
        'Recién salido del horno: caliente.',
      ],
      [
        com('Como no estudió, su nota fue más ___ de lo que esperaba.'),
        'baja',
        ['alta', 'larga', 'rápida'],
        '«Como no estudió» anuncia algo malo: una nota baja.',
      ],
      [
        com('Juan es tan ___ que siempre comparte su merienda.'),
        'generoso',
        ['tacaño', 'egoísta', 'callado'],
        'Quien comparte es generoso.',
      ],
      [
        com('En el altiplano, las noches de invierno son muy ___.'),
        'frías',
        ['calurosas', 'húmedas', 'cortas'],
        'En invierno, en el altiplano, las noches son frías.',
      ],
      [
        com('Ganamos el campeonato gracias al ___ de todo el equipo.'),
        'esfuerzo',
        ['descuido', 'miedo', 'enojo'],
        '«Gracias a» pide algo bueno: el esfuerzo.',
      ],
      [
        com('El médico le ___ reposo por tres días.'),
        'recetó',
        ['vendió', 'cantó', 'sumó'],
        'El médico receta reposo.',
      ],
      [
        com('Apagamos la luz al salir para ___ energía.'),
        'ahorrar',
        ['gastar', 'perder', 'vender'],
        'Apagar la luz sirve para ahorrar energía.',
      ],
    ],
    b: [
      [
        com('El aumento de precios ___ lo que las familias pueden comprar.'),
        'reduce',
        ['aumenta', 'mejora', 'ignora'],
        'Si todo cuesta más, alcanza para menos: reduce.',
      ],
      [
        com('La hipótesis fue ___ porque los resultados del experimento la contradijeron.'),
        'descartada',
        ['confirmada', 'publicada', 'premiada'],
        'Si los resultados la contradicen, se descarta.',
      ],
      [
        com('Los incendios en la Chiquitania ___ su biodiversidad.'),
        'amenazan',
        ['protegen', 'aumentan', 'celebran'],
        'El fuego pone en peligro a plantas y animales: amenaza.',
      ],
      [
        com('Su argumento era ___: no tenía datos que lo respaldaran.'),
        'débil',
        ['sólido', 'convincente', 'verificado'],
        'Sin datos que lo respalden, el argumento es débil.',
      ],
      [
        com('Para ser ___, la periodista consultó tres fuentes distintas.'),
        'rigurosa',
        ['parcial', 'rápida', 'famosa'],
        'Consultar varias fuentes es ser rigurosa.',
      ],
      [
        com('La Constitución reconoce la ___ cultural de Bolivia.'),
        'diversidad',
        ['uniformidad', 'escasez', 'rivalidad'],
        'Bolivia tiene muchas naciones y pueblos: diversidad.',
      ],
      [
        com('Aunque el plan parecía ___, al final no se pudo cumplir.'),
        'viable',
        ['imposible', 'absurdo', 'inútil'],
        '«Aunque» marca contraste: parecía posible (viable) y no se cumplió.',
      ],
      [
        com('Antes del experimento, la científica formuló una ___.'),
        'hipótesis',
        ['conclusión', 'anécdota', 'biografía'],
        'Antes de experimentar se plantea una hipótesis; la conclusión va al final.',
      ],
      [
        com('Sacaron tanta agua del pozo que lo dejaron ___.'),
        'seco',
        ['lleno', 'nuevo', 'limpio'],
        'Si sacan demasiada agua, el pozo queda seco.',
      ],
    ],
  },
)

const CONECTORES = deBanco(
  'lec-conector',
  'Conectores',
  'infiere',
  'Mira qué relación hay entre las dos partes: ¿se oponen, una es causa de la otra, o se suman?',
  {
    a: [
      [
        com('Quería ir al partido, ___ tenía que estudiar.'),
        'pero',
        ['porque', 'además', 'entonces'],
        'Las dos ideas se oponen: «pero».',
      ],
      [
        com('Llevé chompa ___ hacía frío.'),
        'porque',
        ['aunque', 'pero', 'sin embargo'],
        'El frío es la causa: «porque».',
      ],
      [
        com('Primero lavamos las papas; ___, las pelamos.'),
        'luego',
        ['aunque', 'porque', 'sin embargo'],
        'Es un orden de pasos: «luego».',
      ],
      [
        com('Estudié mucho; ___, aprobé el examen.'),
        'por eso',
        ['sin embargo', 'aunque', 'en cambio'],
        'Aprobar es la consecuencia de estudiar: «por eso».',
      ],
      [
        com('___ llovía, salimos a jugar.'),
        'Aunque',
        ['Porque', 'Entonces', 'Por eso'],
        'La lluvia no impidió jugar: «aunque».',
      ],
      [
        com('Puedes ir en minibús ___ en teleférico.'),
        'o',
        ['pero', 'porque', 'aunque'],
        'Son dos opciones: «o».',
      ],
      [
        com('No vino a clases ___ estaba enfermo.'),
        'ya que',
        ['pero', 'además', 'aunque'],
        'Estar enfermo es la causa: «ya que».',
      ],
      [
        com('Compra pan, leche ___ huevos.'),
        'y',
        ['pero', 'porque', 'aunque'],
        'Se suman cosas a la lista: «y».',
      ],
      [
        com('Me gusta el api; ___, prefiero el tostado.'),
        'sin embargo',
        ['por eso', 'además', 'porque'],
        'Se oponen un poco: me gusta, pero prefiero otro. «Sin embargo».',
      ],
    ],
    b: [
      [
        com('El proyecto era costoso; ___, fue aprobado por su impacto social.'),
        'no obstante',
        ['por lo tanto', 'es decir', 'además'],
        'Costoso y aprobado se oponen: «no obstante».',
      ],
      [
        com('Reciclar reduce la basura; ___, ahorra materia prima.'),
        'además',
        ['sin embargo', 'en cambio', 'aunque'],
        'Se suma otra ventaja: «además».',
      ],
      [
        com('Bolivia es un Estado plurinacional; ___, reconoce a muchas naciones y pueblos.'),
        'es decir',
        ['sin embargo', 'en cambio', 'a pesar de ello'],
        'La segunda parte explica la primera: «es decir».',
      ],
      [
        com('Los datos no eran suficientes; ___, la conclusión fue provisional.'),
        'por lo tanto',
        ['no obstante', 'además', 'es decir'],
        'Es una consecuencia: «por lo tanto».',
      ],
      [
        com('En La Paz hace frío; ___, en el Beni hace calor todo el año.'),
        'en cambio',
        ['por lo tanto', 'es decir', 'además'],
        'Se comparan dos cosas distintas: «en cambio».',
      ],
      [
        com('___ la lluvia, la feria se realizó con normalidad.'),
        'A pesar de',
        ['Debido a', 'Gracias a', 'Además de'],
        'La lluvia no la impidió: «a pesar de».',
      ],
      [
        com('La deforestación aumentó; ___, hubo más incendios.'),
        'como consecuencia',
        ['en cambio', 'sin embargo', 'es decir'],
        'Más incendios es efecto de la deforestación.',
      ],
      [
        com('Hay energías renovables; ___, la solar y la eólica.'),
        'por ejemplo',
        ['sin embargo', 'por lo tanto', 'en cambio'],
        'Se dan casos concretos: «por ejemplo».',
      ],
      [
        com('___, podemos afirmar que el agua es un recurso que debemos cuidar.'),
        'En conclusión',
        ['Sin embargo', 'Por ejemplo', 'En cambio'],
        'Cierra lo dicho antes: «en conclusión».',
      ],
    ],
  },
)

const op = '¿Cuál de estas oraciones es una OPINIÓN?'
const he = '¿Cuál de estas oraciones es un HECHO que se puede comprobar?'
const HECHO = deBanco(
  'lec-hecho',
  '¿Hecho u opinión?',
  'evalua',
  'Un hecho se puede comprobar (con datos, fechas, medidas). Una opinión dice lo que alguien piensa o siente.',
  {
    a: [
      [
        op,
        'La salteña es la comida más rica de Bolivia.',
        [
          'La salteña lleva jugo por dentro.',
          'Muchas personas comen salteña a media mañana.',
          'La salteña se cocina en horno.',
        ],
        '«La más rica» es un gusto personal: opinión.',
      ],
      [
        he,
        'El lago Titicaca está entre Bolivia y Perú.',
        [
          'El Titicaca es el lago más lindo del mundo.',
          'Visitar el Titicaca es aburrido.',
          'Todos deberían conocer el Titicaca.',
        ],
        'Dónde está el lago se puede comprobar en un mapa.',
      ],
      [
        op,
        'El fútbol es el deporte más divertido.',
        [
          'Un partido de fútbol dura 90 minutos.',
          'Cada equipo juega con 11 personas.',
          'Bolivia jugó el Mundial de 1994.',
        ],
        '«Más divertido» depende de cada quien.',
      ],
      [
        he,
        'El agua hierve a menos temperatura en La Paz que en Santa Cruz.',
        [
          'En Santa Cruz la gente es más alegre.',
          'El clima de La Paz es el peor.',
          'Santa Cruz es la ciudad más bonita.',
        ],
        'Se puede medir con un termómetro: es un hecho.',
      ],
      [
        op,
        'Las clases deberían empezar más tarde.',
        [
          'Las clases empiezan a las 7:30 en mi colegio.',
          'El recreo dura 20 minutos.',
          'Mi curso tiene 32 estudiantes.',
        ],
        '«Deberían» indica lo que alguien piensa.',
      ],
      [
        he,
        'Sucre es la capital constitucional de Bolivia.',
        [
          'Sucre es la ciudad más tranquila.',
          'Sucre tiene la mejor comida.',
          'Vivir en Sucre es mejor que en otro lado.',
        ],
        'Lo dice la Constitución: se puede comprobar.',
      ],
      [
        op,
        'Esa película es una pérdida de tiempo.',
        [
          'La película dura dos horas.',
          'La película se estrenó el viernes.',
          'La película se grabó en Uyuni.',
        ],
        '«Pérdida de tiempo» es un juicio personal.',
      ],
      [
        he,
        'En 2024 se hizo un censo en Bolivia.',
        [
          'Los censos no sirven para nada.',
          'El censo debió hacerse antes.',
          'El censo fue muy aburrido.',
        ],
        'Es un dato con fecha: se puede comprobar.',
      ],
      [
        op,
        'El charango suena mejor que la guitarra.',
        [
          'El charango tiene diez cuerdas.',
          'El charango es un instrumento de cuerda.',
          'Hay charangos hechos de madera.',
        ],
        '«Suena mejor» es un gusto: opinión.',
      ],
    ],
    b: [
      [
        op,
        'La minería ha sido lo peor que le pasó a Potosí.',
        [
          'El Cerro Rico está en Potosí.',
          'Potosí fue una de las ciudades más pobladas de América en el siglo XVII.',
          'La plata de Potosí se llevó a Europa.',
        ],
        '«Lo peor» es una valoración.',
      ],
      [
        he,
        'La Paz está a más de 3600 metros sobre el nivel del mar.',
        [
          'La altura de La Paz es insoportable para los turistas.',
          'La Paz es la ciudad más interesante del país.',
          'Nadie debería vivir a esa altura.',
        ],
        'La altura se mide: es un hecho.',
      ],
      [
        op,
        'Es evidente que las redes sociales nos hacen más infelices.',
        [
          'Más de la mitad de los jóvenes usa redes sociales a diario.',
          'TikTok permite videos de varios minutos.',
          'Algunas redes piden ser mayor de 13 años.',
        ],
        '«Es evidente que» disfraza de hecho una opinión: no da pruebas.',
      ],
      [
        he,
        'La Constitución de 2009 reconoce 36 idiomas oficiales.',
        [
          'Es un error tener tantos idiomas oficiales.',
          'Todos deberían hablar al menos dos idiomas originarios.',
          'El quechua es el idioma más bonito.',
        ],
        'Se comprueba leyendo la Constitución.',
      ],
      [
        op,
        'Sin duda, el mejor presidente de la historia fue el que construyó más carreteras.',
        [
          'Bolivia tiene nueve departamentos.',
          'La Asamblea tiene dos cámaras.',
          'El periodo presidencial es de cinco años.',
        ],
        '«Sin duda, el mejor» es un juicio, aunque suene seguro.',
      ],
      [
        he,
        'El Salar de Uyuni tiene una de las mayores reservas de litio del mundo.',
        [
          'El litio salvará la economía del país.',
          'Explotar el litio es un error.',
          'El salar es el paisaje más impresionante.',
        ],
        'Las reservas se miden y se publican: es un hecho.',
      ],
      [
        op,
        'La educación virtual es tan buena como la presencial.',
        [
          'En 2020 las clases pasaron a ser virtuales.',
          'Algunas unidades educativas no tenían internet.',
          'Hubo clases por radio en zonas rurales.',
        ],
        'Compararlas así es una opinión que habría que demostrar.',
      ],
      [
        he,
        'Según el SENAMHI, en enero llovió más que el promedio.',
        [
          'El SENAMHI siempre se equivoca.',
          'Las lluvias de enero fueron un castigo.',
          'Enero es el mes más triste del año.',
        ],
        'Dice la fuente y el dato: se puede verificar.',
      ],
      [
        op,
        'Los jóvenes de hoy leen menos porque son flojos.',
        [
          'La biblioteca municipal abre de lunes a viernes.',
          'La feria del libro se hace cada año en La Paz.',
          'El préstamo de libros es gratuito.',
        ],
        'Atribuir la causa a ser «flojos» es una opinión sin prueba.',
      ],
    ],
  },
)

const REFRANES = deBanco(
  'lec-refran',
  'Refranes y dichos',
  'infiere',
  'Un refrán no se lee al pie de la letra: piensa en qué situación de la vida se diría.',
  {
    a: [
      [
        '«Más vale prevenir que lamentar.» ¿Qué quiere decir?',
        'Es mejor tomar cuidados antes de que pase algo malo.',
        [
          'Es mejor lamentarse en voz alta.',
          'Hay que esperar a ver qué pasa.',
          'Prevenir cuesta mucha plata.',
        ],
        'Cuidarse antes evita sufrir después.',
      ],
      [
        '«Al que madruga, Dios lo ayuda.» ¿Qué quiere decir?',
        'Quien empieza temprano y con esfuerzo logra más.',
        [
          'Hay que dormir poco.',
          'Solo los que rezan tienen suerte.',
          'Levantarse temprano da sueño.',
        ],
        'Habla de ser diligente, de empezar a tiempo.',
      ],
      [
        '«No hay mal que por bien no venga.» ¿Qué quiere decir?',
        'De algo malo puede salir algo bueno.',
        [
          'Todo lo malo es culpa nuestra.',
          'Siempre pasa lo peor.',
          'El bien y el mal son iguales.',
        ],
        'Aun en lo malo puede haber una ventaja.',
      ],
      [
        '«Dime con quién andas y te diré quién eres.» ¿Qué quiere decir?',
        'Las amistades muestran cómo es una persona.',
        [
          'Hay que caminar acompañado.',
          'Es malo tener amigos.',
          'Hay que decir siempre a dónde vas.',
        ],
        'Nos parecemos a la gente con la que nos juntamos.',
      ],
      [
        '«Camarón que se duerme se lo lleva la corriente.» ¿Qué quiere decir?',
        'Si te descuidas, pierdes oportunidades.',
        ['Los camarones duermen en el río.', 'Hay que nadar con cuidado.', 'Dormir es peligroso.'],
        'El que no está atento se queda atrás.',
      ],
      [
        '«En boca cerrada no entran moscas.» ¿Qué quiere decir?',
        'A veces es mejor callar que hablar de más.',
        [
          'Hay que comer con la boca cerrada.',
          'Las moscas son peligrosas.',
          'Nunca hay que hablar.',
        ],
        'Hablar sin pensar puede meterte en problemas.',
      ],
      [
        '«Poco a poco se anda lejos.» ¿Qué quiere decir?',
        'Con constancia, aunque sea despacio, se llega a la meta.',
        [
          'Caminar despacio cansa más.',
          'Es mejor no salir de casa.',
          'Las metas lejanas no se cumplen.',
        ],
        'Pasos pequeños y seguidos llevan lejos.',
      ],
      [
        '«A caballo regalado no se le mira el diente.» ¿Qué quiere decir?',
        'Un regalo se agradece sin buscarle defectos.',
        [
          'Hay que revisar los dientes de los caballos.',
          'Los regalos siempre son malos.',
          'No hay que aceptar regalos.',
        ],
        'Lo que nos regalan no se critica.',
      ],
      [
        '«Ojos que no ven, corazón que no siente.» ¿Qué quiere decir?',
        'Lo que no sabemos no nos hace sufrir.',
        [
          'Hay que ir al oculista.',
          'Las personas ciegas no sienten.',
          'Mirar mucho cansa el corazón.',
        ],
        'Lo que ignoramos no nos duele.',
      ],
    ],
    b: [
      [
        '«Del dicho al hecho hay mucho trecho.» ¿Qué quiere decir?',
        'Es más fácil prometer algo que cumplirlo.',
        [
          'Los caminos largos cansan.',
          'Hay que hablar mucho para lograr algo.',
          'Las promesas siempre se cumplen.',
        ],
        'Decir es fácil; hacer cuesta.',
      ],
      [
        '«Cría cuervos y te sacarán los ojos.» ¿Qué quiere decir?',
        'Quien ayuda a gente desagradecida puede salir perjudicado.',
        [
          'Los cuervos son animales peligrosos.',
          'No hay que tener mascotas.',
          'Hay que cuidar la vista.',
        ],
        'Habla de la ingratitud.',
      ],
      [
        '«Quien mucho abarca, poco aprieta.» ¿Qué quiere decir?',
        'Si haces demasiadas cosas a la vez, ninguna sale bien.',
        ['Hay que abrazar fuerte.', 'Tener mucho es bueno.', 'Los fuertes logran todo.'],
        'Mejor pocas cosas bien hechas.',
      ],
      [
        '«No por mucho madrugar amanece más temprano.» ¿Qué quiere decir?',
        'Apurarse no hace que las cosas lleguen antes de su tiempo.',
        [
          'Hay que levantarse tarde.',
          'El sol sale cuando uno despierta.',
          'Madrugar es inútil siempre.',
        ],
        'Cada cosa tiene su momento.',
      ],
      [
        '«Agua que no has de beber, déjala correr.» ¿Qué quiere decir?',
        'No te metas en lo que no te interesa o no te conviene.',
        ['Hay que ahorrar agua.', 'El agua del río no se bebe.', 'Hay que beber mucha agua.'],
        'Deja pasar lo que no es para ti.',
      ],
      [
        '«Más vale pájaro en mano que cien volando.» ¿Qué quiere decir?',
        'Es mejor algo seguro que mucho incierto.',
        ['Hay que cazar pájaros.', 'Cien es más que uno.', 'Los pájaros vuelan lejos.'],
        'Lo seguro vale más que lo que quizá llegue.',
      ],
      [
        '«El que calla otorga.» ¿Qué quiere decir?',
        'Quedarse callado puede tomarse como estar de acuerdo.',
        ['El silencio es siempre bueno.', 'Callar es regalar algo.', 'Nadie debe hablar en clase.'],
        'No decir nada se entiende como aceptar.',
      ],
      [
        '«Hecha la ley, hecha la trampa.» ¿Qué quiere decir?',
        'Siempre hay quien busca cómo burlar una norma.',
        ['Las leyes son trampas.', 'No hay que hacer leyes.', 'Quien hace la ley es tramposo.'],
        'Critica a quienes buscan vacíos en las normas.',
      ],
      [
        '«Cuando el río suena, piedras trae.» ¿Qué quiere decir?',
        'Si se habla mucho de algo, probablemente tenga algo de cierto.',
        ['Los ríos hacen ruido.', 'Las piedras vienen del río.', 'Los rumores siempre son falsos.'],
        'Un rumor insistente suele tener una base. Aun así, conviene verificar.',
      ],
    ],
  },
)

const FIGURAS = deBanco(
  'lec-figura',
  'Figuras literarias',
  'infiere',
  'Símil compara con «como»; metáfora compara sin «como»; personificación da acciones humanas a cosas; hipérbole exagera.',
  {
    a: [
      [
        '«Tus ojos brillan como estrellas.» ¿Qué figura es?',
        'Símil (comparación)',
        ['Metáfora', 'Hipérbole', 'Personificación'],
        'Compara usando «como»: es un símil.',
      ],
      [
        '«Te lo dije un millón de veces.» ¿Qué figura es?',
        'Hipérbole (exageración)',
        ['Símil (comparación)', 'Metáfora', 'Personificación'],
        'Nadie lo dijo un millón de veces: exagera.',
      ],
      [
        '«El viento susurraba entre los eucaliptos.» ¿Qué figura es?',
        'Personificación',
        ['Símil (comparación)', 'Hipérbole (exageración)', 'Onomatopeya'],
        'Susurrar es de personas: se personifica el viento.',
      ],
      [
        '«Tus dientes son perlas.» ¿Qué figura es?',
        'Metáfora',
        ['Símil (comparación)', 'Hipérbole (exageración)', 'Onomatopeya'],
        'Dice que los dientes son perlas, sin «como»: metáfora.',
      ],
      [
        '«¡Pum! La puerta se cerró de golpe.» ¿Qué figura es?',
        'Onomatopeya',
        ['Metáfora', 'Personificación', 'Símil (comparación)'],
        '«Pum» imita un sonido: onomatopeya.',
      ],
      [
        '«Tengo tanta hambre que me comería una vaca.» ¿Qué figura es?',
        'Hipérbole (exageración)',
        ['Metáfora', 'Símil (comparación)', 'Personificación'],
        'Exagera el hambre: hipérbole.',
      ],
      [
        '«La luna nos miraba desde el cielo.» ¿Qué figura es?',
        'Personificación',
        ['Metáfora', 'Hipérbole (exageración)', 'Onomatopeya'],
        'Mirar es acción humana: personificación.',
      ],
      [
        '«Es fuerte como un toro.» ¿Qué figura es?',
        'Símil (comparación)',
        ['Metáfora', 'Personificación', 'Onomatopeya'],
        'Compara con «como»: símil.',
      ],
      [
        '«El perro hacía guau, guau toda la noche.» ¿Qué figura es?',
        'Onomatopeya',
        ['Hipérbole (exageración)', 'Personificación', 'Metáfora'],
        '«Guau» imita el ladrido.',
      ],
    ],
    b: [
      [
        '«Las nubes, algodón del cielo, cubrían el Illimani.» ¿Qué figura es?',
        'Metáfora',
        ['Símil (comparación)', 'Hipérbole (exageración)', 'Anáfora'],
        'Llama «algodón» a las nubes sin «como»: metáfora.',
      ],
      [
        '«Verde que te quiero verde. Verde viento. Verdes ramas.» ¿Qué figura se repite?',
        'Anáfora (repetición)',
        ['Hipérbole (exageración)', 'Símil (comparación)', 'Antítesis'],
        'Repite la misma palabra al inicio: anáfora.',
      ],
      [
        '«Es tan corto el amor y tan largo el olvido.» ¿Qué figura es?',
        'Antítesis (oposición)',
        ['Anáfora (repetición)', 'Onomatopeya', 'Personificación'],
        'Opone corto y largo, amor y olvido: antítesis.',
      ],
      [
        '«La ciudad dormía bajo la niebla.» ¿Qué figura es?',
        'Personificación',
        ['Antítesis (oposición)', 'Símil (comparación)', 'Hipérbole (exageración)'],
        'Dormir es de seres vivos: se personifica la ciudad.',
      ],
      [
        '«Lloró ríos de lágrimas.» ¿Qué figura es?',
        'Hipérbole (exageración)',
        ['Metáfora', 'Anáfora (repetición)', 'Antítesis (oposición)'],
        'Exagera la cantidad de lágrimas.',
      ],
      [
        '«Su voz era un trueno en la asamblea.» ¿Qué figura es?',
        'Metáfora',
        ['Símil (comparación)', 'Onomatopeya', 'Anáfora (repetición)'],
        'Dice que la voz ERA un trueno, sin «como».',
      ],
      [
        '«Cada día, cada hora, cada minuto te espero.» ¿Qué figura es?',
        'Anáfora (repetición)',
        ['Hipérbole (exageración)', 'Antítesis (oposición)', 'Metáfora'],
        'Repite «cada» al inicio de cada parte.',
      ],
      [
        '«Ardía en la nieve del olvido.» ¿Qué figura opone dos ideas?',
        'Antítesis (oposición)',
        ['Símil (comparación)', 'Onomatopeya', 'Personificación'],
        'Arder y nieve se oponen.',
      ],
      [
        '«Corría ligero como el viento del altiplano.» ¿Qué figura es?',
        'Símil (comparación)',
        ['Metáfora', 'Anáfora (repetición)', 'Hipérbole (exageración)'],
        'Compara con «como»: símil.',
      ],
    ],
  },
)

// [buena, [trampas]] para que la entrada quede [texto, buena, [trampas], como].
const tipoOps = (buena, ...otras) => [buena, otras]
const TIPO = deBanco(
  'lec-tipo',
  '¿Qué tipo de texto es?',
  'infiere',
  'Mira la forma y para qué sirve: ¿cuenta lo que pasó, da pasos, expresa sentimientos, opina, vende?',
  {
    a: [
      [
        'Ingredientes: 2 tazas de harina, 1 huevo, sal. Paso 1: mezcla la harina con la sal. Paso 2: agrega el huevo y amasa diez minutos.',
        ...tipoOps('Receta (instructivo)', 'Poema', 'Noticia', 'Carta'),
        'Ingredientes y pasos numerados: una receta.',
      ],
      [
        'Cochabamba, 3 de mayo. Querida abuelita: te escribo para contarte que ya aprobé el primer trimestre. Te extraño mucho. Un abrazo, Lucía.',
        ...tipoOps('Carta', 'Aviso', 'Leyenda', 'Noticia'),
        'Lugar, fecha, saludo y despedida: una carta.',
      ],
      [
        'Se perdió un perrito café con collar rojo en la zona Villa Fátima. Responde al nombre de Toby. Si lo ves, avisa a la familia Quispe, casa 12.',
        ...tipoOps('Aviso', 'Biografía', 'Poema', 'Receta (instructivo)'),
        'Es un mensaje breve para informar algo a mucha gente: un aviso.',
      ],
      [
        'Cuentan los abuelos que hace mucho tiempo el Illimani y el Mururata eran hermanos, y que por celos uno le cortó la cabeza al otro. Por eso el Mururata no tiene punta.',
        ...tipoOps('Leyenda', 'Noticia', 'Texto científico', 'Carta'),
        '«Cuentan los abuelos» y explica algo de la naturaleza con un relato tradicional: leyenda.',
      ],
      [
        'El Concejo Municipal aprobó ayer la ampliación del horario de la biblioteca. Desde el lunes atenderá de 8:00 a 20:00, informó su directora.',
        ...tipoOps('Noticia', 'Leyenda', 'Poema', 'Artículo de opinión'),
        'Cuenta un hecho reciente, con fecha y fuente: noticia.',
      ],
      [
        'Mi pueblo tiene un río que canta, / un cerro que guarda mis sueños / y una plaza donde el viento / juega con los niños pequeños.',
        ...tipoOps('Poema', 'Aviso', 'Receta (instructivo)', 'Noticia'),
        'Versos con ritmo y sentimientos: poema.',
      ],
      [
        '¡Llegó la nueva mochila Andina! Más resistente, más liviana. ¡Pídela hoy y llévate un estuche de regalo!',
        ...tipoOps('Afiche publicitario', 'Carta', 'Leyenda', 'Biografía'),
        'Busca que compres algo: publicidad.',
      ],
      [
        'Juana Azurduy nació en Chuquisaca en 1780. Luchó en la guerra de independencia y llegó a ser teniente coronel. Murió en 1862.',
        ...tipoOps('Biografía', 'Poema', 'Aviso', 'Leyenda'),
        'Cuenta la vida de una persona real con fechas: biografía.',
      ],
      [
        'El corazón es un músculo que bombea la sangre por todo el cuerpo. Tiene cuatro cavidades: dos aurículas y dos ventrículos.',
        ...tipoOps('Texto científico', 'Carta', 'Afiche publicitario', 'Leyenda'),
        'Explica cómo es algo de la naturaleza con datos: texto científico.',
      ],
    ],
    b: [
      [
        'Creo que el colegio debería tener un huerto. Primero, aprenderíamos de dónde viene lo que comemos. Además, el recreo sería más sano. Algunos dirán que no hay espacio, pero bastan unas macetas.',
        ...tipoOps('Artículo de opinión', 'Noticia', 'Biografía', 'Texto científico'),
        'Da una postura y razones para convencer: artículo de opinión.',
      ],
      [
        'La fotosíntesis es el proceso por el cual las plantas transforman la luz, el agua y el dióxido de carbono en glucosa y oxígeno. Ocurre en los cloroplastos.',
        ...tipoOps('Texto científico', 'Artículo de opinión', 'Leyenda', 'Afiche publicitario'),
        'Explica un proceso con vocabulario técnico: texto científico.',
      ],
      [
        'ORURO. Más de 40 conjuntos participaron este sábado en la entrada del Carnaval, declarado Obra Maestra del Patrimonio Oral e Intangible de la Humanidad por la UNESCO en 2001.',
        ...tipoOps('Noticia', 'Biografía', 'Poema', 'Artículo de opinión'),
        'Hecho reciente, lugar y dato verificable: noticia.',
      ],
      [
        'Nadie me dijo que la ciudad / tenía tantas calles sin nombre, / ni que el frío de agosto / se metía hasta en el hombre.',
        ...tipoOps('Poema', 'Texto científico', 'Noticia', 'Artículo de opinión'),
        'Versos, rima y emoción: poema.',
      ],
      [
        'Dicen que en las noches de luna, en la laguna Colorada, se ve a una mujer de rojo que llora por su amado, y que por sus lágrimas el agua tomó ese color.',
        ...tipoOps('Leyenda', 'Texto científico', 'Noticia', 'Biografía'),
        'Relato tradicional que explica algo real con elementos fantásticos: leyenda. (El color real se debe a algas y minerales.)',
      ],
      [
        'Señor director: los estudiantes de 5.° B solicitamos el uso del patio el viernes 14 para organizar la feria de ciencias. Agradecemos su atención.',
        ...tipoOps('Carta', 'Aviso', 'Artículo de opinión', 'Noticia'),
        'Va dirigido a una persona y pide algo con formalidad: carta (solicitud).',
      ],
      [
        'Tiwanaku fue un centro político y religioso que floreció entre los años 500 y 1000 d. C. Su influencia llegó al norte de Chile y al sur del Perú.',
        ...tipoOps('Texto científico', 'Leyenda', 'Afiche publicitario', 'Poema'),
        'Texto expositivo con datos históricos. Entre las opciones, el que informa con datos es el científico.',
      ],
      [
        'Gabriel René Moreno nació en Santa Cruz en 1836. Fue historiador y bibliógrafo, y vivió gran parte de su vida en Chile, donde escribió sobre la historia de Bolivia.',
        ...tipoOps('Biografía', 'Leyenda', 'Noticia', 'Poema'),
        'Datos de la vida de una persona en orden: biografía.',
      ],
      [
        'Quien diga que el litio es la solución mágica se equivoca. Sin industria propia, solo exportaremos materia prima, como pasó con la plata y el estaño.',
        ...tipoOps('Artículo de opinión', 'Texto científico', 'Noticia', 'Carta'),
        'Defiende una postura y critica otra: opinión.',
      ],
    ],
  },
  { pregunta: '¿Qué tipo de texto es?', titulo: 'Lee el fragmento' },
)
const PROPOSITOS = ['Informar', 'Convencer', 'Entretener', 'Enseñar a hacer algo']
const prop = (texto, buena, como) => [texto, buena, PROPOSITOS.filter((x) => x !== buena), como]
const PROPOSITO = deBanco(
  'lec-proposito',
  '¿Para qué se escribió?',
  'evalua',
  'Pregúntate qué quiere el autor que hagas después de leer: ¿saber algo, cambiar de idea, divertirte o hacer algo paso a paso?',
  {
    a: [
      prop(
        'Para lavarte bien las manos: mójalas, pon jabón, frota 20 segundos entre los dedos y enjuaga.',
        'Enseñar a hacer algo',
        'Da pasos para que los sigas.',
      ),
      prop(
        'Un zorro quiso engañar a un cóndor para subir al cielo, pero el cóndor lo dejó caer y el zorro terminó en el suelo, lleno de chichones.',
        'Entretener',
        'Es un cuento para disfrutar.',
      ),
      prop(
        '¡No botes basura al río! El río es de todos. Si lo ensucias hoy, mañana no tendremos agua limpia.',
        'Convencer',
        'Quiere que cambies lo que haces.',
      ),
      prop(
        'La vicuña vive por encima de los 3500 metros y su lana es una de las más finas del mundo.',
        'Informar',
        'Da datos para que sepas algo.',
      ),
      prop(
        'Ven a la feria del libro: hay descuentos y cuentacuentos. ¡Te va a encantar, no te la pierdas!',
        'Convencer',
        'Busca que vayas: convence.',
      ),
      prop(
        'Para armar el barrilete: cruza las dos varillas, átalas al centro, pega el papel y amarra la cola.',
        'Enseñar a hacer algo',
        'Son instrucciones.',
      ),
      prop(
        'Mañana no habrá clases por el feriado departamental, informó la Dirección Distrital.',
        'Informar',
        'Comunica un dato.',
      ),
      prop(
        'Había una vez una llama que quería ser cantante. Cada mañana practicaba en el cerro, y las ovejas se tapaban las orejas.',
        'Entretener',
        'Es un relato divertido.',
      ),
      prop(
        'El queso de Paracaya se produce en Cochabamba con leche de vaca.',
        'Informar',
        'Da un dato.',
      ),
    ],
    b: [
      prop(
        'Si cada familia separa sus residuos, el relleno sanitario durará años más. Separar no cuesta nada; no hacerlo nos cuesta a todos.',
        'Convencer',
        'Da razones para que cambies tu conducta.',
      ),
      prop(
        'El Índice de Desarrollo Humano combina tres medidas: esperanza de vida, años de estudio e ingreso por persona.',
        'Informar',
        'Explica un concepto con datos.',
      ),
      prop(
        'Para calcular el área de un triángulo, multiplica la base por la altura y divide entre dos. Por ejemplo: base 6, altura 4, área 12.',
        'Enseñar a hacer algo',
        'Explica un procedimiento con un ejemplo.',
      ),
      prop(
        'Aquella noche, el viejo minero bajó al socavón con su lámpara. Lo que encontró en la última galería todavía le hace temblar la voz cuando lo cuenta.',
        'Entretener',
        'Crea intriga para que sigas leyendo.',
      ),
      prop(
        'No es cierto que «la tecnología nos aísla». Bien usada, nos conecta con familia lejana y con información que antes no teníamos.',
        'Convencer',
        'Discute una idea y defiende otra.',
      ),
      prop(
        'Según el INE, la población urbana de Bolivia superó a la rural a fines del siglo XX.',
        'Informar',
        'Da un dato con su fuente.',
      ),
      prop(
        'Antes de la entrevista: investiga la empresa, prepara dos preguntas y llega diez minutos antes.',
        'Enseñar a hacer algo',
        'Da pasos a seguir.',
      ),
      prop(
        'El cuento del Tío de la mina pasa de generación en generación entre los mineros de Potosí, que cada viernes le dejan coca y alcohol.',
        'Informar',
        'Describe una costumbre, sin buscar convencer.',
      ),
      prop(
        'Votar informado es la mejor forma de cuidar la democracia. Lee las propuestas antes de decidir: tu voto vale.',
        'Convencer',
        'Busca que hagas algo concreto.',
      ),
    ],
  },
  { pregunta: '¿Para qué se escribió este texto?', titulo: 'Lee el texto' },
)

const IDEA = deBanco(
  'lec-idea',
  'La idea principal',
  'infiere',
  'La idea principal resume TODO el párrafo. Un detalle habla solo de una parte.',
  {
    a: [
      [
        'El agua del lago Poopó fue disminuyendo durante años. La sequía, el calor y el uso del agua de los ríos para la minería y los cultivos hicieron que en 2015 casi desapareciera.',
        'Varias causas secaron casi por completo el lago Poopó.',
        ['El lago Poopó está en Oruro.', 'La minería usa agua.', 'En 2015 hizo calor.'],
        'Todo el párrafo explica por qué se secó el lago.',
      ],
      [
        'El recreo no es tiempo perdido. Al jugar y moverse, el cerebro descansa y luego aprende mejor. Además, en el recreo se hacen amigos y se aprende a convivir.',
        'El recreo ayuda a aprender y a convivir.',
        ['En el recreo se juega.', 'Hay que hacer amigos.', 'El cerebro necesita dormir.'],
        'Las otras son detalles; esta resume todo.',
      ],
      [
        'Las abejas llevan el polen de flor en flor. Gracias a eso, muchas plantas dan frutos. Sin abejas, habría menos manzanas, tomates y almendras.',
        'Las abejas son necesarias para que muchas plantas den frutos.',
        [
          'Las abejas hacen miel.',
          'Las manzanas tienen semillas.',
          'Hay flores de muchos colores.',
        ],
        'Se habla de cómo las abejas ayudan a producir frutos.',
      ],
      [
        'Caminar 30 minutos al día fortalece el corazón, mejora el ánimo y ayuda a dormir mejor. No hace falta ir a un gimnasio ni gastar plata.',
        'Caminar a diario trae muchos beneficios para la salud.',
        ['El gimnasio es caro.', 'Dormir es importante.', 'El corazón es un músculo.'],
        'Todo el texto habla de los beneficios de caminar.',
      ],
      [
        'En la feria de la 16 de Julio, en El Alto, se vende casi de todo: ropa, repuestos, animales, comida y antigüedades. Es una de las ferias más grandes de Sudamérica.',
        'La feria de la 16 de Julio es enorme y tiene de todo.',
        ['En la feria venden comida.', 'El Alto está en La Paz.', 'Hay repuestos de autos.'],
        'La idea que reúne todo es lo grande y variada que es la feria.',
      ],
      [
        'Leer antes de dormir ayuda a relajarse. También aumenta el vocabulario y la imaginación. Por eso, muchos maestros recomiendan leer al menos diez minutos cada noche.',
        'Leer cada noche tiene varios beneficios.',
        ['Los maestros dan tareas.', 'Hay que dormir temprano.', 'La imaginación es buena.'],
        'Resume los beneficios y la recomendación.',
      ],
      [
        'Las llamas sirven para mucho en el altiplano: dan lana para tejer, carne para comer, cargan productos y su estiércol se usa como abono y combustible.',
        'La llama es muy útil para la vida en el altiplano.',
        [
          'La lana de llama es abrigada.',
          'Las llamas cargan cosas.',
          'El abono sirve para las plantas.',
        ],
        'Junta todos los usos de la llama.',
      ],
      [
        'Muchos accidentes de tránsito pasan porque el conductor mira el celular. Bastan dos segundos sin mirar el camino para chocar. Por eso está prohibido usar el celular al manejar.',
        'Usar el celular al manejar causa accidentes y por eso está prohibido.',
        [
          'Los choques son peligrosos.',
          'Dos segundos es poco tiempo.',
          'Los conductores tienen celular.',
        ],
        'Esa idea reúne la causa y la norma.',
      ],
      [
        'La quinua se cultiva en el altiplano desde hace miles de años. Resiste el frío y la sequía, y es muy nutritiva. Hoy se exporta a muchos países.',
        'La quinua es un cultivo antiguo, resistente y nutritivo que hoy se exporta.',
        ['La quinua resiste el frío.', 'El altiplano es frío.', 'Bolivia exporta productos.'],
        'Es la que abarca todo el párrafo.',
      ],
    ],
    b: [
      [
        'La deforestación en la Amazonía no solo elimina árboles. Cambia el régimen de lluvias, aumenta la erosión del suelo, pone en riesgo a especies que solo viven allí y afecta a los pueblos indígenas que dependen del bosque.',
        'La deforestación amazónica tiene efectos que van mucho más allá de perder árboles.',
        [
          'La Amazonía tiene especies únicas.',
          'Los pueblos indígenas viven en el bosque.',
          'La erosión daña el suelo.',
        ],
        'El párrafo enumera muchos efectos: esa es la idea que los reúne.',
      ],
      [
        'Durante la Colonia, la plata de Potosí financió buena parte de la economía europea. Sin embargo, la riqueza no se quedó en la ciudad: la mita obligaba a miles de indígenas a trabajar en condiciones que causaron enormes pérdidas de vidas.',
        'La plata de Potosí enriqueció a Europa a costa de la vida de los trabajadores indígenas.',
        ['Potosí tenía plata.', 'La mita era un trabajo.', 'Europa tenía una economía.'],
        'Une las dos partes: riqueza para afuera y sufrimiento adentro.',
      ],
      [
        'Las noticias falsas se difunden más rápido que las verdaderas porque suelen provocar emociones fuertes: miedo, enojo o sorpresa. Quien las comparte rara vez verifica la fuente.',
        'Las noticias falsas se esparcen rápido porque despiertan emociones y no se verifican.',
        [
          'El miedo es una emoción.',
          'Las noticias verdaderas existen.',
          'Hay que compartir noticias.',
        ],
        'Explica el porqué de la rapidez: esa es la idea principal.',
      ],
      [
        'El teleférico de La Paz redujo los tiempos de viaje, bajó la contaminación de los minibuses y se volvió atractivo turístico. Sin embargo, su mantenimiento es costoso y su tarifa todavía es alta para algunas familias.',
        'El teleférico trajo beneficios, pero también tiene costos y límites.',
        ['El teleférico es turístico.', 'Los minibuses contaminan.', 'La tarifa es alta.'],
        'El párrafo pesa ventajas y desventajas.',
      ],
      [
        'El sueño no es solo descanso. Mientras dormimos, el cerebro ordena lo aprendido en el día y elimina sustancias de desecho. Por eso, desvelarse antes de un examen suele empeorar el rendimiento.',
        'Dormir es clave para aprender, por eso desvelarse antes de un examen perjudica.',
        ['El cerebro elimina desechos.', 'Los exámenes son difíciles.', 'Dormir es descansar.'],
        'Une la función del sueño con la consecuencia.',
      ],
      [
        'El litio es esencial para las baterías de celulares y autos eléctricos. Bolivia tiene grandes reservas, pero extraerlo requiere mucha agua en una zona árida y una tecnología que el país todavía está desarrollando.',
        'Bolivia tiene mucho litio, pero aprovecharlo enfrenta desafíos de agua y tecnología.',
        [
          'El litio sirve para baterías.',
          'Uyuni es una zona árida.',
          'Los autos eléctricos son modernos.',
        ],
        'Une la riqueza con los desafíos.',
      ],
      [
        'Aprender un idioma originario no es solo aprender palabras: es acceder a otra forma de ver el mundo. En aymara, por ejemplo, el pasado está «delante» porque se conoce, y el futuro «detrás» porque no se ve.',
        'Un idioma originario transmite una forma propia de entender el mundo.',
        ['El aymara tiene palabras.', 'El futuro no se ve.', 'Hay que aprender idiomas.'],
        'El ejemplo del aymara sirve para sostener esa idea.',
      ],
      [
        'Los microplásticos ya se encontraron en el agua potable, en la sal de mesa y hasta en la sangre humana. Todavía se estudia su efecto en la salud, pero los científicos piden reducir el uso de plásticos de un solo uso.',
        'Los microplásticos están en todas partes y, por precaución, se pide reducir el plástico.',
        ['La sal tiene minerales.', 'Los científicos estudian.', 'El agua potable se bebe.'],
        'Resume el problema y la recomendación.',
      ],
      [
        'La Guerra del Chaco (1932-1935) dejó miles de muertos, pero también cambió al país: los soldados de distintas regiones se conocieron y surgió una nueva conciencia nacional que influyó en la Revolución de 1952.',
        'La Guerra del Chaco fue trágica, pero transformó la conciencia nacional.',
        ['La guerra duró tres años.', 'Hubo una revolución en 1952.', 'Los soldados viajaron.'],
        'Une la tragedia con el cambio que provocó.',
      ],
    ],
  },
  { pregunta: '¿Cuál es la idea principal?', titulo: 'Lee el párrafo' },
)

const TITULO = deBanco(
  'lec-titulo',
  'Ponle un título',
  'infiere',
  'Un buen título habla de todo el texto, no de un solo detalle, y no dice algo que el texto no dice.',
  {
    a: [
      [
        'Cada 2 de noviembre, las familias arman una mesa con t’antawawas, frutas y la comida favorita de sus difuntos. Creen que ese día las almas vuelven a visitarlas.',
        'Todos Santos: la visita de las almas',
        ['Cómo hornear pan', 'Las frutas de noviembre', 'La comida más rica de Bolivia'],
        'Habla de la costumbre de Todos Santos.',
      ],
      [
        'El cóndor andino puede volar horas sin mover las alas, aprovechando las corrientes de aire. Con más de tres metros de alas abiertas, es una de las aves voladoras más grandes del mundo.',
        'El cóndor: gigante de los Andes',
        ['Las corrientes de aire', 'Aves de la ciudad', 'Cómo vuelan los aviones'],
        'Todo el texto es sobre el cóndor.',
      ],
      [
        'Para cuidar el agua en casa: cierra la llave al cepillarte, junta el agua de lluvia para regar y arregla los grifos que gotean.',
        'Tres formas de cuidar el agua en casa',
        ['La lluvia en el altiplano', 'Cómo cepillarse', 'El grifo de mi casa'],
        'El texto da consejos para ahorrar agua.',
      ],
      [
        'Los estudiantes del 2.° A sembraron un huerto en el patio. Ahora cosechan lechugas y rábanos que se usan en el desayuno escolar.',
        'Un huerto escolar que alimenta',
        ['Las lechugas son verdes', 'El patio del colegio', 'Los rábanos son rojos'],
        'Resume la historia del huerto y su uso.',
      ],
      [
        'La salteña llegó desde Salta, en Argentina, con una familia que vivió en Potosí. Con los años se volvió parte de la mañana boliviana, con jugo y un toque dulce.',
        'El origen de la salteña',
        ['La familia de Potosí', 'Argentina y sus provincias', 'El desayuno de mi abuela'],
        'Explica de dónde viene la salteña.',
      ],
      [
        'En la Chiquitania hay iglesias de madera construidas hace casi 300 años por indígenas y misioneros. Hoy son Patrimonio de la Humanidad y cada dos años acogen un festival de música barroca.',
        'Las misiones de la Chiquitania: historia y música',
        ['La madera de los árboles', 'Los festivales del mundo', 'Iglesias de La Paz'],
        'Reúne la historia de las iglesias y el festival.',
      ],
      [
        'Si una persona se desmaya, acuéstala boca arriba, levántale las piernas y afloja su ropa. Si no despierta en un minuto, llama a emergencias.',
        'Qué hacer si alguien se desmaya',
        ['Las piernas del cuerpo', 'Ropa cómoda para el verano', 'Por qué dormimos'],
        'Son instrucciones de primeros auxilios.',
      ],
      [
        'El Salar de Uyuni es tan plano que, cuando llueve, se convierte en un espejo gigante. Los turistas llegan de todo el mundo a tomar fotos en las que el cielo parece estar en el suelo.',
        'Uyuni, el espejo del cielo',
        ['La lluvia en Bolivia', 'Cómo tomar fotos', 'Turistas en el mundo'],
        'Habla del efecto espejo del salar.',
      ],
    ],
    b: [
      [
        'En 2000, la ciudad de Cochabamba se movilizó contra la privatización del agua y el aumento de las tarifas. Tras semanas de protestas, el contrato con la empresa extranjera fue anulado.',
        'La Guerra del Agua de Cochabamba',
        ['Las tarifas de luz', 'Empresas extranjeras en América', 'El clima de Cochabamba'],
        'Resume el conflicto y su resultado.',
      ],
      [
        'Los celulares guardan nuestra ubicación, contactos, fotos y búsquedas. Muchas aplicaciones gratuitas ganan dinero vendiendo esos datos a empresas de publicidad.',
        'Lo gratis también se paga: tus datos',
        ['Cómo sacar buenas fotos', 'La historia del celular', 'Las mejores aplicaciones'],
        'La idea es que las apps cobran con datos.',
      ],
      [
        'Las vacunas entrenan al sistema inmunológico mostrándole una parte inofensiva del microbio. Así, si un día llega el microbio real, el cuerpo ya sabe cómo defenderse.',
        'Cómo nos protegen las vacunas',
        ['Los microbios peligrosos', 'El cuerpo humano', 'Historia de la medicina'],
        'Explica el funcionamiento de las vacunas.',
      ],
      [
        'Hasta los años 80, el estaño fue el principal producto de exportación de Bolivia. La caída de su precio en 1985 dejó sin empleo a miles de mineros, que migraron a El Alto, al Chapare y a otras ciudades.',
        'La caída del estaño y la migración minera',
        ['Los precios en el mundo', 'Cómo se extrae el estaño', 'Las ciudades de Bolivia'],
        'Une la crisis del estaño con sus consecuencias.',
      ],
      [
        'Algunos estudios muestran que quienes escriben a mano recuerdan mejor que quienes teclean, porque al escribir resumen con sus palabras en lugar de copiar todo.',
        'Escribir a mano ayuda a recordar',
        ['Los teclados modernos', 'Cómo copiar más rápido', 'Los cuadernos del colegio'],
        'Esa es la conclusión del texto.',
      ],
      [
        'El Parque Madidi tiene más especies de aves que muchos países enteros. En un solo viaje, un investigador puede pasar de nieves eternas a selva tropical.',
        'Madidi: un parque con todos los climas y una enorme biodiversidad',
        ['Las aves de América', 'Viajes de investigación', 'La nieve de los Andes'],
        'Recoge la diversidad del parque.',
      ],
      [
        'Las abuelas tejedoras de Jalq’a no copian diseños: cada tejido cuenta su propio sueño, con animales fantásticos que salen de la tradición oral de su pueblo.',
        'Los tejidos Jalq’a: sueños que se tejen',
        ['Cómo tejer una chompa', 'Animales del campo', 'La lana de oveja'],
        'Habla del sentido de los tejidos Jalq’a.',
      ],
      [
        'Una encuesta en redes dice que «el 90 % prefiere clases virtuales», pero respondieron solo 20 seguidores de una página que vende cursos en línea.',
        'Una encuesta que no representa a todos',
        ['Las clases virtuales son mejores', 'Cómo vender cursos', 'El 90 % de los estudiantes'],
        'El texto critica la encuesta; los otros títulos dicen algo que el texto no afirma.',
      ],
    ],
  },
  { pregunta: '¿Qué título le queda mejor?', titulo: 'Lee el texto' },
)

const CONCLUSION = deBanco(
  'lec-conclusion',
  '¿Qué se puede concluir?',
  'evalua',
  'Una buena conclusión sale de los datos del texto. Cuidado con las que exageran o dicen algo que no está.',
  {
    a: [
      [
        'En el curso, 25 de 30 estudiantes llegan caminando al colegio y 5 en minibús.',
        'La mayoría del curso vive cerca del colegio.',
        ['Nadie del curso tiene auto.', 'El minibús es caro.', 'A todos les gusta caminar.'],
        'Si casi todos caminan, lo razonable es que viven cerca. Lo demás no se sabe.',
      ],
      [
        'Desde que la tienda escolar dejó de vender gaseosas, se compran más refrescos de linaza y de durazno.',
        'Al no haber gaseosas, los estudiantes eligen otros refrescos.',
        [
          'Las gaseosas están prohibidas en Bolivia.',
          'A todos les encanta la linaza.',
          'La tienda gana más plata.',
        ],
        'Es lo único que se sigue del texto.',
      ],
      [
        'Las plantas regadas cada día crecieron 12 cm; las que se regaron una vez por semana, 4 cm.',
        'En esta prueba, regar más seguido ayudó a crecer más.',
        [
          'Regar demasiado nunca hace daño.',
          'Todas las plantas necesitan agua cada día.',
          'Las plantas crecen 12 cm siempre.',
        ],
        'Se concluye solo sobre esta prueba; generalizar a «todas» es exagerar.',
      ],
      [
        'Juan sacó 45 en el primer examen, 60 en el segundo y 72 en el tercero.',
        'Las notas de Juan van mejorando.',
        [
          'Juan es el mejor del curso.',
          'Juan estudia todos los días.',
          'El tercer examen fue más fácil.',
        ],
        'Lo único seguro es que las notas suben.',
      ],
      [
        'El aviso dice: «Se suspende la feria del sábado por lluvia. La nueva fecha se avisará».',
        'La feria se hará otro día que todavía no se conoce.',
        [
          'La feria se canceló para siempre.',
          'La feria será el domingo.',
          'Va a llover toda la semana.',
        ],
        'Dice que se avisará la fecha: será después, sin día fijo.',
      ],
      [
        'En el barrio pusieron luminarias nuevas y, en los tres meses siguientes, hubo menos robos que antes.',
        'Puede que las luminarias hayan ayudado a reducir los robos.',
        ['Ya no habrá robos nunca.', 'Los ladrones se mudaron.', 'La policía no hizo nada.'],
        '«Puede que» es prudente: tres meses no prueban todo.',
      ],
      [
        'De 40 estudiantes, 32 eligieron fútbol para el campeonato interno y 8 vóley.',
        'El fútbol fue la opción más elegida.',
        ['A nadie le gusta el vóley.', 'Todos saben jugar fútbol.', 'El vóley es aburrido.'],
        'Solo se sabe cuál eligieron más.',
      ],
      [
        'La tienda de la esquina subió el pan de 50 a 60 centavos. La otra tienda lo mantiene en 50.',
        'Ahora conviene comprar el pan en la otra tienda.',
        [
          'El pan de la esquina es más rico.',
          'Todas las tiendas subieron el pan.',
          'El pan va a seguir subiendo.',
        ],
        'Con los precios dados, la otra tienda es más barata.',
      ],
    ],
    b: [
      [
        'En una encuesta a 500 jóvenes de El Alto, el 70 % dijo informarse principalmente por redes sociales y el 10 % por periódicos.',
        'Entre esos jóvenes, las redes son la principal fuente de información.',
        [
          'Los periódicos van a desaparecer.',
          'Todos los jóvenes de Bolivia piensan igual.',
          'Las redes informan mejor.',
        ],
        'Se concluye solo sobre los encuestados, sin juzgar qué fuente es mejor.',
      ],
      [
        'Los municipios que separan sus residuos envían 40 % menos basura al botadero que los que no lo hacen.',
        'Separar residuos reduce la basura que llega al botadero.',
        [
          'Separar residuos elimina toda la basura.',
          'Los botaderos ya no hacen falta.',
          'Esos municipios son más ricos.',
        ],
        'Menos, no cero. Y no dice nada sobre la riqueza.',
      ],
      [
        'El estudio siguió a 200 estudiantes: los que dormían más de 8 horas tuvieron, en promedio, mejores notas.',
        'Dormir bien parece estar relacionado con mejores notas.',
        [
          'Dormir más de 8 horas garantiza aprobar.',
          'Quien duerme poco reprueba.',
          'Las notas dependen solo del sueño.',
        ],
        'Hay relación, pero no garantía ni causa única.',
      ],
      [
        'Un político dice: «Desde que asumí, el desempleo bajó». Los datos muestran que el desempleo ya venía bajando dos años antes.',
        'No se puede atribuir la baja del desempleo solo a ese político.',
        ['El político mintió en todo.', 'El desempleo no bajó.', 'El político no hizo nada bueno.'],
        'La tendencia era anterior: el mérito exclusivo no se sostiene.',
      ],
      [
        'La población de Santa Cruz creció más que la de cualquier otro departamento entre los dos últimos censos, sobre todo por migración interna.',
        'Mucha gente de otros departamentos se mudó a Santa Cruz.',
        [
          'En Santa Cruz nacen más bebés que en ningún lado.',
          'Los otros departamentos se están vaciando.',
          'Santa Cruz es el mejor lugar para vivir.',
        ],
        'El texto dice «por migración interna».',
      ],
      [
        'El precio internacional del estaño subió 30 % este año. Bolivia exporta estaño.',
        'Es probable que los ingresos de Bolivia por estaño aumenten.',
        [
          'Todos los bolivianos serán más ricos.',
          'Bolivia solo exporta estaño.',
          'El precio seguirá subiendo siempre.',
        ],
        '«Es probable» es prudente; lo demás exagera.',
      ],
      [
        'En la prueba piloto, los cursos que usaron el huerto escolar comieron más verduras en el desayuno que los que no lo usaron.',
        'El huerto parece animar a comer más verduras.',
        [
          'El huerto cura enfermedades.',
          'Ningún otro curso come verduras.',
          'Hay que cerrar la tienda escolar.',
        ],
        'Es una relación prudente con lo que se observó.',
      ],
      [
        'Dos fuentes informan el mismo accidente: una dice 3 heridos y la otra 5. Ninguna cita a la policía ni al hospital.',
        'Hace falta una fuente oficial para saber cuántos heridos hubo.',
        [
          'Hubo 4 heridos, el promedio.',
          'La segunda fuente es la correcta.',
          'No hubo ningún accidente.',
        ],
        'Ante datos distintos sin respaldo, se busca una fuente oficial.',
      ],
    ],
  },
  { pregunta: '¿Qué se puede concluir con seguridad?', titulo: 'Lee el dato' },
)

const ORD = (frases) => frases.map((f, i) => `(${i + 1}) ${f}`).join(' ')
const PLAN = deBanco(
  'lec-plan',
  'Ordena el párrafo',
  'infiere',
  'Busca la oración que presenta el tema: esa va primero. Después, lo que la explica, y al final la conclusión.',
  {
    a: [
      [
        ORD([
          'Por eso es importante cuidarlos.',
          'Los árboles nos dan oxígeno y sombra.',
          'Además, son el hogar de muchas aves.',
        ]),
        '2 - 3 - 1',
        ['1 - 2 - 3', '3 - 1 - 2', '2 - 1 - 3'],
        'Presenta (2), suma (3) y concluye (1).',
      ],
      [
        ORD([
          'Luego la pusimos en el horno.',
          'Primero mezclamos la harina con la leche.',
          'Al final, comimos la torta calientita.',
        ]),
        '2 - 1 - 3',
        ['1 - 2 - 3', '3 - 2 - 1', '2 - 3 - 1'],
        'Primero, luego, al final.',
      ],
      [
        ORD([
          'Al llegar, armamos la carpa.',
          'El sábado salimos de campamento.',
          'En la noche contamos historias junto al fuego.',
        ]),
        '2 - 1 - 3',
        ['1 - 2 - 3', '3 - 1 - 2', '2 - 3 - 1'],
        'Sale (2), llega (1), noche (3).',
      ],
      [
        ORD([
          'Por eso se llama el «año sin lluvias».',
          'En 2023 casi no llovió en el altiplano.',
          'Muchas familias perdieron su cosecha de papa.',
        ]),
        '2 - 3 - 1',
        ['1 - 2 - 3', '3 - 2 - 1', '2 - 1 - 3'],
        'Hecho (2), consecuencia (3), conclusión (1).',
      ],
      [
        ORD([
          'Finalmente, ganó el equipo de 3.° B.',
          'Se jugó el campeonato de fútbol del colegio.',
          'Participaron ocho cursos durante dos semanas.',
        ]),
        '2 - 3 - 1',
        ['1 - 3 - 2', '3 - 2 - 1', '2 - 1 - 3'],
        'Tema (2), detalle (3), final (1).',
      ],
      [
        ORD([
          'Así, el agua queda lista para tomar.',
          'Para potabilizar el agua, primero se filtra.',
          'Después se hierve unos minutos.',
        ]),
        '2 - 3 - 1',
        ['1 - 2 - 3', '3 - 1 - 2', '2 - 1 - 3'],
        'Primero (2), después (3), así (1).',
      ],
      [
        ORD([
          'Desde entonces la cuido mucho.',
          'Mi abuela me regaló una manta de aguayo.',
          'La tejió ella misma cuando era joven.',
        ]),
        '2 - 3 - 1',
        ['1 - 2 - 3', '3 - 2 - 1', '2 - 1 - 3'],
        'Regalo (2), detalle (3), consecuencia (1).',
      ],
      [
        ORD([
          'Sin embargo, muchas veces se dejan para el final.',
          'Las tareas ayudan a practicar lo aprendido.',
          'Por eso conviene hacerlas el mismo día.',
        ]),
        '2 - 1 - 3',
        ['1 - 2 - 3', '3 - 1 - 2', '2 - 3 - 1'],
        'Idea (2), problema (1), solución (3).',
      ],
    ],
    b: [
      [
        ORD([
          'En consecuencia, los glaciares andinos están retrocediendo.',
          'El calentamiento global eleva la temperatura media.',
          'El Chacaltaya, por ejemplo, desapareció en 2009.',
          'Esto amenaza el agua de La Paz y El Alto.',
        ]),
        '2 - 1 - 3 - 4',
        ['1 - 2 - 3 - 4', '2 - 3 - 1 - 4', '4 - 2 - 1 - 3'],
        'Causa (2), efecto (1), ejemplo (3), consecuencia final (4).',
      ],
      [
        ORD([
          'Por lo tanto, conviene verificar antes de compartir.',
          'Muchas noticias falsas circulan por WhatsApp.',
          'Suelen tener titulares alarmantes y sin fuente.',
          'Una búsqueda rápida basta muchas veces para desmentirlas.',
        ]),
        '2 - 3 - 4 - 1',
        ['1 - 2 - 3 - 4', '2 - 4 - 3 - 1', '3 - 2 - 1 - 4'],
        'Tema (2), rasgo (3), solución concreta (4), conclusión (1).',
      ],
      [
        ORD([
          'No obstante, su extracción tiene costos ambientales.',
          'Bolivia tiene una de las mayores reservas de litio.',
          'Este mineral es clave para las baterías.',
          'Por eso el debate sobre cómo explotarlo es tan importante.',
        ]),
        '2 - 3 - 1 - 4',
        ['1 - 2 - 3 - 4', '2 - 1 - 3 - 4', '3 - 2 - 4 - 1'],
        'Dato (2), importancia (3), contra (1), conclusión (4).',
      ],
      [
        ORD([
          'Finalmente, se firmó la paz en 1935.',
          'En 1932 comenzó la Guerra del Chaco.',
          'Bolivia y Paraguay disputaban ese territorio.',
          'La guerra dejó decenas de miles de muertos.',
        ]),
        '2 - 3 - 4 - 1',
        ['1 - 2 - 3 - 4', '3 - 2 - 1 - 4', '2 - 4 - 3 - 1'],
        'Inicio (2), causa (3), consecuencia (4), final (1).',
      ],
      [
        ORD([
          'En cambio, el teletrabajo reduce los viajes.',
          'El transporte es una de las mayores fuentes de contaminación urbana.',
          'Cada día, miles de personas cruzan la ciudad para trabajar.',
          'Así, algunas empresas ayudan a contaminar menos.',
        ]),
        '2 - 3 - 1 - 4',
        ['1 - 2 - 3 - 4', '3 - 2 - 4 - 1', '2 - 1 - 4 - 3'],
        'Problema (2), detalle (3), alternativa (1), conclusión (4).',
      ],
      [
        ORD([
          'Por último, se comparan los resultados con la hipótesis.',
          'El método científico empieza con una pregunta.',
          'Luego se formula una hipótesis.',
          'Después se diseña un experimento para probarla.',
        ]),
        '2 - 3 - 4 - 1',
        ['1 - 2 - 3 - 4', '2 - 4 - 3 - 1', '3 - 2 - 4 - 1'],
        'Empieza, luego, después, por último.',
      ],
      [
        ORD([
          'Por eso, en 2009 se reconocieron 36 idiomas oficiales.',
          'Bolivia es un país con muchas culturas.',
          'Cada pueblo tiene su lengua y su forma de ver el mundo.',
          'Sin embargo, varias de esas lenguas tienen hoy pocos hablantes.',
        ]),
        '2 - 3 - 1 - 4',
        ['1 - 2 - 3 - 4', '2 - 1 - 3 - 4', '4 - 2 - 3 - 1'],
        'Tema (2), detalle (3), consecuencia (1), contraste final (4).',
      ],
      [
        ORD([
          'Esto obliga a los productores a buscar mercados nuevos.',
          'El precio de la quinua subió mucho entre 2010 y 2013.',
          'Luego, otros países empezaron a cultivarla y el precio cayó.',
          'Hoy se apuesta por la quinua orgánica y certificada.',
        ]),
        '2 - 3 - 1 - 4',
        ['1 - 2 - 3 - 4', '2 - 1 - 3 - 4', '3 - 2 - 4 - 1'],
        'Subida (2), caída (3), consecuencia (1), respuesta actual (4).',
      ],
    ],
  },
  { pregunta: '¿En qué orden forman un párrafo con sentido?', titulo: 'Ordena las oraciones' },
)

const FALSA = deBanco(
  'lec-falsa',
  '¿Noticia falsa?',
  'evalua',
  'Desconfía de lo que no dice quién lo informa, exagera, pide compartir con urgencia o promete milagros.',
  {
    a: [
      [
        'Llega este mensaje: «¡URGENTE! Mañana no hay clases en todo el país. Compártelo con todos». ¿Qué debes hacer primero?',
        'Verificar en la página del Ministerio o preguntar al colegio.',
        [
          'Compartirlo rápido para avisar a todos.',
          'Creerlo porque dice URGENTE.',
          'No ir al colegio por si acaso.',
        ],
        'Un aviso así se confirma en una fuente oficial.',
      ],
      [
        '¿Cuál de estos titulares parece una noticia falsa?',
        '«¡Increíble! Un té de hierbas cura todas las enfermedades en tres días»',
        [
          '«El SENAMHI anuncia lluvias para el fin de semana»',
          '«El colegio abre inscripciones el lunes»',
          '«La alcaldía arregló el puente de la avenida»',
        ],
        'Promete un milagro sin prueba: señal de falsa.',
      ],
      [
        'Una foto en redes muestra un tiburón en una calle de Santa Cruz después de una lluvia. ¿Qué es lo más prudente?',
        'Dudar: es muy improbable y la foto pudo ser editada.',
        [
          'Creerlo porque hay foto.',
          'Compartirla para avisar del peligro.',
          'Salir a buscar al tiburón.',
        ],
        'Una foto también se puede editar o sacar de otro lugar.',
      ],
      [
        '¿Qué dato hace más confiable una noticia?',
        'Dice quién lo informó y se puede comprobar en otra fuente.',
        ['Tiene muchos «me gusta».', 'Está escrita con mayúsculas.', 'Te la mandó un amigo.'],
        'La fuente y la verificación dan confianza, no la popularidad.',
      ],
      [
        'Un mensaje dice: «Ganaste un celular. Solo manda tu número de carnet y una foto». ¿Qué es?',
        'Probablemente una estafa.',
        ['Un premio de verdad.', 'Un aviso del colegio.', 'Una noticia del día.'],
        'Nadie regala un celular pidiendo datos personales.',
      ],
      [
        '¿Cuál de estas señales indica que un mensaje puede ser falso?',
        'Pide que lo compartas «antes de que lo borren».',
        [
          'Cita a una institución con su página web.',
          'Tiene fecha y lugar.',
          'Sale en varios medios conocidos.',
        ],
        'La urgencia por compartir es una señal típica de desinformación.',
      ],
      [
        'Una cuenta llamada «Noticias Bolivia 24/7 ✅✅» publica que se cerrarán todos los mercados. Ningún medio conocido lo dice. ¿Qué piensas?',
        'Hay que dudar hasta confirmarlo en medios conocidos.',
        [
          'Es cierto porque tiene muchos ✅.',
          'Es cierto porque dice «Bolivia».',
          'Hay que comprar todo hoy.',
        ],
        'Si nadie más lo dice, falta confirmación.',
      ],
      [
        'Un video dice que «los científicos ocultan que la Tierra es plana». ¿Qué le falta?',
        'Pruebas y fuentes que se puedan revisar.',
        ['Música de fondo.', 'Más vistas.', 'Un título más largo.'],
        'Una afirmación extraordinaria necesita pruebas.',
      ],
    ],
    b: [
      [
        '«Un estudio demuestra que los jóvenes que usan celular sacan peores notas». No dice quién hizo el estudio ni dónde. ¿Qué es lo más correcto?',
        'No darlo por cierto hasta conocer el estudio y su fuente.',
        [
          'Creerlo porque dice «estudio».',
          'Prohibir el celular de inmediato.',
          'Compartirlo para alertar a los padres.',
        ],
        'Sin fuente identificable, «un estudio» no prueba nada.',
      ],
      [
        'Un titular dice: «El dólar se dispara», pero en la nota el tipo de cambio subió 0,5 %. ¿Qué pasa con el titular?',
        'Exagera para llamar la atención.',
        ['Es exacto.', 'Informa con precisión.', 'Es una opinión firmada.'],
        'El dato no corresponde con «se dispara»: titular sensacionalista.',
      ],
      [
        'Dos medios publican una foto de inundación en Trinidad. Con una búsqueda inversa de imágenes, la foto aparece en 2014, en otro país. ¿Qué concluyes?',
        'La foto está sacada de contexto: no muestra lo que dice.',
        [
          'La inundación de hoy es igual a la de 2014.',
          'Los dos medios no pueden equivocarse.',
          'La búsqueda inversa no sirve.',
        ],
        'Una imagen real puede usarse para engañar si se cambia su contexto.',
      ],
      [
        'Una página que vende suplementos publica: «Médicos confirman que nuestro producto previene el covid». ¿Por qué dudar?',
        'Quien informa gana dinero si le crees: hay conflicto de interés.',
        [
          'Porque menciona a médicos.',
          'Porque la página es nueva.',
          'Porque el covid ya no existe.',
        ],
        'Cuando la fuente se beneficia, hace falta una fuente independiente.',
      ],
      [
        'Un audio de WhatsApp de «un amigo que trabaja en el hospital» alerta de un virus nuevo en la ciudad. ¿Qué es lo más prudente?',
        'Buscar el comunicado del Ministerio de Salud o del SEDES.',
        [
          'Reenviarlo por si acaso.',
          'Creerlo porque trabaja en un hospital.',
          'Dejar de ir al colegio.',
        ],
        'Un testimonio anónimo no reemplaza una fuente oficial.',
      ],
      [
        '¿Cuál de estas preguntas sirve MÁS para evaluar una noticia?',
        '¿Quién lo dice, qué prueba da y qué gana con que lo crea?',
        ['¿Cuántas veces se compartió?', '¿Tiene colores llamativos?', '¿Me gusta lo que dice?'],
        'Fuente, evidencia e interés: las tres preguntas clave.',
      ],
      [
        'Un gráfico muestra que los robos «se triplicaron», pero el eje empieza en 95 y va hasta 100. ¿Qué pasa?',
        'El gráfico exagera una diferencia pequeña.',
        ['Los robos de verdad se triplicaron.', 'El gráfico está perfecto.', 'No hubo robos.'],
        'Cortar el eje agranda visualmente cambios pequeños.',
      ],
      [
        'Una noticia cita «fuentes cercanas al Gobierno» y ningún nombre. Otra cita el comunicado oficial con fecha y número. ¿Cuál es más confiable?',
        'La que cita el comunicado con fecha y número.',
        [
          'La de fuentes cercanas, porque sabe más.',
          'Las dos por igual.',
          'Ninguna, nunca hay que leer noticias.',
        ],
        'Una fuente que se puede comprobar vale más que una anónima.',
      ],
    ],
  },
)

const PALABRA = deBanco(
  'lec-palabra',
  '¿Qué significa aquí?',
  'infiere',
  'Muchas palabras tienen varios significados. Lee lo que está alrededor para saber cuál es.',
  {
    a: [
      [
        '«Me senté en el BANCO de la plaza.» ¿Qué es «banco» aquí?',
        'Un asiento',
        ['Un lugar para guardar plata', 'Un grupo de peces', 'Una mesa de carpintero'],
        'Uno se sienta en un asiento.',
      ],
      [
        '«La PLANTA de mi pie me duele.» ¿Qué es «planta» aquí?',
        'La parte de abajo del pie',
        ['Un vegetal', 'Una fábrica', 'Un piso de un edificio'],
        'Habla del pie.',
      ],
      [
        '«Hicimos COLA para comprar las entradas.» ¿Qué es «cola» aquí?',
        'Una fila de personas',
        ['El rabo de un animal', 'Un pegamento', 'Una bebida gaseosa'],
        'Se hace cola esperando turno.',
      ],
      [
        '«Ella TOCA el charango en la fiesta del barrio.» ¿Qué es «toca» aquí?',
        'Hace sonar un instrumento',
        ['Pone la mano sobre algo', 'Le corresponde algo', 'Golpea una puerta'],
        'Tocar un instrumento es hacerlo sonar.',
      ],
      [
        '«El GATO del auto sirve para cambiar la llanta.» ¿Qué es «gato» aquí?',
        'Una herramienta para levantar el auto',
        ['Un animal', 'Un juego', 'Un ladrón'],
        'Por el contexto del auto y la llanta.',
      ],
      [
        '«Mi papá le dio una MANO a la vecina con la mudanza.» ¿Qué es «dar una mano»?',
        'Ayudar',
        ['Saludar', 'Regalar algo', 'Pegar'],
        'Es una expresión: dar una mano es ayudar.',
      ],
      [
        '«Hoy estoy MUERTO de sueño.» ¿Qué quiere decir?',
        'Que tiene muchísimo sueño',
        ['Que se murió', 'Que está enfermo', 'Que está aburrido'],
        'Es una forma de exagerar.',
      ],
      [
        '«El maestro nos dio una PISTA para resolver el acertijo.» ¿Qué es «pista»?',
        'Una ayuda o señal',
        ['Un lugar para correr', 'Una carretera', 'Un piso para bailar'],
        'En un acertijo, la pista ayuda.',
      ],
      [
        '«Se me fue la LUZ y no pude terminar la tarea en la computadora.» ¿Qué es «luz» aquí?',
        'La electricidad',
        ['La luz del sol', 'Una idea', 'Una lámpara'],
        'Sin luz (electricidad) no funciona la computadora.',
      ],
    ],
    b: [
      [
        '«El ministro presentó su RENUNCIA ante el escándalo.» ¿Qué es «renuncia»?',
        'El acto de dejar el cargo',
        ['Una denuncia', 'Un premio', 'Un discurso'],
        'Renunciar es dejar el puesto.',
      ],
      [
        '«La empresa tuvo un CAPITAL inicial de 50 000 Bs.» ¿Qué es «capital» aquí?',
        'El dinero con que empieza un negocio',
        ['La ciudad principal de un país', 'Una letra mayúscula', 'Lo más importante'],
        'En economía, capital es el dinero invertido.',
      ],
      [
        '«El juez dictó SENTENCIA el viernes.» ¿Qué es «sentencia»?',
        'La decisión final de un juicio',
        ['Una oración gramatical', 'Un refrán', 'Una pena de cárcel'],
        'En un juicio, la sentencia es la decisión del juez.',
      ],
      [
        '«Su discurso tuvo mucho PESO en la asamblea.» ¿Qué es «peso» aquí?',
        'Importancia o influencia',
        ['Lo que marca la balanza', 'Una moneda', 'Una carga'],
        'Tener peso es influir.',
      ],
      [
        '«El experimento no dio el RESULTADO esperado, así que revisamos la HIPÓTESIS.» ¿Qué es «hipótesis» aquí?',
        'Una respuesta provisional que se pone a prueba',
        ['Una ley comprobada', 'Un resultado final', 'Una opinión personal'],
        'La hipótesis se prueba; si falla, se revisa.',
      ],
      [
        '«Ese jugador es la COLUMNA del equipo.» ¿Qué es «columna» aquí?',
        'El que sostiene y da fuerza al equipo',
        ['Un pilar de un edificio', 'Un artículo de periódico', 'Una fila de números'],
        'Es una metáfora: sostiene al grupo.',
      ],
      [
        '«El periodista escribe una COLUMNA cada domingo.» ¿Qué es «columna» aquí?',
        'Un artículo de opinión fijo en el periódico',
        ['Un pilar de un edificio', 'La espalda', 'Una fila de soldados'],
        'En un periódico, la columna es un artículo fijo.',
      ],
      [
        '«La reunión fue un BALDE de agua fría para el equipo.» ¿Qué quiere decir?',
        'Una noticia que desanimó de golpe',
        ['Que se mojaron', 'Que hacía frío', 'Que limpiaron la sala'],
        'Expresión: algo que desanima.',
      ],
      [
        '«El precio del pan está CONGELADO por acuerdo con los panificadores.» ¿Qué quiere decir?',
        'Que no puede subir por un tiempo',
        ['Que el pan está frío', 'Que se guarda en el congelador', 'Que bajó mucho'],
        'Congelar un precio es dejarlo fijo.',
      ],
    ],
  },
)

const ARGUMENTO = deBanco(
  'lec-argumento',
  'Razones que convencen',
  'evalua',
  'Una buena razón da un dato o un motivo que apoya la idea. Repetir la idea o insultar no es una razón.',
  {
    a: [
      [
        'Postura: «El colegio debería tener bebederos de agua». ¿Cuál es la mejor razón?',
        'Así no tendríamos que comprar bebidas y estaríamos hidratados.',
        ['Porque sí.', 'Porque los bebederos son bonitos.', 'Porque el director es aburrido.'],
        'Da un motivo concreto: ahorro y salud.',
      ],
      [
        'Postura: «Hay que reciclar las botellas». ¿Cuál es la mejor razón?',
        'Una botella tarda cientos de años en desaparecer.',
        [
          'Porque reciclar está de moda.',
          'Porque lo dice todo el mundo.',
          'Porque las botellas son feas.',
        ],
        'Es un dato que sostiene la postura.',
      ],
      [
        'Postura: «Los perros de la calle deben ser vacunados». ¿Cuál es la mejor razón?',
        'Así se evita la rabia, que puede contagiar a las personas.',
        [
          'Porque los perros son lindos.',
          'Porque a mí me gustan los perros.',
          'Porque sí debe ser así.',
        ],
        'Explica un beneficio concreto.',
      ],
      [
        '¿Cuál de estas NO es una razón, sino un ataque?',
        '«No le hagan caso, ella siempre saca malas notas».',
        [
          '«La biblioteca necesita más libros de ciencia».',
          '«En el curso somos 35 y hay 10 mesas».',
          '«Ayer faltó el agua dos horas».',
        ],
        'Atacar a la persona no responde a lo que dice.',
      ],
      [
        'Postura: «Debemos llegar puntuales». ¿Cuál es la mejor razón?',
        'Si llegamos tarde, perdemos la explicación y molestamos a los demás.',
        ['Porque llegar tarde es malo.', 'Porque lo digo yo.', 'Porque el reloj existe.'],
        '«Porque es malo» repite la idea; la buena explica la consecuencia.',
      ],
      [
        'Postura: «Hay que cuidar los árboles del parque». ¿Cuál es la mejor razón?',
        'Dan sombra, limpian el aire y son casa de aves.',
        ['Porque son verdes.', 'Porque el parque es grande.', 'Porque el jardinero lo pide.'],
        'Da beneficios concretos.',
      ],
      [
        '¿Cuál de estas oraciones apoya la idea «el deporte es bueno para la salud»?',
        'Hacer ejercicio fortalece el corazón y los huesos.',
        [
          'El fútbol se juega con once jugadores.',
          'Mi equipo favorito perdió.',
          'Las zapatillas son caras.',
        ],
        'Es la única que habla de salud.',
      ],
      [
        'Postura: «Hay que leer más». ¿Cuál es una razón que la CONTRADICE?',
        'Algunos dicen que no tienen tiempo por el trabajo y las tareas.',
        [
          'Leer mejora el vocabulario.',
          'Los libros enseñan cosas nuevas.',
          'Leer ayuda a escribir mejor.',
        ],
        'Es una objeción: va en contra de la postura.',
      ],
    ],
    b: [
      [
        'Postura: «El transporte público debe tener tarifa estudiantil». ¿Cuál es el argumento más sólido?',
        'Muchas familias gastan una parte importante de su ingreso en pasajes para que sus hijos estudien.',
        [
          'Los estudiantes son el futuro de la patria.',
          'Todos los países lo hacen.',
          'Los choferes ganan demasiado.',
        ],
        'Da un motivo verificable; los otros son frases hechas o generalizaciones.',
      ],
      [
        '«Si dejamos que usen el celular en clase, después querrán usarlo en el examen y luego dejarán de estudiar». ¿Qué error tiene?',
        'Exagera una cadena de consecuencias sin pruebas.',
        ['Ataca a una persona.', 'Usa datos falsos.', 'No tiene ningún error.'],
        'Es la «pendiente resbaladiza»: supone que una cosa lleva sí o sí a lo peor.',
      ],
      [
        '«Todos mis amigos dicen que esa marca es la mejor, así que debe serlo». ¿Qué error tiene?',
        'Cree que algo es verdad solo porque muchos lo dicen.',
        ['Usa una estadística.', 'Cita a un experto.', 'Da una razón técnica.'],
        'Que muchos lo digan no lo vuelve cierto.',
      ],
      [
        'Postura: «Bolivia debe industrializar el litio». ¿Cuál es un CONTRAARGUMENTO?',
        'Industrializar requiere mucha inversión y tecnología que hoy no se tiene.',
        [
          'El litio se usa en baterías.',
          'El salar de Uyuni es grande.',
          'Bolivia tiene muchas reservas.',
        ],
        'Es una objeción a la postura; las otras la apoyan o son datos neutros.',
      ],
      [
        '«O apoyas la nueva ley o estás en contra del progreso». ¿Qué error tiene?',
        'Presenta solo dos opciones cuando hay más.',
        ['Ataca a la persona.', 'Usa una fuente dudosa.', 'Es un argumento sólido.'],
        'Es un «falso dilema»: se puede apoyar parte, o proponer otra cosa.',
      ],
      [
        '¿Qué hace MÁS fuerte el argumento «hay que reducir el uso de bolsas plásticas»?',
        'Un dato: en la ciudad se usan millones de bolsas al mes y casi ninguna se recicla.',
        [
          'Decirlo con más fuerza.',
          'Repetirlo tres veces.',
          'Decir que quien no está de acuerdo es ignorante.',
        ],
        'La evidencia fortalece; repetir o insultar no.',
      ],
      [
        '«El doctor dice que hay que vacunarse, pero él también se enferma a veces, así que no le creo». ¿Qué error tiene?',
        'Descalifica la idea por algo de la persona que no tiene que ver.',
        ['Usa demasiados datos.', 'Cita una fuente oficial.', 'Es una conclusión lógica.'],
        'Que el médico se enferme no hace falsa la recomendación.',
      ],
      [
        'Postura: «La jornada escolar debería empezar más tarde». ¿Cuál es el argumento más sólido?',
        'Estudios sobre el sueño adolescente muestran que rinden mejor si duermen más en la mañana.',
        [
          'A los estudiantes no les gusta madrugar.',
          'Es más bonito llegar con sol.',
          'Mi primo estudia en la tarde.',
        ],
        'Se apoya en evidencia, no en gustos ni casos sueltos.',
      ],
    ],
  },
)

// ── Lee el cuadro: datos al azar, la pregunta cambia según el nivel ──────────
const DIAS = ['Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes']
const CUADROS = [
  ['Salteñas vendidas en la tienda escolar', 'salteñas'],
  ['Estudiantes que llegaron en bicicleta', 'estudiantes'],
  ['Libros prestados en la biblioteca', 'libros'],
  ['Botellas recolectadas para reciclar', 'botellas'],
  ['Minutos de lluvia registrados', 'minutos'],
]
function cuadro(n, t) {
  const [tit, u] = pick(CUADROS)
  let xs
  do xs = DIAS.map(() => rnd(t === 'a' ? 10 : 20, t === 'a' ? 50 : 99))
  while (new Set(xs).size < 5)
  const texto = DIAS.map((d, i) => `${d}: ${xs[i]}`).join(' · ')
  const base = { titulo: tit, texto, clase: 'localiza' }
  const max = Math.max(...xs),
    min = Math.min(...xs)
  const dMax = DIAS[xs.indexOf(max)],
    dMin = DIAS[xs.indexOf(min)]
  const opsDias = (buena) =>
    mezclar([buena, ...mezclar(DIAS.filter((d) => d !== buena)).slice(0, 3)])
  if (n === 'N' || (n === 'P' && Math.random() < 0.4)) {
    const masMenos = Math.random() < 0.5
    const buena = masMenos ? dMax : dMin
    return {
      ...base,
      pregunta: `¿Qué día hubo ${masMenos ? 'más' : 'menos'} ${u}?`,
      correcta: buena,
      ops: opsDias(buena),
      pista: `Compara los cinco números y busca el ${masMenos ? 'mayor' : 'menor'}.`,
      como: `El ${masMenos ? 'mayor' : 'menor'} es ${masMenos ? max : min}, el ${buena.toLowerCase()}.`,
    }
  }
  if (n === 'P' || t === 'a') {
    const i = rnd(0, 3),
      j = rnd(i + 1, 4)
    const d = Math.abs(xs[i] - xs[j])
    const ops = mezclar(
      [...new Set([d, xs[i] + xs[j], d + 10, Math.abs(d - 5) || d + 3])].slice(0, 4).map(String),
    )
    return {
      ...base,
      pregunta: `¿Cuántos ${u} de diferencia hubo entre el ${DIAS[i].toLowerCase()} y el ${DIAS[j].toLowerCase()}?`,
      correcta: String(d),
      ops: ops.length >= 3 ? ops : mezclar([String(d), String(d + 1), String(d + 2)]),
      pista: 'Diferencia es restar el mayor menos el menor.',
      como: `${Math.max(xs[i], xs[j])} − ${Math.min(xs[i], xs[j])} = ${d}.`,
    }
  }
  // Logrado, 4.° a 6.°: qué afirmación se sostiene con el cuadro.
  const total = xs.reduce((s, x) => s + x, 0)
  const buena = `El ${dMax.toLowerCase()} hubo más que el ${dMin.toLowerCase()}.`
  return {
    ...base,
    pregunta: `¿Cuál de estas afirmaciones se puede sostener con el cuadro? (Total de la semana: ${total})`,
    correcta: buena,
    ops: mezclar([
      buena,
      `Todos los días hubo más de ${max}.`,
      `El ${dMin.toLowerCase()} hubo más que ningún otro día.`,
      `La próxima semana habrá ${total + 10}.`,
    ]),
    pista: 'Descarta lo que exagera o habla del futuro: el cuadro solo dice lo que pasó.',
    como: `El mayor fue el ${dMax.toLowerCase()} (${max}) y el menor el ${dMin.toLowerCase()} (${min}). Lo demás no se sigue de los datos.`,
  }
}
const TABLA = {
  clave: 'lec-tabla',
  nombre: 'Lee el cuadro',
  gen: { N: (t) => cuadro('N', t), P: (t) => cuadro('P', t), L: (t) => cuadro('L', t) },
}

export const JUEGOS_LECTURA = [
  SINONIMOS,
  ANTONIMOS,
  ANALOGIAS,
  EXCLUIDO,
  INCOMPLETAS,
  CONECTORES,
  PALABRA,
  REFRANES,
  FIGURAS,
  HECHO,
  TIPO,
  PROPOSITO,
  IDEA,
  TITULO,
  CONCLUSION,
  PLAN,
  ARGUMENTO,
  FALSA,
  TABLA,
]
