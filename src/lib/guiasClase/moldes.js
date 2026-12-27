/**
 * Cómo se reparten los 80 minutos de una clase (2 períodos de 40), por familia.
 *
 * POR QUÉ POR FAMILIA. El usuario pidió 65 % cancha y 35 % aula de promedio,
 * pero decidió (24-09-2026) que cada familia tenga el suyo: un deporte se
 * aprende jugando (70/30), la salud necesita medir y explicar (50/50) y el
 * ajedrez es de tablero (30/70). Forzar el 65/35 en el ajedrez obligaba a
 * fingir que es deporte de cancha.
 *
 * Cada tramo: minutos, qué se hace, dónde y —si lo tiene— el campo de la guía
 * que lo describe (calentamiento, ejercicios, juego, partidas). La guía del
 * maestro imprime esos campos con los minutos de su tramo.
 */
export const MOLDES = {
  // Voleibol, fútbol, baloncesto, atletismo, gimnasia…: 56 cancha · 24 aula.
  deportes: [
    { min: 3, parte: 'Saludo, asistencia (QR) y reto del día', donde: 'patio' },
    { min: 10, parte: 'Calentamiento', donde: 'cancha', campo: 'calentamiento' },
    { min: 32, parte: 'Ejercicios en progresión', donde: 'cancha', campo: 'ejercicios' },
    { min: 11, parte: 'Juego aplicado', donde: 'cancha', campo: 'juego' },
    { min: 3, parte: 'Vuelta a la calma y pulso', donde: 'cancha' },
    { min: 17, parte: 'Cuadernillo: página de la clase', donde: 'aula' },
    { min: 4, parte: 'Cierre: ¿qué aprendí? · ¿cómo me porté?', donde: 'aula' },
  ],
  // Ajedrez: 27 cancha · 53 aula. La cancha no sobra: mover el cuerpo como
  // se mueve la pieza es como mejor se aprende el movimiento a los 9 años.
  ajedrez: [
    { min: 3, parte: 'Saludo, asistencia (QR) y reto del día', donde: 'patio' },
    { min: 10, parte: 'Activación en la cancha', donde: 'cancha', campo: 'calentamiento' },
    { min: 14, parte: 'Ajedrez viviente', donde: 'cancha', campo: 'juego' },
    {
      min: 18,
      parte: 'En el tablero: explicación y ejercicios',
      donde: 'aula',
      campo: 'ejercicios',
    },
    { min: 20, parte: 'Partidas en parejas', donde: 'aula', campo: 'partidas' },
    { min: 11, parte: 'Cuadernillo: página de la clase', donde: 'aula' },
    { min: 4, parte: 'Cierre: ¿qué aprendí? · ¿cómo me porté?', donde: 'aula' },
  ],
  // Salud (nutrición, hidratación, respiración, peso y talla): 40 · 40.
  salud: [
    { min: 3, parte: 'Saludo, asistencia (QR) y reto del día', donde: 'patio' },
    { min: 10, parte: 'Calentamiento', donde: 'cancha', campo: 'calentamiento' },
    { min: 24, parte: 'Práctica y mediciones', donde: 'cancha', campo: 'ejercicios' },
    { min: 3, parte: 'Vuelta a la calma y pulso', donde: 'cancha' },
    { min: 18, parte: 'En el aula: lo que el cuerpo necesita', donde: 'aula', campo: 'aula' },
    { min: 18, parte: 'Cuadernillo: página de la clase', donde: 'aula' },
    { min: 4, parte: 'Cierre: ¿qué aprendí? · ¿cómo me porté?', donde: 'aula' },
  ],
  // Matemática (10-10-2026): todo en el aula. El juego también se juega en el
  // aula: es donde el número se manipula, no sólo se escucha.
  matematica: [
    { min: 3, parte: 'Saludo, asistencia (QR) y reto del día', donde: 'aula' },
    { min: 8, parte: 'Activación: cálculo mental', donde: 'aula', campo: 'calentamiento' },
    { min: 15, parte: 'Explicación con material concreto', donde: 'aula', campo: 'explicacion' },
    { min: 20, parte: 'Ejercicios guiados', donde: 'aula', campo: 'ejercicios' },
    { min: 12, parte: 'Juego matemático', donde: 'aula', campo: 'juego' },
    { min: 18, parte: 'Cuadernillo: página de la clase', donde: 'aula' },
    { min: 4, parte: 'Cierre: ¿qué aprendí? · ¿cómo me porté?', donde: 'aula' },
  ],
  // Comunicación y Lenguajes (27-12-2026): leer un texto modelo, practicar y
  // producir uno propio. Todo en el aula, como Matemática.
  lenguaje: [
    { min: 3, parte: 'Saludo, asistencia (QR) y reto del día', donde: 'aula' },
    { min: 8, parte: 'Activación: juego de palabras', donde: 'aula', campo: 'calentamiento' },
    {
      min: 15,
      parte: 'Lectura y explicación del texto modelo',
      donde: 'aula',
      campo: 'explicacion',
    },
    { min: 20, parte: 'Ejercicios guiados', donde: 'aula', campo: 'ejercicios' },
    { min: 12, parte: 'Juego de lenguaje', donde: 'aula', campo: 'juego' },
    { min: 18, parte: 'Cuadernillo: página de la clase', donde: 'aula' },
    { min: 4, parte: 'Cierre: ¿qué aprendí? · ¿cómo me porté?', donde: 'aula' },
  ],
  // Ciencias Naturales (27-12-2026): se predice antes de explicar y se observa
  // o experimenta con materiales del aula.
  ciencias: [
    { min: 3, parte: 'Saludo, asistencia (QR) y reto del día', donde: 'aula' },
    { min: 8, parte: 'Activación: pregunta y predicción', donde: 'aula', campo: 'calentamiento' },
    { min: 15, parte: 'Explicación del fenómeno', donde: 'aula', campo: 'explicacion' },
    {
      min: 20,
      parte: 'Ejercicios guiados: observación o experimento',
      donde: 'aula',
      campo: 'ejercicios',
    },
    { min: 12, parte: 'Juego de ciencias', donde: 'aula', campo: 'juego' },
    { min: 18, parte: 'Cuadernillo: página de la clase', donde: 'aula' },
    { min: 4, parte: 'Cierre: ¿qué aprendí? · ¿cómo me porté?', donde: 'aula' },
  ],
  // Ciencias Sociales (27-12-2026): se parte de una pregunta y se trabaja con
  // mapa, línea de tiempo o fuente antes del juego.
  sociales: [
    { min: 3, parte: 'Saludo, asistencia (QR) y reto del día', donde: 'aula' },
    { min: 8, parte: 'Activación: pregunta disparadora', donde: 'aula', campo: 'calentamiento' },
    { min: 15, parte: 'Explicación del tema', donde: 'aula', campo: 'explicacion' },
    {
      min: 20,
      parte: 'Ejercicios guiados: mapa, línea de tiempo o fuente',
      donde: 'aula',
      campo: 'ejercicios',
    },
    { min: 12, parte: 'Juego de sociales', donde: 'aula', campo: 'juego' },
    { min: 18, parte: 'Cuadernillo: página de la clase', donde: 'aula' },
    { min: 4, parte: 'Cierre: ¿qué aprendí? · ¿cómo me porté?', donde: 'aula' },
  ],
}

/**
 * Minutos de actividad física y de aula de un molde. El saludo del patio cuenta
 * como aula: es pasar lista, no moverse.
 */
export function repartoDe(molde) {
  const cancha = molde.filter((t) => t.donde === 'cancha').reduce((s, t) => s + t.min, 0)
  const total = molde.reduce((s, t) => s + t.min, 0)
  return { cancha, aula: total - cancha }
}
