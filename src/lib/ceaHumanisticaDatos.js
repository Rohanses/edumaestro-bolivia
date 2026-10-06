/**
 * Módulos de la formación HUMANÍSTICA de EPJA, transcritos de los Planes y
 * Programas de Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022),
 * pp. 13-19 (primaria) y 28-40 (secundaria). Se leyeron con pdfplumber por
 * columna y fila de la tabla (06-10-2026); no editar a mano sin el PDF delante.
 *
 * - Secundaria (Aplicados, Complementarios, Especializados): cada área tiene un
 *   Módulo I y, casi siempre, un Módulo II; donde el PDF no trae el II, ese
 *   lugar es un módulo EMERGENTE que define el centro.
 * - Primaria (Elementales, Avanzados): 12 Módulos Integrados Fundamentales
 *   (MIF), 3 por semestre, que integran las cuatro áreas alrededor de un tema
 *   generador; más 1 o 2 emergentes por semestre (hasta 400 h).
 */

export const MODULOS_SECUNDARIA_EPJA = {
  'Aprendizajes Aplicados (3er. Año)': {
    Matemática: [
      {
        n: 1,
        titulo: 'NÚMEROS RACIONALES EN LA VIDA FAMILIAR Y COMUNITARIA',
        unidades: [
          {
            titulo: 'SISTEMA PRODUCTIVO DE LAS FAMILIAS Y COMUNIDADES',
            subtemas: [
              'Representación de números racionales',
              'Operaciones con números racionales; adición, sustracción, multiplicación, división, aplicadas a la vida cotidiana y el trabajo',
            ],
          },
          {
            titulo: 'POTENCIACIÓN Y RADICACIÓN',
            subtemas: [
              'Propiedades',
              'Operaciones con potenciación y radicación',
              'Problemas y aplicaciones en la vida y el trabajo',
            ],
          },
          {
            titulo: 'RAZONES Y PROPORCIONES EN EL MANEJO DE LOS RECURSOS NATURALES',
            subtemas: [
              'Razón de cantidades homogéneas',
              'Proporciones',
              'Propiedades',
              'Cálculo de términos desconocidos de una proporción',
              'Magnitudes directamente e inversamente proporcionales',
              'Regla de tres simple en la vida familiar',
              'Porcentajes',
              'Resolución y cálculo del interés simple en el manejo de los recursos naturales',
              'Estadística aplicada',
              'Problemas comunitarios que usan razones y proporciones en procesos productivos',
              'Problemas aplicativos en la vida y el trabajo',
            ],
          },
        ],
      },
      {
        n: 2,
        titulo: 'EXPRESIONES ALGEBRAICAS EN LA VIDA SOCIAL Y ECONÓMICA',
        unidades: [
          {
            titulo: 'EXPRESIONES ALGEBRAICAS EN LA VIDA FAMILIAR Y COMUNAL',
            subtemas: ['Polinomios', 'Grados y orden de un polinomio'],
          },
          {
            titulo: 'OPERACIONES ALGEBRAICAS',
            subtemas: [
              'Operaciones con polinomios: adición, sustracción, multiplicación y división',
              'Productos notables',
              'Teorema del Binomio de Newton',
              'Cocientes notables',
            ],
          },
          {
            titulo: 'POTENCIACIÓN Y RADICACIÓN',
            subtemas: [
              'Propiedades',
              'Operaciones con exponentes y radicación',
              'Resolución de problemas',
            ],
          },
          {
            titulo: 'FACTORIZACIÓN DE POLINOMIOS',
            subtemas: ['Casos', 'Resolución de problemas'],
          },
          {
            titulo: 'FRACCIONES ALGEBRAICAS',
            subtemas: [
              'Simplificación de fracciones',
              'Máximo común divisor',
              'Mínimo común múltiplo',
              'Operaciones con fracciones algebraicas; adición, sustracción, multiplicación y división con fracciones algebraicas',
            ],
          },
        ],
      },
    ],
    'Ciencias Naturales': [
      {
        n: 1,
        titulo: 'CIENCIAS DE LA NATURALEZA EN ARMONÍA CON LA MADRE TIERRA',
        unidades: [
          {
            titulo: 'LA IMPORTANCIA DE LA QUÍMICA EN NUESTRA COTIDIANIDAD',
            subtemas: [
              'División de la química',
              'Fenómenos químicos en el diario vivir',
              'Importancia de la química en el desarrollo de los países',
              'Elementos químicos',
            ],
          },
          {
            titulo: 'COMPORTAMIENTO DE LA MATERIA Y ENERGÍA',
            subtemas: [
              'La materia',
              'Los estados de agregación de la materia',
              'Fenómenos químicos',
              'Mezcla y combinación',
              'Propiedades físicas y químicas de la materia',
            ],
          },
          {
            titulo: 'EL MUNDO MICROSCÓPICO DE LA QUÍMICA',
            subtemas: ['Estructura de la materia', 'Modelos atómicos', 'Núcleo del átomo'],
          },
          {
            titulo: 'LA FÍSICA EN EL DIARIO VIVIR',
            subtemas: [
              'Fenómenos físicos en el diario vivir',
              'Avance histórico de la física',
              'La física y otras ciencias',
              'La física en el diario vivir',
            ],
          },
          {
            titulo: 'LA BIOLOGÍA COMO CIENCIA',
            subtemas: [
              'Clasificación de la biología',
              'La biología estudio de la vida y evolución',
              'La biología en el contexto Aby Ayala',
              'Expansión de la biología en las regiones',
            ],
          },
          {
            titulo: 'LA MADRE TIERRA Y LOS SERES VIVOS',
            subtemas: [
              'Principios de la biología en armonía con la Madre Tierra',
              'La vida y toda manifestación de existencia en equilibrio armónico con la Madre Tierra',
            ],
          },
          {
            titulo: 'EL ORIGEN Y EVOLUCIÓN DE LA MADRE TIERRA Y EL COSMOS',
            subtemas: ['Origen de la Madre Tierra y el hombre', 'Eras geológicas'],
          },
        ],
      },
      {
        n: 2,
        titulo: 'IMPORTANCIA DE LA FÍSICA Y LA BIOLOGÍA EN LA COTIDIANIDAD',
        unidades: [
          {
            titulo: 'LA FÍSICA COMO CIENCIA DE LAS MEDIDAS',
            subtemas: [
              'Magnitudes fundamentales y derivadas de la física aplicados en la vida diaria',
              'Magnitudes escalares y vectoriales',
              'Notación científica',
              'Redondeo de cifras',
              'Cifras significativas',
              'Regla de tres simple',
              'Conversión de unidades',
              'El sistema de unidades en el diario vivir',
            ],
          },
          {
            titulo: 'VECTORES COMO MEDIDA Y REPRESENTACIÓN DE LA REALIDAD',
            subtemas: [
              'Diferencia entre magnitudes escalares y vectoriales',
              'Notación y representación gráfica de un vector',
              'Sistemas de vectores',
              'Operaciones matemáticas con vectores',
              'Adición y sustracción de vectores, métodos gráficos y analítico',
            ],
          },
          {
            titulo: 'FUNDAMENTOS DE BIOLOGÍA',
            subtemas: [
              'División de la biología',
              'Estructura de los organismos',
              'La geofísica como ciencia',
              'La tierra y el universo',
              'Calentamiento global, factores que afectan a la temperatura de la tierra',
            ],
          },
          {
            titulo: 'SISTEMAS DE RELACIÓN, PERCEPCIÓN Y COORDINACIÓN',
            subtemas: [
              'Principios de la biología universalidad, bioquímica, células y código genético',
              'Estructura de la vida y toda manifestación de existencia en equilibrio armónico con la Madre Tierra',
              'Célula: forma, tamaño, microscopios',
              'Partes de la células y funciones',
              'El cuerpo humano y su estructura',
            ],
          },
          {
            titulo:
              'LOS ALIMENTOS ANCESTRALES COMO MEDICINA ALTERNATIVA PARA PREVENCIÓN DE LAS ENFERMEDADES (COVID-19)',
            subtemas: [
              'Biodiversidad y su origen',
              'Clasificación, taxonomía y nomenclatura',
              'Importancia de la biodiversidad',
              'Los virus',
              'Pirámide y arco alimenticio hacia una vida saludable',
            ],
          },
        ],
      },
    ],
    'Comunicación y Lenguajes': [
      {
        n: 1,
        titulo: 'EL USO DE LA LENGUA SEGÚN EL CONTEXTO',
        unidades: [
          {
            titulo: 'EXPRESIONES Y NARRATIVAS ORALES',
            subtemas: [
              'Expresión oral de lenguas originarias desde los saberes propios y diversos',
              'La lengua originaria en el aula, familia y comunidad (reflexión crítica sobre el uso)',
              'Idioma, lengua, dialecto, habla y la diversidad lingüística',
              'Las funciones del lenguaje (función apelativa o conativa, referencial, emotiva, poética, fática o de contacto, metalingüística)',
              'El rescate de la identidad lingüística y cultural',
            ],
          },
          {
            titulo: 'EXPRESIONES ESCRITAS Y EL SIGNIFICADO DE LAS PALABRAS',
            subtemas: [
              'El origen de la escritura',
              'Expresión escrita de la lengua según el contexto',
              'Ramas de la lingüística: Morfológico; Fonológico; Sintáctico; Semántico; Pragmático',
            ],
          },
          {
            titulo: 'LA EVOLUCIÓN DE LA ESCRITURA',
            subtemas: [
              'La sílaba, palabra, frase, párrafo, oración y el texto aplicado en nuestra vida cotidiana',
              'Tipos de oraciones: Enunciativas; Interrogativas; Exclamativas; Desiderativas; Exhortativas; Dubitativas',
              'Las oraciones y su uso en las diversas situaciones comunicativas cotidianas',
              'El texto y su uso en la vida diaria',
              'Funciones gramaticales en la familia y la comunidad',
            ],
          },
        ],
      },
      {
        n: 2,
        titulo: 'TIPOLOGÍA TEXTUAL DESDE LA NARRATIVA PROPIA DE LA HISTORIA DE LOS PUEBLOS',
        unidades: [
          {
            titulo: 'LAS DIVERSAS FORMAS TEXTUALES',
            subtemas: [
              'La narrativa oral como identidad de los Pueblos Originarios',
              'Tipos de textos; Textos narrativos: el cuento y la leyenda, el mito, desde las sabidurías ancestrales; Textos descriptivos; Textos dialogados: piezas teatrales, narraciones, entrevistas; Textos explicativos; Textos argumentativos',
            ],
          },
          {
            titulo: 'LOS TEXTOS Y SU INTENCIONALIDAD',
            subtemas: [
              'Informativos: noticias, artículos de opinión, reportajes',
              'Persuasivos: anuncios publicitarios, discursos electorales y otros',
              'Prescriptivos: manuales,recetas, reglamentos, leyes, normas',
              'Literarios: poesía, novela, leyenda, fábula, etc',
              'Textos digitales: los chats, los correos electrónicos, los foros, las redes sociales como Facebook, los blogs y otros',
            ],
          },
          {
            titulo: 'NIVELES DE ORTOGRAFÍA Y RAZONAMIENTO VERBAL',
            subtemas: [
              'Taller de ortografía: uso de los signos de puntuación',
              'Taller de razonamiento verbal: desarrollo de las habilidades blandas (comunicación asertiva, resiliencia, empatía, compromiso, pensamiento crítico, creativo)',
            ],
          },
        ],
      },
    ],
    'Ciencias Sociales': [
      {
        n: 1,
        titulo: 'FILOSOFÍAS, COSMOVISIONES Y GEOGRAFÍA DE NUESTROS PUEBLOS',
        unidades: [
          {
            titulo: 'FILOSOFÍAS Y ESPIRITUALIDADES',
            subtemas: [
              'Ética',
              'Espiritualidades y religiones',
              'Valores sociocomunitarios',
              'El Cosmos y el equilibrio con la Madre Tierra',
            ],
          },
          {
            titulo: 'CONOCIENDO NUESTRO ABYA YALA',
            subtemas: [
              'Origen del Abya Yala',
              'Culturas del Abya Yala',
              'Territorios de nuestro Abya Yala',
            ],
          },
          {
            titulo: 'NUESTRO CONTEXTO GEOGRÁFICO',
            subtemas: [
              'Geósfera',
              'La atmósfera',
              'Cordilleras',
              'Mesetas',
              'Valles',
              'Quebradas',
              'Serranías',
              'Depresiones',
              'Ecosistemas',
            ],
          },
          {
            titulo: 'GEOGRAFÍA DEL ESTADO PLURINACIONAL',
            subtemas: [
              'Orografía de Bolivia',
              'Hidrografía de Bolivia',
              'Situación cartográfica',
              'Demografía: censos y migración',
            ],
          },
          {
            titulo: 'RECURSOS NATURALES «RENOVABLES/ NO RENOVABLES»',
            subtemas: [
              'La Madre Tierra en relación a los recursos naturales',
              'Sectores estratégicos y productivos',
              'Tiempo y clima',
              'La minería y la pesca',
              'La agricultura y la ganadería',
              'La industria',
              'El transporte y el comercio',
              'La fauna en peligro de extinción',
              'Los continentes',
            ],
          },
          {
            titulo: 'GEOGRAFÍA ECONÓMICA DEL ESTADO PLURINACIONAL',
            subtemas: [
              'Tierra y territorio',
              'Dinámica poblacional',
              'Geografía económica de Bolivia: tierra, territorio y población',
            ],
          },
          {
            titulo: 'POTENCIALIDADES Y VOCACIONES PRODUCTIVAS DEL ESTADO PLURINACIONAL',
            subtemas: [
              'Productividad de Bolivia',
              'Características generales',
              'Fortalecimiento de los recursos. naturales y estratégicos en las regiones',
            ],
          },
          {
            titulo: 'GEOGRAFÍA DE NUESTRO MUNICIPIO',
            subtemas: ['Demografía de nuestro municipio', 'Cartografía de nuestro municipio'],
          },
        ],
      },
    ],
  },
  'Aprendizajes Complementarios (4to. Año)': {
    Matemática: [
      {
        n: 1,
        titulo: 'ECUACIONES Y SU RELACIÓN CON LAS ACTIVIDADES DEL TRABAJO',
        unidades: [
          {
            titulo: 'ECUACIONES E INECUACIONES DE PRIMER GRADO',
            subtemas: [
              'Igualdades',
              'Ecuaciones lineales con una incógnita',
              'Gráficos',
              'Problemas que se resuelven con ecuaciones de primer grado con una incógnita, problemas situacionales',
              'Inecuaciones de primer grado',
              'Ecuación aplicada a la vida y al trabajo',
            ],
          },
          {
            titulo: 'SISTEMA DE ECUACIONES DE PRIMER GRADO CON DOS O MÁS INCÓGNITAS',
            subtemas: [
              'Sistema de ecuaciones con dos incógnitas',
              'Métodos de resolución',
              'Gráficas',
              'Problemas de aplicación',
            ],
          },
          {
            titulo: 'ECUACIONES E INECUACIONES DE SEGUNDO GRADO',
            subtemas: [
              'Ecuación de segundo grado con una incógnita',
              'Propiedades',
              'Métodos de resolución',
              'Práctica de resolución de problemas',
            ],
          },
        ],
      },
      {
        n: 2,
        titulo: 'LOGARITMOS, PROGRESIONES Y LÓGICA',
        unidades: [
          {
            titulo: 'LOGARITMOS',
            subtemas: [
              'Definición',
              'Propiedades',
              'Operaciones y Manejo de las TIC en el cálculo numérico',
              'Ecuaciones logarítmicas y exponenciales',
            ],
          },
          {
            titulo: 'PROGRESIONES',
            subtemas: [
              'Progresión aritmética',
              'Progresión geométrica',
              'Progresión armónica',
              'Práctica y resolución de problemas aplicados',
            ],
          },
          {
            titulo: 'LÓGICA FORMAL Y SIMBÓLICA PARA EL DESARROLLO DEL RAZONAMIENTO',
            subtemas: [
              'Proposiciones simples y compuestas',
              'Notaciones y conectivos lógicos',
              'Operaciones proposicionales',
              'Tablas de valor de verdad',
              'Clasificación de fórmulas proposicionales',
              'Equivalencia lógica',
              'Álgebra de proposiciones',
              'Leyes lógicas',
              'Simplificación de fórmulas proposicionales',
              'Circuito lógico: en serie y paralelo',
              'Inferencia lógica y reglas de inferencia',
              'Funciones proposicionales y su cuantificación',
            ],
          },
        ],
      },
    ],
    'Ciencias Naturales': [
      {
        n: 1,
        titulo: 'REACCIONES QUÍMICAS DEL CUERPO HUMANO EN MOVIMIENTO',
        unidades: [
          {
            titulo: 'TABLA PERIÓDICA DE ELEMENTOS',
            subtemas: [
              'Proceso histórico de la tabla periódica de elementos',
              'Configuración electrónica y periodicidad',
              'Estructura y organización de la tabla periódica de elementos',
              'Impacto ambiental y en la salud por el uso de elementos químicos',
            ],
          },
          {
            titulo: 'ENLACES QUÍMICOS, ESTRUCTURA Y PROPIEDADES',
            subtemas: ['Tipos de enlaces químicos', 'La regla del octeto y el par de electrones'],
          },
          {
            titulo: 'NOMENCLATURA DE LA QUÍMICA INORGÁNICA',
            subtemas: [
              'Notación y nomenclatura química',
              'Nombres y fórmulas químicas',
              'Números de oxidación',
              'Función óxidos metálicos',
              'Función óxidos no metálicos o anhídridos',
              'Función hidróxidos o bases',
              'Función ácidos (oxácidos e hidrácidos)',
              'Función sales (haloideas y oxisales)',
            ],
          },
          {
            titulo: 'REACCIONES QUÍMICAS',
            subtemas: [
              'Clases de reacciones químicas',
              'Estequiometria en la vida cotidiana',
              'Leyes fundamentales de la química',
              'La química y nuestras emociones',
            ],
          },
          {
            titulo: 'EL MUNDO DE LA MECÁNICA DEL MOVIMIENTO',
            subtemas: [
              'Principios para describir el movimiento',
              'Tipos de movimiento',
              'Movimiento uniforme rectilíneo',
              'Velocidad, distancia y tiempo',
              'Movimiento uniformemente variado',
              'Aceleración media y aceleración instantánea',
              'Caída libre',
              'Aceleración de la gravedad',
              'Movimiento parabólico',
              'Movimiento circular',
            ],
          },
          {
            titulo: 'LEYES DEL MOVIMIENTO DE NEWTON',
            subtemas: [
              'Fuerza e interacciones',
              'Primera ley de Newton',
              'Segunda ley de Newton',
              'Tercera ley de Newton',
              'Aplicaciones de las leyes de Newton en el diario vivir',
            ],
          },
          {
            titulo: 'ANATOMÍA, FISIOLOGÍA E HIGIENE',
            subtemas: [
              'Aparato digestivo',
              'Aparato circulatorio',
              'Aparato respiratorio',
              'Aparato excretor',
            ],
          },
          {
            titulo: 'FUNCIONES DE LOCOMOCIÓN',
            subtemas: [
              'Aparato locomotor',
              'Sistema óseo y sus cuidados',
              'Sistema articular',
              'Sistema muscular',
              'Sistema nervioso',
              'Sistema circulatorio',
              'Sistema excretor',
              'Sistema glandular y hormonal',
            ],
          },
          {
            titulo: 'ECOSISTEMA',
            subtemas: [
              'Biodiversidad en Bolivia',
              'Pisos ecológicos',
              'Flora y fauna en Bolivia',
              'Áreas protegidas',
              'Leyes de protección a la biodiversidad',
              'Amenazas sobre la Madre Tierra',
            ],
          },
        ],
      },
    ],
    'Comunicación y Lenguajes': [
      {
        n: 1,
        titulo: 'LITERATURAS Y FILOSOFÍAS DE LOS PUEBLOS HACIA EL RESCATE DE LA DIGNIDAD',
        unidades: [
          {
            titulo: 'LITERATURAS Y FILOSOFÍAS PROPIAS',
            subtemas: [
              'La literatura de los pueblos',
              'La narrativa legítima desde la memoria histórica, saberes y vivencias comunitarias de los pueblos',
              'Literatura boliviana',
              'Literatura quechua (arawi, wawaki, taki, wayñu)',
              'Literatura aimara y guaraní',
              'El plurilingüismo',
              'Épocas de la literatura boliviana (colonial, republicana, literatura desde 1900)',
              'Autores Bolivianos (producción literaria y bibliografía). ͳ Adela Zamudio. ͳ Jesús Lara. ͳ Gabriel René Moreno. ͳ Ricardo Jaimes Freire. ͳ Franz Tamayo. ͳ Fernando Diez de Medina. ͳ Nataniel Aguirre. ͳ Alcides Arguedas. ͳ Augusto Céspedes. ͳ Carlos Medinaceli. ͳ Raúl Botelho. ͳ Eduardo Mitre. ͳ Edmundo Paz Soldán. ͳ Oscar Cerruto. ͳ Jaime Sáenz Guzmán. ͳ Homero Carvalho. ͳ Gaby Vallejo de Canedo. ͳ Yolanda Bedregal. ͳ Antonio Paredes Candia. ͳ Antonio Díaz Villamil y otros',
            ],
          },
          {
            titulo: 'LITERATURA UNIVERSAL Y LATINOAMERICANA',
            subtemas: [
              'Literatura universal',
              'Autores de la literatura universal: Miguel de Cervantes, William Shakespeare, Franz Kafka, Jean Paul Sartre, Jorge Luis Borges y otros',
              'Géneros y figuras literarias',
              'Literatura latinoamericana',
              'Escritores latinoamericanos: Eduardo Galeano, Gabriel García Márquez, Mario Vargas Llosa, Isabel Allende, Julio Cortázar, Mario Benedetti, Gabriela Mistral, Octavio Paz y otros',
            ],
          },
          {
            titulo: 'EL ARTE Y LA CALIDAD EDUCATIVA',
            subtemas: [
              'La poesía como expresión del alma de los pueblos',
              'El teatro como herramienta de lucha, rebeldía, esperanza y reflejo de nuestra realidad',
              'El arte, como medio de expresión colectiva',
              'El folclore nacional',
              'La danza y la música como herramienta de transformación social',
            ],
          },
        ],
      },
    ],
    'Ciencias Sociales': [
      {
        n: 1,
        titulo: 'COSMOVISIÓN, HISTORIA Y CULTURAS DEL ABYA YALA',
        unidades: [
          {
            titulo: 'NOCIONES GENERALES DE HISTORIA',
            subtemas: ['Introducción a la historia', 'Importancia y división de la historia'],
          },
          {
            titulo: 'COSMOVISIONES DE LAS CULTURAS PREHISPÁNICAS',
            subtemas: [
              'Cosmovisiones de las culturas prehispánicas de Norteamérica',
              'Cosmovisiones de las culturas prehispánicas de Centroamérica o Mesoamérica',
              'Cosmovisiones de las culturas prehispánicas del Sur de América',
            ],
          },
          {
            titulo: 'EL ABYA YALA',
            subtemas: [
              'Culturas prehispánicas del centro y sur del Abya Yala',
              'Estructura económica, política, y vivencias sociales en el Abya Yala',
              'Expresiones culturales y espirituales en relación a la naturaleza de los pueblos y etnias culturales de los Andes, la Amazonía, el Oriente y el Chaco',
            ],
          },
          {
            titulo: 'LA INVASIÓN EUROPEA Y SUS CONSECUENCIAS SOCIOCULTURALES',
            subtemas: [
              'Características y estructura de la Época Colonial',
              'La colonización como instrumento de dominación',
            ],
          },
          {
            titulo: 'ANTECEDENTES Y HECHOS HISTÓRICOS PARA LA INDEPENDENCIA NACIONAL',
            subtemas: [
              'Rebeliones indígenas anticoloniales',
              'Movimientos libertarios por la independencia',
              'La ruptura del orden colonial',
            ],
          },
        ],
      },
      {
        n: 2,
        titulo: 'HISTORIA CRÍTICA DE BOLIVIA',
        unidades: [
          {
            titulo: 'SURGIMIENTO Y CONFIGURACIÓN DE LA REPÚBLICA',
            subtemas: [
              'Creación y fundación de la República',
              'La Confederación Perú-Bolivia',
              'La exclusión de los pueblos indígenas originarios en el nuevo escenario: económico, político, social y religioso',
              'Ley del 28 de septiembre de 1868 «arma legal» de la expropiación de tierras',
            ],
          },
          {
            titulo: 'EL CAUDILLISMO EN BOLIVIA',
            subtemas: [
              'La invasión y Guerra del Guano y el Salitre',
              'Tratados de Paz 1904, incumplimiento de tratados (Chile y Bolivia)',
              'Batalla de «Canchas Blancas y Batalla de Tambillo»',
            ],
          },
          {
            titulo: 'LOS PATRIARCAS DE LA PLATA',
            subtemas: [
              'El desarrollo de la Minería de la Plata',
              'El surgimiento del capitalismo en Bolivia',
              'Primera generación de partidos políticos: Conservador y liberal',
            ],
          },
          {
            titulo: 'NUESTRA HISTORIA EN EL SIGLO XX',
            subtemas: [
              'Las contradicciones entre el Norte y el Sur y la Guerra de la Goma',
              'Guerra por el Petróleo',
              'Nacionalismo revolucionario «las reformas nacionalistas «',
              'Dictaduras en Bolivia y el secuestro de la democracia',
              'El retorno a la democracia',
              'El neoliberalismo y las consecuencias económicas',
              'La Primera Gran Marcha Indígena por el Territorio y la Dignidad 1990',
            ],
          },
          {
            titulo: 'HACIA UNA RECONFIGURACIÓN DEL PAÍS',
            subtemas: [
              'Crisis política y social',
              'Guerra del agua',
              'Octubre negro',
              'Análisis socio crítico de hechos históricos nacionales «gobiernos en función 2004-2022»',
              'La Asamblea Constituyente 2005-2006',
              'Nueva Constitución Política del Estado Plurinacional de Bolivia',
              'Revolución Democrática Cultural: El nuevo Estado Plurinacional',
            ],
          },
        ],
      },
    ],
  },
  'Aprendizajes Especializados (5to. Año)': {
    Matemática: [
      {
        n: 1,
        titulo: 'TRIGONOMETRÍA',
        unidades: [
          {
            titulo: 'INTRODUCCIÓN A LA TRIGONOMETRÍA',
            subtemas: [
              'Sistemas de ángulos, conversiones',
              'Funciones trigonométricas',
              'Círculo trigonométrico',
              'Trigonometría aplicada a la vida y al trabajo',
            ],
          },
          {
            titulo: 'RESOLUCIÓN DE TRIÁNGULOS',
            subtemas: [
              'Teorema de Pitágoras',
              'Demostración geométrica del teorema de Pitágoras',
              'Planteamiento y resolución de problemas con el teorema de Pitágoras',
              'Triángulos rectángulos',
              'Triángulos oblicuángulos',
              'Problemas de aplicación',
              'Medidas de terrenos inclinados, de difícil acceso y otros',
              'Resolución de triángulos aplicada a la vida y el trabajo',
            ],
          },
          {
            titulo: 'IDENTIDADES Y ECUACIONES',
            subtemas: [
              'Identidades trigonométricas',
              'Ecuaciones trigonométricas',
              'Identidades y ecuaciones aplicadas a la vida y el trabajo',
            ],
          },
          {
            titulo: 'GEOMETRÍA PLANA Y ANALÍTICA',
            subtemas: [
              'Perímetros',
              'Áreas de figuras geométricas',
              'Lugares geométricos y ecuaciones geométricas',
            ],
          },
        ],
      },
    ],
    'Ciencias Naturales': [
      {
        n: 1,
        titulo: 'HIDROCARBUROS EN CONVIVENCIA CON LA MADRE TIERRA',
        unidades: [
          {
            titulo: 'LOS HIDROCARBUROS EN BOLIVIA',
            subtemas: [
              'Petróleo para construir y gas natural en Bolivia y el mundo',
              'Fuentes naturales de los compuestos orgánicos',
              'Aplicaciones de la química orgánica en el diario vivir',
            ],
          },
          {
            titulo: 'GRUPOS FUNCIONALES DE LOS COMPUESTOS ORGÁNICOS',
            subtemas: [
              'Hidrocarburos saturados: parafinas o alcanos',
              'Hidrocarburos insaturados con dobles enlaces: alquenos u olefinas',
              'Hidrocarburos insaturados con triples enlaces: alquinos o acetilenos',
              'Hidrocarburos alicíclicos',
              'Hidrocarburos aromáticos',
              'Derivados halogenados de los hidrocarburos',
              'Aplicación de los hidrocarburos en el diario vivir',
              'Polímeros y plásticos múltiples',
              'Los plásticos y la contaminación',
            ],
          },
          {
            titulo: 'COMPUESTOS OXIGENADOS',
            subtemas: ['Alcoholes y fenoles', 'Compuestos nitrogenados', 'Polimerización'],
          },
          {
            titulo: 'TRABAJO Y ENERGÍA MECÁNICA',
            subtemas: [
              'Trabajo constante y variable',
              'Potencia mecánica',
              'Energía mecánica-cinética',
            ],
          },
          {
            titulo: 'MOVIMIENTOS FÍSICOS APLICADOS A LA VIDA',
            subtemas: [
              'Cantidad de movimiento en una colisión',
              'Impulso y conservación de la cantidad de movimiento',
              'Choque y colisión',
            ],
          },
          {
            titulo: 'ONDAS, SONIDO Y LUZ EN EL DIARIO VIVIR',
            subtemas: [
              'Movimiento ondulatorio',
              'El sonido y el cuidado del sentido del oído',
              'La luz y la vista',
              'La visión y los instrumentos ópticos y sus cuidados',
            ],
          },
          {
            titulo:
              'SALUD SEXUAL E INTEGRAL EN LA FAMILIA Y LA COMUNIDAD, EDUCANDO CON RESPONSABILIDAD',
            subtemas: [
              'Educación Sexual e Integral',
              'Embarazos durante la adolescencia',
              'Responsabilidad paterna y materna en la adolescencia',
              'Información adecuada sobre sexualidad',
              'Participación en políticas públicas sobre sexualidad',
            ],
          },
        ],
      },
      {
        n: 2,
        titulo: 'IMPORTANCIA DE LOS CAMBIOS FISIOLÓGICOS Y EL VALOR DE LA VIDA',
        unidades: [
          {
            titulo: 'CAMBIOS QUÍMICOS EN LA MATERIA',
            subtemas: [
              'Reacciones químicas y ecuaciones químicas, aplicadas en actividades diarias',
              'la importancia del correcto uso del agua, soluciones y PH',
            ],
          },
          {
            titulo: 'AMINOÁCIDOS Y SU IMPORTANCIA',
            subtemas: ['Aminoácidos', 'Monosacáridos y polisacáridos', 'Proteínas', 'Lípidos'],
          },
          {
            titulo: 'CARGA ELÉCTRICA Y SU IMPORTANCIA',
            subtemas: [
              'Carga eléctrica',
              'Conductores, aislantes y cargas inducidas',
              'Campo eléctrico y fuerzas eléctricas',
              'Energías alternas',
            ],
          },
          {
            titulo: 'CORRIENTE ELÉCTRICA Y SU APLICACIÓN',
            subtemas: [
              'Fuerza electromotriz y circuitos',
              'Energía y potencia en circuitos eléctricos',
            ],
          },
          {
            titulo: 'CIRCUITOS ELÉCTRICOS',
            subtemas: ['Circuitos simples', 'Instrumentos para mediciones eléctricas'],
          },
          {
            titulo: 'CAMPOS MAGNÉTICOS',
            subtemas: ['Magnetismo natural', 'Definición de campo magnético'],
          },
          {
            titulo: 'LA PERPETUACIÓN DE LA VIDA',
            subtemas: [
              'Decidir sobre mi cuerpo y mi sexualidad con quién o quiénes me relaciono',
              'La reproducción y tipos de reproducción',
              'Enfermedades de transmisión sexual y sus consecuencias',
            ],
          },
          {
            titulo: 'EMBRIOLOGÍA',
            subtemas: [
              'El Aborto y sus consecuencias',
              'Planificación familiar',
              'Desarrollo fetal y lactancia',
              'Fundamentos y leyes de la herencia',
            ],
          },
        ],
      },
    ],
    'Comunicación y Lenguajes': [
      {
        n: 1,
        titulo: 'PRODUCCIÓN DE TEXTOS Y CULTURA LECTORA PROMOVIENDO LA DESPATRIARCALIZACIÓN',
        unidades: [
          {
            titulo: 'PRODUCCIÓN DE TEXTOS DESDE NUESTRAS EMOCIONES',
            subtemas: [
              'La producción de textos escritos desde los saberes y vivencias comunitarias a lo largo del tiempo',
              'Costumbres y tradiciones orales transmitidas de padres a hijos en el marco de la convivencia armónica',
              'Producción de textos escritos en lengua castellana y originaria (quechua, aimara, guaraní y según el contexto con temáticas referentes a la Despatriarcalización): ͳ Poemas. ͳ Canciones. ͳ Textos narrativos. ͳ Otros',
              'Cultura y comprensión lectora',
              'Interpretación y análisis crítico literario de diversas obras literarias',
              'La obra literaria',
            ],
          },
          {
            titulo: 'MÉTODOS, TÉCNICAS Y REDACCIÓN DE TEXTOS APLICADOS EN LA VIDA',
            subtemas: [
              'Métodos y técnicas de estudio: Subrayado: Mapas mentales, conceptuales, fichas de estudio esquemas, resumen, reseñas y cuadros sinópticos',
              'Redacción de: Cartas de solicitud; Convocatorias; Actas; Hoja de vida; Informes; Votos resolutivos; Memoriales; Pronunciamientos y otros',
            ],
          },
          {
            titulo: 'PARTICIPACIÓN EN DEMOCRACIA E IGUALDAD DE OPORTUNIDADES',
            subtemas: [
              'Técnicas participativas de investigación',
              'Debate y diálogo',
              'Mesa redonda',
              'Seminario y simposio',
              'Panel, exposición, descripción',
              'Encuentros de participación virtual, foros, videoconferencias',
            ],
          },
        ],
      },
      {
        n: 2,
        titulo:
          'ORATORIA, COMUNICACIÓN Y LIDERAZGO EN PREVENCIÓN DE LA VIOLENCIA Y DEFENSA DE LA MADRE TIERRA',
        unidades: [
          {
            titulo: 'NUESTRAS EXPRESIONES COMO MEDIO DE LIBERACIÓN',
            subtemas: [
              'La oratoria, como expresión de resistencia para eliminar toda forma de discriminación',
              'Técnicas del orador (el arte de persuadir por medio de la palabra)',
              'Estructura del discurso: Introducción, desarrollo y conclusión',
            ],
          },
          {
            titulo: 'LOS MEDIOS DE COMUNICACIÓN EN SENSIBILIZACIÓN Y PREVENCIÓN DE LA VIOLENCIA',
            subtemas: [
              'Medios de comunicación y las TIC promoviendo la igualdad y la importancia del rol de la mujer',
              'Las redes virtuales y la seguridad digital (beneficios/desventajas)',
              'Proceso de comunicación, programación, elaboración de guiones, cuñas, jingles, etc',
              'El valor del folclore nacional',
              'Música nacional e internacional y análisis de contenidos musicales',
              'Investigación: Proyectos comunitarios y productivos',
            ],
          },
          {
            titulo: 'PRODUCIENDO TEXTOS DESDE LAS PROBLEMÁTICAS Y POTENCIALIDADES DEL CONTEXTO',
            subtemas: [
              'Tipos de investigación: Etnográfica; Bibliográfica',
              'Producción de textos: Monografía (elaboración con base en temáticas de descolonización, despatriarcalización, violencia de género, cambio climático, racismo y discriminación, derechos humanos y más)',
            ],
          },
        ],
      },
    ],
    'Ciencias Sociales': [
      {
        n: 1,
        titulo: 'ELEMENTOS CONSTITUTIVOS DEL ESTADO PLURINACIONAL',
        unidades: [
          {
            titulo: 'LA PLURINACIONALIDAD',
            subtemas: ['Nacionalidad', 'Plurinacionalidad'],
          },
          {
            titulo: 'ESTADO REPUBLICANO Y EL ESTADO PLURINACIONAL',
            subtemas: [
              'El origen del Estado desde diferentes concepciones socioculturales',
              'La estructura organizativa del Estado Plurinacional de Bolivia',
            ],
          },
          {
            titulo: 'LOS PILARES DEL ESTADO PLURINACIONAL',
            subtemas: [
              'La pluralidad',
              'El pluralismo político',
              'El pluralismo económico',
              'El pluralismo jurídico',
              'El pluralismo cultural',
              'El pluralismo lingüístico dentro del proceso integrador del país',
              'La descolonización',
              'La despatriarcalización',
            ],
          },
          {
            titulo: 'ECONOMÍA COMUNITARIA Y PLURAL',
            subtemas: [
              'Economía privada, estatal, cooperativa y comunitaria',
              'La producción nacional, materias primas e industrializadas',
            ],
          },
          {
            titulo: 'COSMOVISIÓN DE LOS PUEBLOS',
            subtemas: [
              'Cosmovisiones de los pueblos de tierras altas',
              'Cosmovisiones de los pueblos de los valles',
              'Cosmovisiones de los pueblos de las tierras bajas',
            ],
          },
        ],
      },
      {
        n: 2,
        titulo: 'LEGISLACIÓN BOLIVIANA DESDE NUESTRAS COSMOVISIONES',
        unidades: [
          {
            titulo: 'HISTORIA CRÍTICA A TRAVÉS DEL TIEMPO',
            subtemas: [
              'Investigación histórica y análisis de la realidad mundial',
              'Investigación histórica y análisis de la realidad nacional',
            ],
          },
          {
            titulo: 'HISTORIA UNIVERSAL',
            subtemas: [
              'División de la historia: Prehistoria; Edad Antigua; Edad Media; Edad Moderna; Edad Contemporánea',
              'Conflictos mundiales',
              'Culturas antiguas',
            ],
          },
          {
            titulo: 'GEOPOLÍTICA',
            subtemas: ['Nociones generales de geopolítica', 'Geopolítica nacional de Bolivia'],
          },
          {
            titulo: 'GEOGRAFÍA LIMÍTROFE',
            subtemas: [
              'Geografía limítrofe mundial',
              'Geografía limítrofe nacional',
              'Cartografía general',
            ],
          },
          {
            titulo: 'LEGISLACIÓN BOLIVIANA',
            subtemas: ['La primera Constitución de Bolivia', 'Las reformas a la Constitución'],
          },
          {
            titulo: 'LA CONSTITUCIÓN POLÍTICA DEL ESTADO PLURINACIONAL',
            subtemas: [
              'Pirámide de Kelsen',
              'La estructura de la Constitución Política del Estado',
              'Cambios fundamentales del nuevo texto constitucional',
              'Derechos fundamentales, civiles y políticos de las personas según la Constitución Política del Estado',
            ],
          },
          {
            titulo: 'LAS LEYES NACIONALES',
            subtemas: [
              'Los estatutos autonómicos, las cartas orgánicas y la legislación departamental, municipal e indígena',
              'Ley No. 348 «Ley Integral para Garantizar a las Mujeres una Vida libre de Violencia»',
              'Ley No. 045 «Ley Contra el Racismo y toda Forma de Discriminación»',
              'Ley No. 548 «Código Niña, Niño y Adolescente»',
              '«Ley General del Trabajo y Código de las familias»',
              'Ley No. 004 «Ley de Lucha contra la Corrupción, Enriquecimiento ilícito e Investigación de fortunas Marcelo Quiroga Santa Cruz»',
              'Ley No. 223 «Ley General para Personas con Discapacidad»',
              '.Ley No. 070 «Ley de la Educación Avelino Siñani – Elizardo Pérez»',
              'Ley N° 450 «Ley de 4 de Diciembre de 2013 Ley de Protección a Naciones y Pueblos Indígenas Originarios en situación de alta vulnerabilidad»',
              'Otras',
            ],
          },
        ],
      },
    ],
  },
}

export const MIF_PRIMARIA_EPJA = [
  {
    n: 1,
    etapa: 'Aprendizajes Elementales (1er. Año)',
    semestre: 1,
    ambito: 'La vida en familia',
    titulo: 'LA SALUD DE LA FAMILIA',
    horas: 120,
    unidades: [
      'Alimentación saludable',
      'Prevención de enfermedades',
      'Tratamiento de enfermedades',
    ],
    contenidos: {
      'Comunicación y Lenguajes': [
        'Gramática',
        'La palabra',
        'Reconocimiento de la fuerza de voz en las palabras',
        'Frases',
      ],
      Matemática: [
        'Tipos de números',
        'Números naturales',
        'Valor posicional (unidad, decena, centena, mil)',
        'Unidades de peso',
        'Noción de proporción',
      ],
      'Ciencias Naturales': [
        'Alimentación',
        'Clasificación de alimentos',
        'Prevención de enfermedades',
        'Clasificación de los seres vivos (bacterias, virus...)',
        'Partes del cuerpo humano',
        'Higiene',
      ],
      'Ciencias Sociales': [
        'Expresiones culturales: La alimentación',
        'Tratamientos medicinales desde las sabidurías de los pueblos',
      ],
    },
  },
  {
    n: 2,
    etapa: 'Aprendizajes Elementales (1er. Año)',
    semestre: 1,
    ambito: 'La vida en familia',
    titulo: 'ECONOMÍA FAMILIAR',
    horas: 120,
    unidades: [
      'Actividades de la familia',
      'Recursos de la familia',
      'Uso de los recursos de la familia',
    ],
    contenidos: {
      'Comunicación y Lenguajes': [
        'La oración',
        'Sujeto - verbo - predicado',
        'Pronombres',
        'Tipos de Oración',
      ],
      Matemática: [
        'Composición y descomposición de números naturales',
        'Relación: mayor, igual, menor',
        'Suma y Resta, inicios',
        'Valor posicional (unidad de mil)',
      ],
      'Ciencias Naturales': [
        'La materia',
        'Estados de la materia',
        'Estado sólido',
        'Estado líquido',
        'Estado gaseoso',
      ],
      'Ciencias Sociales': [
        'Formas de trabajo en mi comunidad',
        'Reciprocidad',
        'El trabajo (el ayni, la minka, el ayllu)',
        'La familia y el trabajo',
        'Ley general del trabajo',
      ],
    },
  },
  {
    n: 3,
    etapa: 'Aprendizajes Elementales (1er. Año)',
    semestre: 1,
    ambito: 'La vida en familia',
    titulo: 'ESPACIO FAMILIAR COMUNITARIO',
    horas: 120,
    unidades: [
      'Nuestro espacio familiar',
      'Los servicios básicos en la vida de la familia',
      'Los recursos naturales y su importancia en la comunidad',
    ],
    contenidos: {
      'Comunicación y Lenguajes': [
        'Uso de mayúsculas y minúsculas',
        'Palabras compuestas',
        'Acentuación vocales fuertes, débiles, hiatos',
        'Tipos de acentuación: ortográfico y prosódico',
      ],
      Matemática: [
        'Multiplicación y división',
        'Figuras geométricas',
        'Unidades de medida, longitud y superficie',
        'Capacidad y conversiones',
      ],
      'Ciencias Naturales': [
        'Recursos renovables y no renovables',
        'Energía solar',
        'Mapas solares',
        'Bosques',
        'Tipos de bosques',
        'Productos agrícolas',
        'Minerales',
        'Hidrocarburos',
      ],
      'Ciencias Sociales': [
        'Localización geográfica (identificación de lugares específicos del planeta)',
        'El uso de diversas herramientas como mapas, brújulas para localizar espacios',
      ],
    },
  },
  {
    n: 4,
    etapa: 'Aprendizajes Elementales (1er. Año)',
    semestre: 2,
    ambito: 'La vida en comunidad',
    titulo: 'VIVIR EN COMUNIDAD',
    horas: 100,
    unidades: [
      'Nuestra comunidad de vida',
      'Tradiciones y costumbres de nuestra comunidad',
      'El uso del tiempo en nuestra comunidad',
    ],
    contenidos: {
      'Comunicación y Lenguajes': [
        'Funciones gramaticales: Oración, frases (sustantivo, verbo, adjetivo, artículo, etc.)',
        'Ortografía (signos de puntuación: punto, coma, punto y coma, dos puntos)',
        'Idea principal, idea secundaria de un texto',
        'Uso de la c, s, z, b y v',
        'Producción de textos (invitaciones, felicitaciones, avisos)',
      ],
      Matemática: [
        'Tiempo, unidades de medidas de tiempo',
        'Zonas horarias',
        'Perímetros y áreas',
        'Ángulos',
      ],
      'Ciencias Naturales': [
        'La espiritualidad desde la naturaleza',
        'Vivir en comunidad con la Madre Tierra',
        'Sistemas de vida',
      ],
      'Ciencias Sociales': [
        'Tipos de calendario',
        'Periodificación y Eras geológicas',
        'Culturas locales',
        'Límites departamentales',
      ],
    },
  },
  {
    n: 5,
    etapa: 'Aprendizajes Elementales (1er. Año)',
    semestre: 2,
    ambito: 'La vida en comunidad',
    titulo: 'ORGANIZACIÓN COMUNITARIA',
    horas: 100,
    unidades: ['Formas de organización de mi comunidad', 'Vida comunitaria', 'Formas de gobierno'],
    contenidos: {
      'Comunicación y Lenguajes': [
        'Producción de textos (citaciones, resoluciones, solicitudes, actas, cartas personales)',
        'Tiempos verbales (conjugación pasado, presente, futuro)',
        'Abreviaciones redacción',
        'Usos: j, g, h',
        'Medios de comunicación',
      ],
      Matemática: [
        'Fracciones y quebrados (mínimo común múltiplo, máximo común divisor)',
        'Números decimales',
        'División/Proporciones',
        'Intercambio de monedas',
      ],
      'Ciencias Naturales': [
        'La célula',
        'Tipos de célula',
        'Célula animal y vegetal',
        'División celular',
      ],
      'Ciencias Sociales': [
        'Formas de participación',
        'Tipos de organización y comunidad',
        'DD.HH. y ciudadanía',
        'Formas de gobierno',
        'Roles sociales',
      ],
    },
  },
  {
    n: 6,
    etapa: 'Aprendizajes Elementales (1er. Año)',
    semestre: 2,
    ambito: 'La vida en comunidad',
    titulo: 'SABERES Y CONOCIMIENTOS DE MI COMUNIDAD',
    horas: 100,
    unidades: [
      'Recuperación de cuentos, costumbres y tradiciones ancestrales de mi comunidad',
      'Valores sociocomunitarios desde nuestras costumbres y tradiciones',
      'La espiritualidad y la vida en armonía',
      'La creación de mi comunidad y los orígenes de la vida',
    ],
    contenidos: {
      'Comunicación y Lenguajes': [
        'Ortografía (signos de puntuación: uso de puntos suspensivos, guión y paréntesis)',
        'Acentuación: Palabras agudas, graves, esdrújulas y sobreesdrújulas',
        'Producción de textos (citaciones, resoluciones, solicitudes, actas, cartas personales)',
        'Textos narrativos (testimonios y leyendas)',
      ],
      Matemática: [
        'Proporciones',
        'Tipos de fracciones (propia, impropia y operaciones)',
        'Uso de la calculadora',
        'Diámetro y perímetro',
      ],
      'Ciencias Naturales': [
        'El origen de la vida',
        'El cosmos, Universo y Sistema solar',
        'Origen de la vida desde los Saberes y Conocimientos propios, religiosos y científicos',
      ],
      'Ciencias Sociales': [
        'Valores Sociocomunitarios',
        'Filosofías y Cosmovisiones',
        'Las espiritualidades de nuestros pueblos',
      ],
    },
  },
  {
    n: 7,
    etapa: 'Aprendizajes Avanzados (2do. Año)',
    semestre: 1,
    ambito: 'La vida en el país',
    titulo: 'BOLIVIA: CULTURAS Y ECOSISTEMAS',
    horas: 100,
    unidades: [
      'Nuestras culturas y su espacio',
      'Historia de nuestras culturas',
      'Invasión y régimen cultural colonial',
    ],
    contenidos: {
      'Comunicación y Lenguajes': [
        'Preposición, conjunción, adverbio y artículo',
        'Signos de puntuación (exclamación, interrogación y admiración)',
      ],
      Matemática: ['Operaciones con fracciones', 'Potenciación de números naturales'],
      'Ciencias Naturales': [
        'Ecosistemas',
        'Ecosistemas y pisos ecológicos',
        'Los seres humanos y los ecosistemas',
      ],
      'Ciencias Sociales': [
        'Culturas precolombinas',
        'Pisos ecológicos',
        'Relaciones interculturales',
      ],
    },
  },
  {
    n: 8,
    etapa: 'Aprendizajes Avanzados (2do. Año)',
    semestre: 1,
    ambito: 'La vida en el país',
    titulo: 'RESISTENCIA Y LUCHA CONTRA EL COLONIALISMO EN BOLIVIA',
    horas: 80,
    unidades: [
      'El colonialismo y el surgimiento de la resistencia',
      'Lo colonial en la República',
      'Lo colonial en la Bolivia del siglo XX',
    ],
    contenidos: {
      'Comunicación y Lenguajes': [
        'Signos de puntuación (comillas, corchetes y llaves)',
        'Abreviación y conectores',
        'Siglas',
      ],
      Matemática: ['Sistema monetario', 'Radicación y raíz cuadrada y cúbica'],
      'Ciencias Naturales': [
        'Los seres vivos',
        'Fisiología y genética',
        'Fisiología humana',
        'Genética y herencia',
      ],
      'Ciencias Sociales': [
        'Conquista y colonización',
        'Líderes indígenas y originarios',
        'Fundación de las ciudades',
      ],
    },
  },
  {
    n: 9,
    etapa: 'Aprendizajes Avanzados (2do. Año)',
    semestre: 1,
    ambito: 'La vida en el país',
    titulo: 'ESTADO PLURINACIONAL DE BOLIVIA',
    horas: 100,
    unidades: [
      'Lucha por nuestros recursos y derechos',
      'De la República al Estado Plurinacional',
      'La Constitución Política del Estado',
      'Hacia una nueva visión de país',
    ],
    contenidos: {
      'Comunicación y Lenguajes': [
        'Oraciones y frases compuestas',
        'Géneros literarios: Lírico y dramático',
        'Sinónimos y antónimos',
      ],
      Matemática: ['Regla de tres simple', 'Porcentajes'],
      'Ciencias Naturales': [
        'Seguridad y soberanía alimentaria',
        'Producción de alimentos',
        'Alimentación saludable',
        'Alimentos orgánicos y transgénicos',
      ],
      'Ciencias Sociales': [
        'Vivir Bien',
        'Derechos y deberes ciudadanos y comunitarios',
        'Constitución Política del Estado',
        'Estado Plurinacional',
      ],
    },
  },
  {
    n: 10,
    etapa: 'Aprendizajes Avanzados (2do. Año)',
    semestre: 2,
    ambito: 'La vida en el cosmos',
    titulo: 'CONOCIENDO OTRAS CULTURAS',
    horas: 100,
    unidades: [
      'Invasión y colonización en el Abya Yala',
      'Culturas y resistencias a la colonia',
      'Culturas del Norte del Abya Yala',
      'Diversidad cultural y colonización del mundo',
    ],
    contenidos: {
      'Comunicación y Lenguajes': [
        'Producción de textos',
        'Escritura ideográfica',
        'Géneros literarios',
      ],
      Matemática: ['Ángulos', 'Figuras y cuerpos geométricos', 'Cálculo de volumen'],
      'Ciencias Naturales': [
        'Anatomía',
        'El cuerpo humano',
        'Aparatos y sistemas',
        'Reproducción y crecimiento',
      ],
      'Ciencias Sociales': [
        'Conquista y colonización en el mundo',
        'Diversidad cultural',
        'Formas de resistencia',
        'Saberes y conocimientos de los pueblos',
        'Racismo y discriminación',
        'Diversidad cultural y la interculturalidad',
        'Las grandes civilizaciones del mundo',
      ],
    },
  },
  {
    n: 11,
    etapa: 'Aprendizajes Avanzados (2do. Año)',
    semestre: 2,
    ambito: 'La vida en el cosmos',
    titulo: 'FENÓMENOS NATURALES Y CAMBIO CLIMÁTICO',
    horas: 100,
    unidades: [
      'Fenómenos y desastres naturales',
      'Cambio climático',
      'Armonía con la Madre Tierra',
    ],
    contenidos: {
      'Comunicación y Lenguajes': [
        'Producción de textos',
        'Morfología de textos',
        'Lingüística y el lenguaje de la naturaleza',
        'Ramas de la lingüística',
      ],
      Matemática: ['Promedios', 'Estadística', 'Lectura de mapas'],
      'Ciencias Naturales': [
        'Cambio climático',
        'Efecto invernadero',
        'Deforestación',
        'Impactos ambientales',
        'Madre Tierra',
        'Pachamama',
        'Flora y Fauna',
        'Ley No. 300, Ley de Derechos de la Madre Tierra',
      ],
      'Ciencias Sociales': [
        'Filosofías y Cosmovisiones',
        'El Vivir Bien',
        'Equilibrio y armonía entre la Madre Tierra y el Cosmos',
      ],
    },
  },
  {
    n: 12,
    etapa: 'Aprendizajes Avanzados (2do. Año)',
    semestre: 2,
    ambito: 'La vida en el cosmos',
    titulo: 'TECNOLOGÍAS DE USO COTIDIANO',
    horas: 80,
    unidades: [
      'La tecnología en la vida cotidiana',
      'El desarrollo y evolución de la tecnología',
      'El desarrollo productivo y la tecnología',
    ],
    contenidos: {
      'Comunicación y Lenguajes': ['Producción de textos', 'Sintaxis', 'Concordancia y coherencia'],
      Matemática: ['Estadística y aplicaciones', 'Tecnologías de información y comunicación'],
      'Ciencias Naturales': [
        'Recursos Naturales (producción de tecnologías)',
        'Energías renovables y desarrollo sostenible en Bolivia',
        'Tecnologías transgénicas',
        'Sistema alimentario',
      ],
      'Ciencias Sociales': [
        'Derechos y deberes ciudadanos',
        'Revoluciones tecnológicas',
        'Generaciones tecnológicas',
        'Tecnologías propias',
        'Tecnologías alternativas y Vivir Bien',
      ],
    },
  },
]

/** Horas de los módulos emergentes de cada semestre de la etapa. */
export const EMERGENTES_PRIMARIA_EPJA = {
  'Aprendizajes Elementales (1er. Año)': {
    1: [40],
    2: [60, 40],
  },
  'Aprendizajes Avanzados (2do. Año)': {
    1: [60, 60],
    2: [60, 60],
  },
}
