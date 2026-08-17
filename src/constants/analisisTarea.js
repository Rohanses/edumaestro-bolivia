// ─────────────────────────────────────────────────────────────────────────────
// ANÁLISIS DE TAREA POR PASOS — EDUCACIÓN ESPECIAL, MODALIDAD DIRECTA
//
// Partir una rutina en pasos observables y registrar QUÉ APOYO necesita en cada
// uno. Acompaña a la evaluación cualitativa (N.A.O./A.O.C.A./A.O.S.A.): es el
// instrumento que sustenta un A.O.C.A., porque muestra en qué paso concreto
// está la ayuda y permite planificar su retirada gradual.
//
// Fuentes:
//  • Guía Curricular para la Atención Educativa a Estudiantes con Discapacidad
//    Intelectual (R.M. 1040/2022) — encadenamiento y jerarquía de apoyos.
//  • R.M. 0186/2024 — evaluación cualitativa de Modalidad Directa.
//
// La escala de apoyos NO se define aquí: es la misma de la evaluación
// (`ESCALA_APOYOS`). Un paso y un criterio se leen con la misma regla o el
// documento se contradice a sí mismo.
// ─────────────────────────────────────────────────────────────────────────────

/**
 * Una rutina desglosada en menos de tres pasos no está desglosando nada: no
 * deja ver en qué punto aparece la dificultad, que es para lo que sirve el
 * instrumento. No bloquea —hay rutinas cortas—, sólo avisa.
 */
export const MIN_PASOS_TAREA = 3

/**
 * Primeras palabras que delatan un paso NO observable. El análisis de tarea
 * registra lo que se ve hacer: «comprende la consigna» no se observa, «señala
 * la imagen que le piden» sí.
 *
 * Se comparan como PRIMERA palabra del paso, sin tildes y en minúscula. No
 * entran «reconoce» ni «identifica»: se demuestran señalando o eligiendo, y son
 * pasos legítimos de una cadena.
 */
export const VERBOS_NO_OBSERVABLES = [
  'comprende',
  'comprender',
  'entiende',
  'entender',
  'conoce',
  'conocer',
  'sabe',
  'saber',
  'aprecia',
  'apreciar',
  'valora',
  'valorar',
  'interioriza',
  'interiorizar',
  'reflexiona',
  'reflexionar',
  'asimila',
  'asimilar',
  'aprende',
  'aprender',
  'concientiza',
  'sensibiliza',
  'disfruta',
  'disfrutar',
  'piensa',
  'pensar',
  'imagina',
  'imaginar',
  'recuerda',
  'desarrolla',
  'desarrollar',
  'fortalece',
  'fortalecer',
  'mejora',
  'mejorar',
  'logra',
  'lograr',
]

/**
 * Rutinas de la vida diaria ya desglosadas, para empezar con un clic y ajustar.
 *
 * Corresponden a habilidades de la línea de base funcional (`habilidad`, que
 * las enlaza con `HABILIDADES_LINEA_BASE`): lo que se observó al inicio es lo
 * que después se desglosa paso a paso. Son un punto de partida, no un formato
 * oficial — cada estudiante y cada Centro ajustan la cadena.
 */
export const RUTINAS_SUGERIDAS = [
  {
    habilidad: 'lavado_manos',
    tarea: 'Lavado de manos',
    pasos: [
      'Se acerca al lavamanos',
      'Abre la llave',
      'Se moja las manos',
      'Toma el jabón',
      'Frota palmas, dorso y entre los dedos',
      'Enjuaga hasta quitar el jabón',
      'Cierra la llave',
      'Se seca las manos con la toalla',
      'Deja la toalla en su lugar',
    ],
  },
  {
    habilidad: 'higiene_bucal',
    tarea: 'Cepillado de dientes',
    pasos: [
      'Toma su cepillo y la pasta dental',
      'Moja el cepillo',
      'Coloca una porción de pasta del tamaño de una arveja',
      'Cepilla los dientes de arriba',
      'Cepilla los dientes de abajo',
      'Escupe la pasta en el lavamanos',
      'Enjuaga la boca con agua',
      'Enjuaga el cepillo',
      'Guarda el cepillo y la pasta en su lugar',
    ],
  },
  {
    habilidad: 'vestido',
    tarea: 'Ponerse la chompa',
    pasos: [
      'Reconoce el derecho y el revés de la chompa',
      'Sostiene la chompa por el borde inferior',
      'Introduce la cabeza por el cuello',
      'Introduce un brazo por la manga',
      'Introduce el otro brazo por la manga',
      'Baja la chompa hasta la cintura',
      'Acomoda el cuello y las mangas',
    ],
  },
  {
    habilidad: 'alimentacion',
    tarea: 'Servirse y comer el refrigerio',
    pasos: [
      'Se lava las manos antes de comer',
      'Lleva su plato a la mesa sin derramar',
      'Se sienta con la espalda apoyada',
      'Toma la cuchara con la mano que usa',
      'Lleva el alimento a la boca',
      'Mastica con la boca cerrada',
      'Bebe agua del vaso',
      'Se limpia la boca con la servilleta',
      'Lleva su plato al lugar indicado',
    ],
  },
]
