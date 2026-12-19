/**
 * La cartilla de Secundaria: Biología-Geografía (bio), Física (fis, desde 3.°),
 * Química (qui, desde 3.°) y Ciencias Sociales (cs), 1.° a 6.° (plan
 * https://claude.ai/artifact/U6vzwoXB91SpuzVrwpZoP4). Un tema por trimestre,
 * de los Planes y Programas de Secundaria 2023.
 *
 * Sexualidad, reproducción, anticoncepción, infecciones de transmisión sexual,
 * trastornos de la alimentación y violencia de género van como lectura en
 * familia, sin juego (en violencia, sólo «¿A quién pido ayuda?»).
 */
import { M, T, crear } from './armarCartillaSec.js'

const { juegos, J } = crear()
export const JUEGOS_CIENCIAS_SEC = juegos

const SIGUIENTE = '¿Cuál es el paso siguiente?'

// ═════════════════════════════ BIOLOGÍA - GEOGRAFÍA ═════════════════════════
const b1 = J(1, 'bio')
const b2 = J(2, 'bio')
const b3 = J(3, 'bio')
const b4 = J(4, 'bio')
const b5 = J(5, 'bio')
const b6 = J(6, 'bio')

const BIO = {
  1: [
    [
      T(
        'El universo y el origen de la vida',
        'El universo, el sistema solar, el origen de la vida, los reinos',
        [
          b1(
            'sistema-solar',
            '🪐',
            'Arma el sistema solar',
            'dibujo',
            'Pon cada nombre en su lugar.',
            {
              titulo: 'El sistema solar',
              partes:
                '☀️ La estrella del centro=Sol|🪨 El más cercano al Sol=Mercurio|🌕 El más caliente, con nubes ácidas=Venus|🌍 Nuestro planeta=Tierra|🔴 El planeta rojo=Marte|🟠 El más grande=Júpiter|💍 El de los anillos más famosos=Saturno|🔵 El más lejano=Neptuno',
            },
          ),
          b1('reino', '🍄', '¿Qué reino es?', 'canastas', 'Clasifica cada ser vivo.', {
            pregunta: '¿A qué reino pertenece?',
            grupos: {
              Hongos: '🍄 Champiñón|🍞 Moho del pan|Levadura',
              Plantas: '🌵 Cactus|🌽 Maíz|🌳 Kewiña',
              Animales: '🦙 Llama|🐸 Rana del Titicaca|🦅 Cóndor',
              'Bacterias (móneras)': 'Bacteria del yogur|Bacteria del cólera|Bacterias del suelo',
            },
          }),
        ],
      ),
    ],
    [
      T('La célula y la materia', 'La célula, procariotas y eucariotas, cambios de la materia', [
        b1('celula', '🔬', 'Arma la célula', 'dibujo', 'Pon cada nombre en su lugar.', {
          titulo: 'La célula',
          partes:
            '🟡 Controla la célula y guarda el ADN=Núcleo|🧱 Cubre la célula y deja pasar sustancias=Membrana celular|💧 Líquido donde flotan los organelos=Citoplasma|⚡ Produce la energía=Mitocondria|🌿 Hace la fotosíntesis (solo en plantas)=Cloroplasto|🟩 Pared dura de la célula vegetal=Pared celular',
        }),
        b1('procariota', '🦠', '¿Procariota o eucariota?', 'canastas', '¿Tiene núcleo o no?', {
          pregunta: '¿Qué tipo de célula es?',
          grupos: {
            'Procariota (sin núcleo)': 'Bacteria del yogur|Bacteria E. coli|Cianobacteria',
            'Eucariota (con núcleo)': 'Célula de la hoja|Neurona|Glóbulo blanco|Levadura',
          },
        }),
        b1(
          'cambio',
          '🔥',
          '¿Cambio físico o químico?',
          'canastas',
          '¿Se forma una sustancia nueva?',
          {
            pregunta: '¿Es un cambio físico o químico?',
            grupos: {
              'Cambio físico':
                '🧊 El hielo se derrite|✂️ Cortar papel|🥤 Disolver azúcar en agua|🫙 Romper un vaso',
              'Cambio químico':
                '🔥 Quemar leña|🍎 La manzana cortada se oscurece|🍞 Hornear pan|🔩 El clavo se oxida',
            },
          },
        ),
      ]),
      T(
        'Mi cuerpo cambia',
        'Sexualidad, pubertad y cuidado del cuerpo',
        [],
        'Lean juntos el texto del colegio sobre los cambios de la adolescencia. Conversen con calma: qué cambios son normales, cómo cuidar la higiene y que nadie tiene derecho a tocar su cuerpo sin permiso. Si algo le preocupa, que sepa que puede contarlo en casa o a una persona de confianza del colegio.',
      ),
    ],
    [
      T(
        'Medir, la Tierra y los suelos',
        'Unidades de medida, la Tierra, los suelos, las cadenas alimentarias',
        [
          M('cambio'),
          b1('suelo', '🌱', '¿Qué daña el suelo?', 'canastas', 'El suelo también se cuida.', {
            pregunta: '¿Daña o cuida el suelo?',
            grupos: {
              'Daña el suelo':
                'Quemar los pastizales (chaqueo)|Tirar basura y plásticos|Usar demasiados agroquímicos|Talar el bosque',
              'Cuida el suelo':
                'Rotar los cultivos|Hacer terrazas en las laderas|Usar abono de lombriz|Plantar árboles',
            },
          }),
          b1('cadena', '🐾', '¿Quién se come a quién?', 'linea', 'Ordena la cadena alimentaria.', {
            lineas: [
              { titulo: 'En el altiplano', pasos: 'Pasto (ichu)>Vicuña>Puma' },
              { titulo: 'En el lago Titicaca', pasos: 'Algas>Karachi>Trucha>Ser humano' },
              { titulo: 'En la Amazonía', pasos: 'Hojas>Oruga>Rana>Serpiente>Águila harpía' },
            ],
          }),
        ],
      ),
    ],
  ],
  2: [
    [
      T('Nutrición y sentidos', 'Los nutrientes, los órganos de los sentidos', [
        b2('nutrientes', '🍽️', 'Arma el plato', 'canastas', '¿Qué nutriente da sobre todo?', {
          pregunta: '¿Qué nutriente da sobre todo?',
          grupos: {
            'Carbohidratos (energía)': '🍞 Pan|🥔 Papa|🍚 Arroz|🍝 Fideo',
            'Proteínas (crecer)': '🥚 Huevo|🍗 Pollo|🫘 Frejol|🧀 Queso',
            'Vitaminas y minerales': '🥕 Zanahoria|🍊 Naranja|🥬 Espinaca|🍌 Plátano',
            Grasas: '🥑 Palta|🥜 Maní|🧈 Mantequilla|🫒 Aceite',
          },
        }),
        b2('sentidos', '👁️', 'Los sentidos por dentro', 'dibujo', 'Pon cada nombre en su lugar.', {
          titulo: 'Los sentidos por dentro',
          partes:
            '👁️ Recibe la luz al fondo del ojo=Retina|👂 Vibra con el sonido=Tímpano|👅 Distinguen los sabores=Papilas gustativas|👃 Detecta los olores dentro de la nariz=Mucosa olfativa|✋ Sienten el calor y el dolor=Receptores de la piel|🌀 Cuidan el equilibrio, en el oído interno=Canales semicirculares',
        }),
      ]),
      T(
        'Reproducción y alimentación sana',
        'Reproducción humana, salud sexual, trastornos de la alimentación',
        [],
        'Lean juntos el texto del colegio. Hablen de cómo cuidar la salud en esta etapa y de comer bien sin dietas extremas. Si notan que deja de comer, come a escondidas o se obsesiona con su peso, busquen ayuda en el centro de salud: los trastornos de la alimentación se tratan.',
      ),
    ],
    [
      T(
        'Mezclas, elementos y unidades',
        'Mezclas y cómo separarlas, elementos químicos, unidades',
        [
          b2('separa', '⚗️', 'Separa la mezcla', 'parejas', 'Cada mezcla con su método.', {
            pregunta: '¿Cómo separas {a}?',
            pares:
              'agua y arena=Filtrar|agua y aceite=Decantar|sal disuelta en agua=Evaporar|limaduras de hierro y arena=Con un imán|piedras y arena=Tamizar|agua y alcohol=Destilar',
          }),
          b2('simbolos', '🧪', 'Símbolos de la tabla', 'parejas', 'Cada elemento con su símbolo.', {
            pregunta: '¿Cuál es el símbolo de {a}?',
            pares:
              'Oxígeno=O|Hidrógeno=H|Carbono=C|Hierro=Fe|Oro=Au|Plata=Ag|Estaño=Sn|Litio=Li|Sodio=Na',
          }),
        ],
      ),
    ],
    [
      T(
        'Sol, Tierra y Luna, la energía',
        'Movimientos de la Tierra, fases de la Luna, eclipses, fuentes de energía',
        [
          b2('fases', '🌓', 'Fases y eclipses', 'quehacer', 'El Sol, la Tierra y la Luna.', {
            pregunta: '¿Qué es?',
            casos: [
              ['La Luna se ve toda iluminada', 'Luna llena', 'Luna nueva', 'Cuarto creciente'],
              ['No se ve la Luna', 'Luna nueva', 'Luna llena', 'Cuarto menguante'],
              [
                'La Luna se pone entre el Sol y la Tierra y tapa el Sol',
                'Eclipse de Sol',
                'Eclipse de Luna',
                'Luna llena',
              ],
              [
                'La Tierra se pone entre el Sol y la Luna y su sombra la tapa',
                'Eclipse de Luna',
                'Eclipse de Sol',
                'Luna nueva',
              ],
              [
                '¿Por qué hay día y noche?',
                'La Tierra gira sobre sí misma (rotación)',
                'La Tierra gira alrededor del Sol',
                'La Luna tapa el Sol',
              ],
              [
                '¿Por qué hay estaciones?',
                'La Tierra está inclinada mientras gira alrededor del Sol',
                'La Tierra se acerca y se aleja mucho del Sol',
                'La Luna cambia de fase',
              ],
            ],
          }),
          b2(
            'renovable',
            '☀️',
            '¿Renovable o no?',
            'canastas',
            'Fuentes de energía de Bolivia y del mundo.',
            {
              pregunta: '¿Es renovable o no renovable?',
              grupos: {
                Renovable:
                  '☀️ Solar (Oruro)|🌬️ Eólica (Qollpana)|💧 Hidroeléctrica|🌋 Geotérmica (Laguna Colorada)',
                'No renovable': '⛽ Petróleo|🔥 Gas natural|⚫ Carbón|☢️ Uranio',
              },
            },
          ),
        ],
      ),
    ],
  ],
  3: [
    [
      T('El cuerpo animal', 'Cómo están hechos y cómo viven los animales', [
        b3('animal', '🐟', 'Arma el animal', 'dibujo', 'Pon cada nombre en su lugar.', {
          titulo: 'Cómo están hechos los animales',
          partes:
            '🐟 Le sirven para respirar en el agua=Branquias|🐦 Cubren el cuerpo del ave=Plumas|🐍 Cubren a los reptiles=Escamas|🦙 Tiene varias cámaras para rumiar=Estómago de la llama|🐸 Los anfibios respiran también por la=Piel|🦋 Sostiene por fuera al insecto=Exoesqueleto',
        }),
      ]),
    ],
    [
      T('La digestión', 'El sistema digestivo y sus órganos', [
        b3('bocado', '🍲', 'El viaje del bocado', 'linea', 'Ordena el camino de la comida.', {
          lineas: [
            {
              titulo: 'El viaje del bocado',
              pasos: 'Boca>Faringe>Esófago>Estómago>Intestino delgado>Intestino grueso',
            },
            {
              titulo: '¿Qué pasa en cada parte?',
              pasos:
                'Se mastica y se mezcla con saliva>Baja por el esófago>Se deshace con los jugos gástricos>Se absorben los nutrientes>Se absorbe el agua y salen los desechos',
            },
          ],
        }),
      ]),
    ],
    [
      T('Geografía física', 'Litósfera, hidrósfera y atmósfera', [
        b3(
          'esferas',
          '🌎',
          '¿Litósfera, hidrósfera o atmósfera?',
          'canastas',
          'Las capas de la Tierra.',
          {
            pregunta: '¿A qué capa pertenece?',
            grupos: {
              Litósfera: 'Las montañas de los Andes|Rocas y suelos|El volcán Sajama',
              Hidrósfera: 'El lago Titicaca|El río Amazonas|Los glaciares del Illimani',
              Atmósfera: 'Las nubes|El aire que respiramos|La capa de ozono',
            },
          },
        ),
      ]),
    ],
  ],
  4: [
    [
      T('Huesos, articulaciones y músculos', 'Sistema óseo, articulaciones, sistema muscular', [
        b4('esqueleto', '🦴', 'Arma el esqueleto', 'dibujo', 'Pon cada nombre en su lugar.', {
          titulo: 'El esqueleto',
          partes:
            '💀 Protege el cerebro=Cráneo|🦴 Protegen el corazón y los pulmones=Costillas|🔗 Sostiene el cuerpo y protege la médula=Columna vertebral|💪 Hueso del brazo=Húmero|🦵 El hueso más largo=Fémur|🦶 El hueso de la rodilla=Rótula|🫁 Hueso plano del pecho=Esternón',
        }),
        b4(
          'articulacion',
          '🦵',
          '¿Qué articulación es?',
          'parejas',
          'Cada articulación con su movimiento.',
          {
            pregunta: '¿Qué articulación es {a}?',
            pares:
              'la rodilla=Bisagra: se dobla en un solo sentido|el hombro=Esférica: gira para todos lados|el cuello (atlas y axis)=Pivote: gira la cabeza|las suturas del cráneo=Inmóvil: no se mueve|la muñeca=Condílea: se mueve en dos sentidos|las vértebras=Semimóvil: se mueve un poco',
          },
        ),
      ]),
    ],
    [
      T('Biomoléculas, glándulas e inmunidad', 'Biomoléculas, sistema endocrino, sistema inmune', [
        b4(
          'biomoleculas',
          '🧬',
          '¿Carbohidrato, lípido o proteína?',
          'canastas',
          'Las biomoléculas.',
          {
            pregunta: '¿Qué biomolécula es?',
            grupos: {
              Carbohidrato: 'El almidón de la papa|El azúcar|La celulosa',
              Lípido: 'El aceite|La grasa de la carne|La mantequilla',
              Proteína: 'La clara de huevo|El músculo|Las enzimas',
            },
          },
        ),
        b4('defensas', '🛡️', 'Las defensas del cuerpo', 'linea', 'Ordena lo que pasa.', {
          lineas: [
            {
              titulo: 'Así se defiende el cuerpo',
              pasos:
                'Entra un microbio por una herida>Los glóbulos blancos lo detectan>Aparecen la inflamación y la fiebre>Se fabrican anticuerpos>El cuerpo recuerda al microbio',
            },
            {
              titulo: 'Así funciona una vacuna',
              pasos:
                'Se aplica un microbio debilitado o una parte de él>El cuerpo fabrica anticuerpos>Queda la memoria>Si llega el microbio real, se defiende rápido',
            },
          ],
        }),
      ]),
    ],
    [
      T(
        'Microbios, epidemias y biodiversidad',
        'Microorganismos, epidemias, áreas protegidas de Bolivia',
        [
          b4(
            'dengue',
            '🦟',
            'Corta la cadena del dengue',
            'quehacer',
            'El mosquito pone huevos en agua quieta.',
            {
              casos: [
                [
                  'Hay llantas viejas con agua de lluvia en el patio',
                  'Vaciarlas y guardarlas bajo techo',
                  'Dejarlas, no pasa nada',
                  'Echarles más agua',
                ],
                [
                  'El turril de agua está destapado',
                  'Taparlo bien',
                  'Dejarlo abierto para que se ventile',
                  'Ponerle flores',
                ],
                [
                  'Tu hermano tiene fiebre alta y dolor detrás de los ojos',
                  'Llevarlo al centro de salud sin automedicarlo',
                  'Darle aspirina',
                  'Esperar una semana',
                ],
                [
                  'Hay floreros con agua en la casa',
                  'Cambiar el agua cada pocos días y lavar el borde',
                  'No tocarlos',
                  'Ponerles más agua',
                ],
                [
                  'Duermes en una zona con muchos mosquitos',
                  'Usar mosquitero y repelente',
                  'Abrir las ventanas de noche',
                  'Nada',
                ],
                [
                  'Hay botellas y latas tiradas en el lote',
                  'Recogerlas y botarlas en la basura',
                  'Dejarlas',
                  'Quemarlas',
                ],
              ],
            },
          ),
          b4(
            'areas',
            '🏞️',
            'Áreas protegidas de Bolivia',
            'mapa',
            '¿Dónde está cada área protegida?',
            {
              pregunta: '¿En qué departamento está {a}?',
              grupos: {
                'La Paz': 'Madidi|Cotapata',
                'Santa Cruz': 'Noel Kempff Mercado|Amboró',
                Oruro: 'Sajama',
                Potosí: 'Reserva Eduardo Avaroa',
                'Beni y Cochabamba': 'TIPNIS',
              },
            },
          ),
        ],
      ),
    ],
  ],
  5: [
    [
      T('Célula y metabolismo', 'Organelos, metabolismo, anabolismo y catabolismo', [
        b5('organelos', '🔬', 'Arma la célula', 'dibujo', 'Los organelos y su trabajo.', {
          titulo: 'Los organelos',
          partes:
            '📦 Empaca y envía proteínas=Aparato de Golgi|🏭 Fabrican proteínas=Ribosomas|🛤️ Red de canales que transporta=Retículo endoplasmático|♻️ Digieren lo que sobra=Lisosomas|⚡ Hace la respiración celular=Mitocondria|🧬 Guarda el ADN=Núcleo',
        }),
        b5('metabolismo', '⚙️', '¿Anabolismo o catabolismo?', 'canastas', '¿Construye o rompe?', {
          pregunta: '¿Es anabolismo o catabolismo?',
          grupos: {
            'Anabolismo (construye)':
              'La fotosíntesis|Formar músculo con proteínas|Guardar glucosa como glucógeno',
            'Catabolismo (rompe)':
              'La respiración celular|Digerir el almidón|Usar la grasa para tener energía',
          },
        }),
      ]),
    ],
    [
      T('Las plantas', 'Órganos de la planta, fotosíntesis', [
        b5('planta', '🌻', 'Arma la planta', 'dibujo', 'Pon cada nombre en su lugar.', {
          titulo: 'La planta',
          partes:
            '🌱 Absorbe agua y sales=Raíz|🪵 Sostiene y lleva la savia=Tallo|🍃 Hace la fotosíntesis=Hoja|🌸 Órgano de reproducción=Flor|🍎 Protege la semilla=Fruto|🫘 De ella nace una planta nueva=Semilla',
        }),
      ]),
      T(
        'Salud sexual y reproductiva',
        'Anticoncepción, infecciones de transmisión sexual, embarazo adolescente',
        [],
        'Este tema va sin juego: es para leer el texto del colegio en familia y conversar sin vergüenza. Una información clara protege. Si tienen dudas, el personal del centro de salud puede orientarles.',
      ),
    ],
    [
      T(
        'Plantas, agua y ecorregiones',
        'Clasificación de las plantas, el agua, ecorregiones de Bolivia',
        [
          b5(
            'briofita',
            '🌿',
            '¿Briófita o cormófita?',
            'canastas',
            '¿Tiene raíz, tallo y hoja de verdad?',
            {
              pregunta: '¿Qué planta es?',
              grupos: {
                'Briófita (sin vasos)': 'Musgo|Hepática|Antocero',
                'Cormófita (raíz, tallo y hoja)': 'Helecho|Kewiña|Maíz|Cactus',
              },
            },
          ),
          b5('ecorregion', '🗺️', 'Ecorregiones de Bolivia', 'mapa', '¿Dónde vive cada uno?', {
            pregunta: '¿En qué ecorregión vive {a}?',
            grupos: {
              Altiplano: 'La vicuña|El flamenco andino|La yareta',
              Yungas: 'El oso jucumari|El gallito de las rocas',
              Chaco: 'El quirquincho|El palo santo',
              Amazonía: 'El bufeo (delfín rosado)|El mono araña|El árbol de castaña',
            },
          }),
          b5('agua', '💧', 'Cuida el agua', 'quehacer', 'Cada gota cuenta.', {
            casos: [
              [
                'Te lavas los dientes',
                'Cerrar el grifo mientras te cepillas',
                'Dejar el grifo abierto',
                'Usar agua caliente',
              ],
              [
                'El grifo de la cocina gotea',
                'Avisar para arreglarlo pronto',
                'Dejarlo así',
                'Poner un balde y olvidarlo',
              ],
              [
                'Hay que regar las plantas',
                'Regar temprano o al anochecer',
                'Regar a mediodía con manguera',
                'No regar nunca',
              ],
              [
                'Sobra agua de lavar verduras',
                'Usarla para regar',
                'Botarla',
                'Dejarla en el balde',
              ],
              [
                'La fábrica bota residuos al río',
                'Denunciarlo a la alcaldía',
                'No es mi problema',
                'Bañarse en otro lado',
              ],
            ],
          }),
        ],
      ),
    ],
  ],
  6: [
    [
      T('Genética', 'Leyes de Mendel, genes, árbol genealógico', [
        b6('punnett', '🫛', 'Cruza las arvejas', 'pasos', 'El cuadro de Punnett, como Mendel.', {
          pregunta: SIGUIENTE,
          ejercicios: [
            {
              e: 'Arveja: amarillo (A) domina sobre verde (a).\nCruzas Aa × Aa.',
              p: [
                'Gametos: A, a y A, a ~ Gametos: AA y aa ~ Gametos: Aa y Aa',
                'Cuadro: AA, Aa, Aa, aa ~ Cuadro: AA, AA, aa, aa ~ Cuadro: Aa, Aa, Aa, Aa',
                '3 amarillas y 1 verde (3:1) ~ 2 amarillas y 2 verdes ~ Todas amarillas',
              ],
            },
            {
              e: 'Cruzas AA × aa.',
              p: [
                'Gametos: A y a ~ Gametos: AA y aa ~ Gametos: A y A',
                'Todos los hijos son Aa ~ Mitad AA y mitad aa ~ Todos AA',
                'Todas amarillas ~ Todas verdes ~ Mitad y mitad',
              ],
            },
            {
              e: 'Cruzas Aa × aa.',
              p: [
                'Cuadro: Aa, Aa, aa, aa ~ Cuadro: AA, Aa, Aa, aa ~ Cuadro: Aa, Aa, Aa, Aa',
                'Mitad amarillas y mitad verdes (1:1) ~ 3 amarillas y 1 verde ~ Todas verdes',
              ],
            },
          ],
        }),
        b6(
          'genetica',
          '🧬',
          'Palabras de la genética',
          'parejas',
          'Lo que hay que saber para leer un árbol genealógico.',
          {
            pregunta: '¿Qué es {a}?',
            pares:
              'un gen=Un pedazo de ADN con una instrucción|un alelo=Cada forma de un gen|dominante=Se nota aunque haya uno solo|recesivo=Se nota solo si hay dos iguales|el genotipo=Las letras que lleva (Aa)|el fenotipo=Lo que se ve (color amarillo)|homocigoto=Dos alelos iguales (AA o aa)|heterocigoto=Dos alelos distintos (Aa)',
          },
        ),
      ]),
    ],
    [
      T('Salud y primeros auxilios', 'Enfermedades infecciosas, primeros auxilios', [
        b6(
          'microbio',
          '🦠',
          '¿Virus, bacteria u hongo?',
          'canastas',
          '¿Qué causa cada enfermedad?',
          {
            pregunta: '¿Qué la causa?',
            grupos: {
              Virus: 'La gripe|El sarampión|La COVID-19|La rabia',
              Bacteria: 'La tuberculosis|El cólera|La tifoidea',
              Hongo: 'El pie de atleta|La candidiasis|La tiña',
            },
          },
        ),
        b6('auxilios', '⛑️', 'Primeros auxilios', 'quehacer', 'Lo primero que hay que hacer.', {
          casos: [
            [
              'Un corte que sangra',
              'Apretar con un trapo limpio y elevar la parte',
              'Echarle tierra',
              'Soplarle',
            ],
            [
              'Una quemadura con agua caliente',
              'Poner la parte bajo agua fría unos minutos',
              'Untarle pasta dental',
              'Reventar las ampollas',
            ],
            [
              'Alguien se desmaya',
              'Acostarlo y levantarle las piernas',
              'Darle agua de golpe',
              'Sacudirlo fuerte',
            ],
            [
              'Se atora con comida y no puede hablar',
              'Hacer la maniobra de Heimlich y pedir ayuda',
              'Darle agua',
              'Dejarlo solo',
            ],
            [
              'Lo mordió un perro desconocido',
              'Lavar con agua y jabón e ir al centro de salud',
              'Ponerle alcohol y olvidarse',
              'Vendarlo y no contar',
            ],
            [
              'Se torció el tobillo',
              'Reposo, hielo, vendaje y elevar el pie',
              'Seguir corriendo',
              'Masajear fuerte',
            ],
          ],
        }),
      ]),
    ],
    [
      T('Animales y ecología', 'Relaciones entre seres vivos, leyes ambientales de Bolivia', [
        b6('interacciones', '🐆', 'Interacciones', 'parejas', '¿Cómo se relacionan?', {
          pregunta: '¿Qué relación hay entre {a}?',
          pares:
            'el puma y la vicuña=Depredación|la garrapata y la vaca=Parasitismo|la abeja y la flor=Mutualismo|la orquídea y el árbol donde crece=Comensalismo|dos llamas y el mismo pasto=Competencia',
        }),
        b6(
          'leyes',
          '⚖️',
          'Leyes que cuidan la naturaleza',
          'parejas',
          'Las leyes ambientales de Bolivia.',
          {
            pregunta: '¿Qué es {a}?',
            pares:
              'la Ley 1333=Ley del Medio Ambiente (1992)|la Ley 071=Ley de Derechos de la Madre Tierra (2010)|la Ley 300=Ley Marco de la Madre Tierra y Desarrollo Integral (2012)|la Ley 755=Ley de Gestión Integral de Residuos (2015)',
          },
        ),
      ]),
    ],
  ],
}

// ═════════════════════════════════ FÍSICA ═══════════════════════════════════
const f3 = J(3, 'fis')
const f4 = J(4, 'fis')
const f5 = J(5, 'fis')
const f6 = J(6, 'fis')

const FIS = {
  3: [
    [
      T('Medición y errores', 'Magnitudes, unidades, cifras significativas, errores de medición', [
        f3(
          'cifras',
          '📏',
          'Cifras significativas',
          'pasos',
          'Medir bien es contar bien las cifras.',
          {
            pregunta: SIGUIENTE,
            ejercicios: [
              {
                e: '¿Cuántas cifras significativas tiene 0,0250?',
                p: [
                  'Los ceros de la izquierda no cuentan ~ Todos los ceros cuentan ~ Ningún cero cuenta',
                  'Quedan el 2, el 5 y el 0 del final ~ Quedan solo el 2 y el 5 ~ Quedan 0, 0, 2, 5 y 0',
                  '3 cifras ~ 2 cifras ~ 5 cifras',
                ],
              },
              {
                e: 'Mides una mesa 3 veces: 1,20 m; 1,22 m; 1,21 m. ¿Cuál es el valor más probable?',
                p: [
                  'Saco el promedio ~ Elijo el mayor ~ Elijo el primero',
                  '(1,20 + 1,22 + 1,21) / 3 ~ 1,20 + 1,22 + 1,21 ~ 1,22 − 1,20',
                  '1,21 m ~ 3,63 m ~ 0,02 m',
                ],
              },
              {
                e: 'Redondea 3,476 a dos cifras significativas.',
                p: [
                  'Miro la tercera cifra: 7 ~ Miro la última cifra: 6 ~ Miro la primera: 3',
                  'Como 7 es 5 o más, subo: 3,5 ~ Corto sin subir: 3,4 ~ Subo dos: 3,6',
                ],
              },
            ],
          },
        ),
        M('cambio'),
      ]),
    ],
    [
      T('Vectores', 'Magnitudes escalares y vectoriales, suma de vectores', [
        f3(
          'vector',
          '➡️',
          'De la casa al colegio',
          'grafica',
          'Un vector tiene tamaño y dirección.',
          {
            casos: [
              ['s 0,0,3,4', '¿Cuánto mide el vector?', '5', '7', '1', '12'],
              [
                's 0,0,4,0',
                '¿Hacia dónde apunta?',
                'Al este (derecha)',
                'Al norte',
                'Al oeste',
                'Al sur',
              ],
              [
                's 0,0,0,-3',
                '¿Hacia dónde apunta?',
                'Al sur (abajo)',
                'Al norte',
                'Al este',
                'Al oeste',
              ],
              [
                's 0,0,-3,3',
                '¿Cuáles son sus componentes?',
                '(−3, 3)',
                '(3, −3)',
                '(3, 3)',
                '(−3, −3)',
              ],
              ['s 0,0,-4,-3', '¿Cuánto mide el vector?', '5', '7', '1', '−7'],
              [
                's 1,1,4,1',
                '¿Cuánto se desplazó?',
                '3 unidades a la derecha',
                '4 unidades a la derecha',
                '1 unidad',
                '3 unidades hacia arriba',
              ],
            ],
          },
        ),
      ]),
    ],
    [
      T('Ondas y luz', 'Ondas mecánicas y electromagnéticas, reflexión y refracción', [
        f3('onda', '🌊', '¿Qué onda es?', 'canastas', '¿Necesita un medio para viajar?', {
          pregunta: '¿Qué tipo de onda es?',
          grupos: {
            'Mecánica (necesita un medio)':
              'El sonido|Las olas del lago|Una cuerda que vibra|Un sismo',
            'Electromagnética (viaja en el vacío)':
              'La luz del Sol|Las ondas de radio|Los rayos X|Las microondas',
          },
        }),
        f3('espejos', '🪞', 'Espejos y reflejos', 'quehacer', 'La luz rebota y se desvía.', {
          pregunta: '¿Qué es lo correcto?',
          casos: [
            [
              'Un espejo plano te muestra…',
              'Tu imagen del mismo tamaño, invertida de izquierda a derecha',
              'Tu imagen más grande',
              'Tu imagen de cabeza',
            ],
            [
              'La luz llega al espejo con 30°. ¿Con qué ángulo sale?',
              'Con 30°',
              'Con 60°',
              'Con 90°',
            ],
            [
              'Una cuchara por dentro (cóncava), de lejos, te muestra…',
              'Tu imagen de cabeza',
              'Tu imagen igual',
              'Nada',
            ],
            [
              'El retrovisor del auto (convexo) sirve porque…',
              'Muestra un campo de visión más amplio',
              'Agranda los autos',
              'No refleja nada',
            ],
            [
              '¿Por qué el lápiz parece quebrado en un vaso con agua?',
              'Por la refracción: la luz cambia de dirección',
              'Por la reflexión',
              'Porque el agua lo dobla',
            ],
          ],
        }),
      ]),
    ],
  ],
  4: [
    [
      T('MRU y MRUV', 'Movimiento rectilíneo uniforme y uniformemente variado', [
        M('viaje'),
        f4(
          'grafica-viaje',
          '🚌',
          'La gráfica del viaje',
          'grafica',
          'Posición (arriba) contra tiempo (a la derecha).',
          {
            casos: [
              [
                'r 1,0',
                'La posición crece igual cada segundo. ¿Qué movimiento es?',
                'MRU: velocidad constante',
                'Está quieto',
                'Acelera',
                'Va hacia atrás',
              ],
              [
                'r 0,3',
                'La línea es plana. ¿Qué pasa?',
                'Está quieto en x = 3',
                'Va a 3 m/s',
                'Acelera',
                'Retrocede',
              ],
              [
                'r 2,0',
                '¿Qué velocidad tiene? (es la pendiente)',
                '2 m/s',
                '1 m/s',
                '0 m/s',
                '4 m/s',
              ],
              [
                'r -1,5',
                '¿Qué hace el móvil?',
                'Vuelve hacia el origen a 1 m/s',
                'Avanza a 5 m/s',
                'Está quieto',
                'Acelera',
              ],
              [
                'q 0.5,0,0',
                'La curva se empina cada vez más. ¿Qué movimiento es?',
                'MRUV: acelera',
                'MRU',
                'Está quieto',
                'Frena hasta parar',
              ],
              ['r 0.5,1', '¿Qué velocidad tiene?', '0,5 m/s', '1 m/s', '2 m/s', '5 m/s'],
            ],
          },
        ),
      ]),
    ],
    [
      T('Caída libre y tiro parabólico', 'Caída libre, tiro vertical, tiro parabólico', [
        f4(
          'lanza',
          '⚽',
          'Lanza la pelota',
          'grafica',
          'La pelota sigue una parábola. x: distancia, y: altura.',
          {
            casos: [
              ['q -1,2,4', '¿Cuál es la altura máxima?', '4 m', '2 m', '0 m', '6 m'],
              [
                'q -1,2,4',
                'Sale de x = 0. ¿Dónde vuelve a caer?',
                'En x = 4 m',
                'En x = 2 m',
                'En x = 6 m',
                'En x = 8 m',
              ],
              [
                'q -1,2,4',
                '¿Dónde la velocidad vertical es cero?',
                'En lo más alto, (2, 4)',
                'Al salir',
                'Al caer',
                'Nunca',
              ],
              ['q -1,1,1', 'Sale de x = 0. ¿Cuál es su alcance?', '2 m', '1 m', '4 m', '0,5 m'],
              [
                'q -1,2,4; q -1,1,1',
                '¿Cuál subió más alto?',
                'La que llega a 4 m',
                'La que llega a 1 m',
                'Las dos igual',
                'Ninguna',
              ],
            ],
          },
        ),
      ]),
    ],
    [
      T('Movimiento circular', 'Movimiento circular uniforme, frecuencia, periodo, transmisión', [
        f4('engranajes', '⚙️', 'Engranajes y poleas', 'pasos', 'Lo que da vueltas.', {
          pregunta: SIGUIENTE,
          ejercicios: [
            {
              e: 'Un engranaje de 20 dientes mueve a otro de 10. Si el grande da 1 vuelta, ¿cuántas da el chico?',
              p: [
                'Comparo los dientes: 20 / 10 ~ Resto: 20 − 10 ~ Multiplico: 20 · 10',
                'El chico da 2 vueltas ~ El chico da media vuelta ~ El chico da 10 vueltas',
              ],
            },
            {
              e: 'Una rueda da 30 vueltas en 60 s. ¿Cuál es su frecuencia?',
              p: [
                'f = vueltas / tiempo ~ f = tiempo / vueltas ~ f = vueltas · tiempo',
                'f = 30 / 60 ~ f = 60 / 30 ~ f = 30 · 60',
                '0,5 vueltas por segundo (0,5 Hz) ~ 2 Hz ~ 1800 Hz',
              ],
            },
            {
              e: 'Una rueda gira a 0,5 Hz. ¿Cuál es su periodo?',
              p: ['T = 1 / f ~ T = f ~ T = 2 · f', 'T = 1 / 0,5 = 2 s ~ T = 0,5 s ~ T = 1 s'],
            },
            {
              e: 'Dos poleas unidas por una correa: la grande mide 30 cm y la chica 10 cm. Si la grande da 1 vuelta, ¿cuántas da la chica?',
              p: [
                'Comparo los diámetros: 30 / 10 ~ Sumo: 30 + 10 ~ Resto: 30 − 10',
                'La chica da 3 vueltas ~ La chica da un tercio de vuelta ~ La chica da 40 vueltas',
              ],
            },
          ],
        }),
      ]),
    ],
  ],
  5: [
    [
      T('Fuerzas y leyes de Newton', 'Fuerza, leyes de Newton, diagrama de cuerpo libre', [
        f5('newton', '🍎', '¿Qué ley es?', 'parejas', 'Las leyes de la física en la vida diaria.', {
          pregunta: '¿Qué ley explica {a}?',
          pares:
            'que el pasajero se vaya adelante cuando el micro frena=1.ª ley de Newton (inercia)|que cueste más empujar un auto que una bici=2.ª ley de Newton (F = m · a)|que el cohete suba al expulsar gases hacia abajo=3.ª ley de Newton (acción y reacción)|que la Luna gire alrededor de la Tierra=Gravitación universal|que un resorte se estire el doble con el doble de peso=Ley de Hooke',
        }),
        f5(
          'cuerpo-libre',
          '📦',
          'Diagrama de cuerpo libre',
          'dibujo',
          'Una caja que jalas sobre la mesa.',
          {
            titulo: 'Las fuerzas sobre la caja',
            partes:
              '⬇️ Hacia abajo, por la Tierra=Peso|⬆️ La mesa empuja hacia arriba=Fuerza normal|⬅️ Contra el movimiento, por el roce=Rozamiento|➡️ La que haces al jalar la cuerda=Tensión',
          },
        ),
      ]),
    ],
    [
      T('Trabajo y energía', 'Trabajo, potencia, energía cinética y potencial', [
        f5('energia', '🎢', '¿Cinética o potencial?', 'canastas', '¿Se mueve o está arriba?', {
          pregunta: '¿Qué energía tiene sobre todo?',
          grupos: {
            'Cinética (movimiento)':
              'Un auto en marcha|El viento que mueve el molino|Una pelota rodando|El agua del río corriendo',
            'Potencial (posición)':
              'El agua de la represa, arriba|Una piedra en lo alto del cerro|Un resorte estirado|Un libro en la repisa',
          },
        }),
      ]),
    ],
    [
      T('Choques y fluidos', 'Cantidad de movimiento, presión, principios de Pascal y Arquímedes', [
        f5('prensa', '🏗️', 'La prensa hidráulica', 'pasos', 'Presión, Pascal y Arquímedes.', {
          pregunta: SIGUIENTE,
          ejercicios: [
            {
              e: 'Prensa hidráulica: émbolo chico de 10 cm², grande de 100 cm². Empujas con 50 N. ¿Qué fuerza sale?',
              p: [
                'Pascal: F₁/A₁ = F₂/A₂ ~ F₁ · A₁ = F₂ · A₂ ~ F₁ + A₁ = F₂ + A₂',
                'F₂ = 50 · 100 / 10 ~ F₂ = 50 · 10 / 100 ~ F₂ = 50 + 90',
                '500 N ~ 5 N ~ 140 N',
              ],
            },
            {
              e: '¿Qué presión hace una fuerza de 200 N sobre 2 m²?',
              p: [
                'P = F / A ~ P = F · A ~ P = A / F',
                'P = 200 / 2 ~ P = 200 · 2 ~ P = 2 / 200',
                '100 Pa ~ 400 Pa ~ 0,01 Pa',
              ],
            },
            {
              e: 'Un objeto pesa 30 N en el aire y 20 N dentro del agua. ¿Cuánto es el empuje?',
              p: [
                'Empuje = peso en el aire − peso en el agua ~ Empuje = peso en el aire + peso en el agua ~ Empuje = peso en el agua',
                '30 − 20 ~ 30 + 20 ~ 20 − 30',
                '10 N ~ 50 N ~ −10 N',
              ],
            },
          ],
        }),
      ]),
    ],
  ],
  6: [
    [
      T('Electrostática', 'Carga eléctrica, ley de Coulomb, campo eléctrico', [
        f6('cargas', '⚡', '¿Se atraen o se repelen?', 'canastas', 'Cargas iguales y distintas.', {
          pregunta: '¿Se atraen o se repelen?',
          grupos: {
            'Se atraen':
              'Una carga + y una carga −|Un peine frotado y papelitos|Un globo frotado y el pelo',
            'Se repelen': 'Dos cargas +|Dos cargas −|Dos globos frotados con lana',
          },
        }),
      ]),
    ],
    [
      T('Corriente y ley de Ohm', 'Corriente eléctrica, resistencia, ley de Ohm, circuitos', [
        f6('circuito', '💡', 'Arma el circuito', 'dibujo', 'Las partes de un circuito.', {
          titulo: 'El circuito',
          partes:
            '🔋 Da la energía=Pila (fuente)|💡 Convierte la energía en luz=Foco|🔘 Abre o cierra el paso=Interruptor|〰️ Lleva la corriente=Cable conductor|🛡️ Se quema para proteger=Fusible',
        }),
        f6('ohm', '🔌', 'Ley de Ohm', 'pasos', 'V = I · R.', {
          pregunta: SIGUIENTE,
          ejercicios: [
            {
              e: 'Un foco tiene 10 Ω y la pila es de 5 V. ¿Qué corriente pasa?',
              p: [
                'I = V / R ~ I = V · R ~ I = R / V',
                'I = 5 / 10 ~ I = 5 · 10 ~ I = 10 / 5',
                '0,5 A ~ 50 A ~ 2 A',
              ],
            },
            {
              e: 'Pasan 2 A por una resistencia de 6 Ω. ¿Qué voltaje tiene?',
              p: [
                'V = I · R ~ V = I / R ~ V = R / I',
                'V = 2 · 6 ~ V = 6 / 2 ~ V = 2 + 6',
                '12 V ~ 3 V ~ 8 V',
              ],
            },
            {
              e: 'Dos resistencias de 4 Ω y 6 Ω en serie. ¿Cuál es la resistencia total?',
              p: [
                'En serie se suman ~ En serie se multiplican ~ En serie se resta la menor',
                'R = 4 + 6 ~ R = 4 · 6 ~ R = 6 − 4',
                '10 Ω ~ 24 Ω ~ 2 Ω',
              ],
            },
          ],
        }),
      ]),
    ],
    [
      T('Kirchhoff y electromagnetismo', 'Leyes de Kirchhoff, magnetismo, electroimán', [
        f6('kirchhoff', '🔀', 'Nodos y mallas', 'pasos', 'Lo que entra a un nodo, sale.', {
          pregunta: SIGUIENTE,
          ejercicios: [
            {
              e: 'A un nodo llegan 3 A y 2 A. Sale una sola corriente. ¿Cuánto vale?',
              p: [
                'Lo que entra es igual a lo que sale ~ Lo que sale es la mitad ~ Lo que sale es la resta',
                'I = 3 + 2 ~ I = 3 − 2 ~ I = 3 · 2',
                '5 A ~ 1 A ~ 6 A',
              ],
            },
            {
              e: 'En una malla, la pila da 12 V. Una resistencia usa 7 V. ¿Cuánto usa la otra?',
              p: [
                'Los voltajes de la malla suman lo de la pila ~ Cada resistencia usa 12 V ~ Se suman 12 y 7',
                'V = 12 − 7 ~ V = 12 + 7 ~ V = 7 − 12',
                '5 V ~ 19 V ~ −5 V',
              ],
            },
            {
              e: 'A un nodo llegan 6 A. Por un cable salen 4 A. ¿Cuánto sale por el otro?',
              p: [
                'Lo que entra es igual a lo que sale ~ Sale lo mismo por cada cable ~ No se puede saber',
                '6 = 4 + I ~ I = 6 + 4 ~ I = 6 · 4',
                '2 A ~ 10 A ~ 24 A',
              ],
            },
          ],
        }),
        f6(
          'electroiman',
          '🧲',
          'El electroimán',
          'reto',
          'Un experimento en casa, con un adulto.',
          {
            pasos:
              'Consigan un clavo grande, cable delgado de cobre forrado y una pila de 1,5 V.|Enrolla el cable alrededor del clavo unas 30 vueltas y deja las puntas libres.|Pela las puntas y apóyalas en los polos de la pila, solo unos segundos (el cable se calienta).|Acerca el clavo a unos clips: ¿cuántos levanta?|Prueba con 60 vueltas: ¿levanta más? ¿Por qué?',
            papa: 'Cuide que use solo una pila chica y por pocos segundos, nunca un enchufe.',
          },
        ),
      ]),
    ],
  ],
}

// ═════════════════════════════════ QUÍMICA ══════════════════════════════════
const q3 = J(3, 'qui')
const q4 = J(4, 'qui')
const q5 = J(5, 'qui')
const q6 = J(6, 'qui')

const QUI = {
  3: [
    [
      T('Óxidos e hidruros', 'Nomenclatura de óxidos, hidruros y compuestos especiales', [
        q3('nombra', '🧪', 'Nombra el compuesto', 'parejas', 'Cada fórmula con su nombre.', {
          pregunta: '¿Cómo se llama {a}?',
          pares:
            'CaO=Óxido de calcio|Fe₂O₃=Óxido férrico|CO₂=Dióxido de carbono|Na₂O=Óxido de sodio|NH₃=Amoníaco|CH₄=Metano|SO₂=Dióxido de azufre',
        }),
      ]),
    ],
    [
      T('Hidróxidos y ácidos', 'Hidróxidos, ácidos oxácidos e hidrácidos', [
        q3('acido-base', '🍋', '¿Ácido o base?', 'canastas', 'Lo que hay en la cocina.', {
          pregunta: '¿Es ácido o base?',
          grupos: {
            Ácido: '🍋 Jugo de limón|Vinagre|Ácido muriático|Bebida gaseosa',
            Base: '🧼 Jabón|Lejía|Bicarbonato de sodio|Cal (hidróxido de calcio)',
          },
        }),
      ]),
    ],
    [
      T('Sales', 'Sales neutras, ácidas y básicas', [
        q3('sal', '🧂', 'Arma la sal', 'pasos', 'Ácido + base → sal + agua.', {
          pregunta: SIGUIENTE,
          ejercicios: [
            {
              e: 'Ácido clorhídrico (HCl) + hidróxido de sodio (NaOH)',
              p: [
                'El ácido da H y Cl; la base da Na y OH ~ El ácido da Na; la base da Cl ~ Se juntan H y Na',
                'El Na se junta con el Cl: NaCl ~ El H se junta con el Na: NaH ~ Se forma NaOHCl',
                'El H y el OH forman H₂O ~ Sobra un O₂ ~ Sobra un H₂',
              ],
            },
            {
              e: '¿Cómo se llama la sal NaCl?',
              p: [
                'El ácido -hídrico pasa a -uro ~ El ácido -hídrico pasa a -ato ~ Se dice primero el metal',
                'Cloruro de sodio ~ Clorato de sodio ~ Sodio de cloro',
              ],
            },
            {
              e: '¿Cómo se llama la sal KNO₃ (sale del ácido nítrico)?',
              p: [
                '-ico pasa a -ato ~ -ico pasa a -ito ~ -ico pasa a -uro',
                'Nitrato de potasio ~ Nitrito de potasio ~ Nitruro de potasio',
              ],
            },
          ],
        }),
      ]),
    ],
  ],
  4: [
    [
      T(
        'Tabla periódica y átomo',
        'Estructura del átomo, configuración electrónica, tabla periódica',
        [
          q4('ubica', '🧭', 'Ubica el elemento', 'quehacer', 'Grupos y periodos de la tabla.', {
            pregunta: '¿Cuál es la respuesta?',
            casos: [
              [
                'El sodio (Na) está en el grupo 1. ¿Cuántos electrones tiene en su última capa?',
                '1',
                '2',
                '11',
              ],
              [
                'El oxígeno está en el periodo 2. ¿Cuántas capas de electrones tiene?',
                '2',
                '8',
                '6',
              ],
              ['¿Qué grupo es el de los gases nobles?', 'El 18', 'El 1', 'El 17'],
              [
                'Los elementos del grupo 17 (flúor, cloro) se llaman…',
                'Halógenos',
                'Alcalinos',
                'Gases nobles',
              ],
              [
                '¿Dónde están los metales en la tabla?',
                'A la izquierda y al centro',
                'Solo a la derecha',
                'Solo arriba',
              ],
              ['Un átomo tiene 6 protones. ¿Qué elemento es?', 'Carbono', 'Oxígeno', 'Nitrógeno'],
            ],
          }),
          q4(
            'configuracion',
            '🌀',
            'Configuración electrónica',
            'pasos',
            'Llena los niveles en orden: 1s, 2s, 2p, 3s…',
            {
              pregunta: SIGUIENTE,
              ejercicios: [
                {
                  e: 'Configuración del sodio (11 electrones)',
                  p: [
                    '1s² ~ 1s³ ~ 2s²',
                    '1s² 2s² ~ 1s² 2p² ~ 1s² 3s²',
                    '1s² 2s² 2p⁶ ~ 1s² 2s² 2p⁸ ~ 1s² 2s² 2p⁴',
                    '1s² 2s² 2p⁶ 3s¹ ~ 1s² 2s² 2p⁶ 3s² ~ 1s² 2s² 2p⁶ 3p¹',
                  ],
                },
                {
                  e: 'Configuración del oxígeno (8 electrones)',
                  p: [
                    '1s² 2s² 2p⁴ ~ 1s² 2s² 2p⁶ ~ 1s² 2s⁶',
                    'Tiene 6 electrones en la última capa ~ Tiene 4 ~ Tiene 8',
                  ],
                },
              ],
            },
          ),
        ],
      ),
    ],
    [
      T('Enlaces químicos', 'Enlace iónico, covalente y metálico, estructura de Lewis', [
        q4(
          'enlace',
          '🔗',
          '¿Iónico o covalente?',
          'canastas',
          '¿Se regalan o se comparten electrones?',
          {
            pregunta: '¿Qué enlace tiene?',
            grupos: {
              Iónico: 'NaCl (sal de cocina)|KBr|CaO|MgCl₂',
              Covalente: 'H₂O|CH₄|O₂|CO₂',
            },
          },
        ),
        q4(
          'lewis',
          '⚫',
          'Estructura de Lewis',
          'quehacer',
          'Los puntos son los electrones de la última capa.',
          {
            pregunta: '¿Cuál es la respuesta?',
            casos: [
              ['¿Cuántos puntos lleva el cloro en Lewis?', '7', '1', '17'],
              ['¿Cuántos puntos lleva el carbono?', '4', '6', '2'],
              ['¿Cuántos puntos lleva el oxígeno?', '6', '8', '2'],
              ['En H₂O, ¿cuántos pares de electrones se comparten?', '2', '1', '4'],
              ['En O₂, ¿qué enlace hay entre los oxígenos?', 'Doble', 'Simple', 'Triple'],
              ['En N₂, ¿qué enlace hay?', 'Triple', 'Doble', 'Simple'],
            ],
          },
        ),
      ]),
    ],
    [
      T('Reacciones y redox', 'Reacciones químicas, igualación, óxido-reducción', [
        q4(
          'iguala',
          '⚖️',
          'Iguala la ecuación',
          'pasos',
          'Lo que entra tiene que salir: los átomos no desaparecen.',
          {
            pregunta: SIGUIENTE,
            ejercicios: [
              {
                e: 'Iguala: H₂ + O₂ → H₂O',
                p: [
                  'Cuento: hay 2 O a la izquierda y 1 a la derecha ~ Ya está igualada ~ Hay 1 H a cada lado',
                  'Pongo 2 delante del agua: H₂ + O₂ → 2 H₂O ~ Cambio el agua por H₂O₂ ~ Pongo 2 delante del O₂',
                  'Ahora faltan H: 2 H₂ + O₂ → 2 H₂O ~ Ya está igualada ~ Pongo 4 H₂',
                ],
              },
              {
                e: 'Iguala: Fe + O₂ → Fe₂O₃',
                p: [
                  'Para tener O par, pongo 2 Fe₂O₃ (6 O) ~ Pongo 3 Fe₂O₃ ~ Cambio a Fe₃O₂',
                  'Entonces van 3 O₂ a la izquierda ~ Van 2 O₂ ~ Van 6 O₂',
                  'Y 4 Fe: 4 Fe + 3 O₂ → 2 Fe₂O₃ ~ 2 Fe + 3 O₂ → 2 Fe₂O₃ ~ Fe + O₂ → Fe₂O₃',
                ],
              },
              {
                e: 'En Zn + Cu²⁺ → Zn²⁺ + Cu, ¿quién se oxida?',
                p: [
                  'El Zn: pierde electrones ~ El Cu²⁺: pierde electrones ~ Ninguno',
                  'Y el Cu²⁺ se reduce: gana electrones ~ El Zn se reduce ~ El Cu²⁺ se oxida',
                ],
              },
            ],
          },
        ),
      ]),
    ],
  ],
  5: [
    [
      T('Estequiometría y gases', 'Mol, masa molar, reactivo límite, leyes de los gases', [
        q5('limite', '🧮', 'Reactivo límite', 'pasos', 'El que se acaba primero manda.', {
          pregunta: SIGUIENTE,
          ejercicios: [
            {
              e: '2 H₂ + O₂ → 2 H₂O. Tienes 4 mol de H₂ y 1 mol de O₂. ¿Cuál es el reactivo límite?',
              p: [
                '1 mol de O₂ necesita 2 mol de H₂ ~ 1 mol de O₂ necesita 4 mol de H₂ ~ Se necesita lo mismo de cada uno',
                'Sobra H₂: el límite es el O₂ ~ El límite es el H₂ ~ No hay límite',
                'Se forman 2 mol de H₂O ~ Se forman 4 mol ~ Se forma 1 mol',
              ],
            },
            {
              e: '¿Cuántos gramos hay en 2 mol de agua? (H₂O = 18 g/mol)',
              p: [
                'masa = moles · masa molar ~ masa = moles / masa molar ~ masa = masa molar / moles',
                '2 · 18 ~ 18 / 2 ~ 18 + 2',
                '36 g ~ 9 g ~ 20 g',
              ],
            },
          ],
        }),
        q5('gases', '🎈', 'Las leyes de los gases', 'grafica', 'Presión, volumen y temperatura.', {
          casos: [
            [
              'r 1,0',
              'El volumen (y) crece igual que la temperatura (x), con la presión fija. ¿Qué ley es?',
              'Ley de Charles',
              'Ley de Boyle',
              'Ley de Gay-Lussac',
            ],
            [
              'r 0.5,0',
              'La presión (y) crece igual que la temperatura (x), con el volumen fijo. ¿Qué ley es?',
              'Ley de Gay-Lussac',
              'Ley de Boyle',
              'Ley de Charles',
            ],
            [
              'r 1,0',
              'Si la temperatura absoluta se duplica, ¿qué pasa con el volumen?',
              'Se duplica',
              'Se reduce a la mitad',
              'No cambia',
            ],
            [
              'p 1,6,A; p 2,3,B; p 3,2,C; p 6,1,D',
              'Presión (y) y volumen (x): P · V siempre da 6. ¿Qué ley es?',
              'Ley de Boyle',
              'Ley de Charles',
              'Ley de Gay-Lussac',
            ],
            [
              'p 1,6,A; p 2,3,B; p 3,2,C; p 6,1,D',
              'Con P · V = 6, ¿cuánto vale P si V = 3?',
              '2',
              '3',
              '6',
              '18',
            ],
          ],
        }),
      ]),
    ],
    [
      T('Soluciones', 'Soluto, solvente, concentración, la experiencia productiva', [
        q5('solucion', '🥤', 'Prepara la solución', 'pasos', 'Concentración en porcentaje.', {
          pregunta: SIGUIENTE,
          ejercicios: [
            {
              e: 'Quieres 200 g de agua con sal al 5 % en masa. ¿Cuánta sal necesitas?',
              p: [
                'sal = 5 % de 200 g ~ sal = 200 / 5 ~ sal = 200 + 5',
                'sal = 0,05 · 200 ~ sal = 5 · 200 ~ sal = 200 − 5',
                '10 g de sal y 190 g de agua ~ 40 g de sal ~ 1000 g de sal',
              ],
            },
            {
              e: 'Disuelves 20 g de azúcar en 80 g de agua. ¿Qué porcentaje tiene?',
              p: [
                '% = soluto / solución · 100 ~ % = soluto / solvente ~ % = solvente / soluto',
                '20 / (20 + 80) · 100 ~ 20 / 80 · 100 ~ 80 / 20',
                '20 % ~ 25 % ~ 4 %',
              ],
            },
          ],
        }),
        q5(
          'yogur',
          '🥛',
          'El yogur en casa',
          'reto',
          'La experiencia productiva del programa, en la cocina.',
          {
            pasos:
              'Con un adulto, calienta 1 litro de leche hasta que casi hierva y déjala entibiar.|Mezcla 2 cucharas de yogur natural.|Tapa el recipiente y envuélvelo en una chompa o frazada.|Déjalo quieto de 8 a 12 horas en un lugar tibio.|Ponlo al refrigerador. Las bacterias convirtieron la lactosa en ácido láctico: ¡es química!',
            papa: 'Ayude con la leche caliente. Pregúntele por qué la leche se volvió espesa y ácida.',
          },
        ),
      ]),
    ],
    [
      T('Ácidos, bases y pH', 'Teorías ácido-base, escala de pH, indicadores', [
        q5('ph', '🌈', '¿Ácido o básico?', 'canastas', 'La escala de pH va de 0 a 14.', {
          pregunta: '¿Dónde va en la escala de pH?',
          grupos: {
            'Ácido (pH menor a 7)': 'Limón (pH 2)|Vinagre (pH 3)|Café (pH 5)',
            'Neutro (pH 7)': 'Agua pura|Agua destilada',
            'Básico (pH mayor a 7)': 'Jabón (pH 10)|Lejía (pH 12)|Bicarbonato (pH 9)',
          },
        }),
        q5('repollo', '🥬', 'El indicador de repollo morado', 'reto', 'Un experimento en casa.', {
          pasos:
            'Pica hojas de repollo morado y hiérvelas 10 minutos con un adulto.|Cuela el agua morada y déjala enfriar: es tu indicador.|Pon un poco en tres vasos.|Al primero échale limón; al segundo, bicarbonato; al tercero, nada.|Mira los colores: rosado es ácido, verde o azul es básico, morado es neutro.',
          papa: 'Fíjese si explica qué color sale con el ácido y cuál con la base.',
        }),
      ]),
    ],
  ],
  6: [
    [
      T('Química del carbono', 'El carbono, compuestos orgánicos e inorgánicos, hidrocarburos', [
        q6('organico', '🌿', '¿Orgánico o inorgánico?', 'canastas', 'Los compuestos del carbono.', {
          pregunta: '¿Es orgánico o inorgánico?',
          grupos: {
            Orgánico: 'Glucosa|Metano (CH₄)|Alcohol etílico|Urea|Proteínas',
            Inorgánico:
              'Sal de cocina (NaCl)|Agua|Dióxido de carbono (CO₂)|Óxido de hierro|Ácido sulfúrico',
          },
        }),
      ]),
    ],
    [
      T('Funciones oxigenadas', 'Alcoholes, éteres, aldehídos, cetonas, ácidos y ésteres', [
        q6('funcion', '🧴', 'Nombra el compuesto', 'parejas', '¿Qué función química es?', {
          pregunta: '¿Qué función química es {a}?',
          pares:
            'CH₃OH (metanol)=Alcohol|CH₃–O–CH₃=Éter|HCHO (formol)=Aldehído|CH₃COCH₃ (acetona)=Cetona|CH₃COOH (el del vinagre)=Ácido carboxílico|CH₃COOCH₃=Éster',
        }),
      ]),
    ],
    [
      T('Aminas, amidas y la urea', 'Funciones nitrogenadas, la urea en Bolivia', [
        q6('usos', '🌾', '¿Para qué sirve?', 'parejas', 'La química en la vida diaria.', {
          pregunta: '¿Para qué sirve {a}?',
          pares:
            'la urea=Fertilizante para el agro (planta de Bulo Bulo)|el ácido acético=Hacer vinagre|la acetona=Quitar el esmalte de uñas|el etanol=Desinfectar y como combustible|el formol=Conservar muestras biológicas|el metano=Gas natural para cocinar',
        }),
      ]),
    ],
  ],
}

// ══════════════════════════════ CIENCIAS SOCIALES ═══════════════════════════
const s1 = J(1, 'cs')
const s2 = J(2, 'cs')
const s3 = J(3, 'cs')
const s4 = J(4, 'cs')
const s5 = J(5, 'cs')
const s6 = J(6, 'cs')
const QUIEN = '¿Quién fue {a}?'

const CS = {
  1: [
    [
      T(
        'Las ciencias sociales y el tiempo geológico',
        'Las ciencias sociales, la geografía, los continentes, las eras de la Tierra',
        [
          s1('ciencias', '📚', '¿Qué estudia cada ciencia?', 'parejas', 'Las ciencias sociales.', {
            pregunta: '¿Qué estudia {a}?',
            pares:
              'la historia=Los hechos del pasado|la geografía=La Tierra y cómo la habita la gente|la sociología=Cómo vive y se organiza la sociedad|la economía=Cómo se produce y reparte la riqueza|la antropología=Las culturas y costumbres de los pueblos|la arqueología=Los restos que dejaron los pueblos antiguos',
          }),
          s1('continentes', '🌍', '¿En qué continente?', 'mapa', 'Los cinco continentes.', {
            pregunta: '¿En qué continente está {a}?',
            grupos: {
              América: 'Bolivia|Canadá|México',
              Europa: 'España|Francia|Italia',
              Asia: 'China|India|Japón',
              África: 'Egipto|Kenia|Marruecos',
              Oceanía: 'Australia|Nueva Zelanda',
            },
          }),
          s1(
            'eras',
            '🦕',
            'Las eras de la Tierra',
            'linea',
            'Ordena de la más antigua a la más nueva.',
            {
              lineas: [
                {
                  titulo: 'Las eras de la Tierra',
                  pasos: 'Precámbrico>Paleozoico>Mesozoico (dinosaurios)>Cenozoico',
                },
                {
                  titulo: 'Así se forma una cordillera',
                  pasos:
                    'Dos placas chocan>La tierra se pliega y se levanta>Pasan millones de años>El viento y el agua la desgastan',
                },
              ],
            },
          ),
        ],
      ),
    ],
    [
      T(
        'El origen de la humanidad y las primeras civilizaciones',
        'Evolución humana, Neolítico, civilizaciones antiguas',
        [
          s1(
            'humanidad',
            '🦴',
            'Del australopiteco al Homo sapiens',
            'linea',
            'Ordena en el tiempo.',
            {
              lineas: [
                {
                  titulo: 'Los homínidos en orden',
                  pasos: 'Australopiteco>Homo habilis>Homo erectus>Homo sapiens',
                },
                {
                  titulo: 'Cómo cambió la vida',
                  pasos:
                    'Cazadores y recolectores nómadas>Descubren la agricultura>Se vuelven sedentarios>Nacen las ciudades>Aparece la escritura',
                },
              ],
            },
          ),
          s1(
            'civilizaciones',
            '🏺',
            'Civilizaciones antiguas',
            'mapa',
            'Junto a qué río nació cada una.',
            {
              pregunta: '¿Dónde nació {a}?',
              grupos: {
                'Entre el Tigris y el Éufrates': 'Mesopotamia|Babilonia',
                'Junto al río Nilo': 'Egipto|la civilización de las pirámides de Guiza',
                'Junto al río Indo': 'la India antigua|Mohenjo-Daro',
                'Junto al río Amarillo': 'la China antigua|la dinastía Shang',
              },
            },
          ),
        ],
      ),
    ],
    [
      T(
        'Bolivia, sus recursos y sus primeras culturas',
        'Recursos naturales de Bolivia, culturas antiguas del territorio',
        [
          s1('recursos', '⛏️', 'Mundo Bolivia', 'mapa', 'Los recursos de cada departamento.', {
            pregunta: '¿De qué departamento es famoso {a}?',
            grupos: {
              Potosí: 'la plata del Cerro Rico|el litio del salar de Uyuni',
              Tarija: 'el gas natural|el vino y el singani',
              'Santa Cruz': 'la soya|la caña de azúcar',
              Oruro: 'el estaño de Huanuni',
              Pando: 'la castaña',
            },
          }),
          s1(
            'culturas',
            '🗿',
            'Las culturas en orden',
            'linea',
            'Ordena de la más antigua a la más nueva.',
            {
              lineas: [
                { titulo: 'Las culturas en orden', pasos: 'Viscachani>Wancarani>Chiripa>Tiwanaku' },
                { titulo: 'Las épocas de Tiwanaku', pasos: 'Aldeana>Urbana>Imperial' },
              ],
            },
          ),
          s1(
            'nos-dejo',
            '🏛️',
            '¿Qué nos dejó?',
            'parejas',
            'Lo que dejaron las culturas antiguas.',
            {
              pregunta: '¿Qué nos dejó {a}?',
              pares:
                'Tiwanaku=La Puerta del Sol y el Kalasasaya|la cultura Wancarani=Cabezas de llama talladas en piedra|la cultura Chiripa=Casas en círculo alrededor de un patio hundido|la cultura Mojeña=Lomas y camellones contra las inundaciones|Samaipata=El Fuerte, una roca tallada|Viscachani=Herramientas de piedra',
            },
          ),
        ],
      ),
    ],
  ],
  2: [
    [
      T('Incas, moxos y guaraníes', 'El Tawantinsuyo, los pueblos de tierras bajas', [
        s2('suyus', '🧭', 'Los cuatro suyus', 'mapa', 'El Tawantinsuyo tenía cuatro partes.', {
          pregunta: '¿En qué suyu estaba {a}?',
          grupos: {
            'Collasuyo (sur)': 'el lago Titicaca|el altiplano boliviano|Charcas',
            'Chinchaysuyo (norte)': 'Quito|Cajamarca',
            'Antisuyo (este, la selva)': 'la selva amazónica|la ceja de selva',
            'Contisuyo (oeste, la costa)': 'Arequipa|la costa del Pacífico',
          },
        }),
        s2(
          'pueblos',
          '🏹',
          '¿Inca, moxeño o guaraní?',
          'canastas',
          'Tres pueblos de lo que hoy es Bolivia.',
          {
            pregunta: '¿De qué pueblo es?',
            grupos: {
              Incas: 'Hablaban quechua|Construyeron el Qhapaq Ñan|Su capital era el Cusco',
              Moxeños:
                'Hacían lomas y camellones en llanuras inundables|Vivían en lo que hoy es el Beni',
              Guaraníes: 'Buscaban la Tierra sin Mal|Vivían en el Chaco|Hablaban guaraní',
            },
          },
        ),
      ]),
    ],
    [
      T(
        'La invasión española y la encomienda',
        'La conquista, la encomienda, la fundación de ciudades',
        [
          s2('conquista', '⛵', 'La conquista en orden', 'linea', 'Ordena los hechos.', {
            lineas: [
              {
                titulo: 'La conquista en orden',
                pasos:
                  'Llega Colón a América (1492)>Pizarro captura a Atahuallpa en Cajamarca (1532)>Fundación de La Plata (1538)>Se descubre la plata del Cerro Rico (1545)>Fundación de La Paz (1548)',
              },
              {
                titulo: 'Cómo funcionaba la encomienda',
                pasos:
                  'El rey entrega indígenas a un español>Los indígenas pagan tributo y trabajan>El encomendero debía evangelizarlos>Hubo muchos abusos y muertes',
              },
            ],
          }),
          s2('quien', '👤', '¿Quién fue?', 'parejas', 'Personas de la conquista.', {
            pregunta: QUIEN,
            pares:
              'Atahuallpa=El último inca, capturado en Cajamarca|Francisco Pizarro=El conquistador del Tawantinsuyo|Francisco de Toledo=El virrey que organizó la mita|Alonso de Mendoza=El fundador de La Paz|Diego Huallpa=Quien encontró la plata del Cerro Rico, según la tradición|Bartolomé de las Casas=El fraile que defendió a los indígenas',
          }),
        ],
      ),
    ],
    [
      T('La colonia', 'La organización colonial, la mita, las misiones', [
        s2('colonia', '👑', '¿Quién mandaba a quién?', 'linea', 'Ordena de arriba abajo.', {
          lineas: [
            {
              titulo: '¿Quién mandaba a quién? De arriba abajo',
              pasos:
                'El rey de España>El Consejo de Indias>El virrey del Perú>La Audiencia de Charcas>El corregidor>El cabildo',
            },
            {
              titulo: 'El camino de la plata de Potosí',
              pasos:
                'Los mitayos bajan a la mina>Sacan el mineral>Se muele en los ingenios>Se acuña en la Casa de la Moneda>Viaja a España',
            },
          ],
        }),
        s2(
          'misiones',
          '⛪',
          'Las misiones de Chiquitos y Moxos',
          'mapa',
          '¿Dónde está cada misión?',
          {
            pregunta: '¿Dónde está la misión de {a}?',
            grupos: {
              'Chiquitos (Santa Cruz)':
                'San Javier|Concepción|San José de Chiquitos|San Ignacio de Velasco',
              'Moxos (Beni)': 'San Ignacio de Moxos|Trinidad|Loreto',
            },
          },
        ),
      ]),
    ],
  ],
  3: [
    [
      T('El islam, la Edad Media y el Renacimiento', 'El islam, el feudalismo, el Renacimiento', [
        s3('edades', '🏰', 'Las edades de la historia', 'linea', 'Ordena en el tiempo.', {
          lineas: [
            {
              titulo: 'Las edades de la historia',
              pasos: 'Prehistoria>Edad Antigua>Edad Media>Edad Moderna>Edad Contemporánea',
            },
            {
              titulo: '¿Qué marcó el cambio de edad?',
              pasos:
                'Aparece la escritura>Cae Roma (476)>Cae Constantinopla (1453)>Revolución Francesa (1789)',
            },
          ],
        }),
        s3('medieval', '🎨', '¿Medieval o renacentista?', 'canastas', 'Dos épocas muy distintas.', {
          pregunta: '¿Es medieval o renacentista?',
          grupos: {
            Medieval:
              'Castillos y señores feudales|Los monjes copian libros a mano|Las catedrales góticas|Los caballeros y las cruzadas',
            Renacentista:
              'Leonardo da Vinci|La imprenta de Gutenberg|El ser humano al centro (humanismo)|Miguel Ángel pinta la Capilla Sixtina',
          },
        }),
      ]),
    ],
    [
      T(
        'Tres revoluciones',
        'Revolución Industrial, independencia de Estados Unidos, Revolución Francesa',
        [
          s3('revoluciones', '⚙️', 'Tres revoluciones', 'linea', 'Ordena en el tiempo.', {
            lineas: [
              {
                titulo: 'Tres revoluciones en orden',
                pasos:
                  'Empieza la Revolución Industrial en Inglaterra (desde 1760)>Independencia de Estados Unidos (1776)>Revolución Francesa (1789)',
              },
              {
                titulo: 'La Revolución Francesa',
                pasos:
                  'Crisis y hambre>Toma de la Bastilla (1789)>Declaración de los Derechos del Hombre>Fin de la monarquía',
              },
            ],
          }),
          s3(
            'causa',
            '❓',
            '¿Causa o consecuencia?',
            'canastas',
            'Lo que provocó las revoluciones y lo que dejaron.',
            {
              pregunta: '¿Es causa o consecuencia?',
              grupos: {
                Causa:
                  'El pueblo pasaba hambre y pagaba muchos impuestos|Las nuevas ideas de la Ilustración|La invención de la máquina de vapor',
                Consecuencia:
                  'La Declaración de los Derechos del Hombre|Crecen las ciudades y las fábricas|El fin de la monarquía absoluta en Francia',
              },
            },
          ),
        ],
      ),
    ],
    [
      T(
        'La independencia y las guerrilleras',
        'Guerra de la independencia, republiquetas, mujeres en la lucha',
        [
          s3('independencia', '🇧🇴', 'De 1809 a 1825', 'linea', 'Ordena los hechos.', {
            lineas: [
              {
                titulo: 'De 1809 a 1825',
                pasos:
                  'Grito de Chuquisaca (25 de mayo de 1809)>Revolución de La Paz (16 de julio de 1809)>Guerra de las republiquetas>Batalla de Ayacucho (1824)>Independencia de Bolivia (6 de agosto de 1825)',
              },
            ],
          }),
          s3(
            'guerrilleras',
            '⚔️',
            'Las guerrilleras',
            'parejas',
            'Mujeres y hombres de la independencia.',
            {
              pregunta: QUIEN,
              pares:
                'Juana Azurduy=Teniente coronel que luchó en Chuquisaca|Vicenta Juaristi Eguino=Patriota paceña que apoyó la lucha con su dinero|Bartolina Sisa=Lideresa aymara del levantamiento de 1781|las Heroínas de la Coronilla=Mujeres de Cochabamba que resistieron en 1812|Pedro Domingo Murillo=Líder de la revolución de La Paz|Eustaquio Méndez=Guerrillero de Tarija, «el Moto»',
            },
          ),
          s3('leyes-mujer', '⚖️', 'Leyes que protegen', 'parejas', 'Leyes de Bolivia.', {
            pregunta: '¿Qué hace {a}?',
            pares:
              'la Ley 348=Garantiza a las mujeres una vida libre de violencia|la Ley 243=Protege a las mujeres del acoso y la violencia política|la Ley 045=Lucha contra el racismo y toda discriminación|la Ley 548=Es el Código Niña, Niño y Adolescente',
          }),
        ],
      ),
    ],
  ],
  4: [
    [
      T(
        'La fundación de Bolivia y la Confederación',
        'Los primeros gobiernos, la Confederación Perú-Boliviana',
        [
          s4('primeros', '📜', 'Los primeros años en orden', 'linea', 'Ordena los hechos.', {
            lineas: [
              {
                titulo: 'Los primeros años en orden',
                pasos:
                  'Independencia (1825)>Simón Bolívar, primer presidente>Gobierna Antonio José de Sucre (1826-1828)>Andrés de Santa Cruz forma la Confederación Perú-Boliviana (1836)>Batalla de Yungay: fin de la Confederación (1839)',
              },
            ],
          }),
        ],
      ),
    ],
    [
      T(
        'La Guerra del Pacífico y la plata',
        'La minería de la plata, la Guerra del Pacífico, pérdidas territoriales',
        [
          s4('mapa-cambio', '🗺️', 'El mapa que cambió', 'mapa', 'Territorios que Bolivia perdió.', {
            pregunta: '¿Cómo se perdió {a}?',
            grupos: {
              'Guerra del Pacífico, ante Chile (1879)': 'el Litoral y Antofagasta|Cobija|Calama',
              'Guerra del Acre, ante Brasil (1903)': 'el Acre',
              'Guerra del Chaco, ante Paraguay (1935)': 'gran parte del Chaco Boreal',
            },
          }),
          s4('pacifico', '⚓', 'La guerra en orden', 'linea', 'Ordena los hechos.', {
            lineas: [
              {
                titulo: 'La Guerra del Pacífico en orden',
                pasos:
                  'Impuesto de 10 centavos al salitre (1878)>Chile ocupa Antofagasta (14 de febrero de 1879)>Defensa de Calama, muere Eduardo Abaroa (23 de marzo de 1879)>Bolivia pierde el Litoral>Tratado de 1904',
              },
            ],
          }),
        ],
      ),
    ],
    [
      T(
        'La Madre Tierra y los derechos de la mujer',
        'Leyes de la Madre Tierra, mujeres en la historia de Bolivia',
        [
          s4('ley', '🌎', '¿Qué ley es?', 'parejas', 'Leyes de Bolivia.', {
            pregunta: '¿De qué trata {a}?',
            pares:
              'la Ley 071=Los derechos de la Madre Tierra|la Ley 300=La Madre Tierra y el desarrollo integral para Vivir Bien|la Ley 348=Una vida libre de violencia para las mujeres|la Constitución de 2009=El Estado Plurinacional de Bolivia',
          }),
          s4(
            'mujeres',
            '👩',
            'Mujeres que abrieron camino',
            'parejas',
            'Mujeres de la historia de Bolivia.',
            {
              pregunta: '¿Quién fue {a}?',
              pares:
                'Lidia Gueiler Tejada=La primera presidenta de Bolivia (1979)|Domitila Barrios de Chungara=Líder de las amas de casa mineras, huelga de hambre de 1977|Adela Zamudio=Escritora y maestra que defendió los derechos de la mujer|Bartolina Sisa=Lideresa aymara de 1781|Matilde Casazola=Poeta y cantautora de Sucre',
            },
          ),
        ],
      ),
      T(
        'Una vida sin violencia',
        'Violencia de género y feminicidio',
        [
          s4(
            'pide-ayuda',
            '🤝',
            '¿A quién pido ayuda?',
            'quehacer',
            'Nadie tiene que callar la violencia.',
            {
              pregunta: '¿Qué es lo correcto?',
              casos: [
                [
                  'Una amiga te cuenta que su enamorado le revisa el celular y la insulta',
                  'Creerle, escucharla y animarla a pedir ayuda',
                  'Decirle que exagera',
                  'Contárselo a todo el curso',
                ],
                [
                  '¿A quién se puede llamar en Bolivia ante un caso de violencia?',
                  'A la Policía (110) o a la FELCV',
                  'A nadie',
                  'Solo a un amigo',
                ],
                [
                  'En tu municipio, ¿quién ayuda a una víctima de violencia?',
                  'El SLIM (Servicio Legal Integral Municipal)',
                  'Nadie',
                  'Solo la familia',
                ],
                [
                  '¿Y si quien sufre violencia es una niña, un niño o un adolescente?',
                  'La Defensoría de la Niñez y Adolescencia',
                  'Nadie puede hacer nada',
                  'Esperar a que pase',
                ],
                [
                  '¿La violencia es un asunto privado de la pareja?',
                  'No: es un delito y se puede denunciar',
                  'Sí, nadie debe meterse',
                  'Solo si hay golpes',
                ],
              ],
            },
          ),
        ],
        'Lean juntos el texto del colegio. La violencia no es un asunto privado: es un delito. Conversen sobre las señales de una relación violenta (celos, control del celular, insultos, golpes) y sobre a quién acudir: la Policía (110), la FELCV, el SLIM de su municipio o la Defensoría de la Niñez y Adolescencia.',
      ),
    ],
  ],
  5: [
    [
      T(
        'El siglo XIX en el mundo',
        'Historia crítica, guerra civil de Estados Unidos, industrialización',
        [
          s5('siglo19', '🏭', 'El siglo XIX en orden', 'linea', 'Ordena los hechos.', {
            lineas: [
              {
                titulo: 'El siglo XIX en orden',
                pasos:
                  'Independencias de América Latina (1810-1825)>Revoluciones de 1848 en Europa>Guerra civil de Estados Unidos (1861-1865)>Se abole la esclavitud en Estados Unidos (1865)>Segunda Revolución Industrial: electricidad y petróleo',
              },
            ],
          }),
        ],
      ),
    ],
    [
      T(
        'Primera Guerra Mundial, Revolución Rusa y fascismo',
        'Primera Guerra Mundial, Revolución Rusa, crisis de 1929, fascismo',
        [
          s5('1914', '💣', 'De 1914 a 1939', 'linea', 'Ordena los hechos.', {
            lineas: [
              {
                titulo: 'De 1914 a 1939',
                pasos:
                  'Empieza la Primera Guerra Mundial (1914)>Revolución Rusa (1917)>Termina la guerra (1918)>Crisis económica de 1929>Empieza la Segunda Guerra Mundial (1939)',
              },
            ],
          }),
          s5(
            'bandos',
            '🪖',
            '¿Aliados o imperios centrales?',
            'canastas',
            'Los bandos de la Primera Guerra Mundial.',
            {
              pregunta: '¿En qué bando estuvo?',
              grupos: {
                Aliados: 'Francia|Reino Unido|Rusia (hasta 1917)|Estados Unidos (desde 1917)',
                'Imperios centrales': 'Alemania|Austria-Hungría|Imperio otomano|Bulgaria',
              },
            },
          ),
        ],
      ),
    ],
    [
      T(
        'El estaño, los liberales y la Guerra del Chaco',
        'La minería del estaño, los gobiernos liberales, la Guerra del Chaco',
        [
          s5(
            'quien',
            '👤',
            '¿Quién fue?',
            'parejas',
            'Personas de la primera mitad del siglo XX.',
            {
              pregunta: QUIEN,
              pares:
                'Simón I. Patiño=El «rey del estaño», dueño de grandes minas|Daniel Salamanca=Presidente al empezar la Guerra del Chaco|Hans Kundt=General alemán que dirigió al ejército boliviano|Ismael Montes=Presidente liberal que firmó el tratado de 1904|Germán Busch=Presidente que dictó el Código del Trabajo|Carlos Medinaceli=Escritor de «La Chaskañawi»',
            },
          ),
          s5('chaco', '🏜️', 'La Guerra del Chaco', 'linea', 'Ordena los hechos.', {
            lineas: [
              {
                titulo: 'La Guerra del Chaco en orden',
                pasos:
                  'Disputa por el Chaco Boreal y el petróleo>Toma de la laguna Pitiantuta (1932)>Batalla de Boquerón (1932)>Batalla de Nanawa (1933)>Cese del fuego (1935)>Tratado de paz (1938)',
              },
            ],
          }),
        ],
      ),
    ],
  ],
  6: [
    [
      T('Segunda Guerra Mundial y Guerra Fría', 'Segunda Guerra Mundial, Guerra Fría', [
        s6(
          'eje',
          '🌐',
          'El mundo en guerra',
          'canastas',
          'Los bandos de la Segunda Guerra Mundial.',
          {
            pregunta: '¿En qué bando estuvo?',
            grupos: {
              Aliados: 'Estados Unidos|Reino Unido|Unión Soviética|Francia',
              Eje: 'Alemania|Italia|Japón',
            },
          },
        ),
        s6('fria', '🧊', 'La Guerra Fría en orden', 'linea', 'Ordena los hechos.', {
          lineas: [
            {
              titulo: 'La Guerra Fría en orden',
              pasos:
                'Termina la Segunda Guerra Mundial (1945)>Se construye el Muro de Berlín (1961)>Crisis de los misiles en Cuba (1962)>Cae el Muro de Berlín (1989)>Se disuelve la Unión Soviética (1991)',
            },
          ],
        }),
      ]),
    ],
    [
      T('La Revolución de 1952', 'La Revolución Nacional y sus medidas', [
        s6(
          'medidas',
          '✊',
          'Las cuatro medidas',
          'parejas',
          'Lo que cambió con la Revolución de 1952.',
          {
            pregunta: '¿Qué logró {a}?',
            pares:
              'el voto universal (1952)=Que voten mujeres e indígenas, sepan o no leer|la nacionalización de las minas (1952)=Las grandes minas pasan al Estado (COMIBOL)|la reforma agraria (1953)=La tierra es para quien la trabaja|el Código de la Educación (1955)=Escuela para todos, también en el campo',
          },
        ),
      ]),
    ],
    [
      T(
        'La integración y la diversidad',
        'Organismos de integración, interculturalidad, no discriminación',
        [
          s6('siglas', '🤝', 'Siglas de la integración', 'parejas', 'Organismos de integración.', {
            pregunta: '¿Qué significa {a}?',
            pares:
              'CAN=Comunidad Andina|MERCOSUR=Mercado Común del Sur|UNASUR=Unión de Naciones Suramericanas|ALBA=Alianza Bolivariana para los Pueblos de Nuestra América|ONU=Organización de las Naciones Unidas|OEA=Organización de los Estados Americanos',
          }),
          s6('respeto', '🫱', '¿Discriminación o respeto?', 'quehacer', '¿Qué harías tú?', {
            casos: [
              [
                'En el curso se burlan de un compañero por su apellido',
                'Defenderlo y avisar al profe',
                'Reírse con todos',
                'No hacer nada',
              ],
              [
                'Llega un compañero que habla quechua y poco castellano',
                'Ayudarlo y aprender palabras de su idioma',
                'Ignorarlo',
                'Corregirlo frente a todos',
              ],
              [
                'No dejan jugar fútbol a una chica',
                'Decir que todos pueden jugar',
                'Darles la razón',
                'Irse',
              ],
              [
                'Alguien comparte memes racistas en el grupo',
                'No reenviar y decir que no está bien',
                'Reenviarlos',
                'Ponerles risas',
              ],
              [
                'Un compañero en silla de ruedas no puede subir al aula del segundo piso',
                'Proponer que la clase sea abajo y pedir una rampa',
                'Dejarlo afuera',
                'Burlarse',
              ],
            ],
          }),
        ],
      ),
    ],
  ],
}

const POR_GRADO = (g) => ({
  bio: BIO[g],
  ...(FIS[g] ? { fis: FIS[g] } : {}),
  ...(QUI[g] ? { qui: QUI[g] } : {}),
  cs: CS[g],
})
export const CARTILLA_CIENCIAS_SEC = Object.fromEntries(
  [1, 2, 3, 4, 5, 6].map((g) => [g, POR_GRADO(g)]),
)
