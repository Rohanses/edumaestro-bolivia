/**
 * Lo que se sumó a los juegos de 3.° y 4.° de Secundaria en la revisión de
 * calidad (30-12-2026). Ed. Física de 3.° deja de ser el banco de 1.° y 2.°.
 * Lo marcado «para revisar» (números de ley, fechas, autores) debe verlo un
 * maestro antes de publicar. Formato: lib/juegosFamilia/ampliar.js.
 */
export const MAS_SEC_3 = {
  'mayuscula-s3': {
    casos: [
      [
        'Una institución',
        'Estudio en la Universidad Mayor de San Andrés.',
        'Estudio en la universidad mayor de san andrés.',
        'Estudio en la Universidad mayor de San andrés.',
      ],
    ],
  },
  'notables-s3': { pares: '(x + 2)(x + 5)=x² + 7x + 10|(3x − 2)²=9x² − 12x + 4' },
  'pascal-s3': {
    casos: [
      ['1 7 21 ? 35 21 7 1', '35', '28', '42'],
      ['¿Cuánto suman los números de la fila 1 4 6 4 1?', '16', '10', '24'],
    ],
  },
  'ruffini-s3': {
    ejercicios: [
      {
        e: 'Divide x² − 7x + 10 entre (x − 2).\nCoeficientes: 1   −7   10 · Se usa 2.',
        p: [
          'Bajo el 1 ~ Bajo el 10 ~ Bajo el −7',
          '1 · 2 = 2; −7 + 2 = −5 ~ 1 · (−2) = −2; −7 − 2 = −9 ~ −7 · 2 = −14',
          '−5 · 2 = −10; 10 + (−10) = 0 ~ −5 · 2 = −10; 10 − 10 = 20 ~ −5 + 10 = 5',
          'Cociente x − 5, resto 0 ~ Cociente x + 5, resto 0 ~ Cociente x − 2, resto 0',
        ],
      },
    ],
  },
  'propiedad-s3': {
    pares: '√(a / b) = √a / √b=Raíz de un cociente|(a / b)² = a² / b²=Potencia de un cociente',
  },
  'animal-s3': {
    partes:
      '🐄 Cubre el cuerpo de los mamíferos=Pelo|🦴 El esqueleto que va por dentro=Endoesqueleto',
  },
  'bocado-s3': {
    lineas: [
      { titulo: 'La respiración', pasos: 'Nariz>Faringe>Laringe>Tráquea>Bronquios>Pulmones' },
    ],
  },
  'esferas-s3': {
    grupos: { Hidrósfera: 'El agua subterránea', Litósfera: 'La costra del salar de Uyuni' },
  },
  'onda-s3': {
    grupos: {
      'Mecánica (necesita un medio)': 'El eco en la quebrada',
      'Electromagnética (viaja en el vacío)': 'La señal del wifi',
    },
  },
  'espejos-s3': {
    casos: [
      [
        'La luz pasa del aire al agua. ¿Qué le pasa?',
        'Cambia de dirección (se refracta)',
        'Se detiene',
        'Se vuelve sonido',
      ],
      ['Una lupa es una lente…', 'Convergente: junta los rayos', 'Divergente: los separa', 'Plana'],
      [
        '¿Por qué vemos los objetos?',
        'La luz rebota en ellos y llega a los ojos',
        'Los ojos echan luz',
        'Porque son de colores',
      ],
    ],
  },
  'nombra-s3': { pares: 'H₂O=Agua|NaCl=Cloruro de sodio|HCl=Ácido clorhídrico' },
  'acido-base-s3': { grupos: { Ácido: 'Jugo gástrico', Base: 'Pasta dental' } },
  'edades-s3': {
    lineas: [
      {
        titulo: 'Cómo se vivía',
        pasos:
          'Nómadas cazadores>Imperios con escritura>Castillos y feudos>Viajes y descubrimientos>Fábricas y ciudades',
      },
    ],
  },
  'medieval-s3': {
    grupos: { Medieval: 'Los gremios de artesanos', Renacentista: 'La perspectiva en la pintura' },
  },
  'revoluciones-s3': {
    lineas: [
      {
        titulo: 'La Revolución Industrial',
        pasos:
          'Se inventa la máquina de vapor>Nacen las fábricas>La gente va del campo a la ciudad>Los obreros se organizan',
      },
    ],
  },
  'causa-s3': {
    grupos: {
      Causa: 'Los nobles no pagaban impuestos|El carbón para mover las máquinas',
      Consecuencia: 'La contaminación de las ciudades industriales|Nacen los sindicatos obreros',
    },
  },
  // Para revisar: fechas.
  'independencia-s3': {
    lineas: [
      {
        titulo: 'Las republiquetas',
        pasos:
          'Los patriotas se refugian en los valles>Forman grupos guerrilleros>Resisten a los realistas por quince años>Llega el ejército de Sucre',
      },
      {
        titulo: 'Los primeros gobiernos',
        pasos:
          'Bolívar, primer presidente (1825)>Sucre, presidente (1826)>Santa Cruz, presidente (1829)>Confederación Perú-Boliviana (1836)',
      },
    ],
  },
  'guerrilleras-s3': {
    pares:
      'Manuel Ascencio Padilla=Guerrillero de Chuquisaca, esposo de Juana Azurduy|Ignacio Warnes=Guerrillero de Santa Cruz|José Miguel Lanza=Guerrillero de Ayopaya',
  },
  // Para revisar: número y nombre de cada ley.
  'leyes-mujer-s3': {
    pares:
      'la Ley 070=Es la ley de educación Avelino Siñani - Elizardo Pérez|la Ley 263=Lucha contra la trata y el tráfico de personas|la Ley 223=Protege a las personas con discapacidad|la Ley 071=Reconoce los derechos de la Madre Tierra|la Ley 342=Es la Ley de la Juventud',
  },
  'proyecto-vida-s3': {
    lineas: [
      {
        titulo: 'Si algo sale mal',
        pasos: 'Reviso qué pasó>Pido consejo>Ajusto la meta o el plan>Vuelvo a intentar',
      },
    ],
  },
  'filosofias-s3': {
    lineas: [
      {
        titulo: 'Tres griegos en orden',
        pasos: 'Sócrates>Platón, su alumno>Aristóteles, alumno de Platón',
      },
      {
        titulo: 'Preguntar como filósofo',
        pasos:
          'Me asombro de algo>Hago una pregunta>Busco razones>Escucho otras ideas>Llego a una conclusión',
      },
    ],
  },
  'simbolos-s3': {
    pares:
      'el Ekeko=El dios de la abundancia de la Alasita|la illa=Una figurita que atrae la abundancia del ganado|el Tata Inti=El padre Sol',
  },
  // Para revisar: nombres en quechua.
  'chakana-s3': {
    partes:
      '⭐ La constelación que la inspira=Cruz del Sur|☀️ El padre Sol=Inti|🌙 La madre Luna=Killa',
  },
  'calendario-s3': {
    lineas: [
      {
        titulo: 'Las fiestas del año',
        pasos:
          'Alasita (enero)>Carnaval (febrero o marzo)>Fiesta de la Cruz (mayo)>Año Nuevo Andino (junio)>Todos Santos (noviembre)',
      },
      {
        titulo: 'De la papa al chuño',
        pasos:
          'Se cosecha la papa (mayo)>Se tiende en la pampa>Se hiela en las noches de junio>Se pisa para sacarle el agua>Se seca al sol',
      },
    ],
  },
  'asertivo-s3': {
    grupos: {
      Asertivo:
        '«Quiero ayudarte, pero hoy necesito descansar.»|«No me gusta ese apodo; llámame por mi nombre.»',
      Pasivo: 'Dice que sí a todo para no molestar',
      Agresivo: '«¡Cállate, nadie te preguntó!»',
    },
  },
  'was-were-s3': {
    casos: [
      ['The dogs ___ hungry.', 'were', 'was'],
      ['My father ___ a miner.', 'was', 'were'],
    ],
  },
  'trip-s3': { pares: 'dirty=sucio|expensive=caro|I can cook=sé cocinar' },
  // Para revisar: intérpretes.
  'interpretes-s3': {
    pares:
      'Los Jairas=Grupo paceño pionero de la música andina|Zulma Yugar=Cantante de música folclórica|Emma Junaro=Cantautora paceña|Alfredo Coca=Charanguista boliviano',
  },
  'agudo-s3': { grupos: { Agudo: 'El violín', Grave: 'El contrabajo' } },
  'luz-s3': {
    casos: [
      ['Pintura azul + pintura amarilla (no es luz)', 'Verde', 'Blanco', 'Cian'],
      [
        'Luz blanca a través de un prisma',
        'Se separa en los colores del arcoíris',
        'Se vuelve negra',
        'Se apaga',
      ],
    ],
  },
  'estilos-s3': { grupos: { Gótico: 'Gárgolas en los techos', Griego: 'Teatros al aire libre' } },
  'capacidades-s3': {
    cambiar: {
      grupos: {
        Fuerza: 'Levantar pesas con técnica|Dominadas en la barra|Saltar a un cajón',
        Velocidad: 'Una posta de 4 × 100|La partida en natación|Driblar rápido entre conos',
        Resistencia: 'Una media maratón|Un partido de 90 minutos|Saltar la soga 10 minutos',
        Flexibilidad:
          'Gimnasia rítmica|Una clase de yoga|Estirar la parte de atrás del muslo, sentado',
      },
    },
  },
  'falta-s3': {
    cambiar: {
      grupos: {
        Falta:
          'Dar más de tres pasos con el balón en handball|Pisar el área del arquero en handball|Retener el balón más de 3 segundos en handball|Faltarle el respeto al árbitro|Hacer una zancadilla',
        'No es falta':
          'Lanzar saltando sobre el área en handball|Que el arquero de handball salga de su área|Un pase largo al compañero|Disputar el balón hombro con hombro|Bloquear un tiro en básquet sin tocar el brazo',
      },
    },
  },
  'jugada-s3': {
    cambiar: {
      lineas: [
        {
          titulo: 'Un ataque de handball',
          pasos:
            'El arquero pasa el balón>Los jugadores avanzan botando>Se pasan rodeando el área>Uno salta y lanza',
        },
        {
          titulo: 'Un remate en vóley',
          pasos:
            'Recepción con los antebrazos>El armador levanta el balón>El atacante salta>Remata al otro campo',
        },
        {
          titulo: 'Un tiro penal',
          pasos:
            'El árbitro marca falta en el área>Se pone el balón en el punto penal>El arquero espera en su línea>Suena el silbato>Se patea',
        },
      ],
    },
  },
  'voley-s3': {
    cambiar: {
      titulo: 'El reglamento del vóley',
      partes:
        '🔢 Los puntos para ganar un set=25 puntos|🏆 Los sets para ganar un partido a cinco=3 sets|🙋 Los toques que puede dar un equipo=3 toques|👥 Los jugadores de cada equipo en cancha=6 jugadores|⏱️ Los tiempos muertos por set=2 tiempos|🏁 Los puntos del quinto set=15 puntos|➕ La ventaja mínima para ganar un set=2 de ventaja|📏 El largo de la cancha=18 metros',
    },
  },
  'produce-s3': { grupos: { 'Santa Cruz': 'el girasol', Tarija: 'el gas natural' } },
  'costo-s3': {
    ejercicios: [
      {
        e: 'Haces 50 salteñas. La masa y el relleno cuestan Bs 150 en total. ¿Cuánto cuesta cada una?',
        p: [
          '150 / 50 ~ 150 · 50 ~ 150 − 50',
          'Bs 3 ~ Bs 7 500 ~ Bs 100',
          'Si las vendes a Bs 6, ganas por cada una: 6 − 3 ~ 6 + 3 ~ 6 · 3',
          'Bs 3 ~ Bs 9 ~ Bs 18',
        ],
      },
    ],
  },
}

export const MAS_SEC_4 = {
  'contra-s4': {
    grupos: {
      'Argumento (a favor)': 'Permite leer libros digitales gratis.',
      'Contraargumento (en contra)': 'La luz de la pantalla cansa la vista.',
    },
  },
  'coordinada-s4': {
    grupos: {
      Coordinada: 'Corrí mucho, así que estoy cansado.',
      Subordinada: 'Aunque llueva, iré.',
    },
  },
  'drama-s4': { grupos: { Tragedia: 'El protagonista causa su propia caída.' } },
  // Para revisar: autores por corriente.
  'corrientes-s4': {
    lineas: [
      {
        titulo: 'Novela boliviana en el tiempo',
        pasos:
          'Juan de la Rosa (Nataniel Aguirre)>Raza de bronce (Alcides Arguedas)>Felipe Delgado (Jaime Saenz)',
      },
    ],
  },
  'letra-s4': {
    casos: [['El ___ de la ciudad es grande.', 'crecimiento', 'cresimiento', 'crecimíento']],
  },
  'potencias-i-s4': { pares: 'i⁶=−1' },
  'discriminante-s4': { grupos: { 'Dos (Δ > 0)': 'x² − x − 12 = 0' } },
  'logaritmo-s4': { pares: 'log₄ 64 = 3=4³ = 64|log₂ 0,5 = −1=2⁻¹ = 0,5' },
  'interes-s4': {
    grupos: {
      'Interés simple':
        'En 3 años, Bs 1000 al 10 % simple dan Bs 300 de interés.|M = C · (1 + r · t)',
      'Interés compuesto':
        'En 2 años, Bs 1000 al 10 % compuesto llegan a Bs 1210.|Una cuenta de ahorro que suma el interés cada mes.',
    },
  },
  'esqueleto-s4': { partes: '🦴 El hueso fino de la pierna, junto a la tibia=Peroné' },
  'articulacion-s4': {
    pares:
      'el codo=Bisagra: se dobla en un solo sentido|la cadera=Esférica: gira para todos lados|la base del pulgar=En silla de montar: se mueve en dos ejes',
  },
  'biomoleculas-s4': { grupos: { Proteína: 'La queratina del pelo', Carbohidrato: 'La glucosa' } },
  'defensas-s4': {
    lineas: [
      {
        titulo: 'Cuando tomas un antibiótico',
        pasos:
          'El médico lo receta contra bacterias>Lo tomas a la hora indicada>Terminas todo el tratamiento>Las bacterias no se vuelven resistentes',
      },
    ],
  },
  'dengue-s4': {
    casos: [
      [
        'El vecino tiene una piscina abandonada con agua verde',
        'Avisar a la junta vecinal o al centro de salud',
        'No es mi problema',
        'Echarle basura',
      ],
      [
        'Te picó un mosquito y no tienes síntomas',
        'Estar atento: si da fiebre, ir al centro de salud',
        'Tomar antibióticos por si acaso',
        'Rascarte hasta sangrar',
      ],
    ],
  },
  'areas-s4': { grupos: { 'Santa Cruz': 'Kaa-Iya del Gran Chaco', 'La Paz': 'Apolobamba' } },
  'ubica-s4': {
    casos: [
      [
        'El calcio está en el grupo 2. ¿Cuántos electrones tiene en su última capa?',
        '2',
        '1',
        '20',
      ],
      [
        '¿Cómo se llama el grupo 1, sin el hidrógeno?',
        'Metales alcalinos',
        'Halógenos',
        'Gases nobles',
      ],
    ],
  },
  'configuracion-s4': {
    ejercicios: [
      {
        e: 'Configuración del magnesio (12 electrones)',
        p: [
          '1s² ~ 1s¹ ~ 2s²',
          '1s² 2s² ~ 1s² 2p² ~ 1s² 3s²',
          '1s² 2s² 2p⁶ ~ 1s² 2s² 2p⁴ ~ 1s² 2s² 3s²',
          '1s² 2s² 2p⁶ 3s² ~ 1s² 2s² 2p⁶ 3s¹ ~ 1s² 2s² 2p⁶ 3p²',
        ],
      },
    ],
  },
  'enlace-s4': { grupos: { Iónico: 'LiF', Covalente: 'NH₃' } },
  'lewis-s4': {
    casos: [
      ['¿Cuántos puntos lleva el nitrógeno?', '5', '7', '3'],
      ['En CO₂, ¿qué enlace hay entre el carbono y cada oxígeno?', 'Doble', 'Simple', 'Triple'],
    ],
  },
  // Para revisar: fechas.
  'primeros-s4': {
    lineas: [
      {
        titulo: 'La Confederación',
        pasos:
          'Santa Cruz llega a la presidencia (1829)>Nace la Confederación Perú-Boliviana (1836)>Chile y Argentina le declaran la guerra>Derrota en Yungay (1839)',
      },
      {
        titulo: 'La batalla de Ingavi',
        pasos:
          'El Perú invade Bolivia (1841)>José Ballivián reúne al ejército>Batalla de Ingavi (18 de noviembre de 1841)>Bolivia mantiene su independencia',
      },
    ],
  },
  'mapa-cambio-s4': {
    grupos: {
      'Guerra del Pacífico, ante Chile (1879)': 'Mejillones|Tocopilla',
      'Guerra del Acre, ante Brasil (1903)': 'las tierras del caucho',
    },
  },
  'pacifico-s4': {
    lineas: [
      {
        titulo: 'La defensa del Litoral',
        pasos:
          'Chile ocupa Antofagasta (febrero de 1879)>Muere Eduardo Abaroa en Calama (marzo de 1879)>Batalla del Alto de la Alianza (1880)>Bolivia se retira de la guerra',
      },
      {
        titulo: 'La demanda marítima',
        pasos:
          'Tratado de 1904>Bolivia pide salida al mar por décadas>Demanda ante La Haya (2013)>Fallo de la Corte (2018)',
      },
    ],
  },
  // Para revisar: número y tema de cada ley.
  'ley-s4': {
    pares:
      'la Ley 045=La lucha contra el racismo y la discriminación|la Ley 070=La educación Avelino Siñani - Elizardo Pérez|la Ley 263=La lucha contra la trata de personas|la Ley 1333=El medio ambiente|la Ley 031=Las autonomías',
  },
  'mujeres-s4': {
    pares:
      'Marina Núñez del Prado=Escultora boliviana de fama mundial|Yolanda Bedregal=Poeta paceña, «Yolanda de Bolivia»|Casimira Rodríguez=Trabajadora del hogar que llegó a ministra de Justicia|Gregoria Apaza=Lideresa aymara, hermana de Túpac Katari',
  },
  'pide-ayuda-s4': {
    casos: [
      [
        'Un compañero cuenta que lo obligan a trabajar de noche',
        'Avisar a la Defensoría de la Niñez',
        'No meterse',
        'Burlarse',
      ],
      [
        '¿Qué es la FELCV?',
        'La Fuerza Especial de Lucha Contra la Violencia',
        'Un club deportivo',
        'Una radio',
      ],
      [
        'Recibes amenazas de un exenamorado',
        'Guardar las pruebas y denunciar',
        'Responder con amenazas',
        'Callar',
      ],
    ],
  },
  'antigua-s4': {
    pares:
      'que el número es el origen de todo=Pitágoras|que el placer moderado lleva a la felicidad=Epicuro|que hay que aceptar lo que no depende de uno=Los estoicos',
  },
  'medieval-s4': {
    pares:
      'Anselmo de Canterbury=Dios es el ser más grande que se puede pensar|Avicena=Médico y filósofo persa|Maimónides=Filósofo judío que unió fe y razón|Hildegarda de Bingen=Monja sabia en música y medicina|Boecio=Escribió «La consolación de la filosofía»',
  },
  'america-s4': {
    pares:
      'Simón Rodríguez=«O inventamos o erramos»|José Martí=El ensayo «Nuestra América»|Fausto Reinaga=El pensamiento indianista|José Carlos Mariátegui=Siete ensayos sobre la realidad peruana',
  },
  'ama-s4': {
    pares:
      'ayni=Reciprocidad: hoy por ti, mañana por mí|minka=Trabajo comunitario que se retribuye',
  },
  'derecho-s4': { grupos: { Derecho: 'Tener un nombre y una nacionalidad', Deber: 'Estudiar' } },
  'mitos-s4': {
    pares:
      'De Ymir, un gigante, los dioses hacen el mundo=Nórdica|Alá crea al ser humano de barro=Islámica|Ra nace del océano Nun=Egipcia|Pangu separa el cielo de la tierra=China',
  },
  'oriente-s4': {
    pares:
      'el hinduismo=El karma y la reencarnación|el jainismo=No hacer daño a ningún ser vivo|el sijismo=Un solo Dios y la igualdad de todos|el zen=La meditación para despertar|el yoga=Unir cuerpo y mente con posturas y respiración',
  },
  'places-s4': { pares: '🏛️=museum' },
  'bolivia-s4': { pares: 'Sun Island=la Isla del Sol|a volcano=un volcán' },
  'doctor-s4': { pares: 'toothache=dolor de muelas|pharmacy=farmacia' },
  'seis-ocho-s4': {
    patrones: [
      ['Bailecito', 'x.xx..'],
      ['Chacarera', 'xx.x.x'],
    ],
  },
  'ruido-s4': {
    grupos: {
      'Sano (menos de 70 dB)': 'El viento en los árboles|Una biblioteca',
      'Dañino (más de 85 dB)': 'Una motosierra',
    },
  },
  'rostro-s4': {
    partes:
      '🤨 Arriba de los ojos, marcan la expresión=Cejas|🔻 La parte más baja de la cara=Mentón|↕️ La cara se divide en tres partes iguales=Tercios',
  },
  'templos-s4': {
    grupos: { 'La Paz': 'la iglesia de Carabuco', Chuquisaca: 'el templo de San Felipe Neri' },
  },
  'sin-drogas-s4': {
    casos: [
      [
        'Te ofrecen bebidas energéticas antes de cada partido',
        'Preferir agua y buena comida',
        'Tomar tres latas',
        'Mezclarlas con alcohol',
      ],
      [
        'Un entrenador te pide bajar de peso sin comer',
        'Consultar a un médico o nutricionista',
        'Dejar de comer',
        'Tomar laxantes',
      ],
      [
        'Te invitan a vapear en el camarín',
        'Decir que no y salir',
        'Probar una vez',
        'Comprar uno',
      ],
    ],
  },
  'ayuda-s4': {
    grupos: { Ayuda: 'Estirar después de entrenar', Daña: 'Las bebidas energéticas en exceso' },
  },
  'lesiones-s4': {
    casos: [
      [
        'Alguien se desmaya por el calor',
        'Llevarlo a la sombra, aflojarle la ropa y avisar',
        'Echarle agua helada y seguir',
        'Dejarlo solo',
      ],
      [
        'Una quemadura leve con agua caliente',
        'Enfriar con agua corriente unos minutos',
        'Ponerle pasta dental',
        'Reventar las ampollas',
      ],
      [
        'Un compañero se tuerce la muñeca',
        'Inmovilizarla y ponerle hielo',
        'Jalarle la mano',
        'Seguir jugando',
      ],
    ],
  },
}
