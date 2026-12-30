/**
 * «¿Para qué me sirve?» de Química de Secundaria (1.° a 6.°), por tema.
 *
 * Mismas reglas que el de Matemática (ver matematicaSecundaria.js): se
 * reconoce por las palabras del título, gana el primer tema que casa y la
 * lista va de lo específico a lo general. Aquí el orden importa más que en
 * otras áreas: «óxido-reducción» no es un óxido, «inorgánica» contiene
 * «orgánica» y «propiedades del átomo del carbono» es química del carbono,
 * no el átomo. Sólo letras que el PDF sabe dibujar (WinAnsi): las fórmulas
 * van sin subíndices («CO2», «H2O») y sin flechas.
 *
 * Los montos y medidas son de ejemplo, redondeados para la clase.
 */

export const SENTIDO_QUIMICA_SECUNDARIA = [
  // ── Recursos de Bolivia y temas que nombran su aplicación ───────────────
  {
    id: 'litio-pilas',
    fuertes: [
      /litio/,
      /evaporitic/,
      /\bpilas\b/,
      /baterias/,
      /celdas galvanicas/,
      /electroquimica/,
    ],
    situacion:
      'El salar de Uyuni guarda una de las reservas de litio más grandes del mundo. Ese litio va a las baterías de celulares y autos eléctricos, que funcionan con reacciones químicas que mueven electrones.',
    oficios: [
      'ingeniero químico',
      'técnico de una planta de litio',
      'reparador de celulares',
      'técnico en energía solar',
    ],
    reto: '¿Por qué una pila se gasta aunque no se rompa? (Respuesta: la reacción química que da los electrones va consumiendo los materiales de la pila.)',
    yAMi: '¿Cuántos aparatos con batería hay en tu casa? ¿Qué crees que se podría hacer en Bolivia con el litio del salar?',
  },
  {
    id: 'electrolisis',
    fuertes: [/electrolisis/],
    situacion:
      'Con electrólisis se recubren piezas para que no se oxiden (cromado, galvanizado) y se purifican metales como el cobre y el estaño que salen de las minas de Bolivia.',
    oficios: ['ingeniero metalúrgico', 'técnico en galvanoplastia', 'joyero', 'ingeniero químico'],
    reto: 'Si pasas corriente por agua con un poco de sal, salen burbujas en los dos cables. ¿De qué son? (Respuesta: de hidrógeno en un cable y de oxígeno, o cloro si hay mucha sal, en el otro.)',
    yAMi: '¿Qué objeto metálico de tu casa se oxida y cuál no? ¿Qué crees que le hicieron al que no se oxida?',
  },
  {
    id: 'nuclear',
    fuertes: [
      /radiactiv/,
      /radioactiv/,
      /fision/,
      /fusion nuclear/,
      /quimica nuclear/,
      /radioquimica/,
    ],
    situacion:
      'Los hospitales usan isótopos radiactivos para encontrar tumores y tratar la tiroides, y el carbono 14 permite saber la edad de restos antiguos, como los de Tiwanaku.',
    oficios: ['médico de medicina nuclear', 'tecnólogo médico', 'arqueólogo', 'físico'],
    reto: 'Un isótopo tiene una vida media de 8 días. Si hay 100 g, ¿cuánto queda en 16 días? (Respuesta: 25 g; cada 8 días queda la mitad.)',
    yAMi: '¿Qué te da más miedo y qué te parece más útil de la energía nuclear? Escribe una razón de cada una.',
  },
  {
    id: 'petroleo',
    fuertes: [/petroleo/, /octano/, /destilacion fraccionada/, /hidrocarburos y su importancia/],
    situacion:
      'Bolivia vive en buena parte del gas natural y del petróleo. En las refinerías se separa el petróleo por destilación en gasolina, diésel y GLP, el gas de la garrafa.',
    oficios: [
      'ingeniero petrolero',
      'operador de refinería',
      'mecánico',
      'técnico en gas natural vehicular',
    ],
    reto: '¿Por qué un auto potente pide gasolina de más octanos? (Respuesta: aguanta más compresión sin explotar antes de tiempo, lo que daña el motor.)',
    yAMi: '¿Qué productos derivados del petróleo usas en un día? Haz una lista y piensa cuál podrías dejar.',
  },
  {
    id: 'urea-fertilizantes',
    fuertes: [/\burea\b/, /fertilizante/, /quimica agricola/, /\bsuelos\b/],
    situacion:
      'En Bulo Bulo (Cochabamba) se produce urea a partir del gas natural. La urea es un fertilizante con mucho nitrógeno, y usarla en la cantidad justa sube la cosecha sin dañar el suelo.',
    oficios: [
      'ingeniero agrónomo',
      'agricultor',
      'técnico de laboratorio de suelos',
      'ingeniero químico',
    ],
    reto: 'La urea tiene 46 % de nitrógeno. ¿Cuánto nitrógeno hay en un saco de 50 kg? (Respuesta: 23 kg.)',
    yAMi: '¿Cómo abonan la tierra en tu familia o tu comunidad? ¿Qué pasaría si le echan demasiado?',
  },
  {
    id: 'plasticos-polimeros',
    fuertes: [/polimer/, /plastic/, /petroquimica/, /nuevos materiales/],
    situacion:
      'Las botellas PET, las bolsas y las tuberías son polímeros. En El Alto y otras ciudades hay recicladores que recogen PET para convertirlo en nuevos productos.',
    oficios: [
      'reciclador',
      'ingeniero de materiales',
      'técnico en plásticos',
      'ingeniero ambiental',
    ],
    reto: 'Una botella PET tarda unos 400 años en degradarse. Si naciste en 2012, ¿en qué año desaparecería una que botaste ese año? (Respuesta: hacia el año 2412.)',
    yAMi: '¿Cuántos plásticos de un solo uso botan en tu casa por semana? ¿Cuáles se podrían cambiar?',
  },
  {
    id: 'farmaceutica',
    fuertes: [/farmac/, /medicament/, /plantas medicinales/, /\bsalud\b/],
    situacion:
      'El matico, la wira wira y la manzanilla tienen sustancias activas. La química farmacéutica las estudia para saber cuánto sirve, cuánto daña y cómo hacer medicamentos seguros.',
    oficios: ['bioquímico farmacéutico', 'médico', 'enfermero', 'naturista'],
    reto: 'Un jarabe trae 250 mg de medicamento en 5 mL. ¿Cuánto medicamento hay en 2 mL? (Respuesta: 100 mg.)',
    yAMi: '¿Qué planta medicinal usan en tu casa y para qué? ¿Crees que todo lo natural es seguro? ¿Por qué?',
  },
  {
    id: 'alimentos',
    fuertes: [/alimentos/, /yogurt/, /vinagre/],
    situacion:
      'El charque se conserva con sal, el yogurt sale de bacterias que cambian la leche y el vinagre es ácido acético. Las plantas de alimentos controlan estos procesos para que la comida no se dañe.',
    oficios: ['técnico en alimentos', 'panadero', 'ingeniero en alimentos', 'productor de lácteos'],
    reto: '¿Por qué la carne con mucha sal (charque) dura meses sin refrigerador? (Respuesta: la sal le quita el agua y las bacterias no pueden crecer.)',
    yAMi: '¿Qué alimento conservan en tu familia sin refrigerador? ¿Qué crees que pasa químicamente?',
  },
  {
    id: 'biomoleculas',
    fuertes: [
      /biomolecul/,
      /enzima/,
      /metabolismo/,
      /bioquimica/,
      /quimica de la vida/,
      /procesos de la vida/,
    ],
    situacion:
      'La quinua es famosa porque trae proteínas con todos los aminoácidos que el cuerpo necesita. Carbohidratos, grasas y proteínas son las biomoléculas que nos dan energía y forman el cuerpo.',
    oficios: ['nutricionista', 'bioquímico', 'médico', 'técnico en alimentos'],
    reto: 'Si una porción de quinua da 14 g de proteína y necesitas unos 50 g al día, ¿cuántas porciones cubren tu día? (Respuesta: unas 3,6 porciones, si sólo comieras quinua.)',
    yAMi: 'Escribe lo que comiste ayer y marca qué era sobre todo carbohidrato, grasa o proteína.',
  },
  {
    id: 'combustibles',
    fuertes: [/combustible/, /combustion/, /quimica de la energia/],
    situacion:
      'La garrafa, el gas natural de los taxis y la leña se queman con oxígeno y dan calor, CO2 y agua. Si falta aire, sale monóxido de carbono, que es venenoso.',
    oficios: ['instalador de gas', 'bombero', 'ingeniero petrolero', 'mecánico'],
    reto: '¿Por qué es peligroso calentar un cuarto cerrado con un brasero? (Respuesta: sin aire suficiente se forma monóxido de carbono, que no se ve ni se huele y puede matar.)',
    yAMi: '¿Con qué cocinan en tu casa? ¿Qué cuidados tienen para que no haya peligro?',
  },
  {
    id: 'termoquimica',
    fuertes: [
      /termoquimic/,
      /exotermic/,
      /endotermic/,
      /energia en las reacciones/,
      /reacciones quimicas y la energia/,
    ],
    situacion:
      'Los albañiles saben que la cal viva se calienta mucho al echarle agua: es una reacción que suelta calor. Las calorías de la comida también miden la energía de reacciones químicas.',
    oficios: ['albañil', 'nutricionista', 'ingeniero químico', 'bombero'],
    reto: 'Una compresa fría de botiquín se enfría sola al apretarla. ¿La reacción suelta o absorbe calor? (Respuesta: absorbe calor; es endotérmica.)',
    yAMi: '¿Qué reacción de tu casa suelta calor y cuál lo absorbe? Explica cómo te diste cuenta.',
  },
  {
    id: 'cinetica',
    fuertes: [/cinetica/, /velocidad de reaccion/, /factores que afectan/],
    situacion:
      'El refrigerador hace más lentas las reacciones que dañan la comida, y la masa del pan sube más rápido en un lugar tibio. Controlar la velocidad de una reacción es trabajo diario en cocinas e industrias.',
    oficios: ['panadero', 'técnico en alimentos', 'ingeniero químico', 'farmacéutico'],
    reto: '¿Qué se disuelve más rápido en agua: un terrón de azúcar o la misma cantidad de azúcar molida? ¿Por qué? (Respuesta: la molida; tiene más superficie en contacto con el agua.)',
    yAMi: '¿Qué hacen en tu casa para que la comida dure más? ¿Qué tiene que ver con la velocidad de las reacciones?',
  },
  {
    id: 'equilibrio',
    fuertes: [
      /equilibrio quimico/,
      /le chatelier/,
      /accion de masas/,
      /constantes de equilibrio/,
      /el equilibrio quimico/,
    ],
    situacion:
      'Una gaseosa cerrada guarda el CO2 disuelto; al abrirla, el equilibrio cambia y salen burbujas. Las fábricas de amoníaco y urea ajustan presión y temperatura para sacar más producto.',
    oficios: [
      'ingeniero químico',
      'operador de planta industrial',
      'técnico de laboratorio',
      'embotellador',
    ],
    reto: '¿Por qué una gaseosa caliente pierde el gas más rápido que una fría? (Respuesta: con calor el gas se disuelve menos y el equilibrio empuja el CO2 hacia afuera.)',
    yAMi: '¿Dónde ves algo que va y vuelve hasta quedar parejo, como en un equilibrio químico? Descríbelo.',
  },
  {
    id: 'ph-acidos-bases',
    fuertes: [
      /\bph\b/,
      /\bpoh\b/,
      /indicador/,
      /acidos,? (y )?(las )?bases/,
      /acidos y (las )?bases/,
      /arhenius|arrhenius|bronsted/,
      /equilibrio ionico/,
      /neutralizacion/,
    ],
    situacion:
      'El agua que sale de algunas minas es muy ácida y daña los ríos. Los agricultores miden el pH del suelo y las piscinas, el champú y la leche también se controlan por su pH.',
    oficios: ['técnico de laboratorio', 'ingeniero ambiental', 'agricultor', 'bioquímico'],
    reto: 'Con repollo morado hervido se hace un indicador. Si se vuelve rosado con limón y verde con bicarbonato, ¿cuál es ácido y cuál básico? (Respuesta: el limón es ácido y el bicarbonato es básico.)',
    yAMi: '¿Qué cosas ácidas y qué cosas básicas hay en tu cocina o en el baño? ¿Cómo lo sabes?',
  },
  {
    id: 'redox',
    fuertes: [/redox/, /oxido-?reduccion/, /oxidacion-?reduccion/],
    situacion:
      'La calamina que se oxida, la manzana que se pone café y la fundición del estaño de Huanuni son reacciones de óxido-reducción: unas sustancias ganan electrones y otras los pierden.',
    oficios: [
      'ingeniero metalúrgico',
      'pintor de estructuras',
      'técnico de mantenimiento',
      'ingeniero químico',
    ],
    reto: '¿Por qué se pinta un portón de fierro aunque se vea bien? (Respuesta: la pintura no deja que el oxígeno y el agua lleguen al fierro y lo oxiden.)',
    yAMi: '¿Qué cosa de tu casa o tu calle se está oxidando? ¿Qué harías para protegerla?',
  },
  {
    id: 'coligativas',
    fuertes: [
      /coligativ/,
      /raoult/,
      /crioscopic/,
      /ebulloscopic/,
      /presion osmotica/,
      /osmosis/,
      /presion de vapor/,
    ],
    situacion:
      'Para hacer helados caseros se pone sal al hielo y así enfría más. La sal también saca el agua de la carne para hacer charque: es ósmosis.',
    oficios: ['técnico en alimentos', 'heladero', 'ingeniero químico', 'enfermero'],
    reto: '¿Por qué los médicos no ponen agua pura en la vena sino suero con sal? (Respuesta: el agua pura entraría en los glóbulos rojos por ósmosis y los reventaría.)',
    yAMi: '¿Por qué crees que la lechuga con sal se pone blanda? Explícalo con lo que aprendiste.',
  },
  {
    id: 'soluciones',
    fuertes: [/solucion/, /concentracion/, /solubilidad/, /dilucion/],
    situacion:
      'Para desinfectar agua de beber se usan unas gotas de lavandina por litro, y el suero oral lleva sal y azúcar en medidas exactas. Con poca concentración no sirve y con mucha hace daño.',
    oficios: ['enfermero', 'técnico de agua potable', 'farmacéutico', 'agricultor que fumiga'],
    reto: 'Para 1 litro de suero casero se usan 6 cucharillas de azúcar y media de sal. ¿Cuánto azúcar va en 3 litros? (Respuesta: 18 cucharillas.)',
    yAMi: '¿Qué preparas en tu casa siguiendo una medida (refresco, lavandina, abono)? ¿Qué pasa si te equivocas?',
  },
  {
    id: 'gases',
    fuertes: [
      /\bgases\b/,
      /gaseoso/,
      /avogadro/,
      /presiones parciales/,
      /leyes volumetricas/,
      /presion, temperatura/,
      /el aire/,
    ],
    situacion:
      'En La Paz hay menos presión que en Santa Cruz, por eso una bolsa de papas fritas sellada en el llano llega inflada al altiplano y el agua hierve a menos temperatura.',
    oficios: ['gomero (llantero)', 'instalador de gas', 'piloto', 'técnico en oxígeno medicinal'],
    reto: 'Un globo tiene 2 litros en Santa Cruz. Si sube a un lugar donde la presión es la mitad, ¿qué volumen tendrá a la misma temperatura? (Respuesta: unos 4 litros.)',
    yAMi: '¿Qué te pasó a ti o a algo tuyo al subir o bajar de altura (oídos, botellas, bolsas)? Explícalo.',
  },
  {
    id: 'estequiometria',
    fuertes: [
      /estequiometr/,
      /reactivo limit/,
      /reactivo en exceso/,
      /rendimiento de (la|las) reacc/,
      /pureza/,
      /composicion (centesimal|porcentual)/,
      /formulas? empiric/,
      /pesos equivalentes/,
      /leyes ponderales/,
      /conservacion de la (masa|materia)/,
      /\bmol\b/,
      /masa molar/,
      /masa atomica y el mol/,
      /cantidad de sustancia/,
    ],
    situacion:
      'Una panadera calcula cuánta harina, agua y levadura necesita para 200 panes; una fábrica de cemento o de urea hace lo mismo con reactivos. Eso es estequiometría: la receta de una reacción.',
    oficios: ['ingeniero químico', 'panadero', 'farmacéutico', 'técnico de producción industrial'],
    reto: 'Si para 10 panes van 1 kg de harina y 2 huevos, y tienes 3 kg de harina y 4 huevos, ¿cuántos panes salen y qué sobra? (Respuesta: 20 panes; los huevos se acaban primero y sobra 1 kg de harina.)',
    yAMi: '¿Qué receta de tu casa podrías multiplicar? ¿Qué ingrediente se acabaría primero?',
  },

  // ── Química del carbono ────────────────────────────────────────────────
  {
    id: 'organica-oxigenada',
    fuertes: [
      /alcohol/,
      /\beteres?\b/,
      /aldehid/,
      /cetona/,
      /carboxil/,
      /\besteres?\b/,
      /organicas oxigenadas/,
    ],
    situacion:
      'El alcohol del botiquín, la acetona del quitaesmalte, el vinagre y los aromas de frutas en dulces y refrescos son compuestos orgánicos con oxígeno.',
    oficios: ['técnico en alimentos', 'farmacéutico', 'cosmetólogo', 'ingeniero químico'],
    reto: '¿Por qué el alcohol en la piel se siente frío? (Respuesta: se evapora rápido y al evaporarse toma calor de la piel.)',
    yAMi: 'Busca en tu casa un producto que diga «alcohol», «acetona» o «ácido» en la etiqueta. ¿Para qué se usa?',
  },
  {
    id: 'organica-nitrogenada',
    fuertes: [/\baminas?\b/, /\bamidas?\b/, /nitrilo/, /nitrogenad/],
    situacion:
      'Las proteínas de la carne y la quinua, el nailon de las mochilas y muchos medicamentos tienen nitrógeno unido al carbono: son aminas y amidas.',
    oficios: ['bioquímico', 'farmacéutico', 'ingeniero textil', 'ingeniero químico'],
    reto: '¿Por qué el pescado que no es fresco huele fuerte? (Respuesta: al descomponerse suelta aminas, que tienen ese olor.)',
    yAMi: '¿Qué ropa o cosa tuya es de nailon? ¿Qué ventaja tiene frente al algodón?',
  },
  {
    id: 'hidrocarburos',
    fuertes: [/hidrocarbur/, /alcano/, /alqueno/, /alquino/, /aromatic/, /isomeria/],
    situacion:
      'El gas natural que exporta Bolivia es sobre todo metano, y la garrafa lleva propano y butano. Son hidrocarburos: sólo carbono e hidrógeno, y de ellos se sacan combustibles y plásticos.',
    oficios: [
      'ingeniero petrolero',
      'instalador de gas',
      'técnico de refinería',
      'ingeniero químico',
    ],
    reto: 'El metano tiene 1 carbono, el propano 3 y el butano 4. ¿Cuál crees que se vuelve líquido más fácil en la garrafa? (Respuesta: el butano; mientras más grande la molécula, más fácil se licúa.)',
    yAMi: '¿Cuánto dura una garrafa en tu casa? ¿Qué harías si un día no hubiera gas?',
  },
  {
    id: 'carbono-organica',
    fuertes: [
      /carbono/,
      /\borganic/,
      /hibridacion/,
      /sigma y pi/,
      /clases de formulas/,
      /tetravalencia/,
      /alotropos/,
      /grupos funcionales/,
    ],
    situacion:
      'Todo ser vivo está hecho de compuestos de carbono, y también la gasolina, los plásticos y los medicamentos. El mismo carbono es grafito en el lápiz y diamante en una joya.',
    oficios: ['bioquímico', 'ingeniero químico', 'farmacéutico', 'ingeniero agrónomo'],
    reto: 'El grafito del lápiz y el diamante son sólo carbono. ¿Por qué uno es blando y el otro el más duro? (Respuesta: sus átomos están unidos de otra forma: en capas en el grafito y en red en el diamante.)',
    yAMi: '¿Qué cosas de tu mochila tienen carbono? Haz una lista y explica cómo lo sabes.',
  },

  // ── Química inorgánica ─────────────────────────────────────────────────
  {
    id: 'hidroxidos',
    fuertes: [/hidroxid/],
    situacion:
      'La soda cáustica (hidróxido de sodio) sirve para hacer jabón artesanal y destapar cañerías. La cal apagada, otro hidróxido, blanquea paredes y corrige suelos ácidos.',
    oficios: ['jabonero artesanal', 'albañil', 'agricultor', 'técnico de limpieza'],
    reto: '¿Por qué se usan guantes para manejar soda cáustica? (Respuesta: es una base fuerte que quema la piel.)',
    yAMi: '¿Qué producto de tu casa es una base? ¿Qué cuidados hay que tener al usarlo?',
  },
  {
    id: 'oxidos',
    fuertes: [/\boxidos?\b/, /anhidrid/, /peroxid/, /superoxid/, /binarios oxigenados/],
    situacion:
      'La cal viva (óxido de calcio) se usa en la construcción y en las minas, el agua oxigenada (un peróxido) desinfecta heridas y el óxido de hierro es la herrumbre de los fierros.',
    oficios: ['albañil', 'minero', 'enfermero', 'pintor'],
    reto: '¿Por qué el agua oxigenada hace espuma en una herida? (Respuesta: se descompone en agua y oxígeno, y el oxígeno sale en burbujas.)',
    yAMi: '¿Qué óxidos ves en tu casa o tu calle? Nombra dos y di para qué sirven o qué dañan.',
  },
  {
    id: 'hidruros',
    fuertes: [/hidrur/, /hidracid/, /binarios hidrogenados/, /amoniaco/],
    situacion:
      'El amoníaco de los limpiadores y fertilizantes y el ácido clorhídrico del estómago (y de los limpiadores de baño) son compuestos del hidrógeno con otro elemento.',
    oficios: ['técnico de limpieza industrial', 'ingeniero químico', 'médico', 'agricultor'],
    reto: '¿Por qué nunca se mezcla lavandina con limpiadores de amoníaco o ácido? (Respuesta: forman gases tóxicos que dañan los pulmones.)',
    yAMi: 'Lee la etiqueta de un limpiador de tu casa. ¿Qué advertencia trae y por qué crees que la pone?',
  },
  {
    id: 'oxacidos',
    fuertes: [/oxacid/, /meta, piro y orto/, /poliacid/, /tioacid/],
    situacion:
      'La batería de un auto lleva ácido sulfúrico y los fertilizantes se fabrican con ácido nítrico y fosfórico. Son ácidos con oxígeno, de los más usados en la industria.',
    oficios: ['mecánico', 'ingeniero químico', 'técnico en baterías', 'minero'],
    reto: 'Al diluir un ácido, ¿se echa el ácido al agua o el agua al ácido? (Respuesta: el ácido al agua, poco a poco; al revés puede salpicar y quemar.)',
    yAMi: '¿Dónde crees que se usa ácido en tu ciudad o comunidad? ¿Qué cuidados deberían tener?',
  },
  {
    id: 'sales',
    fuertes: [
      /\bsales\b/,
      /oxisal/,
      /haloide/,
      /cationes/,
      /radicales/,
      /poliatomic/,
      /coordinacion/,
    ],
    situacion:
      'La sal de mesa lleva yodo para prevenir el bocio, el yeso es sulfato de calcio y los abonos son sales con nitrógeno, fósforo y potasio. Bolivia saca sal del salar de Uyuni.',
    oficios: ['agricultor', 'trabajador de la sal', 'albañil', 'nutricionista'],
    reto: '¿Por qué la sal que se vende en Bolivia debe ser yodada? (Respuesta: el yodo previene el bocio y problemas del desarrollo en los niños.)',
    yAMi: 'Busca la bolsa de sal de tu casa. ¿Dice yodada? ¿Por qué crees que es importante?',
  },
  {
    id: 'nomenclatura',
    fuertes: [
      /nomenclatura/,
      /numeros? de oxidacion/,
      /funciones (quimicas|inorganicas)/,
      /valencia/,
      /notacion quimica/,
      /formulacion/,
      /compuestos binarios/,
      /lenguaje quimico/,
      /simbolos/,
      /compuestos quimicos/,
    ],
    situacion:
      'Las etiquetas de medicamentos, abonos y limpiadores dicen qué traen con nombres y fórmulas químicas. Saber leerlas evita accidentes y ayuda a comparar productos.',
    oficios: ['farmacéutico', 'técnico de laboratorio', 'agricultor', 'enfermero'],
    reto: 'Una etiqueta dice NaClO. ¿Qué producto de limpieza es? (Respuesta: la lavandina, hipoclorito de sodio.)',
    yAMi: 'Copia la fórmula o el nombre químico de una etiqueta de tu casa y explica qué crees que significa.',
  },

  // ── Estructura de la materia ───────────────────────────────────────────
  {
    id: 'tabla-periodica',
    fuertes: [
      /tabla periodica/,
      /periodic/,
      /clasificacion de los elementos/,
      /metales y no metales/,
      /elementos quimicos/,
    ],
    situacion:
      'Bolivia es un país minero: estaño, zinc, plata, plomo, wolfram y litio están en la tabla periódica, y saber sus propiedades decide para qué sirve cada uno y cuánto vale.',
    oficios: ['minero', 'geólogo', 'ingeniero metalúrgico', 'joyero'],
    reto: 'El cerro Rico de Potosí es famoso por un metal. ¿Cuál es y cuál es su símbolo? (Respuesta: la plata, Ag.)',
    yAMi: '¿Qué metales se sacan cerca de tu región o se usan en tu casa? Ubícalos en la tabla periódica.',
  },
  {
    id: 'enlace',
    fuertes: [
      /enlace/,
      /octeto/,
      /\blewis\b/,
      /intermolecular/,
      /electronegatividad/,
      /polaridad/,
      /ionicas y covalente/,
    ],
    situacion:
      'El agua con sal conduce la electricidad y el agua con azúcar no, porque la sal tiene enlaces iónicos. Por eso es peligroso usar aparatos eléctricos con las manos mojadas.',
    oficios: [
      'electricista',
      'ingeniero de materiales',
      'técnico de laboratorio',
      'ingeniero químico',
    ],
    reto: '¿Por qué el aceite no se mezcla con el agua? (Respuesta: el agua es polar y el aceite no; sólo se mezclan sustancias parecidas.)',
    yAMi: '¿Qué mezclas de tu cocina se juntan y cuáles se separan? Explica por qué con lo que aprendiste.',
  },
  {
    id: 'configuracion',
    fuertes: [
      /configuracion electronic/,
      /numeros? cuantic/,
      /aufbau/,
      /orbital/,
      /incertidumbre/,
      /nube electronica/,
      /isoelectronic/,
    ],
    situacion:
      'Los colores de los fuegos artificiales de la fiesta salen de electrones que saltan de nivel en distintos metales: el estroncio da rojo y el cobre da verde azulado.',
    oficios: ['pirotécnico', 'químico de laboratorio', 'técnico en iluminación', 'físico'],
    reto: 'Si echas sal de cocina al fuego, la llama se pone amarilla. ¿Qué elemento da ese color? (Respuesta: el sodio.)',
    yAMi: '¿Qué colores viste en los fuegos artificiales de una fiesta? ¿Qué crees que los produce?',
  },
  {
    id: 'atomo',
    fuertes: [/atom/, /isotopo/, /isobaro/, /particulas fundamentales/, /\bnucleo\b/],
    situacion:
      'Todo lo que tocas está hecho de átomos. Saber cuántos protones, neutrones y electrones tienen explica por qué un metal conduce la luz eléctrica y por qué algunos átomos son radiactivos.',
    oficios: ['físico', 'químico', 'tecnólogo médico', 'ingeniero electrónico'],
    reto: 'El carbono tiene 6 protones. Si un átomo de carbono tiene 8 neutrones, ¿cuál es su número másico? (Respuesta: 14, el carbono 14.)',
    yAMi: 'Si pudieras hacerte del tamaño de un átomo, ¿qué verías dentro de tu lápiz? Descríbelo.',
  },

  // ── Materia y sus cambios ──────────────────────────────────────────────
  {
    id: 'mezclas',
    fuertes: [/separacion de mezclas/, /mezcla/, /sustancias puras/],
    situacion:
      'Para quitar la saponina amarga de la quinua se la lava y frota: es separar una mezcla. En las minas se separa el mineral de la roca, y en las plantas de agua se filtra la turbiedad.',
    oficios: ['productor de quinua', 'minero', 'técnico de agua potable', 'cocinero'],
    reto: '¿Cómo separarías arena, sal y agua mezcladas? (Respuesta: filtras la arena y luego evaporas el agua para que quede la sal.)',
    yAMi: '¿Qué mezcla separan en tu casa al cocinar o lavar? ¿Qué método usan?',
  },
  {
    id: 'cambios-quimicos',
    fuertes: [
      /balanceo/,
      /metodos de igualacion/,
      /ecuaciones quimicas/,
      /reacciones quimicas/,
      /tipos de reacciones/,
      /clasificacion de las reacciones/,
      /reacciones de obtencion/,
      /transformacion quimica/,
      /cambios fisicos y quimicos/,
      /fenomenos fisicos, quimicos/,
    ],
    situacion:
      'Cocinar un huevo, quemar leña, fermentar la chicha y oxidar un clavo son cambios químicos: aparecen sustancias nuevas. Una ecuación química es la receta exacta de ese cambio.',
    oficios: ['cocinero', 'ingeniero químico', 'productor de chicha', 'técnico de laboratorio'],
    reto: '¿Derretir hielo y freír un huevo son el mismo tipo de cambio? (Respuesta: no; el hielo vuelve a ser agua, el huevo frito ya no vuelve a ser crudo.)',
    yAMi: 'Escribe tres cambios químicos que pasaron hoy en tu casa y cómo supiste que eran químicos.',
  },
  {
    id: 'cambios-estado',
    fuertes: [/estados? de agregacion/, /cambios? de estado/, /temperatura/, /\bcalor\b/],
    situacion:
      'El chuño se hace congelando la papa en las noches de helada y secándola al sol: el agua pasa de hielo a vapor. En La Paz el agua hierve a unos 87 °C y por eso la comida tarda más en cocerse.',
    oficios: [
      'productor de chuño y tunta',
      'cocinero',
      'técnico en refrigeración',
      'ingeniero en alimentos',
    ],
    reto: '¿Por qué en el altiplano se usa olla a presión para cocer los frijoles? (Respuesta: con más presión el agua hierve a más temperatura y cocina más rápido.)',
    yAMi: '¿Qué cambio de estado ves en tu casa cada día? Explica cuándo pasa y por qué.',
  },
  {
    id: 'propiedades-materia',
    fuertes: [
      /densidad/,
      /propiedades (fisicas|quimicas)/,
      /clasificacion de la materia/,
      /la materia/,
      /alotropic/,
    ],
    situacion:
      'En el mercado se mide la densidad de la leche para saber si le echaron agua, y en el surtidor se controla la gasolina. Cada sustancia tiene propiedades que la delatan.',
    oficios: [
      'productor de lácteos',
      'técnico de control de calidad',
      'joyero',
      'inspector de surtidores',
    ],
    reto: 'Un litro de leche pesa unos 1030 g y uno de agua 1000 g. Si un litro de «leche» pesa 1015 g, ¿qué sospechas? (Respuesta: que le mezclaron agua.)',
    yAMi: '¿Cómo reconoces en tu casa si un alimento está adulterado o dañado? ¿Qué propiedad miras?',
  },
  {
    id: 'agua',
    fuertes: [/\bagua\b/],
    situacion:
      'El lago Poopó se secó y la bahía de Cohana del Titicaca está contaminada. Potabilizar el agua (filtrar, clorar, analizar) es química que cuida la salud de cada ciudad.',
    oficios: [
      'técnico de agua potable',
      'ingeniero sanitario',
      'ingeniero ambiental',
      'bioquímico',
    ],
    reto: 'Si una persona necesita unos 2 litros de agua al día, ¿cuántos necesita una familia de 5 en una semana sólo para beber? (Respuesta: 70 litros.)',
    yAMi: '¿De dónde llega el agua a tu casa y qué hacen para que sea segura de beber?',
  },

  // ── Química y sociedad ─────────────────────────────────────────────────
  {
    id: 'analitica',
    fuertes: [/analitica/],
    situacion:
      'Los laboratorios analizan cuánto mineral trae una carga de las minas, si el agua es potable y si un alimento cumple la norma. Sin el análisis químico nadie sabría qué compra ni qué come.',
    oficios: ['técnico de laboratorio', 'bioquímico', 'ingeniero de minas', 'inspector sanitario'],
    reto: 'Una muestra de 200 g de mineral tiene 6 g de estaño. ¿Qué porcentaje de estaño tiene? (Respuesta: 3 %.)',
    yAMi: '¿Qué análisis te gustaría hacer al agua, la tierra o un alimento de tu comunidad? ¿Por qué?',
  },
  {
    id: 'ambiental',
    fuertes: [/ambient/, /quimica verde/, /sostenib/],
    situacion:
      'El mercurio de la minería de oro llega a los ríos del norte amazónico y a los peces, y los relaves de las minas tiñen ríos como el Pilcomayo. La química ambiental mide el daño y busca cómo evitarlo.',
    oficios: ['ingeniero ambiental', 'guardaparque', 'técnico de laboratorio', 'médico'],
    reto: '¿Por qué el mercurio de un río puede llegar a una persona que nunca fue a la mina? (Respuesta: pasa del agua a los peces y de los peces a quien los come.)',
    yAMi: '¿Qué contaminación química ves en tu barrio o comunidad? Propón una acción para reducirla.',
  },
  {
    id: 'industria-bolivia',
    fuertes: [
      /industria/,
      /recursos de bolivia/,
      /procesos productivos/,
      /experiencia (practica )?productiva/,
      /materiales del contexto/,
      /comunidad/,
    ],
    situacion:
      'El cemento, el vidrio, la cerveza, el jabón, la cal y los fertilizantes que se fabrican en Bolivia salen de reacciones químicas controladas, y dan trabajo a miles de técnicos.',
    oficios: [
      'operador de planta industrial',
      'ingeniero químico',
      'técnico de control de calidad',
      'emprendedor',
    ],
    reto: '¿Qué materia prima de Bolivia necesita una fábrica de vidrio? (Respuesta: arena con sílice, y además cal y carbonato de sodio.)',
    yAMi: '¿Qué producto se fabrica en tu región? ¿Qué química crees que hay detrás?',
  },
  {
    id: 'quimica-ciencia',
    fuertes: [
      /historia/,
      /ramas de la quimica/,
      /ciencia experimental/,
      /la quimica y/,
      /la quimica como/,
      /proyecto de investigacion/,
      /quimica del carbono en mi/,
    ],
    situacion:
      'La química está en la cocina, el hospital, la mina y el campo. Desde la chicha y el chuño de los pueblos andinos hasta las baterías de litio, transformar la materia es un saber muy antiguo.',
    oficios: ['químico', 'bioquímico', 'ingeniero químico', 'técnico de laboratorio'],
    reto: 'Nombra tres cosas de tu desayuno que pasaron por un proceso químico. (Respuesta: cada estudiante arma su lista: pan con levadura, leche hervida, azúcar refinada.)',
    yAMi: '¿Qué saber químico de tu familia o tu pueblo (chuño, chicha, tintes, jabón) conoces? Descríbelo.',
  },
]
