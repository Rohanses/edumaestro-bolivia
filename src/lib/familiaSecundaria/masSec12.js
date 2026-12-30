/**
 * Lo que se sumó a los juegos de 1.° y 2.° de Secundaria en la revisión de
 * calidad (30-12-2026): tarjetas hasta el mínimo de cada molde
 * (lib/juegosFamilia/tamanoJuegos.js). Los juegos de Ed. Física que eran el
 * mismo banco en 1.°, 2.° y 3.° pasan en 2.° a uno propio. Lo marcado «para
 * revisar» (autores, fechas, culturas) debe verlo un maestro antes de
 * publicar. Formato: lib/juegosFamilia/ampliar.js.
 */
export const MAS_SEC_1 = {
  'hablante-s1': {
    grupos: {
      'Afirmar o negar': 'No hay clases el lunes.',
      Preguntar: '¿Cuánto cuesta el pasaje?',
      Desear: 'Feliz cumpleaños, prima.',
    },
  },
  // Para revisar: autores y obras.
  'quien-escribio-s1': {
    pares:
      'La candidatura de Rojas=Armando Chirveches|El otro gallo=Jorge Suárez|Matías, el apóstol suplente=Julio de la Vega|Íntimas=Adela Zamudio',
  },
  'signos-s1': {
    casos: [
      ['Compré papas▢ cebollas y tomates.', ',', ';', '¿ ?'],
      ['Querida abuela▢ te extraño mucho.', ':', '.', '¿ ?'],
      ['Lleva tres cosas▢ lápiz, cuaderno y regla.', ':', ',', '¡ !'],
    ],
  },
  'notacion-s1': { pares: '52 000=5,2 × 10⁴|0,0009=9 × 10⁻⁴' },
  'congruente-s1': {
    grupos: {
      'Congruentes (igual forma y tamaño)':
        'Las dos alas de una mariposa dibujada|Dos monedas de un boliviano',
      'Semejantes (igual forma, otro tamaño)':
        'El plano de la casa y la casa|Dos cuadrados de distinto lado',
    },
  },
  'celula-s1': {
    partes:
      '📦 Empaca y envía proteínas=Aparato de Golgi|🧪 Fabrican las proteínas=Ribosomas|🫧 Guarda agua; es grande en las plantas=Vacuola',
  },
  'procariota-s1': {
    grupos: {
      'Procariota (sin núcleo)':
        'Bacteria que causa la tuberculosis|Bacteria del suelo que fija nitrógeno',
      'Eucariota (con núcleo)': 'Champiñón|Ameba',
    },
  },
  'cambio-s1': {
    grupos: { 'Cambio físico': '🪝 Doblar un alambre', 'Cambio químico': '🥛 La leche se agria' },
  },
  'suelo-s1': {
    grupos: {
      'Daña el suelo': 'Sobrepastoreo del ganado',
      'Cuida el suelo': 'Dejar descansar la tierra (barbecho)',
    },
  },
  'ciencias-s1': {
    pares:
      'la ciencia política=El poder y el gobierno|la demografía=Cuántos somos y cómo cambia la población|la psicología=La mente y la conducta',
  },
  // Para revisar: el orden geológico.
  'eras-s1': {
    lineas: [
      {
        titulo: 'El altiplano en el tiempo',
        pasos:
          'Se levanta la cordillera de los Andes>Se forma el gran lago Ballivián>El lago se achica>Queda el lago Titicaca',
      },
    ],
  },
  'humanidad-s1': {
    lineas: [
      {
        titulo: 'Las herramientas',
        pasos: 'Piedras talladas>Uso del fuego>Arco y flecha>Herramientas de metal',
      },
    ],
  },
  'culturas-s1': {
    lineas: [
      {
        titulo: 'Después de Tiwanaku',
        pasos: 'Cae Tiwanaku>Señoríos aymaras>Llegan los incas>Llegan los españoles',
      },
    ],
  },
  // Para revisar: culturas y lo que dejaron.
  'nos-dejo-s1': {
    pares:
      'la cultura Yampara=Cerámica pintada en Chuquisaca|los urus=Islas y balsas de totora|la cultura Mollo=La ciudad de piedra de Iskanwaya',
  },
  'escuelas-s1': {
    pares:
      'la teoría de Piaget=Construimos el conocimiento por etapas|la teoría de Vygotsky=Aprendemos con ayuda de otros y de la cultura|la psicología positiva=Estudia las fortalezas y el bienestar|la neurociencia=Estudia cómo funciona el cerebro',
  },
  'pide-ayuda-s1': {
    casos: [
      [
        'Un amigo está muy triste desde hace semanas',
        'Escucharlo y buscar juntos a un adulto',
        'Dejarlo solo',
        'Burlarse',
      ],
      [
        'Tu enamorado revisa tu celular y te prohíbe ver amigos',
        'Reconocer que es control y pedir ayuda',
        'Pensar que es amor',
        'Alejarte de todos',
      ],
      [
        'Te ofrecen por redes un trabajo bien pagado en otro país',
        'Desconfiar y consultarlo con la familia',
        'Ir sin decir nada',
        'Enviar tus documentos',
      ],
    ],
  },
  'sagrados-s1': {
    grupos: {
      Cochabamba: 'el Cristo de la Concordia',
      'Santa Cruz': 'las misiones jesuíticas de Chiquitos',
    },
  },
  'seguro-s1': {
    casos: [
      [
        'Te piden el código de verificación de WhatsApp',
        'No darlo nunca a nadie',
        'Darlo si es un amigo',
        'Publicarlo',
      ],
      [
        'Una página te pide tu carnet para un sorteo',
        'No enviar datos personales',
        'Enviar foto del carnet',
        'Enviar el de tu mamá',
      ],
      [
        'Ves una noticia que te enoja mucho',
        'Verificar en otras fuentes antes de compartir',
        'Compartirla enseguida',
        'Insultar en los comentarios',
      ],
    ],
  },
  'hello-s1': { pares: '👩‍🏫 Profesora=Teacher' },
  'my-day-s1': { lineas: [{ titulo: 'Months', pasos: 'January>February>March>April>May>June' }] },
  'figuras-s1': {
    pares:
      'la fusa=Un octavo de tiempo|la negra con puntillo=Un tiempo y medio|el silencio de redonda=4 tiempos en silencio|el tresillo de corcheas=Tres corcheas en un tiempo',
  },
  'ritmo-s1': {
    patrones: [
      ['Huayño', 'xx.xxx.x'],
      ['Cueca', 'x.xx.xx.'],
    ],
  },
  'circulo-s1': {
    partes: '⚫ Se suma para oscurecer=Negro|🎨 Colores opuestos en el círculo=Complementarios',
  },
  'capacidades-s1': {
    grupos: { Fuerza: 'Hacer sentadillas', Flexibilidad: 'Abrir las piernas en el split' },
  },
  'falta-s1': {
    grupos: {
      Falta: 'Agarrar la camiseta del rival',
      'No es falta': 'Bloquear en vóley sin tocar la red',
    },
  },
  'jugada-s1': {
    lineas: [
      {
        titulo: 'Un tiro libre',
        pasos:
          'El árbitro marca la falta>Se pone el balón quieto>La barrera se coloca a 9 metros>Suena el silbato>Se patea',
      },
    ],
  },
  'voley-s1': {
    partes:
      '🛡️ El jugador de defensa con camiseta de otro color=Líbero|🔄 Moverse un lugar al ganar el saque=Rotación|🎯 Prepara el balón para que otro remate=Armado',
  },
  'atajos-s1': { pares: 'Ctrl + S=Guardar|Ctrl + A=Seleccionar todo|Ctrl + F=Buscar' },
  'mecanismos-s1': { pares: 'la tijera=Palanca|el reloj de agujas=Engranaje|el cuchillo=Cuña' },
  'rotulo-s1': { partes: '🧑‍🏫 El nombre del profesor=Docente|📄 El tamaño del papel=Formato' },
}

export const MAS_SEC_2 = {
  'sujeto-s2': {
    grupos: {
      Sujeto: '«Las llamas» bajaron del cerro.',
      Predicado: 'Los niños «juegan en la plaza».',
    },
  },
  'siglas-s2': {
    pares:
      'UMSS=Universidad Mayor de San Simón|COB=Central Obrera Boliviana|BCB=Banco Central de Bolivia',
  },
  'genero-s2': {
    grupos: { Lírico: 'Un haiku', Narrativo: 'Una fábula', Dramático: 'Una comedia' },
  },
  'semejantes-s2': {
    casos: [
      ['−6a²b', 'a²b', '−6ab²', '−6a²'],
      ['10p', '−p', '10p²', '10'],
    ],
  },
  'ajedrez-s2': { casos: [['¿Cuánto vale la torre?', '5 puntos', '3 puntos', '9 puntos']] },
  'sentidos-s2': {
    partes:
      '🟤 La parte de color del ojo=Iris|⚫ El agujerito que deja pasar la luz=Pupila|🐌 En el oído interno, cambia el sonido en señales=Cóclea',
  },
  'separa-s2': {
    pares:
      'los colores de una tinta=Cromatografía|la crema de la leche=Centrifugar|el arroz y las piedritas=Escoger a mano',
  },
  'fases-s2': {
    casos: [
      ['La Luna se ve cada noche más iluminada', 'Fase creciente', 'Fase menguante', 'Luna nueva'],
      [
        '¿Cuánto tarda la Luna en pasar por todas sus fases?',
        'Unos 29 días y medio',
        'Una semana',
        'Un año',
      ],
    ],
  },
  'renovable-s2': {
    grupos: { Renovable: '🌾 Biomasa (bagazo de caña)', 'No renovable': '🛢️ Diésel' },
  },
  'pueblos-s2': {
    grupos: {
      Incas: 'Usaban el quipu para contar',
      Moxeños: 'Navegaban en canoas por los ríos del Beni',
    },
  },
  // Para revisar: fechas.
  'conquista-s2': {
    lineas: [
      {
        titulo: 'La mita de Potosí',
        pasos:
          'Toledo organiza la mita (1573)>Los ayllus envían mitayos>Trabajan por turnos en el Cerro Rico>Muchos mueren o no vuelven>Se suprime la mita (1812)',
      },
    ],
  },
  'quien-s2': {
    pares:
      'Manco Inca=Lideró la resistencia inca contra los españoles|Felipe Guamán Poma de Ayala=Dibujó y denunció los abusos de la colonia|Pedro de La Gasca=Ordenó fundar La Paz',
  },
  'colonia-s2': {
    lineas: [
      {
        titulo: 'La sociedad colonial, de más a menos privilegios',
        pasos: 'Españoles peninsulares>Criollos>Mestizos>Indígenas',
      },
    ],
  },
  'misiones-s2': {
    grupos: { 'Chiquitos (Santa Cruz)': 'San Miguel de Velasco|San Rafael de Velasco' },
  },
  'etapas-s2': {
    lineas: [
      {
        titulo: 'Así crece un bebé',
        pasos: 'Recién nacido>Sostiene la cabeza>Se sienta>Gatea>Camina',
      },
      {
        titulo: 'La adolescencia',
        pasos:
          'Empiezan los cambios del cuerpo>Busca su propia identidad>Toma más decisiones>Se prepara para la adultez',
      },
    ],
  },
  'redes-s2': {
    casos: [
      [
        'Un influencer vende un producto «milagroso»',
        'Desconfiar y buscar fuentes serias',
        'Comprarlo enseguida',
        'Compartir el enlace',
      ],
      [
        'Tu amigo publica tu ubicación en tiempo real',
        'Pedirle que la quite: es peligroso',
        'Publicar la tuya también',
        'No decir nada',
      ],
      [
        'Te sientes mal porque otros parecen tener vidas perfectas',
        'Recordar que en redes se muestra solo lo bueno',
        'Compararte todo el día',
        'Dejar de comer',
      ],
    ],
  },
  'riesgo-s2': {
    grupos: {
      Sano: 'Confiamos el uno en el otro',
      'De riesgo': 'Me amenaza con dejarme si no hago lo que quiere',
    },
  },
  'cerebro-s2': {
    partes:
      '🌉 Une las dos mitades del cerebro=Cuerpo calloso|🌡️ Controla el hambre, la sed y la temperatura=Hipotálamo',
  },
  'necesito-s2': {
    grupos: { 'Lo necesito': 'Agua potable', 'Lo quiero (no hace falta)': 'Una gaseosa grande' },
  },
  'distintos-s2': {
    pares:
      'el racismo=Creer que un grupo de personas vale más que otro|la inclusión=Que nadie quede fuera|la equidad=Dar a cada uno lo que necesita para estar en igualdad|el estereotipo=Una idea fija y simple sobre un grupo',
  },
  // Para revisar: fiestas.
  'fiestas-s2': {
    pares:
      "Todos Santos=Fiesta para recibir a las almas, el 1 y 2 de noviembre|Ch'utillos=Fiesta de Potosí a San Bartolomé|la fiesta de Cotoca=Fiesta de Santa Cruz a la Virgen de Cotoca",
  },
  'carnival-s2': { pares: 'confetti=papel picado|streamer=serpentina|drum=tambor' },
  // 4.° de Primaria ya escucha la palabra sola; aquí se escucha la frase.
  'weather-s2': {
    cambiar: {
      pares:
        '☀️=It is sunny and hot.|🌧️=It is raining a lot.|☁️=The sky is cloudy.|🌬️=The wind is very strong.|❄️=It is snowing in the mountains.|⛈️=There is a big storm.|🌈=There is a rainbow after the rain.|🌫️=It is foggy this morning.|🥶=It is freezing at night.|🌡️=It is 25 degrees today.',
    },
  },
  'like-s2': {
    grupos: {
      'Likes (le gusta)': 'He likes chess.|My mom loves cooking.',
      'Doesn’t like (no le gusta)': 'She doesn’t like cold soup.|We hate waiting.',
    },
  },
  'hardware-s2': { grupos: { Hardware: 'microphone', Software: 'operating system' } },
  'historia-himno-s2': {
    lineas: [
      {
        titulo: 'Un concierto',
        pasos: 'Los músicos afinan>El director levanta la batuta>Tocan la obra>El público aplaude',
      },
    ],
  },
  'compas-s2': {
    patrones: [
      ['Seis por ocho', 'x..x..x..x..'],
      ['Cuatro por cuatro con corcheas', 'xxxxx.x.'],
    ],
  },
  'lee-ritmo-s2': {
    patrones: [
      ['Al estilo caporal', 'x.xxx.xx'],
      ['Al estilo taquirari', 'xx.xx.xx'],
    ],
  },
  'tipografia-s2': {
    pares:
      'una letra monoespaciada (como Courier)=Código de programación|la cursiva=Destacar palabras o títulos de obras|una letra muy pequeña=Notas al pie|las mayúsculas=Siglas y títulos cortos',
  },
  // Para revisar: culturas.
  'cultura-s2': {
    pares:
      'las chullpas pintadas=Carangas|la ciudad de Iskanwaya=Mollo|el Qhapaq Ñan=Inca|las balsas de totora=Uru',
  },
  'capacidades-s2': {
    cambiar: {
      grupos: {
        Fuerza: 'Hacer abdominales|Trepar una soga|Lanzar la bala',
        Velocidad: 'Correr 100 metros planos|Salir rápido en la partida|Un pique de 30 metros',
        Resistencia: 'Nadar 20 minutos seguidos|Una caminata de 10 km|Pedalear una hora',
        Flexibilidad: 'Estirar el muslo de pie|Hacer el split|Arquear la espalda hacia atrás',
      },
    },
  },
  'falta-s2': {
    cambiar: {
      grupos: {
        Falta:
          'Tocar la red en vóley|Pisar la línea al sacar en vóley|Dos toques seguidos del mismo jugador en vóley|Dar tres pasos sin botar en básquet|Barrerse en futsal',
        'No es falta':
          'Tres toques del equipo en vóley|Recibir con los antebrazos|Cubrir el balón con el cuerpo|Botar con una mano y luego pasar|Cabecear en futsal',
      },
    },
  },
  'jugada-s2': {
    cambiar: {
      lineas: [
        {
          titulo: 'Un saque de vóley',
          pasos:
            'Me pongo detrás de la línea de fondo>Lanzo el balón hacia arriba>Golpeo con la palma>El balón pasa la red',
        },
        {
          titulo: 'Una bandeja en básquet',
          pasos:
            'Recibo el balón en carrera>Doy dos pasos>Salto con una pierna>Dejo el balón en el aro',
        },
        {
          titulo: 'Un tiro de esquina',
          pasos:
            'El balón sale por la línea de fondo>Se pone en la esquina>Un compañero lo centra al área>Otro cabecea al arco',
        },
      ],
    },
  },
  'voley-s2': {
    cambiar: {
      titulo: 'La cancha de vóley',
      partes:
        '🕸️ Divide la cancha=Red|📏 Desde detrás de ella se saca=Línea de fondo|3️⃣ Está a 3 metros de la red=Línea de ataque|🧍 Los tres que juegan adelante=Delanteros|🧍‍♂️ Los tres que juegan atrás=Zagueros|🛡️ El defensa con otro color=Líbero|🔄 Moverse en el sentido del reloj al ganar el saque=Rotación|📐 Las antenas a los lados de la red=Varillas',
    },
  },
  'ciber-s2': {
    grupos: {
      Seguro: 'Revisar los permisos de las apps',
      Riesgoso: 'Prestar el celular desbloqueado a desconocidos',
    },
  },
  'impuestos-s2': {
    pares:
      'el impuesto a la propiedad=Lo que se paga por casas, terrenos y autos|la evasión=No pagar los impuestos que corresponden|el contribuyente=La persona o empresa que paga impuestos|el presupuesto público=Lo que el Estado planea gastar en un año',
  },
  'factura-s2': {
    casos: [
      [
        '¿Qué datos lleva una factura?',
        'El NIT del negocio, la fecha y el monto',
        'Solo el precio',
        'Tu dirección',
      ],
      [
        'Compras por internet a un negocio de Bolivia',
        'También puedes pedir factura electrónica',
        'Por internet no hay factura',
        'Pagar más para no pedirla',
      ],
      [
        '¿Qué es evadir impuestos?',
        'No pagar lo que se debe al Estado',
        'Pagar a tiempo',
        'Pedir factura',
      ],
    ],
  },
  'escala-s2': {
    ejercicios: [
      {
        e: 'En un mapa a escala 1:1000, dos casas están a 3 cm. ¿Qué distancia real hay?',
        p: [
          'Multiplico: 3 · 1000 ~ Divido: 3 / 1000 ~ Resto: 1000 − 3',
          '3000 cm = 30 m ~ 3 m ~ 300 m',
        ],
      },
    ],
  },
}
