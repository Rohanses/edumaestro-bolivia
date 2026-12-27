/**
 * Bancos de preguntas de Técnica Tecnológica de Primaria: uno para 1.° a 3.° y
 * otro para 4.° a 6.°.
 *
 * Mismas reglas que educacionMusical.js: los contenidos (RM 1040/2022) se
 * repiten entre años del mismo tramo (2.° y 3.° traen los mismos títulos), así
 * que el banco va por tramo y cada tema se reconoce por las palabras del
 * título. Se pregunta para qué sirve cada parte, herramienta o programa y cómo
 * usarlos con seguridad; armar, programar y diseñar se evalúan en el HACER.
 * «Tecnologías propias y NyPIOs» es el título de una unidad, no un contenido:
 * no trae preguntas. En 1.° a 3.° son tres alternativas, para leer en voz alta.
 */

const PRIMEROS = [
  {
    id: 'herramientas',
    nombre: 'Artefactos y herramientas: uso y precaución',
    fuertes: [/artefactos/, /herramientas basicas/],
    preguntas: [
      {
        p: 'Para clavar un clavo usamos el:',
        o: ['Martillo', 'Destornillador', 'Cuchara'],
        r: 'Martillo',
      },
      { p: 'Para cortar papel usamos la:', o: ['Tijera', 'Pala', 'Escoba'], r: 'Tijera' },
      {
        p: 'Para remover la tierra en la chacra se usa la:',
        o: ['Pala o picota', 'Licuadora', 'Plancha'],
        r: 'Pala o picota',
      },
      {
        p: 'Los cuchillos de la cocina los usan:',
        o: ['Los adultos, con cuidado', 'Los niños para jugar', 'Nadie nunca'],
        r: 'Los adultos, con cuidado',
      },
      {
        p: 'Un artefacto que enfría los alimentos es el:',
        o: ['Refrigerador', 'Horno', 'Ventilador'],
        r: 'Refrigerador',
      },
      {
        p: 'Después de usar una herramienta debemos:',
        o: ['Guardarla en su lugar', 'Dejarla en el piso', 'Tirarla'],
        r: 'Guardarla en su lugar',
      },
    ],
  },
  {
    id: 'productos-tecnologicos',
    nombre: 'Productos tecnológicos del contexto',
    fuertes: [/productos tecnologicos/],
    preguntas: [
      {
        p: 'Para escuchar noticias sin imagen usamos la:',
        o: ['Radio', 'Televisión', 'Cámara'],
        r: 'Radio',
      },
      {
        p: 'Para llamar a alguien que está lejos usamos el:',
        o: ['Celular', 'Cuaderno', 'Reloj de pared'],
        r: 'Celular',
      },
      {
        p: 'La televisión nos muestra:',
        o: ['Imágenes y sonido', 'Sólo sonido', 'Sólo letras'],
        r: 'Imágenes y sonido',
      },
      {
        p: 'Los aparatos eléctricos se desenchufan tirando del:',
        o: ['Enchufe', 'Cable', 'Aparato'],
        r: 'Enchufe',
      },
      {
        p: 'Usar mucho tiempo el celular puede cansar los:',
        o: ['Ojos', 'Pies', 'Dientes'],
        r: 'Ojos',
      },
      {
        p: 'Una computadora sirve para:',
        o: ['Escribir, dibujar y aprender', 'Cocinar', 'Barrer'],
        r: 'Escribir, dibujar y aprender',
      },
    ],
  },
  {
    id: 'origami-juguetes',
    nombre: 'Origami y juguetes con materiales del contexto',
    fuertes: [/origami/, /juguetes/],
    no: [/robot/],
    preguntas: [
      { p: 'El origami se hace doblando:', o: ['Papel', 'Metal', 'Vidrio'], r: 'Papel' },
      {
        p: 'Para un buen doblez, primero marcamos con:',
        o: ['La uña o el dedo', 'Los dientes', 'Agua'],
        r: 'La uña o el dedo',
      },
      {
        p: 'Con plastilina podemos hacer:',
        o: ['Juguetes y figuras', 'Agua', 'Luz'],
        r: 'Juguetes y figuras',
      },
      {
        p: 'Con piezas de lego armamos encajando:',
        o: ['Unas con otras', 'Con pegamento siempre', 'Con clavos'],
        r: 'Unas con otras',
      },
      {
        p: 'Una botella usada puede convertirse en:',
        o: ['Un juguete', 'Comida', 'Basura en el río'],
        r: 'Un juguete',
      },
      {
        p: 'Para hacer un barquito de papel usamos una hoja:',
        o: ['Cuadrada o rectangular', 'Mojada', 'Rota'],
        r: 'Cuadrada o rectangular',
      },
    ],
  },
  {
    id: 'robotica',
    nombre: 'Nociones de robótica y el juguete robot',
    fuertes: [/robot/],
    preguntas: [
      {
        p: 'Un robot es una máquina que:',
        o: ['Hace tareas siguiendo órdenes', 'Come y duerme', 'Crece como planta'],
        r: 'Hace tareas siguiendo órdenes',
      },
      {
        p: 'Las órdenes que sigue un robot se llaman:',
        o: ['Programa', 'Canción', 'Receta de cocina'],
        r: 'Programa',
      },
      {
        p: 'El teleférico funciona con:',
        o: ['Motores y cables', 'Caballos', 'Velas'],
        r: 'Motores y cables',
      },
      {
        p: 'Para que un robot de juguete se mueva necesita:',
        o: ['Energía (pilas)', 'Agua', 'Tierra'],
        r: 'Energía (pilas)',
      },
      {
        p: 'Un robot puede tener sensores, que son como sus:',
        o: ['Sentidos', 'Zapatos', 'Ropa'],
        r: 'Sentidos',
      },
      {
        p: 'Antes de armar un robot hacemos su:',
        o: ['Dibujo o diseño', 'Venta', 'Fiesta'],
        r: 'Dibujo o diseño',
      },
    ],
  },
  {
    id: 'computadora',
    nombre: 'Partes de la computadora y sus funciones',
    fuertes: [/partes elementales de la computadora/],
    preguntas: [
      {
        p: 'Para escribir letras en la computadora usamos el:',
        o: ['Teclado', 'Monitor', 'Parlante'],
        r: 'Teclado',
      },
      {
        p: 'En el monitor vemos:',
        o: ['Las imágenes', 'Los sonidos', 'El olor'],
        r: 'Las imágenes',
      },
      {
        p: 'Para mover la flecha en la pantalla usamos el:',
        o: ['Mouse', 'Parlante', 'Monitor'],
        r: 'Mouse',
      },
      {
        p: 'Los parlantes sirven para:',
        o: ['Escuchar el sonido', 'Escribir', 'Ver'],
        r: 'Escuchar el sonido',
      },
      {
        p: 'La parte que hace funcionar toda la computadora es el:',
        o: ['CPU', 'Teclado', 'Mouse'],
        r: 'CPU',
      },
      {
        p: 'La cámara de la computadora sirve para:',
        o: ['Tomar fotos y videos', 'Imprimir', 'Escribir'],
        r: 'Tomar fotos y videos',
      },
    ],
  },
  {
    id: 'programas',
    nombre: 'Programas: Paint, Scratch, Word y navegadores',
    fuertes: [/paint/, /scratch/, /gcompris/, /sebran/, /procesador de textos/, /navegadores/],
    no: [/robot/],
    preguntas: [
      {
        p: 'Para dibujar en la computadora usamos:',
        o: ['Paint', 'Calculadora', 'Reloj'],
        r: 'Paint',
      },
      {
        p: 'Para escribir un texto en la computadora usamos:',
        o: ['Word', 'Paint', 'Un juego'],
        r: 'Word',
      },
      {
        p: 'Google Chrome y Firefox son:',
        o: ['Navegadores de internet', 'Juegos', 'Impresoras'],
        r: 'Navegadores de internet',
      },
      {
        p: 'En Scratch damos órdenes a un personaje con:',
        o: ['Bloques', 'Pinceles', 'Tijeras'],
        r: 'Bloques',
      },
      {
        p: 'Para guardar el trabajo en la computadora hacemos clic en:',
        o: ['Guardar', 'Cerrar sin guardar', 'Apagar'],
        r: 'Guardar',
      },
      {
        p: 'Para borrar una letra en Word usamos la tecla:',
        o: ['Retroceso (borrar)', 'Espacio', 'Enter'],
        r: 'Retroceso (borrar)',
      },
    ],
  },
  {
    id: 'internet-seguro',
    nombre: 'Correo, plataformas y seguridad informática',
    fuertes: [/correos electronicos/, /plataformas de comunicacion/, /seguridad informatica/],
    preguntas: [
      {
        p: 'Gmail y Hotmail sirven para enviar:',
        o: ['Correos electrónicos', 'Cartas en papel', 'Paquetes'],
        r: 'Correos electrónicos',
      },
      {
        p: 'Zoom y Google Meet sirven para:',
        o: ['Reuniones por video', 'Dibujar', 'Escribir a mano'],
        r: 'Reuniones por video',
      },
      {
        p: 'Un antivirus protege la computadora de:',
        o: ['Programas dañinos', 'El polvo', 'El agua'],
        r: 'Programas dañinos',
      },
      {
        p: 'Mi contraseña la comparto:',
        o: ['Sólo con mis papás', 'Con todos', 'En internet'],
        r: 'Sólo con mis papás',
      },
      {
        p: 'Si me llega un mensaje de un desconocido, debo:',
        o: ['Avisar a un adulto', 'Responderle mis datos', 'Ir a verlo'],
        r: 'Avisar a un adulto',
      },
      {
        p: 'En una clase por video, al no hablar, conviene:',
        o: ['Apagar el micrófono', 'Gritar', 'Poner música'],
        r: 'Apagar el micrófono',
      },
    ],
  },
]

const ULTIMOS = [
  {
    id: 'electronica',
    nombre: 'Componentes electrónicos, energía y Arduino',
    fuertes: [
      /componentes electronicos/,
      /electronica basica/,
      /fuentes de energia/,
      /arduino/,
      /led/,
    ],
    preguntas: [
      {
        p: 'Un LED es un componente que:',
        o: ['Emite luz', 'Produce sonido', 'Guarda archivos', 'Enfría'],
        r: 'Emite luz',
      },
      {
        p: 'Las pilas y baterías dan al circuito:',
        o: ['Energía eléctrica', 'Agua', 'Aire', 'Luz solar siempre'],
        r: 'Energía eléctrica',
      },
      {
        p: 'Un motor pequeño transforma la energía eléctrica en:',
        o: ['Movimiento', 'Luz', 'Sonido', 'Calor sólo'],
        r: 'Movimiento',
      },
      {
        p: 'Arduino es:',
        o: [
          'Una placa que se programa para controlar circuitos',
          'Un juego de video',
          'Un navegador',
          'Una red social',
        ],
        r: 'Una placa que se programa para controlar circuitos',
      },
      {
        p: 'Para que la corriente circule, el circuito debe estar:',
        o: ['Cerrado', 'Abierto', 'Mojado', 'Cortado'],
        r: 'Cerrado',
      },
      {
        p: 'Un semáforo con LED necesita luces de color:',
        o: ['Rojo, amarillo y verde', 'Azul y blanco', 'Negro y gris', 'Sólo blanco'],
        r: 'Rojo, amarillo y verde',
      },
    ],
  },
  {
    id: 'robotica',
    nombre: 'El robot móvil y el robot seguidor de luz',
    fuertes: [/robot/],
    preguntas: [
      {
        p: 'Antes de construir un robot se dibuja su:',
        o: ['Plano', 'Precio', 'Nombre sólo', 'Canción'],
        r: 'Plano',
      },
      {
        p: 'Un robot seguidor de luz usa un sensor de:',
        o: ['Luz', 'Sonido', 'Olor', 'Sabor'],
        r: 'Luz',
      },
      {
        p: 'Las ruedas de un robot móvil las hace girar un:',
        o: ['Motor', 'LED', 'Parlante', 'Teclado'],
        r: 'Motor',
      },
      {
        p: 'Los casos de prueba sirven para:',
        o: ['Comprobar si el robot funciona como se espera', 'Venderlo', 'Pintarlo', 'Romperlo'],
        r: 'Comprobar si el robot funciona como se espera',
      },
      {
        p: 'Las partes de un robot son estructura, sensores, actuadores y:',
        o: ['Controlador (cerebro)', 'Ropa', 'Comida', 'Cuaderno'],
        r: 'Controlador (cerebro)',
      },
      {
        p: 'Usar cartón y tapas en un robot es usar material:',
        o: ['Del entorno, reciclado', 'Peligroso', 'Importado', 'Digital'],
        r: 'Del entorno, reciclado',
      },
    ],
  },
  {
    id: 'excel',
    nombre: 'Hoja de cálculo Excel',
    fuertes: [/excel/, /hoja de calculo/, /hojas electronicas/],
    preguntas: [
      {
        p: 'En Excel, la unión de una fila y una columna es una:',
        o: ['Celda', 'Diapositiva', 'Página', 'Carpeta'],
        r: 'Celda',
      },
      {
        p: 'Las columnas de Excel se nombran con:',
        o: ['Letras', 'Números', 'Colores', 'Dibujos'],
        r: 'Letras',
      },
      {
        p: 'Las filas de Excel se nombran con:',
        o: ['Números', 'Letras', 'Colores', 'Símbolos'],
        r: 'Números',
      },
      { p: 'Toda fórmula en Excel empieza con el signo:', o: ['=', '+', '#', '?'], r: '=' },
      {
        p: 'La función que suma varias celdas es:',
        o: ['SUMA', 'PROMEDIO', 'MAX', 'CONTAR'],
        r: 'SUMA',
      },
      {
        p: 'Para mostrar los datos con barras o círculos hacemos un:',
        o: ['Gráfico', 'Correo', 'Video', 'Blog'],
        r: 'Gráfico',
      },
    ],
  },
  {
    id: 'redes-sociales',
    nombre: 'Uso responsable de las redes sociales',
    fuertes: [/redes sociales/],
    preguntas: [
      {
        p: 'Antes de publicar una foto de otra persona debo:',
        o: ['Pedirle permiso', 'Publicarla sin preguntar', 'Editarla para burlarme', 'Venderla'],
        r: 'Pedirle permiso',
      },
      {
        p: 'Lo que publicamos en internet:',
        o: [
          'Puede quedar para siempre',
          'Se borra solo al día siguiente',
          'Nadie lo ve',
          'No importa',
        ],
        r: 'Puede quedar para siempre',
      },
      {
        p: 'Si alguien me molesta por redes sociales, debo:',
        o: [
          'Guardar la prueba y avisar a un adulto',
          'Responder con insultos',
          'Callar siempre',
          'Darle mi dirección',
        ],
        r: 'Guardar la prueba y avisar a un adulto',
      },
      {
        p: 'Una buena contraseña tiene:',
        o: ['Letras, números y símbolos', 'Sólo mi nombre', 'Mi fecha de nacimiento', '1234'],
        r: 'Letras, números y símbolos',
      },
      {
        p: 'Antes de compartir una noticia conviene:',
        o: ['Ver si es verdadera', 'Compartirla rápido', 'Cambiarle el título', 'Inventar más'],
        r: 'Ver si es verdadera',
      },
      {
        p: 'Molestar a alguien repetidamente por internet se llama:',
        o: ['Ciberacoso', 'Navegar', 'Descargar', 'Programar'],
        r: 'Ciberacoso',
      },
    ],
  },
  {
    id: 'plataformas',
    nombre: 'Plataformas de comunicación, de aula y Google Drive',
    fuertes: [/plataformas? de/, /google drive/, /jamboard/, /blogs?/, /kahoot/, /khan academy/],
    preguntas: [
      {
        p: 'Google Classroom sirve para:',
        o: [
          'Recibir y entregar tareas del curso',
          'Jugar fútbol',
          'Editar fotos',
          'Hacer llamadas de teléfono',
        ],
        r: 'Recibir y entregar tareas del curso',
      },
      {
        p: 'Google Drive sirve para:',
        o: ['Guardar archivos en la nube', 'Imprimir', 'Ver televisión', 'Enfriar la computadora'],
        r: 'Guardar archivos en la nube',
      },
      {
        p: 'Para hacer diapositivas usamos:',
        o: ['PowerPoint o Presentaciones', 'Excel', 'Paint', 'Calculadora'],
        r: 'PowerPoint o Presentaciones',
      },
      {
        p: 'Un blog es:',
        o: ['Una página web donde se publican entradas', 'Un antivirus', 'Un teclado', 'Un robot'],
        r: 'Una página web donde se publican entradas',
      },
      {
        p: 'Kahoot se usa en clase para:',
        o: ['Hacer preguntas tipo juego', 'Programar robots', 'Editar videos', 'Escribir cartas'],
        r: 'Hacer preguntas tipo juego',
      },
      {
        p: 'En una reunión por Zoom o Meet, para pedir la palabra conviene:',
        o: ['Levantar la mano', 'Gritar', 'Apagar la cámara de otros', 'Salir'],
        r: 'Levantar la mano',
      },
    ],
  },
  {
    id: 'programacion',
    nombre: 'Programación por bloques',
    fuertes: [/programacion/, /scratch/, /tinkercad/, /robomint/],
    no: [/arduino/, /semaforo/],
    preguntas: [
      {
        p: 'Programar es:',
        o: ['Dar instrucciones ordenadas a una máquina', 'Dibujar a mano', 'Cantar', 'Barrer'],
        r: 'Dar instrucciones ordenadas a una máquina',
      },
      {
        p: 'En la programación por bloques, las órdenes se:',
        o: ['Encajan como piezas', 'Escriben a mano en papel', 'Dicen en voz alta', 'Pintan'],
        r: 'Encajan como piezas',
      },
      {
        p: 'Un bloque que repite varias veces una orden es un:',
        o: ['Bucle (repetir)', 'Error', 'Dibujo', 'Sonido'],
        r: 'Bucle (repetir)',
      },
      {
        p: 'Una lista ordenada de pasos para resolver algo es un:',
        o: ['Algoritmo', 'Antivirus', 'Navegador', 'Correo'],
        r: 'Algoritmo',
      },
      {
        p: 'El bloque «si… entonces» sirve para:',
        o: [
          'Tomar una decisión según una condición',
          'Repetir sin fin',
          'Borrar todo',
          'Apagar la computadora',
        ],
        r: 'Tomar una decisión según una condición',
      },
      {
        p: 'Encontrar y arreglar un error del programa se llama:',
        o: ['Depurar', 'Descargar', 'Imprimir', 'Navegar'],
        r: 'Depurar',
      },
    ],
  },
  {
    id: 'edicion',
    nombre: 'Edición de imágenes y videos',
    fuertes: [/edicion de imagenes/, /videos/],
    preguntas: [
      {
        p: 'Canva y KineMaster sirven para:',
        o: ['Editar imágenes y videos', 'Hacer cálculos', 'Enviar correos', 'Proteger de virus'],
        r: 'Editar imágenes y videos',
      },
      {
        p: 'Cortar el principio de un video que sobra es:',
        o: ['Recortarlo', 'Imprimirlo', 'Comprimirlo', 'Borrarlo todo'],
        r: 'Recortarlo',
      },
      {
        p: 'Usar música de otros en un video público requiere:',
        o: ['Permiso o que sea de uso libre', 'Nada', 'Cambiarle el nombre', 'Subir el volumen'],
        r: 'Permiso o que sea de uso libre',
      },
      {
        p: 'Para que el video se entienda sin sonido le agregamos:',
        o: ['Subtítulos', 'Más brillo', 'Filtros', 'Silencio'],
        r: 'Subtítulos',
      },
      {
        p: 'Unir varias escenas en orden es armar la:',
        o: ['Línea de tiempo', 'Contraseña', 'Hoja de cálculo', 'Celda'],
        r: 'Línea de tiempo',
      },
      {
        p: 'Antes de grabar un video educativo conviene escribir el:',
        o: ['Guion', 'Antivirus', 'Correo', 'Precio'],
        r: 'Guion',
      },
    ],
  },
]

// Un banco por tramo: 1.° a 3.° comparten uno y 4.° a 6.° el otro.
export const TECNICA_TECNOLOGICA_1 = PRIMEROS
export const TECNICA_TECNOLOGICA_2 = PRIMEROS
export const TECNICA_TECNOLOGICA_3 = PRIMEROS
export const TECNICA_TECNOLOGICA_4 = ULTIMOS
export const TECNICA_TECNOLOGICA_5 = ULTIMOS
export const TECNICA_TECNOLOGICA_6 = ULTIMOS
