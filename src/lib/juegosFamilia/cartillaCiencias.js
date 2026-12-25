/**
 * La cartilla de Ciencias Naturales (cn) y Ciencias Sociales (cs), 1.° a 6.° de
 * Primaria (plan WXXCqt92wKfYekHQ3QraXr). Temas de los Textos de aprendizaje
 * 2025 (2.° a 6.°) y de los Planes y Programas 2023 (1.°).
 *
 * Un juego es ['ciencia', 'id-grado'] (porGrado/cienciaN.js) o
 * ['explorador', 'mundo' | 'pinta' | 'rincon'] (los mapas y banderas que ya
 * había). Un tema con `lectura` va como lectura en familia y no lleva juego.
 */
const LECTURA =
  'Este tema se conversa en familia, sin juego: lean juntos la página del texto escolar y respondan sus preguntas con calma y palabras correctas.'

const temas = (g, tris) =>
  tris.map((tri) =>
    tri.map(([titulo, sub, ids, extra]) => ({
      titulo,
      sub,
      juegos: ids.map((id) => (Array.isArray(id) ? id : ['ciencia', `${id}-${g}`])),
      ...extra,
    })),
  )

const MUNDO = ['explorador', 'mundo']
const PINTA = ['explorador', 'pinta']
const RINCON = ['explorador', 'rincon']

export const CARTILLA_CIENCIAS = {
  1: {
    cn: temas(1, [
      [
        [
          'Mi cuerpo y cómo crece',
          'Partes del cuerpo, cambios corporales',
          ['arma-cuerpo', 'antes-ahora'],
        ],
        [
          'Hábitos sanos, el día y la noche',
          'Vida saludable, el día y la noche',
          ['sano', 'dia-noche'],
        ],
      ],
      [
        [
          'Las plantas de mi entorno',
          'Plantas y su utilidad, plantas medicinales',
          ['arma-planta', 'para-que-planta'],
        ],
        [
          'Animales y materiales',
          'Animales domésticos y silvestres, objetos y materiales',
          ['casa-monte', 'hecho-de'],
        ],
      ],
      [
        [
          'Paisajes y agua de mi comunidad',
          'Paisajes naturales, fuentes de agua',
          ['donde-vive', 'agua-cuidamos'],
        ],
        ['Fenómenos naturales', 'Lluvia, granizo, helada en la comunidad', ['que-hacemos']],
      ],
    ]),
    cs: temas(1, [
      [
        [
          'Mi familia y mi comunidad',
          'Integrantes y roles de la familia, la comunidad',
          ['ayuda-casa', 'mi-familia'],
        ],
        [
          'Dónde vivo y cómo era antes',
          'Espacio geográfico, servicios básicos',
          ['antes-hoy', 'servicio'],
        ],
      ],
      [
        [
          'Costumbres de mi comunidad',
          'Fundación de la comunidad, costumbres y tradiciones',
          ['fiestas'],
        ],
        [
          'Seguridad, derechos y deberes',
          'Cuidarme, derechos y deberes de la niñez',
          ['que-harias', 'derecho-deber'],
        ],
      ],
      [
        [
          'Fechas, trabajos y transporte',
          'Fechas cívicas, actividades económicas, medios de transporte',
          ['transporte', 'trabajo'],
        ],
        [
          'Símbolos y tejidos',
          'Expresiones simbólicas en tejidos, símbolos del departamento',
          ['aguayo', MUNDO],
        ],
      ],
    ]),
  },
  2: {
    cn: temas(2, [
      [
        [
          'La Madre Tierra y mis paisajes',
          'Componentes de la Madre Tierra, el agua en casa y en la escuela',
          ['cuida-dana', 'donde-vive', 'cierra-grifo'],
        ],
        [
          'El tiempo y los lugares seguros',
          'Gestión de riesgos, el tiempo, estaciones del año',
          ['lugar-seguro', 'senales-tiempo', 'estaciones'],
        ],
      ],
      [
        ['Los cinco sentidos', 'Órganos de los sentidos', ['arma-sentidos', 'con-que-senti']],
        [
          'Comer bien y estar bien',
          'Alimentación saludable, actividad física y emociones',
          ['arma-plato', 'muevete'],
        ],
      ],
      [
        [
          'Plantas y bosques',
          'Necesidades de las plantas, deforestación',
          ['necesita-planta', 'semilla-arbol'],
        ],
        [
          'Animales y materia',
          'Animales y equilibrio de la naturaleza, propiedades de la materia',
          ['animales-ayudan', 'duro-blando'],
        ],
      ],
    ]),
    cs: temas(2, [
      [
        [
          'Convivir en familia y comunidad',
          'Despatriarcalización, vida armoniosa, normas de convivencia',
          ['ayuda-casa', 'reglas-curso'],
        ],
        [
          'Personas e historia de mi comunidad',
          'Personajes destacados, desarrollo de la comunidad',
          ['antes-hoy', 'historia-barrio'],
        ],
      ],
      [
        [
          'Transporte, comunicación e instituciones',
          'Medios y vías de transporte, instituciones del municipio',
          ['transporte', 'quien-ayuda'],
        ],
        [
          'Fechas, idiomas y música de nuestras culturas',
          'Saludos e instrumentos de los pueblos',
          ['saludos', 'cultura-instrumento'],
        ],
      ],
      [
        [
          'Ferias, productos y trabajo comunitario',
          'Educación vial, productos nacionales, ayni, minka y faena',
          ['cruza-seguro', 'hecho-bolivia', 'ayni'],
        ],
        [
          'Símbolos patrios',
          'Bandera, himno, escudo, wiphala, kantuta y patujú',
          ['simbolos', MUNDO],
        ],
      ],
    ]),
  },
  3: {
    cn: temas(3, [
      [
        [
          'Pisos ecológicos de mi provincia',
          'Pisos ecológicos y biodiversidad',
          ['sube-montana', 'donde-vive'],
        ],
        [
          'Agua, riesgos y la Tierra',
          'Agua potable, saneamiento, prevención de desastres, la Tierra',
          ['agua-segura', 'mochila', 'dia-ano'],
        ],
      ],
      [
        [
          'Ciclos de vida y reforestación',
          'Ciclos de vida de animales y plantas',
          ['ciclo-rana', 'semilla-arbol'],
        ],
        [
          'Animales, materia y calor',
          'Vertebrados e invertebrados, estados de la materia, energía térmica',
          ['huesos', 'estados', 'calor'],
        ],
      ],
      [
        [
          'El cuerpo por dentro y la nutrición',
          'Órganos del cuerpo, alimentación',
          ['cuerpo-dentro', 'arma-plato'],
        ],
        ['Me cuido y cuido a otros', 'Prevención y autocuidado', ['me-cuido']],
      ],
    ]),
    cs: temas(3, [
      [
        [
          'Mi municipio y sus autoridades',
          'Democracia y elección de autoridades, gobierno municipal',
          ['municipio', 'elige'],
        ],
        [
          'Producción y lugares de mi provincia',
          'Actividades productivas, lugares culturales',
          ['produccion', 'lugares'],
        ],
      ],
      [
        [
          'Fechas y organizaciones del departamento',
          'Fechas cívicas, organizaciones sociales',
          ['fecha-hecho'],
        ],
        [
          'Convivir seguros',
          'Seguridad ciudadana, medios de comunicación, diálogo',
          ['convivir', 'noticia-publicidad'],
        ],
      ],
      [
        [
          'Mi departamento en Bolivia',
          'Ubicación, geografía y división política',
          [MUNDO, 'capitales'],
        ],
        [
          'Recursos naturales y pueblos originarios',
          'Recursos renovables y no renovables, pueblos de Bolivia',
          ['recursos', 'pueblos'],
        ],
      ],
    ]),
  },
  4: {
    cn: temas(4, [
      [
        [
          'El cuerpo que se mueve y siente',
          'Sistema locomotor, sistema nervioso',
          ['esqueleto', 'hueso-musculo', 'mensaje-cerebro'],
        ],
        [
          'Alimentos y salud',
          'Alimentos naturales y procesados, prevención, protección del cuerpo',
          ['natural-procesado', 'contagio', 'pide-ayuda'],
        ],
        [
          'La Tierra por dentro',
          'Geosfera, fenómenos internos y externos',
          ['capas-tierra', 'dentro-fuera'],
        ],
      ],
      [
        [
          'Madre Tierra y cambio climático',
          'Calentamiento global, agua segura',
          ['calienta', 'agua-segura'],
        ],
        [
          'Basura y riesgos',
          'Saneamiento básico, contenedores, mapa de amenazas',
          ['contenedor', 'mapa-amenazas'],
        ],
      ],
      [
        [
          'Seres vivos y bosques',
          'Clasificación de plantas y animales, adaptación',
          ['sobrevive', 'clasifica'],
        ],
        [
          'Materia y energía',
          'Cambios de estado, energía del agua, del sonido y de la luz',
          ['ciclo-hielo', 'que-energia'],
        ],
      ],
    ]),
    cs: temas(4, [
      [
        [
          'Mi gobernación y sus lugares',
          'Gobierno departamental, lugares turísticos',
          ['gobernacion-alcaldia', 'turisticos'],
        ],
        [
          'Derechos de la niñez y de la Madre Tierra',
          'Protección frente a la violencia, Ley de la Madre Tierra',
          ['protegeme', 'derechos-tierra'],
        ],
        ['Economía y recursos', 'Actividades primarias, secundarias y terciarias', ['sectores']],
      ],
      [
        [
          'Identidad y luchas sociales',
          'Danzas de la región, Guerra del Agua, Guerra del Gas, Marcha Indígena',
          ['danza-region', 'luchas'],
        ],
        ['Bolivia en Sudamérica', 'Países, capitales y banderas del continente', [PINTA, RINCON]],
      ],
      [
        [
          'Pueblos y migración',
          'Pueblos de tierras altas y bajas, migración',
          ['pueblos', 'migracion'],
        ],
        [
          'Cuidarnos y convivir con justicia',
          'Trata de personas y redes, relaciones iguales, corrupción',
          ['internet', 'justo'],
        ],
      ],
    ]),
  },
  5: {
    cn: temas(5, [
      [
        [
          'Cuencas y suelo',
          'Pisos ecológicos y cuencas, erosión del suelo',
          ['sube-montana', 'cuida-suelo'],
        ],
        [
          'El agua y las emergencias',
          'Ciclo integral del agua, evacuación',
          ['viaje-gota', 'evacuacion'],
        ],
        [
          'Mezclas y energía',
          'Sustancias puras y mezclas, energía radiante, magnética y mecánica',
          ['mezcla', 'que-energia'],
        ],
      ],
      [
        [
          'Los sistemas del cuerpo',
          'Respiratorio, circulatorio y digestivo',
          ['arma-sistema', 'viaje-bocado'],
        ],
        [
          'Dieta y medicina',
          'Dieta equilibrada, medicina natural y convencional',
          ['arma-plato', 'natural-conv'],
        ],
        ['Los sistemas reproductores', 'Lectura en familia', [], { lectura: LECTURA }],
      ],
      [
        [
          'Fotosíntesis y especies en peligro',
          'Fotosíntesis, biodiversidad, especies en extinción',
          ['fabrica-hoja', 'salva-especie'],
        ],
        [
          'El agua del planeta, el Sol y la Luna',
          'Agua dulce y salada, fases de la Luna',
          ['fases-luna', 'agua-planeta'],
        ],
      ],
    ]),
    cs: temas(5, [
      [
        [
          'Guerras y pérdidas territoriales',
          'Guerra del Pacífico, Guerra Federal, Guerra del Chaco',
          ['mapa-cambio', 'historia', 'quien-fue'],
        ],
        ['Culturas antes de la colonia', 'Tiwanaku, mojos, incas', ['dejo']],
      ],
      [
        [
          'La colonia y la resistencia',
          'Invasión española, organización colonial, resistencia indígena',
          ['colonia'],
        ],
        [
          'Independencia y rebeliones',
          'Movimientos independentistas, creación de Bolivia',
          ['quien-fue-libertad', 'de-1781-a-1825'],
        ],
      ],
      [
        [
          'Mujeres lideresas y Estado Plurinacional',
          'Lideresas, Asamblea Constituyente',
          ['lideresas', 'constitucion'],
        ],
        [
          'La Constitución y una sociedad plural',
          'Derechos y deberes en la Constitución',
          ['derecho-deber'],
        ],
      ],
    ]),
  },
  6: {
    cn: temas(6, [
      [
        [
          'Del cuerpo a la célula',
          'Sistema glandular, niveles de organización, microorganismos',
          ['glandulas', 'organizacion', 'microbios'],
        ],
        ['Nutrición y drogas', 'Nutrientes, efectos de las drogas', ['arma-plato', 'di-que-no']],
        ['Descubriendo la pubertad', 'Lectura en familia', [], { lectura: LECTURA }],
      ],
      [
        [
          'Cuencas, agua y biodiversidad',
          'La cuenca, biodiversidad del Abya Yala',
          ['viaje-gota', 'de-donde'],
        ],
        [
          'Residuos y desastres',
          'Residuos orgánicos e inorgánicos, amenaza y riesgo',
          ['contenedor', 'amenaza-riesgo'],
        ],
        [
          'Materia y energía',
          'Tabla periódica, energía eléctrica, química y nuclear',
          ['minerales', 'que-energia'],
        ],
      ],
      [
        [
          'Plantas, suelo y cadena trófica',
          'Reproducción de plantas, cadena alimenticia',
          ['quien-come', 'semilla-arbol'],
        ],
        [
          'La atmósfera y el sistema solar',
          'Capas de la atmósfera, planetas',
          ['atmosfera', 'sistema-solar'],
        ],
      ],
    ]),
    cs: temas(6, [
      [
        ['Pueblos del Abya Yala', 'Pueblos originarios de América', [PINTA, 'abya-yala']],
        [
          'La colonia y la historia territorial',
          'Pérdidas territoriales por guerras y por tratados',
          ['mapa-cambio'],
        ],
      ],
      [
        [
          'El estaño y la Revolución de 1952',
          'Barones del estaño, Revolución Nacional, dictaduras',
          ['historia'],
        ],
        [
          'Convivir sin violencia',
          'Seguridad vial, inclusión, bullying',
          ['cruza-seguro', 'bullying'],
        ],
      ],
      [
        [
          'Economía, política y democracia',
          'Democracia representativa, participativa y comunitaria',
          ['democracia', 'elige'],
        ],
      ],
    ]),
  },
}

/** Los juegos que ya había en el rincón del explorador. */
export const EXPLORADOR = {
  mundo: { nombre: 'Mundo Bolivia: mapas y banderas', emoji: '🇧🇴' },
  pinta: { nombre: 'Pinta tu continente', emoji: '🌎' },
  rincon: { nombre: 'El rincón del explorador', emoji: '🧭' },
}
