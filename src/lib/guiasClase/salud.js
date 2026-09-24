import { MOLDES } from './moldes.js'

/**
 * Salud: nutrición, hidratación, respiración, peso y talla · Ed. Física
 * Primaria 4°, 5° y 6° (1.er trimestre).
 *
 * Planes y Programas de Primaria 2023, los tres grados: «Medidas
 * antropométricas (peso, talla): nutrición, hidratación y hábitos de higiene en
 * las actividades deportivas y ejercicios de respiración».
 *
 * Reparto 40 · 40 (molde «salud»): hay que medir y moverse, pero también
 * explicar qué pasa dentro del cuerpo.
 *
 * DOS CUIDADOS QUE NO SE NEGOCIAN:
 *  · Peso y talla se miden en privado y cada estudiante anota sólo lo suyo. Ni
 *    ranking, ni lectura en voz alta, ni categorías de peso: pesar niños en
 *    público hace daño, y clasificar el peso de un niño exige tablas por edad
 *    y sexo que no se improvisan en la cancha.
 *  · La comida se trata como ENERGÍA PARA JUGAR, nunca como dieta, y con
 *    alimentos de aquí: quinua, tarwi, papa, habas, maíz, amaranto.
 *
 * En la altura el aire es seco y se pierde más agua al respirar: se toma agua
 * antes de tener sed.
 */
export const FAMILIA_SALUD = {
  id: 'salud',
  nombre: 'Salud y cuerpo',
  area: /educaci[oó]n f[ií]sica/i,
  grados: [4, 5, 6],
  temas:
    /hidrataci|nutrici|alimentaci|antropom|respiraci|balance energ|metabolismo|termorregul|energ[ií]a/i,
  molde: MOLDES.salud,
}

const G4 = [
  {
    id: 'sa4-hidratacion',
    // Sólo si el título EMPIEZA por hidratación: «Medidas antropométricas…
    // nutrición, hidratación…» también la nombra y es la clase de peso y talla.
    tema: /agua es vida|^hidrataci/i,
    titulo: 'Hidratación: el agua es vida',
    reto: '¿Cuántos vasos de agua tomas en un día?',
    calentamiento: 'Trote suave y juegos de persecución; pausa de agua a los 5 minutos.',
    ejercicios: [
      'Circuito de 3 estaciones con pausa de agua entre cada una (15 min).',
      'Señales de deshidratación: boca seca, cansancio, dolor de cabeza (4 min).',
      'Juego en equipos con «puesto de agua» obligatorio (5 min).',
    ],
    aula: 'Por qué el cuerpo necesita agua; en la altura el aire es seco y se toma antes de tener sed; agua o refresco: qué conviene.',
    evaluacion: {
      hacer1: { que: 'Completa el circuito con sus pausas de agua', medicion: 'cotejo' },
      hacer2: { que: 'Reconoce las señales de deshidratación', medicion: 'niveles' },
      ser: { que: 'Trae su botella de agua', medicion: 'cotejo' },
    },
    lluvia: 'Todo en el aula: la explicación, la página del cuadernillo y ejercicios de movilidad.',
    pagina: {
      titulo: 'Mi agua de cada día',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Durante 3 días, marca un palito por cada vaso de agua.'],
          columnas: ['Día', 'Vasos de agua', '¿Tuve sed en la clase?'],
          filas: [
            ['1', '', ''],
            ['2', '', ''],
            ['3', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe 2 señales de que tu cuerpo necesita agua.'],
          rotulos: ['1.', '2.'],
          lineas: 2,
        },
      ],
      bitacora: 'Vasos de agua en la clase: ___',
    },
  },
  {
    id: 'sa4-medidas',
    tema: /antropom|peso|talla/i,
    titulo: 'Mi peso y mi talla: conozco mi cuerpo',
    reto: 'Cada uno conoce sus medidas, sin comparar con nadie.',
    calentamiento: 'Movilidad articular de pies a cabeza.',
    ejercicios: [
      'Medir la talla en parejas contra la pared, sin zapatos (8 min).',
      'El peso, en privado con el maestro: cada uno anota lo suyo (8 min).',
      'Hábitos de higiene en el deporte: manos, ropa, cambio de polera (8 min).',
    ],
    aula: 'Por qué crecemos distinto cada uno; qué nos ayuda a crecer sanos: comer, dormir, moverse, agua e higiene.',
    evaluacion: {
      hacer1: { que: 'Mide la talla de su pareja con cuidado', medicion: 'cotejo' },
      hacer2: { que: 'Aplica los hábitos de higiene después de la clase', medicion: 'niveles' },
      ser: { que: 'Respeta el cuerpo y los datos de los demás', medicion: 'cotejo' },
    },
    lluvia: 'Se mide en el aula igual, y la explicación va al principio.',
    pagina: {
      titulo: 'Mis medidas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota tus medidas.', 'Son tuyas: no hace falta mostrarlas.'],
          columnas: ['', 'Hoy', 'Fin de año'],
          filas: [
            ['Mi talla', '___ cm', '___ cm'],
            ['Mi peso', '___ kg', '___ kg'],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe 3 hábitos de higiene después de hacer deporte.'],
          rotulos: ['1.', '2.', '3.'],
          lineas: 3,
        },
      ],
      bitacora: 'Me lavé las manos y me cambié la polera: sí / no',
    },
  },
  {
    id: 'sa4-respiracion',
    tema: /respiraci/i,
    titulo: 'Respiración profunda en reposo y en actividad',
    reto: '¿Tu barriga se infla cuando respiras?',
    calentamiento: 'Caminata lenta respirando por la nariz; trote suave.',
    ejercicios: [
      'Respiración con la barriga, echados, con una mano sobre el ombligo (6 min).',
      'Contar respiraciones en un minuto: en reposo y después de correr (10 min).',
      'Juego de persecución y recuperación con 5 respiraciones profundas (8 min).',
    ],
    aula: 'El diafragma: el músculo que respira; el oxígeno es el combustible de los músculos.',
    evaluacion: {
      hacer1: { que: 'Respira con el diafragma', medicion: 'cotejo' },
      hacer2: { que: 'Cuenta sus respiraciones en reposo y en actividad', medicion: 'niveles' },
      ser: { que: 'Guarda silencio en el ejercicio de calma', medicion: 'cotejo' },
    },
    lluvia: 'Todo en el aula: la respiración se practica sentados.',
    pagina: {
      titulo: 'Mis respiraciones',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Cuenta cuántas veces respiras en un minuto.'],
          columnas: ['', 'Sentado', 'Después de correr', '3 min después'],
          filas: [['Respiraciones', '', '', '']],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibújate respirando con la barriga.'],
          cuadros: ['Tomo aire', 'Suelto el aire'],
        },
      ],
      bitacora: 'Respiraciones en reposo: ___',
    },
  },
  {
    id: 'sa4-energia',
    tema: /nutrici|energ[ií]a|alimenta/i,
    titulo: 'Nutrición y energía para jugar',
    reto: '¿Qué comiste hoy que te dé energía para jugar?',
    calentamiento:
      '«Los alimentos»: cada rincón es un grupo de alimentos; al silbato se corre al que nombra el maestro.',
    ejercicios: [
      'Circuito de juegos con carteles de alimentos en cada estación (16 min).',
      'Clasificar tarjetas de alimentos corriendo en relevos (8 min).',
    ],
    aula: 'Alimentos que dan energía (papa, quinua, maíz), que ayudan a crecer (huevo, tarwi, habas, queso) y que protegen (frutas y verduras).',
    evaluacion: {
      hacer1: { que: 'Completa el circuito', medicion: 'cotejo' },
      hacer2: { que: 'Clasifica bien los alimentos', medicion: 'niveles' },
      ser: { que: 'Comparte con respeto lo que come su familia', medicion: 'cotejo' },
    },
    lluvia: 'El relevo de tarjetas se hace en el pasillo y lo demás en el aula.',
    pagina: {
      titulo: 'Mi plato para jugar',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe 2 alimentos de tu casa en cada columna.'],
          columnas: ['Me dan energía', 'Me ayudan a crecer', 'Me protegen'],
          filas: [
            ['', '', ''],
            ['', '', ''],
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja y colorea tu plato antes de hacer deporte.'],
          cuadros: ['Mi plato'],
        },
      ],
      bitacora: 'Lo que comí antes de la clase: ___',
    },
  },
]

const G5 = [
  {
    id: 'sa5-hidratacion',
    tema: /^hidrataci/i,
    titulo: 'Hidratación en actividades largas',
    reto: '¿Cuánta agua pierdes en una clase?',
    calentamiento: 'Trote suave con pausa de agua a los 5 minutos.',
    ejercicios: [
      'Actividad continua de 15 minutos con pausas de agua cada 5 (15 min).',
      'Comparar cómo se sienten con y sin pausa de agua (4 min).',
      'Juego en equipos con puesto de agua (5 min).',
    ],
    aula: 'Por qué el agua es mejor que las bebidas azucaradas; cuánto tomar antes, durante y después.',
    evaluacion: {
      hacer1: { que: 'Completa la actividad con sus pausas', medicion: 'cotejo' },
      hacer2: { que: 'Explica cuándo y cuánto tomar agua', medicion: 'niveles' },
      ser: { que: 'Trae su botella de agua', medicion: 'cotejo' },
    },
    lluvia: 'Todo en el aula: la explicación y la página del cuadernillo.',
    pagina: {
      titulo: 'Agua o refresco',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Lee cada frase.', 'Marca V si es verdad o F si es falso.'],
          frases: [
            'Hay que esperar a tener sed para tomar agua.',
            'El agua es mejor que el refresco para hacer deporte.',
            'En la altura se pierde más agua al respirar.',
            'Después de hacer deporte hay que tomar agua.',
          ],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Escribe cuánta agua tomas en cada momento.'],
          columnas: ['Antes', 'Durante', 'Después'],
          filas: [['', '', '']],
        },
      ],
      bitacora: 'Vasos de agua en la clase: ___',
    },
  },
  {
    id: 'sa5-medidas',
    tema: /antropom|peso|talla/i,
    titulo: 'Peso, talla e higiene en el deporte',
    reto: 'Cada uno se compara sólo con sí mismo.',
    calentamiento: 'Movilidad articular de pies a cabeza.',
    ejercicios: [
      'Medir la talla en parejas contra la pared (8 min).',
      'El peso, en privado con el maestro (8 min).',
      'Higiene en el deporte: cuidado de los pies, ropa, aseo (8 min).',
    ],
    aula: 'Cada cuerpo crece a su ritmo; comparar mi medida de hoy con la del año pasado, no con la del compañero.',
    evaluacion: {
      hacer1: { que: 'Mide con cuidado a su pareja', medicion: 'cotejo' },
      hacer2: { que: 'Aplica la higiene después de la clase', medicion: 'niveles' },
      ser: { que: 'Respeta los datos de los demás', medicion: 'cotejo' },
    },
    lluvia: 'Se mide en el aula igual.',
    pagina: {
      titulo: 'Así crezco',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota tus medidas.', 'Son tuyas: no hace falta mostrarlas.'],
          columnas: ['', 'Hoy', 'Fin de año', '¿Cuánto crecí?'],
          filas: [['Mi talla', '___ cm', '___ cm', '___ cm']],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe cómo cuidas tus pies cuando haces deporte.'],
          lineas: 2,
        },
      ],
      bitacora: 'Hábitos de higiene que cumplí: ___',
    },
  },
  {
    id: 'sa5-respiracion',
    tema: /respiraci|estr[eé]s/i,
    titulo: 'Respiración para calmarse',
    reto: '¿Puedes bajar tu pulso sólo respirando?',
    calentamiento: 'Juego intenso de persecución de 3 minutos.',
    ejercicios: [
      'Pulso después del juego (4 min).',
      'Respiración 4-4: tomar aire en 4, soltar en 4, durante 3 minutos (8 min).',
      'Pulso otra vez: ¿bajó? (4 min).',
      'Respiración antes de una prueba: tiros libres con y sin respirar antes (8 min).',
    ],
    aula: 'Los nervios aceleran el corazón; respirar despacio le dice al cuerpo que se calme.',
    evaluacion: {
      hacer1: { que: 'Practica la respiración 4-4', medicion: 'cotejo' },
      hacer2: { que: 'Usa la respiración antes de una prueba', medicion: 'niveles' },
      ser: { que: 'Respeta el silencio del grupo', medicion: 'cotejo' },
    },
    lluvia: 'Todo en el aula: saltos en el sitio para subir el pulso y luego respiración.',
    pagina: {
      titulo: 'Mi pulso y mi calma',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Tómate el pulso 15 segundos y multiplícalo por 4.'],
          columnas: ['', 'Después de jugar', 'Después de respirar'],
          filas: [['Mi pulso', '', '']],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe cuándo puedes usar esta respiración.'],
          lineas: 2,
        },
      ],
      bitacora: 'Mi pulso bajó de ___ a ___',
    },
  },
  {
    id: 'sa5-balance',
    tema: /balance|energ|nutrici/i,
    titulo: 'La energía que como y la que gasto',
    reto: '¿Qué juego gasta más energía?',
    calentamiento: 'Actividades de distinta intensidad: caminar, trotar, correr.',
    ejercicios: [
      'Tres juegos de distinta intensidad, con pulso al final de cada uno (18 min).',
      'Relevo de tarjetas de alimentos locales (6 min).',
    ],
    aula: 'Los alimentos son la energía del cuerpo; más movimiento, más energía; alimentos locales que rinden (quinua, maíz, papa, tarwi).',
    evaluacion: {
      hacer1: { que: 'Participa en los tres juegos', medicion: 'cotejo' },
      hacer2: { que: 'Relaciona intensidad con pulso', medicion: 'niveles' },
      ser: { que: 'Valora los alimentos de su región', medicion: 'cotejo' },
    },
    lluvia: 'Juegos de distinta intensidad en el pasillo y lo demás en el aula.',
    pagina: {
      titulo: 'Energía que gasto',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: [
            'Anota tu pulso al final de cada juego.',
            'Marca el que gastó más energía.',
          ],
          columnas: ['Juego', 'Mi pulso', '¿Gastó mucha energía?'],
          filas: [
            ['Caminar', '', ''],
            ['Trotar', '', ''],
            ['Correr', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe 3 alimentos de tu región que dan energía.'],
          lineas: 2,
        },
      ],
      bitacora: 'Mi pulso más alto: ___',
    },
  },
]

const G6 = [
  {
    id: 'sa6-alimentacion',
    tema: /alimentaci|antropom|peso|talla/i,
    titulo: 'Alimentación saludable, peso, talla e higiene',
    reto: 'Arma el mejor desayuno para un día de deporte.',
    calentamiento: 'Movilidad articular y trote suave.',
    ejercicios: [
      'Talla en parejas; peso en privado con el maestro (10 min).',
      'Circuito de capacidades con estaciones de higiene al final (14 min).',
    ],
    aula: 'Grupos de alimentos y su función; el desayuno antes del deporte; higiene deportiva.',
    evaluacion: {
      hacer1: { que: 'Completa el circuito', medicion: 'cotejo' },
      hacer2: { que: 'Arma un desayuno equilibrado', medicion: 'niveles' },
      ser: { que: 'Respeta los datos de los demás', medicion: 'cotejo' },
    },
    lluvia: 'Todo en el aula: la medición y la explicación.',
    pagina: {
      titulo: 'Mi desayuno de deportista',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Arma tu desayuno con alimentos de tu casa.'],
          columnas: ['Energía', 'Crecer', 'Proteger', 'Líquido'],
          filas: [['', '', '', '']],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Anota tus medidas. Son tuyas.'],
          columnas: ['', 'Hoy', 'Fin de año'],
          filas: [['Mi talla', '___ cm', '___ cm']],
        },
      ],
      bitacora: 'Desayuné antes de la clase: sí / no',
    },
  },
  {
    id: 'sa6-termo',
    tema: /termorregul|^hidrataci/i,
    titulo: 'Hidratación y temperatura del cuerpo',
    reto: '¿Por qué sudamos?',
    calentamiento: 'Trote y juegos con pausa de agua.',
    ejercicios: [
      'Actividad intensa de 10 minutos (10 min).',
      'Observar el sudor, el color de la cara y la sed (4 min).',
      'Pausa de agua y recuperación a la sombra (10 min).',
    ],
    aula: 'El sudor enfría el cuerpo; sin agua no hay sudor; sol fuerte de la altura: gorra y agua.',
    evaluacion: {
      hacer1: { que: 'Se hidrata antes, durante y después', medicion: 'cotejo' },
      hacer2: { que: 'Explica para qué sirve el sudor', medicion: 'niveles' },
      ser: { que: 'Cuida a un compañero acalorado', medicion: 'cotejo' },
    },
    lluvia: 'Todo en el aula.',
    pagina: {
      titulo: 'El sudor me enfría',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja lo que pasa en tu cuerpo.'],
          cuadros: ['1. Corro y me caliento', '2. Sudo', '3. Me enfrío y tomo agua'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe cómo te cuidas del sol en la cancha.'],
          lineas: 2,
        },
      ],
      bitacora: 'Vasos de agua en la clase: ___',
    },
  },
  {
    id: 'sa6-respiracion',
    tema: /fisiolog|respiraci/i,
    titulo: 'La respiración en el esfuerzo',
    reto: '¿Cuántas veces respiras en reposo y corriendo?',
    calentamiento: 'Trote suave respirando por la nariz.',
    ejercicios: [
      'Contar respiraciones y pulso en reposo (4 min).',
      'Esfuerzo de 3 minutos y contar otra vez (8 min).',
      'Respiración diafragmática para recuperar (6 min).',
      'Contar a los 3 minutos (6 min).',
    ],
    aula: 'El camino del oxígeno: nariz, pulmones, sangre, músculos; por qué respiramos más rápido al correr.',
    evaluacion: {
      hacer1: { que: 'Mide respiraciones y pulso', medicion: 'cotejo' },
      hacer2: { que: 'Explica por qué cambian con el esfuerzo', medicion: 'niveles' },
      ser: { que: 'Trabaja con orden en parejas', medicion: 'cotejo' },
    },
    lluvia: 'Saltos en el sitio para el esfuerzo y lo demás en el aula.',
    pagina: {
      titulo: 'El camino del oxígeno',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota tus datos.'],
          columnas: ['', 'Reposo', 'Al terminar', '3 min después'],
          filas: [
            ['Respiraciones', '', '', ''],
            ['Pulso', '', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe en orden el camino del aire en tu cuerpo.'],
          lineas: 2,
        },
      ],
      bitacora: 'Respiraciones al terminar: ___',
    },
  },
  {
    id: 'sa6-metabolismo',
    tema: /metabolismo|energ/i,
    titulo: 'Metabolismo y energía para el deporte',
    reto: '¿De dónde sacan energía tus músculos en una carrera larga?',
    calentamiento: 'Trote suave y movilidad.',
    ejercicios: [
      'Esfuerzo corto e intenso: 4 carreras de 20 m (8 min).',
      'Esfuerzo largo y suave: 8 minutos de trote (12 min).',
      'Comparar cómo se sintieron (4 min).',
    ],
    aula: 'Los alimentos se transforman en energía; esfuerzos cortos y largos; comer bien para rendir, no para adelgazar.',
    evaluacion: {
      hacer1: { que: 'Completa los dos tipos de esfuerzo', medicion: 'cotejo' },
      hacer2: { que: 'Diferencia esfuerzo corto y largo', medicion: 'niveles' },
      ser: { que: 'Habla con respeto del cuerpo de los demás', medicion: 'cotejo' },
    },
    lluvia: 'Todo en el aula.',
    pagina: {
      titulo: 'Esfuerzo corto y largo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa el cuadro con tus palabras.'],
          columnas: ['', 'Corto e intenso', 'Largo y suave'],
          filas: [
            ['Un ejemplo', '', ''],
            ['Cómo me sentí', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué alimento te ayuda en una carrera larga.'],
          lineas: 2,
        },
      ],
      bitacora: 'Minutos de trote suave: ___',
    },
  },
]

export const GUIAS_SALUD = { 4: G4, 5: G5, 6: G6 }
