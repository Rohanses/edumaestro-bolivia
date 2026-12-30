/**
 * Lo que se sumó a los juegos de 5.° y 6.° de Secundaria en la revisión de
 * calidad (30-12-2026). Los juegos de Ed. Física que 4.°, 5.° y 6.° tenían
 * idénticos pasan a tener un banco propio por año. Lo marcado «para revisar»
 * (números de ley, fechas, autores, obras) debe verlo un maestro antes de
 * publicar. Formato: lib/juegosFamilia/ampliar.js.
 */
export const MAS_SEC_5 = {
  // Para revisar: autores.
  'boom-s5': {
    pares: 'Ficciones=Jorge Luis Borges|La casa de los espíritus=Isabel Allende',
  },
  'numeros-s5': {
    casos: [['Un porcentaje', 'el 25 %', 'el 25 por ciento %', 'el 25%%']],
  },
  // Para revisar: directores.
  'cine-s5': {
    pares: 'Mi socio=Paolo Agazzi|Cuestión de fe=Marcos Loayza',
  },
  'siglas-s5': {
    pares:
      'OIT=Organización Internacional del Trabajo|FAO=Organización de las Naciones Unidas para la Alimentación y la Agricultura',
  },
  'perfil-s5': {
    lineas: [
      {
        titulo: 'Cómo se escribe la conclusión',
        pasos:
          'Recuerdo el objetivo>Resumo lo que encontré>Respondo la pregunta>Propongo qué falta investigar',
      },
    ],
  },
  'referencia-s5': {
    casos: [
      [
        'Una tesis',
        'Choque, M. (2019). El agua en Achacachi [Tesis de licenciatura, UMSA].',
        'Tesis de Choque sobre el agua',
        'Choque – tesis – 2019 – agua',
      ],
      [
        'Una ley',
        'Ley 070 de la Educación Avelino Siñani - Elizardo Pérez. (2010).',
        'La ley de educación, del gobierno',
        'Ley de educación (internet)',
      ],
      [
        'Un video',
        'Minedu Bolivia. (2022). Así se cuida el agua [Video]. YouTube.',
        'Un video de YouTube sobre el agua',
        'youtube.com/video',
      ],
      [
        'Una entrevista que hiciste',
        'Quispe, R. (comunicación personal, 12 de mayo de 2026).',
        'Me lo contó don Rufino',
        'Entrevista, 2026',
      ],
    ],
  },
  'radianes-s5': { pares: '150°=5π/6' },
  'organelos-s5': {
    partes:
      '🌿 Hace la fotosíntesis, solo en plantas=Cloroplasto|🧱 Rodea la célula vegetal y la endurece=Pared celular',
  },
  'metabolismo-s5': {
    grupos: {
      'Anabolismo (construye)': 'Formar los huesos de un niño que crece|Cicatrizar una herida',
      'Catabolismo (rompe)': 'La fermentación de la chicha|Gastar glucosa al correr',
    },
  },
  'planta-s5': {
    partes: '🟢 El pigmento verde de la hoja=Clorofila|🌾 El polvo amarillo de la flor=Polen',
  },
  'briofita-s5': {
    grupos: {
      'Briófita (sin vasos)': 'El musgo de la turbera (bofedal)',
      'Cormófita (raíz, tallo y hoja)': 'La queñua del altiplano|El pino',
    },
  },
  'agua-s5': {
    casos: [
      [
        'Lavas la ropa a mano',
        'Juntar bastante ropa y reusar el agua del enjuague',
        'Lavar prenda por prenda con el grifo abierto',
        'Usar el doble de detergente',
      ],
      [
        'Te bañas',
        'Ducharte en pocos minutos',
        'Llenar la tina cada día',
        'Dejar correr el agua mientras te enjabonas',
      ],
      [
        'Lavas el auto',
        'Usar un balde y un trapo',
        'Usar la manguera abierta una hora',
        'Lavarlo cada día',
      ],
    ],
  },
  'newton-s5': {
    pares:
      'que cueste empezar a mover un ropero pesado=1.ª ley de Newton (inercia)|que un empujón más fuerte acelere más la carretilla=2.ª ley de Newton (F = m · a)|que el bote retroceda al saltar de él a la orilla=3.ª ley de Newton (acción y reacción)|que la manzana caiga al suelo=Gravitación universal',
  },
  'cuerpo-libre-s5': {
    partes:
      '🪂 Frena la caída de un paracaídas=Resistencia del aire|🌊 El agua empuja hacia arriba al bote=Empuje|🧲 El imán atrae al clavo=Fuerza magnética|🪢 La que hace un resorte estirado=Fuerza elástica',
  },
  'energia-s5': {
    grupos: {
      'Cinética (movimiento)': 'Una bicicleta bajando la cuesta',
      'Potencial (posición)': 'Un niño arriba del tobogán',
    },
  },
  'limite-s5': {
    ejercicios: [
      {
        e: 'N₂ + 3 H₂ → 2 NH₃. Tienes 2 mol de N₂ y 3 mol de H₂. ¿Cuál es el reactivo límite?',
        p: [
          '2 mol de N₂ necesitan 6 mol de H₂ ~ 2 mol de N₂ necesitan 3 mol de H₂ ~ 2 mol de N₂ necesitan 2 mol de H₂',
          'Solo hay 3 mol de H₂: el límite es el H₂ ~ El límite es el N₂ ~ No hay límite',
          'Se forman 2 mol de NH₃ ~ Se forman 4 mol ~ Se forman 6 mol',
        ],
      },
    ],
  },
  'solucion-s5': {
    ejercicios: [
      {
        e: 'Tienes 500 mL de jugo con 50 g de azúcar. ¿Cuál es la concentración en g/L?',
        p: [
          '500 mL = 0,5 L ~ 500 mL = 5 L ~ 500 mL = 50 L',
          'C = 50 g / 0,5 L ~ C = 0,5 / 50 ~ C = 50 · 0,5',
          '100 g/L ~ 25 g/L ~ 0,01 g/L',
        ],
      },
    ],
  },
  'ph-s5': {
    grupos: {
      'Ácido (pH menor a 7)': 'Jugo de naranja (pH 3,5)',
      'Básico (pH mayor a 7)': 'Agua de mar (pH 8)',
    },
  },
  // Para revisar: fechas.
  'siglo19-s5': {
    lineas: [
      {
        titulo: 'Bolivia en el siglo XIX',
        pasos:
          'Fundación de la República (1825)>Confederación Perú-Boliviana (1836)>Batalla de Ingavi (1841)>Guerra del Pacífico (1879)>Guerra Federal (1898-1899)',
      },
      {
        titulo: 'Inventos del siglo XIX',
        pasos:
          'La locomotora a vapor (1814)>El telégrafo (1837)>El teléfono (1876)>La bombilla eléctrica (1879)>El automóvil (1886)',
      },
    ],
  },
  '1914-s5': {
    lineas: [
      {
        titulo: 'La Revolución Rusa',
        pasos:
          'Rusia sufre en la Gran Guerra>Cae el zar (febrero de 1917)>Los bolcheviques toman el poder (octubre de 1917)>Nace la Unión Soviética (1922)',
      },
      {
        titulo: 'La crisis de 1929',
        pasos:
          'Se compran acciones a crédito>Cae la bolsa de Nueva York (octubre de 1929)>Quiebran bancos y fábricas>Millones quedan sin trabajo>Baja el precio del estaño boliviano',
      },
    ],
  },
  'bandos-s5': { grupos: { Aliados: 'Italia (desde 1915)|Serbia' } },
  // Para revisar: datos de cada personaje.
  'quien-s5': {
    pares:
      'Bautista Saavedra=Presidente del Partido Republicano (1921-1925)|Hernando Siles=Presidente que quiso prorrogarse en 1930|Tristán Marof=Escritor que pidió «tierras al indio, minas al Estado»',
  },
  'chaco-s5': {
    lineas: [
      {
        titulo: 'Después del Chaco',
        pasos:
          'Vuelven los excombatientes (1935)>Gobiernos del «socialismo militar»>Nacionalización de la Standard Oil (1937)>Nace YPFB como empresa del Estado',
      },
      {
        titulo: 'La defensa de Boquerón',
        pasos:
          'Paraguay rodea el fortín (septiembre de 1932)>Los bolivianos resisten sin agua>Resisten 20 días>Se rinden por falta de víveres',
      },
    ],
  },
  'premisa-s5': {
    grupos: {
      Premisa: 'Ningún reptil tiene plumas.|El caimán es un reptil.',
      Conclusión: 'Por lo tanto, el caimán no tiene plumas.',
    },
  },
  'razonamiento-s5': {
    grupos: {
      'Deducción (de lo general a un caso)':
        'Todo número par se divide entre 2; 14 es par; 14 se divide entre 2.|Todos los departamentos tienen capital; Pando es departamento; Pando tiene capital.|Ningún ave tiene dientes; el cóndor es ave; no tiene dientes.',
      'Inducción (de casos a una regla)':
        'Las cinco veces que regué la planta creció; regar la hace crecer.|Los últimos tres lunes hubo tráfico; los lunes hay tráfico.',
    },
  },
  'verdad-s5': {
    casos: [
      ['p = F, q = F. ¿p ∨ q?', 'F', 'V'],
      ['p = V, q = V. ¿p ↔ q?', 'V', 'F'],
      ['p = V, q = F. ¿¬p ∨ q?', 'F', 'V'],
    ],
  },
  'dialectica-s5': {
    lineas: [
      {
        titulo: 'Un debate en el curso',
        pasos:
          'Tesis: «Celulares libres en clase»>Antítesis: «Los celulares distraen»>Síntesis: «Celulares solo para buscar información»',
      },
    ],
  },
  'libros-s5': {
    pares: 'el taoísmo=El Tao Te King|el zoroastrismo=El Avesta|el confucianismo=Las Analectas',
  },
  // Para revisar: fechas.
  'cristianismo-s5': {
    lineas: [
      {
        titulo: 'La Iglesia en Charcas',
        pasos:
          'Llegan los primeros misioneros con la conquista>Se funda el obispado de La Plata (1552)>Se construyen templos y misiones>Misiones jesuíticas de Chiquitos (siglo XVIII)>Expulsión de los jesuitas (1767)',
      },
      {
        titulo: 'La Biblia',
        pasos:
          'Antiguo Testamento>Los evangelios>Hechos de los Apóstoles>Cartas de los apóstoles>Apocalipsis',
      },
    ],
  },
  'advocaciones-s5': {
    grupos: { Oruro: 'el Señor de Quillacas', 'La Paz': 'el Señor del Gran Poder' },
  },
  'heroes-s5': {
    pares:
      'Túpac Katari=He led the siege of La Paz in 1781.|Germán Busch=He was a president and a Chaco hero.|Adela Zamudio’s friend, Domitila Chungara=She was a miner’s wife and a leader.',
  },
  'food-s5': {
    pares:
      '🍲 Silpancho=rice, potatoes, meat and a fried egg|🌽 Humintas=sweet corn cake in a husk|🧀 Cuñapé=cheese bread from Santa Cruz',
  },
  'safe-online-s5': {
    casos: [
      [
        'An app asks to see all your contacts.',
        'Say no if it doesn’t need them.',
        'Say yes to everything.',
        'Share them with friends.',
      ],
      [
        'You use the same password everywhere.',
        'Use a different one for each account.',
        'It’s fine.',
        'Write it on your desk.',
      ],
      [
        'Someone you met online wants to meet you.',
        'Tell an adult and meet only in a public place with them.',
        'Go alone at night.',
        'Send your address.',
      ],
    ],
  },
  'generos-s5': { grupos: { 'Popular del mundo': 'Cumbia' } },
  'lectura-s5': {
    patrones: [
      ['Lectura 5', 'x.xxx.x.'],
      ['Lectura 6', 'xx..x.xx'],
    ],
  },
  'triptico-s5': {
    lineas: [
      {
        titulo: 'El afiche',
        pasos:
          'Pienso el mensaje>Elijo una imagen fuerte>Escribo un título corto>Pongo los datos>Reviso que se lea de lejos',
      },
    ],
  },
  'color-s5': {
    pares:
      'el naranja=Entusiasmo y calidez|el violeta=Misterio y creatividad|el gris=Neutralidad y seriedad',
  },
  // Para revisar: datos de cada artista.
  'artistas-s5': {
    pares:
      'Arturo Borda=Pintor paceño de «El Yatiri»|Gil Imaná=Pintor de mujeres andinas y muralista|Graciela Rodo Boulanger=Pintora de niños músicos|Walter Solón Romero=Muralista de «El Quijote» en la UMSA',
  },
  'museos-s5': {
    grupos: {
      'La Paz': 'el Museo de Etnografía y Folklore (MUSEF)',
      Potosí: 'el Convento de Santa Teresa',
      Chuquisaca: 'el Museo de Arte Indígena ASUR',
    },
  },
  'sin-drogas-s5': {
    cambiar: {
      casos: [
        [
          'Un compañero vende «pastillas para adelgazar» en el colegio',
          'No comprar y avisar a un profesor',
          'Comprar una',
          'Venderlas tú también',
        ],
        [
          'Te retan a tomar un trago entero en la fiesta',
          'Decir que no y cambiar de tema',
          'Tomarlo para que no se burlen',
          'Tomar dos',
        ],
        [
          'Un amigo te dice que la marihuana es natural y no hace daño',
          'No es cierto: afecta la memoria y los pulmones',
          'Es cierto',
          'Probar para ver',
        ],
        [
          'En el torneo del barrio regalan cerveza al ganador',
          'Pedir otro premio o regalarla a un adulto',
          'Tomarla con el equipo',
          'Venderla',
        ],
        [
          'Tu primo dice que el alcohol quita el frío',
          'No es cierto: el cuerpo pierde más calor',
          'Es cierto',
          'Tomar un poco',
        ],
        [
          'Alguien te ofrece «algo para no dormir» antes del examen',
          'Rechazarlo y dormir bien',
          'Tomarlo',
          'Compartirlo',
        ],
        [
          'Un adulto te pide llevar un paquete sin decir qué es',
          'Negarte y contarlo a tu familia',
          'Llevarlo por la propina',
          'Abrirlo y quedártelo',
        ],
        [
          'Ves a un compañero desmayado en una fiesta',
          'Ponerlo de costado y llamar al 118',
          'Dejarlo dormir',
          'Echarle alcohol',
        ],
      ],
    },
  },
  'ayuda-s5': {
    cambiar: {
      grupos: {
        Ayuda:
          'Desayunar bien antes de entrenar|Llevar una botella de agua al partido|Entrenar con un plan|Ponerse bloqueador al sol|Hacer pausas en el calor',
        Daña: 'Saltarse comidas para pesar menos|Tomar refrescos en vez de agua|Entrenar sin descanso toda la semana|Prestar las vendas de otro|Ignorar un dolor que no pasa',
      },
    },
  },
  'lesiones-s5': {
    cambiar: {
      casos: [
        [
          'Un compañero se golpea y se le hincha la rodilla',
          'Hielo envuelto en un trapo y reposo',
          'Calor fuerte y seguir',
          'Vendarlo muy apretado',
        ],
        [
          'Un corte en la mano con una piedra',
          'Lavar, apretar con gasa limpia y cubrir',
          'Ponerle tierra',
          'Dejarlo abierto',
        ],
        [
          'Alguien se queda sin aire tras un golpe en el estómago',
          'Sentarlo, calmarlo y que respire despacio',
          'Sacudirlo',
          'Darle agua de golpe',
        ],
        [
          'Se le salió un diente con un codazo',
          'Guardar el diente en leche e ir al dentista',
          'Botarlo',
          'Lavarlo con jabón',
        ],
        [
          'Una caída con la mano estirada y duele la muñeca',
          'Inmovilizar con una revista y ir a revisar',
          'Moverla fuerte',
          'Seguir apoyándola',
        ],
        [
          'Una espina clavada en el pie',
          'Sacarla con pinza limpia y lavar',
          'Dejarla',
          'Apretar hasta que sangre mucho',
        ],
        [
          'Mareo por la altura en una caminata',
          'Parar, descansar y bajar si no pasa',
          'Correr más rápido',
          'Tomar alcohol',
        ],
        [
          'Un pelotazo en la nariz que sangra',
          'Inclinar la cabeza adelante y apretar',
          'Echar la cabeza atrás',
          'Meterse papel muy adentro',
        ],
      ],
    },
  },
  'tactica-s5': {
    cambiar: {
      lineas: [
        {
          titulo: 'Contraataque en básquet',
          pasos: 'Rebote en defensa>Pase largo al compañero que corre>Avanza botando>Bandeja',
        },
        {
          titulo: 'Un saque en vóley',
          pasos:
            'Se para detrás de la línea>Lanza el balón al aire>Golpea con la palma>El balón pasa sobre la red',
        },
        {
          titulo: 'Un córner en fútbol',
          pasos:
            'El balón sale por la línea de fondo>Se pone en la esquina>Se centra al área>Un compañero cabecea',
        },
      ],
    },
  },
}

export const MAS_SEC_6 = {
  'mayuscula-s6': {
    casos: [['Un libro', 'Leí Raza de bronce.', 'Leí Raza De Bronce.', 'Leí raza de bronce.']],
  },
  'instrumento-s6': { grupos: { Encuesta: 'Saber qué marca de celular usan los vecinos.' } },
  'letra-s6': { casos: [['Escribe su ___ al final.', 'conclusión', 'conclución', 'conclusíon']] },
  'venn-s6': {
    casos: [
      ['A = {2, 4, 6}, B = {1, 2, 3}. ¿B − A?', '{1, 3}', '{4, 6}', '{2}', '{1, 2, 3, 4, 6}'],
      [
        'De 40 vecinos, 25 tienen gallinas, 20 tienen cuyes y 10 los dos. ¿Cuántos tienen alguno?',
        '35',
        '45',
        '30',
        '15',
      ],
    ],
  },
  'genetica-s6': { pares: 'una mutación=Un cambio en el ADN' },
  'auxilios-s6': {
    casos: [
      [
        'Alguien convulsiona',
        'Quitar lo que pueda golpearlo y no sujetarlo',
        'Meterle algo en la boca',
        'Sujetarlo fuerte',
      ],
      [
        'Picadura de abeja',
        'Sacar el aguijón raspando y poner frío',
        'Apretar con los dedos',
        'Rascar',
      ],
    ],
  },
  'interacciones-s6': {
    pares:
      'el piojo y la persona=Parasitismo|el picaflor y la flor de kantuta=Mutualismo|el cóndor y los restos de una vaca muerta=Carroñería|el zorro y la vizcacha=Depredación',
  },
  // Para revisar: número, nombre y año de cada ley.
  'leyes-s6': {
    pares:
      'la Ley 1700=Ley Forestal (1996)|la Ley 2066=Ley de Agua Potable y Alcantarillado (2000)|la Ley 3058=Ley de Hidrocarburos (2005)|la Ley 535=Ley de Minería y Metalurgia (2014)|la Ley 602=Ley de Gestión de Riesgos (2014)',
  },
  'cargas-s6': {
    grupos: {
      'Se atraen': 'Un protón y un electrón|Una regla frotada y trocitos de papel',
      'Se repelen': 'Dos electrones|Dos pajitas frotadas con el mismo paño',
    },
  },
  'circuito-s6': {
    partes:
      '🧮 Mide la corriente=Amperímetro|📏 Mide el voltaje=Voltímetro|🎚️ Se opone al paso de la corriente=Resistencia',
  },
  'funcion-s6': {
    pares: 'CH₄ (gas natural)=Alcano|CH₃NH₂=Amina|CH₂=CH₂ (etileno)=Alqueno',
  },
  'usos-s6': {
    pares:
      'el polietileno=Fabricar bolsas plásticas|el gas licuado (GLP)=La garrafa de la cocina|el ácido cítrico=Dar sabor ácido a los refrescos',
  },
  'eje-s6': { grupos: { Aliados: 'China|Brasil (desde 1942)', Eje: 'Hungría' } },
  // Para revisar: fechas.
  'fria-s6': {
    lineas: [
      {
        titulo: 'La carrera espacial',
        pasos:
          'Sputnik, primer satélite (1957)>Yuri Gagarin, primer humano en el espacio (1961)>Llegada a la Luna (1969)>Estación Espacial Internacional (1998)',
      },
      {
        titulo: 'Bolivia en la Guerra Fría',
        pasos:
          'Revolución de 1952>Gobiernos militares desde 1964>El Che Guevara muere en La Higuera (1967)>Vuelve la democracia (1982)',
      },
    ],
  },
  // Para revisar: fechas y lugares.
  'medidas-s6': {
    cambiar: { pregunta: '¿Con qué va {a}?' },
    pares:
      'el 9 de abril de 1952=Estalla la Revolución Nacional|Víctor Paz Estenssoro=Presidente que firmó las cuatro medidas|la COB=Central Obrera Boliviana, nace en 1952|Ucureña=Pueblo donde se firmó la reforma agraria|Juan Lechín Oquendo=Dirigente minero, primer líder de la COB',
  },
  'siglas-s6': {
    pares:
      'OTCA=Organización del Tratado de Cooperación Amazónica|CELAC=Comunidad de Estados Latinoamericanos y Caribeños|BID=Banco Interamericano de Desarrollo',
  },
  'respeto-s6': {
    casos: [
      [
        'Una compañera de pollera es elegida delegada y algunos se ríen',
        'Felicitarla y pedir respeto',
        'Reírse también',
        'Votar para cambiarla',
      ],
      [
        'En el grupo dicen que los del campo «no saben»',
        'Decir que eso es discriminación',
        'Estar de acuerdo',
        'Callar y reír',
      ],
      [
        'Un compañero nuevo viene de otro país',
        'Invitarlo a tu grupo',
        'Llamarlo por su país como apodo',
        'Dejarlo solo',
      ],
    ],
  },
  'proyecto-s6': {
    lineas: [
      {
        titulo: 'Una campaña de reciclaje',
        pasos:
          'Vemos cuánta basura hay en el colegio>Proponemos separar en tres basureros>Hacemos afiches>Pesamos lo reciclado cada semana>Contamos los resultados',
      },
      {
        titulo: 'Una feria de ciencias',
        pasos:
          'Elegimos una pregunta>Hacemos el experimento>Anotamos los datos>Armamos el panel>Lo explicamos al público',
      },
    ],
  },
  'preguntas-s6': {
    pares:
      '«Solo sé que no sé nada»=Sócrates|«El hombre es un animal político»=Aristóteles|«Dios ha muerto»=Friedrich Nietzsche|«Los filósofos han interpretado el mundo; hay que transformarlo»=Karl Marx',
  },
  'dilema-s6': {
    casos: [
      [
        'Sabes que un amigo publicará una foto íntima de otra persona',
        'Detenerlo y avisar a un adulto',
        'Pedirle que te la pase',
        'No meterte',
      ],
      [
        'Te ofrecen las preguntas del examen robadas',
        'No aceptarlas y estudiar',
        'Aceptarlas',
        'Venderlas',
      ],
      [
        'Tu grupo quiere firmar por un compañero que faltó',
        'Decir que no es honesto',
        'Firmar por él',
        'Firmar y no contar',
      ],
    ],
  },
  // Para revisar: fechas y obras.
  'valladolid-s6': {
    cambiar: { pregunta: '¿Con qué va {a}?' },
    pares:
      'la Junta de Valladolid (1550-1551)=El debate sobre cómo tratar a los pueblos indígenas|las Leyes Nuevas (1542)=Prohibían esclavizar a los indígenas|la encomienda=Indígenas entregados a un español que cobraba su tributo|Carlos V=El rey que convocó el debate|la «Brevísima relación de la destrucción de las Indias»=Libro de Bartolomé de las Casas',
  },
  'trabajo-s6': {
    casos: [
      [
        'Eres ingeniera y te piden firmar un plano que no revisaste',
        'Revisarlo antes de firmar',
        'Firmar sin mirar',
        'Que firme otro con tu nombre',
      ],
      [
        'Eres comerciante y la balanza pesa de más',
        'Arreglarla aunque ganes menos',
        'Dejarla así',
        'Pesar más todavía',
      ],
      [
        'Eres policía y un conductor te ofrece plata para no multarlo',
        'Rechazarla y hacer la multa',
        'Aceptarla',
        'Pedirle más',
      ],
    ],
  },
  'proyecto-vida-s6': {
    lineas: [
      {
        titulo: 'Si no entro a la carrera',
        pasos:
          'Acepto cómo me siento>Reviso qué me faltó>Busco otra opción o un preuniversitario>Vuelvo a intentar',
      },
      {
        titulo: 'Mi plan de ahorro',
        pasos:
          'Pongo una meta>Anoto lo que gano y gasto>Separo una parte cada semana>Reviso cada mes',
      },
    ],
  },
  'carreras-s6': {
    pares: 'los números y el dinero=Economía o Contaduría|dibujar y diseñar=Diseño Gráfico o Artes',
  },
  'di-que-no-s6': {
    casos: [
      [
        'Te presionan para mandar una foto íntima',
        'Decir que no y contarle a alguien de confianza',
        'Mandarla para que te dejen',
        'Mandarla borrosa',
      ],
      [
        'Te ofrecen un trabajo bien pagado en otro país sin contrato',
        'Desconfiar y averiguar con tu familia',
        'Ir sin contar a nadie',
        'Darles tu carnet',
      ],
      [
        'Tus amigos quieren faltar al colegio para tomar',
        'Decir que no y quedarte',
        'Ir para no quedar mal',
        'Llevar la plata',
      ],
    ],
  },
  'will-s6': {
    pares:
      'I will help my community.=Voy a ayudar a mi comunidad.|I will learn English.=Voy a aprender inglés.|I won’t give up.=No me voy a rendir.',
  },
  'would-s6': {
    casos: [
      ['If I won the lottery, I would…', 'help my family.', 'lose my family.', 'eat the ticket.'],
      [
        'If I could fly, I would…',
        'visit the Salar de Uyuni.',
        'stay under the bed.',
        'forget to fly.',
      ],
      ['If you mix blue and yellow, you get…', 'green.', 'red.', 'black.'],
    ],
  },
  'translate-s6': {
    pares:
      'I’m sorry I’m late.=Perdón por llegar tarde.|Can you help me?=¿Puedes ayudarme?|What time is it?=¿Qué hora es?',
  },
  // Para revisar: datos.
  'historia-s6': {
    lineas: [
      {
        titulo: 'La música boliviana en el siglo XX',
        pasos:
          'Los primeros discos de bandas militares>La morenada en la radio>Los Kjarkas (1965)>El rock boliviano>La cumbia y los bailes de hoy',
      },
      {
        titulo: 'Los grandes compositores',
        pasos: 'Johann Sebastian Bach>Wolfgang Amadeus Mozart>Ludwig van Beethoven>Frédéric Chopin',
      },
    ],
  },
  'acordes-s6': {
    grupos: {
      'Mayor (alegre, brillante)': 'Re mayor: re-fa♯-la|La mayor: la-do♯-mi',
      'Menor (triste, oscuro)': 'Sol menor: sol-si♭-re|Do menor: do-mi♭-sol',
    },
  },
  'planta-s6': { partes: '🪜 Para subir al otro piso=Escalera' },
  'historieta-s6': {
    lineas: [
      {
        titulo: 'Leer una viñeta',
        pasos:
          'Miro el dibujo>Leo el globo de la izquierda>Leo el de la derecha>Paso a la siguiente viñeta',
      },
      {
        titulo: 'Un guion corto',
        pasos: 'Presento al personaje>Aparece un problema>Intenta resolverlo>Un final sorpresa',
      },
    ],
  },
  'ismos-s6': {
    grupos: {
      Impresionismo: 'Paisajes pintados al aire libre|Renoir pinta un baile en un jardín',
      Cubismo: 'Un rostro de frente y de perfil a la vez|Braque pinta una guitarra en pedazos',
      Surrealismo:
        'Un elefante con patas larguísimas|Magritte pinta un hombre con una manzana en la cara',
    },
  },
  'sin-drogas-s6': {
    cambiar: {
      casos: [
        [
          'Antes de la final te ofrecen un «suplemento» sin etiqueta',
          'Rechazarlo: puede ser doping',
          'Tomarlo para ganar',
          'Tomar la mitad',
        ],
        [
          'Tu equipo festeja con alcohol y eres menor de edad',
          'Festejar con refresco y música',
          'Tomar para encajar',
          'Tomar a escondidas',
        ],
        [
          'Un amigo vapea en el baño del colegio',
          'Decirle que daña sus pulmones y no acompañarlo',
          'Pedirle una pitada',
          'Hacer guardia',
        ],
        [
          'Te dicen que un deportista famoso usa esteroides',
          'Saber que dañan el corazón y el hígado',
          'Usarlos tú también',
          'Comprarlos por internet',
        ],
        [
          'Un compañero llega mareado al entrenamiento',
          'Avisar al entrenador',
          'Burlarse',
          'Hacerlo entrenar igual',
        ],
        [
          'Te ofrecen cigarro «solo para probar»',
          'Decir que no: crea adicción',
          'Probar uno',
          'Guardarlo',
        ],
        [
          'Quieres aguantar más en la carrera',
          'Entrenar de a poco y dormir bien',
          'Tomar cafeína en pastillas',
          'No comer',
        ],
        [
          'Tu amiga deja de comer para «estar en forma»',
          'Hablar con ella y con un adulto',
          'Imitarla',
          'Felicitarla',
        ],
      ],
    },
  },
  'ayuda-s6': {
    cambiar: {
      grupos: {
        Ayuda:
          'Hidratarse durante el partido|Una comida con proteína después de entrenar|Descansar un día a la semana|Estirar al terminar|Usar zapatillas adecuadas',
        Daña: 'Entrenar con fiebre|Pesas sin calentar|Bebidas energéticas con alcohol|Dormir cuatro horas|Fumar narguile',
      },
    },
  },
  'lesiones-s6': {
    cambiar: {
      casos: [
        [
          'Un compañero se luxa el hombro',
          'Inmovilizar el brazo y llevarlo al médico',
          'Intentar meter el hueso',
          'Seguir jugando',
        ],
        [
          'Alguien deja de respirar',
          'Llamar al 118 y empezar RCP si sabes',
          'Darle agua',
          'Esperar sentado',
        ],
        [
          'Un golpe en el ojo con el balón',
          'Frío suave y revisión si ve borroso',
          'Frotarlo',
          'Ponerle limón',
        ],
        [
          'Se cayó y no puede mover el cuello',
          'No moverlo y pedir ayuda',
          'Levantarlo rápido',
          'Sentarlo',
        ],
        [
          'Golpe de calor en una carrera',
          'Sombra, agua fresca y avisar',
          'Seguir corriendo',
          'Abrigarlo',
        ],
        [
          'Una ampolla en el pie',
          'Cubrirla limpia y no reventarla',
          'Reventarla con una aguja sucia',
          'Seguir con el mismo zapato',
        ],
        [
          'Un tirón en el muslo',
          'Parar, hielo y estirar suave después',
          'Correr más rápido',
          'Masaje fuerte',
        ],
        [
          'Un dedo hinchado por un pelotazo',
          'Hielo y sujetarlo al dedo de al lado',
          'Jalar el dedo',
          'Ignorarlo',
        ],
      ],
    },
  },
  'tactica-s4': {
    cambiar: {
      lineas: [
        {
          titulo: 'Defensa hombre a hombre',
          pasos:
            'Cada uno elige a un rival>Se pone entre el rival y el aro>Lo sigue a donde vaya>Pide ayuda si lo pasan',
        },
        {
          titulo: 'La salida en handball',
          pasos:
            'El arquero ataja>Pasa rápido al extremo>El extremo corre por la banda>Lanza al arco',
        },
        {
          titulo: 'Un tiro libre en fútbol',
          pasos:
            'El árbitro marca falta>El rival forma la barrera>Se patea por encima o al costado>El arquero intenta atajar',
        },
      ],
    },
  },
}
