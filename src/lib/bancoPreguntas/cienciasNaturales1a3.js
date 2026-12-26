/**
 * Bancos de preguntas de Ciencias Naturales 1.°, 2.° y 3.° de Primaria, por tema.
 *
 * Mismas reglas que matematica1a3.js: en 1.° y 2.° las preguntas son cortas y
 * con tres alternativas, porque el maestro las lee en voz alta y el niño sólo
 * marca la burbuja. Los temas siguen los contenidos de los Planes y Programas
 * de Primaria (RM 1040/2022).
 */

export const CIENCIAS_NATURALES_1 = [
  {
    id: 'cuerpo',
    nombre: 'Partes del cuerpo y cambios corporales',
    fuertes: [/partes del cuerpo/, /cambios corporales/],
    preguntas: [
      {
        p: '¿Con qué parte del cuerpo vemos?',
        o: ['Los ojos', 'Las orejas', 'La nariz'],
        r: 'Los ojos',
      },
      {
        p: '¿Con qué parte del cuerpo caminamos?',
        o: ['Las piernas', 'Los brazos', 'La cabeza'],
        r: 'Las piernas',
      },
      { p: '¿Cuántas manos tenemos?', o: ['1', '2', '4'], r: '2' },
      {
        p: 'Al crecer, a los niños se les caen los dientes de:',
        o: ['Leche', 'Piedra', 'Oro'],
        r: 'Leche',
      },
      {
        p: 'Cuando crecemos, nuestra talla:',
        o: ['Aumenta', 'Disminuye', 'No cambia nunca'],
        r: 'Aumenta',
      },
      {
        p: 'Todas las personas somos:',
        o: ['Diferentes y valiosas', 'Iguales en todo', 'Más o menos importantes'],
        r: 'Diferentes y valiosas',
      },
    ],
  },
  {
    id: 'habitos',
    nombre: 'Hábitos de vida saludable',
    fuertes: [/habitos/, /vida saludable/],
    preguntas: [
      {
        p: '¿Cuándo debemos lavarnos las manos?',
        o: ['Antes de comer', 'Nunca', 'Sólo los domingos'],
        r: 'Antes de comer',
      },
      {
        p: '¿Qué alimento es más sano?',
        o: ['Una fruta', 'Un dulce', 'Una gaseosa'],
        r: 'Una fruta',
      },
      {
        p: 'Para cuidar los dientes debemos:',
        o: ['Cepillarlos', 'Comer más dulces', 'No lavarlos'],
        r: 'Cepillarlos',
      },
      {
        p: 'Para tener energía, en la noche debemos:',
        o: ['Dormir bien', 'Ver televisión', 'Comer mucho'],
        r: 'Dormir bien',
      },
      {
        p: 'Si estoy enojado, puedo:',
        o: ['Respirar hondo y contarlo', 'Pegar', 'Gritar a todos'],
        r: 'Respirar hondo y contarlo',
      },
      {
        p: 'Jugar y correr al aire libre es:',
        o: ['Bueno para la salud', 'Malo', 'Peligroso siempre'],
        r: 'Bueno para la salud',
      },
    ],
  },
  {
    id: 'dia-noche',
    nombre: 'El día y la noche',
    fuertes: [/dia y la noche/],
    preguntas: [
      {
        p: '¿Qué vemos en el cielo de día?',
        o: ['El sol', 'Muchas estrellas', 'Nada'],
        r: 'El sol',
      },
      {
        p: 'En la noche, en el cielo vemos:',
        o: ['La luna y las estrellas', 'El sol', 'El arcoíris'],
        r: 'La luna y las estrellas',
      },
      {
        p: '¿Cuándo dormimos normalmente?',
        o: ['En la noche', 'Al mediodía', 'En el recreo'],
        r: 'En la noche',
      },
      {
        p: 'El día y la noche pasan porque la Tierra:',
        o: ['Gira', 'Se apaga', 'Se cae'],
        r: 'Gira',
      },
      { p: '¿Cuándo hay más luz?', o: ['De día', 'De noche', 'Igual siempre'], r: 'De día' },
      { p: 'El sol sale por la:', o: ['Mañana', 'Medianoche', 'Noche'], r: 'Mañana' },
    ],
  },
  {
    id: 'plantas',
    nombre: 'Las plantas y las plantas medicinales',
    fuertes: [/plantas/],
    preguntas: [
      {
        p: '¿Qué necesita una planta para vivir?',
        o: ['Agua y sol', 'Sólo oscuridad', 'Plástico'],
        r: 'Agua y sol',
      },
      {
        p: 'La parte de la planta que está bajo la tierra es la:',
        o: ['Raíz', 'Flor', 'Hoja'],
        r: 'Raíz',
      },
      { p: 'Una planta medicinal es la:', o: ['Manzanilla', 'Piedra', 'Arena'], r: 'Manzanilla' },
      {
        p: 'La manzanilla en mate sirve para:',
        o: ['El dolor de estómago', 'Jugar', 'Pintar'],
        r: 'El dolor de estómago',
      },
      { p: 'Un árbol nos da:', o: ['Sombra y frutos', 'Plástico', 'Ruido'], r: 'Sombra y frutos' },
      {
        p: 'El cactus vive en lugares:',
        o: ['Secos', 'Bajo el agua', 'Con nieve siempre'],
        r: 'Secos',
      },
    ],
  },
  {
    id: 'animales',
    nombre: 'Animales domésticos y silvestres',
    fuertes: [/animales/],
    preguntas: [
      {
        p: '¿Cuál es un animal doméstico?',
        o: ['El perro', 'El jaguar', 'El cóndor'],
        r: 'El perro',
      },
      {
        p: '¿Cuál es un animal silvestre?',
        o: ['El jaguar', 'La gallina', 'El gato'],
        r: 'El jaguar',
      },
      { p: 'La vaca nos da:', o: ['Leche', 'Huevos', 'Lana de oveja'], r: 'Leche' },
      { p: 'La gallina nos da:', o: ['Huevos', 'Leche', 'Miel'], r: 'Huevos' },
      { p: '¿Qué animal vuela?', o: ['El cóndor', 'La llama', 'El perro'], r: 'El cóndor' },
      { p: 'La llama vive en:', o: ['El altiplano', 'El mar', 'La luna'], r: 'El altiplano' },
    ],
  },
  {
    id: 'materia',
    nombre: 'Objetos y materiales',
    fuertes: [/la materia/, /objeto y materiales/],
    preguntas: [
      { p: 'Una mesa de madera está hecha de:', o: ['Madera', 'Vidrio', 'Papel'], r: 'Madera' },
      { p: 'Una botella transparente puede ser de:', o: ['Vidrio', 'Lana', 'Madera'], r: 'Vidrio' },
      { p: 'Un cuaderno está hecho de:', o: ['Papel', 'Metal', 'Piedra'], r: 'Papel' },
      { p: '¿Cuál es un material?', o: ['El plástico', 'La silla', 'El vaso'], r: 'El plástico' },
      { p: 'Una chompa abriga porque es de:', o: ['Lana', 'Vidrio', 'Metal'], r: 'Lana' },
      { p: 'Una cuchara puede ser de:', o: ['Metal', 'Papel', 'Hielo'], r: 'Metal' },
    ],
  },
  {
    id: 'paisajes-agua',
    nombre: 'Paisajes y fuentes de agua',
    fuertes: [/paisajes/, /fuentes de agua/],
    preguntas: [
      {
        p: '¿Dónde encontramos agua en la naturaleza?',
        o: ['En ríos y lagos', 'En las piedras secas', 'En el aire de un cuarto'],
        r: 'En ríos y lagos',
      },
      {
        p: 'Para cuidar el agua debo:',
        o: ['Cerrar el grifo', 'Dejarlo abierto', 'Botar basura al río'],
        r: 'Cerrar el grifo',
      },
      {
        p: 'Un paisaje con montañas y nieve está en:',
        o: ['El altiplano', 'El patio', 'La cocina'],
        r: 'El altiplano',
      },
      {
        p: 'Botar basura en el río:',
        o: ['Lo ensucia', 'Lo limpia', 'No pasa nada'],
        r: 'Lo ensucia',
      },
      { p: 'El agua que tomamos debe estar:', o: ['Limpia', 'Sucia', 'Con tierra'], r: 'Limpia' },
      {
        p: 'Para cuidar el paisaje debemos:',
        o: ['No dejar basura', 'Quemar los árboles', 'Romper plantas'],
        r: 'No dejar basura',
      },
    ],
  },
  {
    id: 'fenomenos',
    nombre: 'Fenómenos naturales',
    fuertes: [/fenomenos naturales/],
    preguntas: [
      { p: 'Cuando cae mucha agua del cielo hay:', o: ['Lluvia', 'Sequía', 'Sol'], r: 'Lluvia' },
      {
        p: 'Cuando hay rayos y truenos debemos:',
        o: ['Quedarnos bajo techo', 'Subir a un árbol', 'Jugar en el río'],
        r: 'Quedarnos bajo techo',
      },
      {
        p: 'Cuando no llueve por mucho tiempo hay:',
        o: ['Sequía', 'Inundación', 'Granizo'],
        r: 'Sequía',
      },
      {
        p: 'Las bolitas de hielo que caen del cielo son:',
        o: ['Granizo', 'Arena', 'Lluvia'],
        r: 'Granizo',
      },
      {
        p: 'Cuando un río crece y entra a las casas hay:',
        o: ['Inundación', 'Sequía', 'Helada'],
        r: 'Inundación',
      },
      {
        p: 'Después de la lluvia, con sol, a veces vemos:',
        o: ['El arcoíris', 'La luna llena', 'Estrellas'],
        r: 'El arcoíris',
      },
    ],
  },
]

export const CIENCIAS_NATURALES_2 = [
  {
    id: 'madre-tierra',
    nombre: 'La Madre Tierra y los paisajes de la comunidad',
    fuertes: [/componentes de la madre tierra/, /paisajes/],
    preguntas: [
      {
        p: 'Son parte de la Madre Tierra:',
        o: ['El agua, el suelo y los seres vivos', 'Sólo las casas', 'Sólo los autos'],
        r: 'El agua, el suelo y los seres vivos',
      },
      {
        p: 'Agradecer a la Pachamama es una práctica:',
        o: ['Cultural', 'Deportiva', 'Escolar sólo'],
        r: 'Cultural',
      },
      {
        p: 'Un paisaje natural tiene:',
        o: ['Cerros, ríos y plantas', 'Edificios y calles', 'Sólo autos'],
        r: 'Cerros, ríos y plantas',
      },
      {
        p: 'Para cuidar la tierra debemos:',
        o: ['Separar la basura', 'Quemar plásticos', 'Talar árboles'],
        r: 'Separar la basura',
      },
      {
        p: 'Un paisaje cambiado por las personas es:',
        o: ['Una ciudad', 'Un nevado', 'Una selva sin gente'],
        r: 'Una ciudad',
      },
      {
        p: 'El suelo sirve para:',
        o: ['Que crezcan las plantas', 'Nada', 'Ensuciarlo'],
        r: 'Que crezcan las plantas',
      },
    ],
  },
  {
    id: 'agua',
    nombre: 'Preservación del agua',
    fuertes: [/agua/],
    preguntas: [
      {
        p: 'Para ahorrar agua al cepillarte los dientes debes:',
        o: ['Usar un vaso', 'Dejar el grifo abierto', 'Usar la manguera'],
        r: 'Usar un vaso',
      },
      {
        p: 'Sin agua, las plantas y los animales:',
        o: ['Mueren', 'Crecen más', 'No cambian'],
        r: 'Mueren',
      },
      {
        p: 'Si un grifo gotea en la escuela, debo:',
        o: ['Avisar a un adulto', 'Ignorarlo', 'Abrirlo más'],
        r: 'Avisar a un adulto',
      },
      {
        p: 'El agua de lluvia se puede:',
        o: ['Juntar para regar', 'Ensuciar', 'Botar al basurero'],
        r: 'Juntar para regar',
      },
      {
        p: 'Antes de tomar agua de la pila, conviene:',
        o: ['Hervirla', 'Ponerle tierra', 'Dejarla al sol una hora'],
        r: 'Hervirla',
      },
      {
        p: 'El agua sirve para:',
        o: ['Beber, cocinar y asearse', 'Sólo jugar', 'Nada'],
        r: 'Beber, cocinar y asearse',
      },
    ],
  },
  {
    id: 'riesgos',
    nombre: 'Gestión de riesgos: lugares seguros',
    fuertes: [/riesgos/, /lugares seguros/],
    preguntas: [
      {
        p: 'Si tiembla la tierra en el aula, debo:',
        o: ['Ir a la zona segura con calma', 'Correr empujando', 'Esconderme bajo la ventana'],
        r: 'Ir a la zona segura con calma',
      },
      {
        p: 'Un lugar peligroso de la casa es:',
        o: ['Cerca de la cocina encendida', 'La cama', 'La sala'],
        r: 'Cerca de la cocina encendida',
      },
      {
        p: 'Los enchufes:',
        o: ['No se tocan con las manos mojadas', 'Son juguetes', 'Se tocan con un clavo'],
        r: 'No se tocan con las manos mojadas',
      },
      {
        p: 'En un simulacro debemos:',
        o: ['Seguir al profesor en orden', 'Escondernos', 'Gritar'],
        r: 'Seguir al profesor en orden',
      },
      {
        p: 'La señal de salida de emergencia nos muestra:',
        o: ['Por dónde salir', 'Dónde comer', 'Dónde jugar'],
        r: 'Por dónde salir',
      },
      {
        p: 'Los medicamentos deben estar:',
        o: ['Fuera del alcance de los niños', 'En la mochila', 'En el piso'],
        r: 'Fuera del alcance de los niños',
      },
    ],
  },
  {
    id: 'tiempo-estaciones',
    nombre: 'El tiempo atmosférico y las estaciones del año',
    fuertes: [/fenomenos atmosfericos/, /estaciones del a/, /prediccion del tiempo/],
    preguntas: [
      { p: '¿Cuántas estaciones tiene el año?', o: ['2', '4', '6'], r: '4' },
      {
        p: 'La estación más fría del año es:',
        o: ['Invierno', 'Verano', 'Primavera'],
        r: 'Invierno',
      },
      {
        p: 'En la primavera las plantas:',
        o: ['Florecen', 'Se congelan', 'Desaparecen'],
        r: 'Florecen',
      },
      {
        p: 'En Bolivia la época de lluvias es más fuerte en:',
        o: ['Verano', 'Invierno', 'Ninguna'],
        r: 'Verano',
      },
      {
        p: 'Si el cielo está con nubes oscuras, seguro va a:',
        o: ['Llover', 'Hacer más calor', 'Nevar arena'],
        r: 'Llover',
      },
      {
        p: 'En otoño, muchos árboles:',
        o: ['Pierden sus hojas', 'Dan flores', 'Crecen el doble'],
        r: 'Pierden sus hojas',
      },
    ],
  },
  {
    id: 'sentidos',
    nombre: 'Los cinco sentidos',
    fuertes: [/sentidos/],
    preguntas: [
      { p: '¿Cuántos sentidos tenemos?', o: ['3', '5', '7'], r: '5' },
      { p: 'Con la nariz usamos el sentido del:', o: ['Olfato', 'Gusto', 'Tacto'], r: 'Olfato' },
      { p: 'Con la lengua sentimos el:', o: ['Gusto', 'Oído', 'Olfato'], r: 'Gusto' },
      { p: 'Con la piel usamos el sentido del:', o: ['Tacto', 'Gusto', 'Oído'], r: 'Tacto' },
      {
        p: 'El sentido del oído está en:',
        o: ['Las orejas', 'Los ojos', 'Las manos'],
        r: 'Las orejas',
      },
      {
        p: 'Para cuidar los ojos no debemos:',
        o: ['Mirar directo al sol', 'Lavarnos la cara', 'Dormir'],
        r: 'Mirar directo al sol',
      },
    ],
  },
  {
    id: 'salud',
    nombre: 'Alimentación saludable y salud integral',
    fuertes: [/alimentacion saludable/, /salud integral/, /sistema inmunologico/],
    preguntas: [
      {
        p: 'Comer frutas y verduras nos ayuda a:',
        o: ['Defendernos de enfermedades', 'Enfermarnos', 'Dormir menos'],
        r: 'Defendernos de enfermedades',
      },
      {
        p: 'Un desayuno sano es:',
        o: ['Leche, pan y fruta', 'Gaseosa y dulces', 'Sólo papas fritas'],
        r: 'Leche, pan y fruta',
      },
      {
        p: 'Hacer ejercicio nos hace:',
        o: ['Más fuertes y sanos', 'Más débiles', 'Más enfermos'],
        r: 'Más fuertes y sanos',
      },
      {
        p: 'Estar triste y no contarlo a nadie:',
        o: ['No es bueno, hay que hablar', 'Es lo mejor', 'Da salud'],
        r: 'No es bueno, hay que hablar',
      },
      {
        p: 'Un alimento que nos da energía es:',
        o: ['La quinua', 'La gaseosa', 'El chicle'],
        r: 'La quinua',
      },
      {
        p: 'Las vacunas sirven para:',
        o: ['Protegernos de enfermedades', 'Crecer más alto', 'Ver mejor'],
        r: 'Protegernos de enfermedades',
      },
    ],
  },
  {
    id: 'plantas',
    nombre: 'Las plantas y la deforestación',
    fuertes: [/plantas/, /deforestacion/],
    preguntas: [
      {
        p: 'Las plantas necesitan para vivir:',
        o: ['Agua, luz y suelo', 'Sólo oscuridad', 'Sal'],
        r: 'Agua, luz y suelo',
      },
      {
        p: 'Cortar muchos árboles de un bosque se llama:',
        o: ['Deforestación', 'Forestación', 'Cosecha'],
        r: 'Deforestación',
      },
      {
        p: 'Las hojas de la planta toman la luz del:',
        o: ['Sol', 'Foco de la casa sólo', 'Suelo'],
        r: 'Sol',
      },
      {
        p: 'Si se queman los bosques:',
        o: ['Los animales pierden su casa', 'Hay más animales', 'No pasa nada'],
        r: 'Los animales pierden su casa',
      },
      {
        p: 'Las plantas nos dan el aire que respiramos, llamado:',
        o: ['Oxígeno', 'Humo', 'Polvo'],
        r: 'Oxígeno',
      },
      {
        p: 'Para ayudar al bosque podemos:',
        o: ['Plantar árboles', 'Hacer fogatas', 'Cortar ramas'],
        r: 'Plantar árboles',
      },
    ],
  },
  {
    id: 'animales',
    nombre: 'Los animales en la naturaleza',
    fuertes: [/animales/],
    preguntas: [
      {
        p: 'Las abejas ayudan a las plantas porque:',
        o: ['Llevan el polen de flor en flor', 'Comen sus raíces', 'Las rompen'],
        r: 'Llevan el polen de flor en flor',
      },
      {
        p: 'Un animal que come sólo plantas es:',
        o: ['Herbívoro', 'Carnívoro', 'Ninguno'],
        r: 'Herbívoro',
      },
      {
        p: 'El jaguar come otros animales, es:',
        o: ['Carnívoro', 'Herbívoro', 'Planta'],
        r: 'Carnívoro',
      },
      {
        p: 'Si desaparecen los animales de un bosque:',
        o: ['La naturaleza se desequilibra', 'Todo mejora', 'No pasa nada'],
        r: 'La naturaleza se desequilibra',
      },
      {
        p: 'Los pájaros ayudan al bosque porque:',
        o: ['Llevan semillas a otros lugares', 'Talan árboles', 'Secan el río'],
        r: 'Llevan semillas a otros lugares',
      },
      {
        p: 'Cazar animales en peligro de extinción está:',
        o: ['Prohibido', 'Permitido', 'Bien'],
        r: 'Prohibido',
      },
    ],
  },
  {
    id: 'materia',
    nombre: 'La materia y sus propiedades',
    fuertes: [/la materia/],
    preguntas: [
      {
        p: 'Todo lo que ocupa un lugar y tiene peso es:',
        o: ['Materia', 'Un sueño', 'Un color'],
        r: 'Materia',
      },
      { p: 'Una piedra es:', o: ['Dura', 'Blanda', 'Líquida'], r: 'Dura' },
      { p: 'Una esponja es:', o: ['Blanda', 'Dura como piedra', 'De vidrio'], r: 'Blanda' },
      {
        p: 'Un vidrio limpio deja pasar la luz, es:',
        o: ['Transparente', 'Opaco', 'Oscuro'],
        r: 'Transparente',
      },
      { p: '¿Qué pesa más?', o: ['Un ladrillo', 'Una pluma', 'Una hoja'], r: 'Un ladrillo' },
      { p: 'El hielo al calentarse se vuelve:', o: ['Agua', 'Piedra', 'Arena'], r: 'Agua' },
    ],
  },
]

export const CIENCIAS_NATURALES_3 = [
  {
    id: 'pisos-ecologicos',
    nombre: 'Pisos ecológicos y biodiversidad',
    fuertes: [/pisos ecologicos/, /biodiversidad/],
    preguntas: [
      {
        p: 'Bolivia tiene tres grandes zonas: altiplano, valles y:',
        o: ['Llanos', 'Mar', 'Desierto de hielo'],
        r: 'Llanos',
      },
      {
        p: 'En el altiplano el clima es:',
        o: ['Frío', 'Muy caluroso y húmedo', 'Igual que en la selva'],
        r: 'Frío',
      },
      {
        p: 'Un animal propio del altiplano es la:',
        o: ['Vicuña', 'Paraba', 'Anaconda'],
        r: 'Vicuña',
      },
      {
        p: 'Un animal de los llanos y la selva es la:',
        o: ['Paraba', 'Vicuña', 'Alpaca'],
        r: 'Paraba',
      },
      {
        p: 'Biodiversidad es:',
        o: ['La variedad de seres vivos', 'Un solo tipo de planta', 'Las piedras'],
        r: 'La variedad de seres vivos',
      },
      {
        p: 'En los valles se cultiva mucho:',
        o: ['Maíz y frutas', 'Sólo hielo', 'Peces de mar'],
        r: 'Maíz y frutas',
      },
    ],
  },
  {
    id: 'agua-saneamiento',
    nombre: 'Agua potable y saneamiento básico',
    fuertes: [/agua potable/, /saneamiento/],
    preguntas: [
      {
        p: 'Las aguas residuales son:',
        o: ['Aguas usadas y sucias', 'Agua de lluvia limpia', 'Agua de manantial'],
        r: 'Aguas usadas y sucias',
      },
      {
        p: 'El alcantarillado sirve para:',
        o: ['Llevar las aguas sucias lejos de las casas', 'Traer agua potable', 'Regar'],
        r: 'Llevar las aguas sucias lejos de las casas',
      },
      { p: 'Los residuos sólidos son:', o: ['La basura', 'El agua', 'El aire'], r: 'La basura' },
      {
        p: 'Para que el agua sea segura para tomar se puede:',
        o: ['Hervirla', 'Mezclarla con tierra', 'Dejarla destapada'],
        r: 'Hervirla',
      },
      {
        p: 'El drenaje pluvial lleva el agua de la:',
        o: ['Lluvia', 'Cocina', 'Ducha'],
        r: 'Lluvia',
      },
      {
        p: 'Ante la falta de agua por el cambio climático, una buena idea es:',
        o: ['Cosechar agua de lluvia', 'Lavar el auto cada día', 'Dejar grifos abiertos'],
        r: 'Cosechar agua de lluvia',
      },
    ],
  },
  {
    id: 'desastres',
    nombre: 'Prevención ante desastres: la mochila de emergencia',
    fuertes: [/desastres/, /mochila/],
    preguntas: [
      {
        p: 'En la mochila de emergencia debe haber:',
        o: ['Agua, linterna y botiquín', 'Juguetes y dulces', 'Sólo ropa de fiesta'],
        r: 'Agua, linterna y botiquín',
      },
      {
        p: 'Ante un incendio debemos:',
        o: [
          'Salir agachados y llamar a los bomberos',
          'Escondernos en el ropero',
          'Abrir todas las ventanas y quedarnos',
        ],
        r: 'Salir agachados y llamar a los bomberos',
      },
      {
        p: 'Ante una inundación conviene ir a un lugar:',
        o: ['Alto', 'Bajo', 'Junto al río'],
        r: 'Alto',
      },
      { p: 'El número de los bomberos en Bolivia es el:', o: ['119', '110', '911'], r: '119' },
      {
        p: 'La linterna de la mochila sirve si:',
        o: ['Se corta la luz', 'Hace calor', 'Hay sol'],
        r: 'Se corta la luz',
      },
      {
        p: 'Un plan familiar de emergencia dice:',
        o: ['Dónde encontrarnos si pasa algo', 'Qué comer en una fiesta', 'Qué ver en la tele'],
        r: 'Dónde encontrarnos si pasa algo',
      },
    ],
  },
  {
    id: 'tierra-movimientos',
    nombre: 'La Tierra: rotación y traslación',
    fuertes: [/rotacion/, /traslacion/],
    preguntas: [
      {
        p: 'El giro de la Tierra sobre sí misma se llama:',
        o: ['Rotación', 'Traslación', 'Erupción'],
        r: 'Rotación',
      },
      {
        p: 'La rotación produce:',
        o: ['El día y la noche', 'Las estaciones', 'Los terremotos'],
        r: 'El día y la noche',
      },
      {
        p: 'La vuelta de la Tierra alrededor del Sol se llama:',
        o: ['Traslación', 'Rotación', 'Inundación'],
        r: 'Traslación',
      },
      {
        p: 'La traslación dura aproximadamente:',
        o: ['Un año', 'Un día', 'Una semana'],
        r: 'Un año',
      },
      {
        p: 'La rotación dura aproximadamente:',
        o: ['24 horas', '365 días', '1 hora'],
        r: '24 horas',
      },
      {
        p: 'La traslación, junto con la inclinación de la Tierra, produce:',
        o: ['Las estaciones del año', 'El día y la noche', 'La lluvia'],
        r: 'Las estaciones del año',
      },
    ],
  },
  {
    id: 'ciclo-vida',
    nombre: 'Ciclo de vida de los seres vivos',
    fuertes: [/ciclo de vida/],
    preguntas: [
      {
        p: 'El orden del ciclo de vida es:',
        o: ['Nace, crece, se reproduce y muere', 'Muere, nace y crece', 'Crece, nace y muere'],
        r: 'Nace, crece, se reproduce y muere',
      },
      {
        p: 'Antes de ser mariposa, el insecto es:',
        o: ['Oruga', 'Pollito', 'Renacuajo'],
        r: 'Oruga',
      },
      { p: 'La rana, de pequeña, es un:', o: ['Renacuajo', 'Polluelo', 'Ternero'], r: 'Renacuajo' },
      { p: 'Una planta nace de una:', o: ['Semilla', 'Piedra', 'Hoja seca'], r: 'Semilla' },
      { p: 'La gallina nace de un:', o: ['Huevo', 'Semilla', 'Capullo'], r: 'Huevo' },
      {
        p: 'Reproducirse significa:',
        o: ['Tener crías o descendientes', 'Comer', 'Dormir'],
        r: 'Tener crías o descendientes',
      },
    ],
  },
  {
    id: 'forestacion',
    nombre: 'Forestación y reforestación',
    fuertes: [/forestacion/],
    preguntas: [
      {
        p: 'Reforestar es:',
        o: ['Plantar árboles donde se cortaron', 'Cortar árboles', 'Quemar el bosque'],
        r: 'Plantar árboles donde se cortaron',
      },
      {
        p: 'Los árboles ayudan contra el cambio climático porque:',
        o: ['Absorben dióxido de carbono', 'Dan humo', 'Calientan el aire'],
        r: 'Absorben dióxido de carbono',
      },
      {
        p: 'Un árbol nativo de los valles de Bolivia es el:',
        o: ['Molle', 'Pino de Europa', 'Eucalipto'],
        r: 'Molle',
      },
      {
        p: 'Las raíces de los árboles evitan que el suelo:',
        o: ['Se erosione', 'Se moje', 'Tenga vida'],
        r: 'Se erosione',
      },
      {
        p: 'Un árbol recién plantado necesita:',
        o: ['Riego y cuidado', 'Nada', 'Que lo pisen'],
        r: 'Riego y cuidado',
      },
      {
        p: 'Plantar árboles en un lugar donde no había bosque se llama:',
        o: ['Forestación', 'Deforestación', 'Chaqueo'],
        r: 'Forestación',
      },
    ],
  },
  {
    id: 'vertebrados',
    nombre: 'Animales vertebrados e invertebrados',
    fuertes: [/vertebrados/],
    preguntas: [
      {
        p: 'Los animales vertebrados tienen:',
        o: ['Huesos y columna', 'Sólo caparazón', 'Ningún hueso'],
        r: 'Huesos y columna',
      },
      { p: 'Un animal invertebrado es la:', o: ['Araña', 'Llama', 'Paloma'], r: 'Araña' },
      {
        p: 'Los peces respiran por:',
        o: ['Branquias', 'Pulmones', 'La piel solamente'],
        r: 'Branquias',
      },
      {
        p: 'Las aves tienen el cuerpo cubierto de:',
        o: ['Plumas', 'Escamas', 'Pelo'],
        r: 'Plumas',
      },
      {
        p: 'Los mamíferos alimentan a sus crías con:',
        o: ['Leche', 'Semillas', 'Insectos'],
        r: 'Leche',
      },
      { p: 'La víbora es un:', o: ['Reptil', 'Mamífero', 'Ave'], r: 'Reptil' },
    ],
  },
  {
    id: 'estados-materia',
    nombre: 'Estados de la materia',
    fuertes: [/estados de la materia/],
    preguntas: [
      {
        p: 'Los tres estados de la materia son:',
        o: ['Sólido, líquido y gaseoso', 'Frío, tibio y caliente', 'Duro, blando y suave'],
        r: 'Sólido, líquido y gaseoso',
      },
      { p: 'El hielo es agua en estado:', o: ['Sólido', 'Líquido', 'Gaseoso'], r: 'Sólido' },
      {
        p: 'El vapor de la olla es agua en estado:',
        o: ['Gaseoso', 'Sólido', 'Líquido'],
        r: 'Gaseoso',
      },
      { p: 'Cuando el hielo se derrite pasa a:', o: ['Líquido', 'Gas', 'Sólido'], r: 'Líquido' },
      {
        p: 'El paso de líquido a gas se llama:',
        o: ['Evaporación', 'Congelación', 'Fusión'],
        r: 'Evaporación',
      },
      {
        p: 'Un líquido toma la forma del:',
        o: ['Recipiente', 'Viento', 'Suelo siempre'],
        r: 'Recipiente',
      },
    ],
  },
  {
    id: 'energia',
    nombre: 'Energía térmica, solar y eólica',
    fuertes: [/energia/],
    preguntas: [
      { p: 'La energía del viento se llama:', o: ['Eólica', 'Solar', 'Térmica'], r: 'Eólica' },
      {
        p: 'La energía que viene del sol se llama:',
        o: ['Solar', 'Eólica', 'Hídrica'],
        r: 'Solar',
      },
      { p: 'El calor es energía:', o: ['Térmica', 'Eólica', 'Sonora'], r: 'Térmica' },
      {
        p: 'Un panel solar convierte la luz del sol en:',
        o: ['Electricidad', 'Agua', 'Viento'],
        r: 'Electricidad',
      },
      { p: 'Un molino de viento usa energía:', o: ['Eólica', 'Solar', 'Térmica'], r: 'Eólica' },
      {
        p: 'Secar la ropa al sol aprovecha la energía:',
        o: ['Solar', 'Eólica únicamente', 'Eléctrica'],
        r: 'Solar',
      },
    ],
  },
  {
    id: 'cuerpo-funciones',
    nombre: 'Digestión, respiración y circulación',
    fuertes: [/digestion/, /respiracion/, /circulacion/],
    preguntas: [
      {
        p: 'El órgano que bombea la sangre es el:',
        o: ['Corazón', 'Estómago', 'Pulmón'],
        r: 'Corazón',
      },
      { p: 'Respiramos el aire con los:', o: ['Pulmones', 'Riñones', 'Huesos'], r: 'Pulmones' },
      { p: 'La digestión empieza en la:', o: ['Boca', 'Mano', 'Rodilla'], r: 'Boca' },
      { p: 'Al respirar tomamos del aire el:', o: ['Oxígeno', 'Humo', 'Polvo'], r: 'Oxígeno' },
      {
        p: 'Los alimentos van de la boca al estómago por el:',
        o: ['Esófago', 'Corazón', 'Pulmón'],
        r: 'Esófago',
      },
      {
        p: 'La sangre viaja por el cuerpo dentro de las:',
        o: ['Venas y arterias', 'Uñas', 'Pestañas'],
        r: 'Venas y arterias',
      },
    ],
  },
  {
    id: 'nutricion-higiene',
    nombre: 'Nutrición e higiene de los alimentos',
    fuertes: [/nutricion/, /manejo de alimentos/],
    preguntas: [
      {
        p: 'Antes de comer frutas debemos:',
        o: ['Lavarlas', 'Tirarlas al piso', 'Dejarlas al sol'],
        r: 'Lavarlas',
      },
      {
        p: 'Los alimentos que nos ayudan a crecer, como la leche y el huevo, tienen:',
        o: ['Proteínas', 'Sólo azúcar', 'Grasa nada más'],
        r: 'Proteínas',
      },
      {
        p: 'La comida que sobra se guarda:',
        o: ['Tapada y en lugar fresco', 'Destapada al sol', 'En el piso'],
        r: 'Tapada y en lugar fresco',
      },
      {
        p: 'Comer muchos dulces puede causar:',
        o: ['Caries', 'Más fuerza', 'Vista mejor'],
        r: 'Caries',
      },
      {
        p: 'Un alimento rico en hierro es:',
        o: ['El hígado', 'La gaseosa', 'El caramelo'],
        r: 'El hígado',
      },
      {
        p: 'Para no enfermar del estómago, la carne debe estar:',
        o: ['Bien cocida', 'Cruda', 'Al sol'],
        r: 'Bien cocida',
      },
    ],
  },
  {
    id: 'autocuidado',
    nombre: 'Prevención, autocuidado y cuidado del otro',
    fuertes: [/medidas de prevencion/, /autocuidado/],
    preguntas: [
      {
        p: 'Si un desconocido me ofrece un dulce para irme con él, debo:',
        o: ['Decir no y avisar a un adulto', 'Ir con él', 'Guardar el secreto'],
        r: 'Decir no y avisar a un adulto',
      },
      {
        p: 'Nadie puede tocar mi cuerpo:',
        o: ['Sin mi permiso', 'Si es un juego secreto', 'Si me dan un regalo'],
        r: 'Sin mi permiso',
      },
      {
        p: 'Para no contagiar al toser debo:',
        o: ['Cubrirme con el codo', 'Toser hacia los demás', 'No hacer nada'],
        r: 'Cubrirme con el codo',
      },
      {
        p: 'Si un compañero se lastima en el patio, lo mejor es:',
        o: ['Avisar al profesor', 'Reírse', 'Irse'],
        r: 'Avisar al profesor',
      },
      { p: 'El protector solar sirve para cuidar la:', o: ['Piel', 'Ropa', 'Mochila'], r: 'Piel' },
      {
        p: 'Un secreto que me hace sentir mal:',
        o: ['Se cuenta a un adulto de confianza', 'Se guarda siempre', 'Se olvida'],
        r: 'Se cuenta a un adulto de confianza',
      },
    ],
  },
]
