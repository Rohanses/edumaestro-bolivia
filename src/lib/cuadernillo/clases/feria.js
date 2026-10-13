/**
 * La página ilustrada de la feria deportiva de cierre (ver ../paginaClase.js).
 * La guía es la misma en 4°, 5° y 6° salvo los deportes de las estaciones
 * (`feria(grado, deportes)` en guiasClase/balonmanoFeria.js), y aquí igual:
 * una sola página con la línea de las estaciones de cada grado.
 */
const feria = (deportes) => ({
  concepto:
    'La feria deportiva cierra el año. Mi grupo enseña a otros lo que aprendimos y yo paso por las estaciones de todos los deportes.',
  claves: ['enseño lo que sé', 'paso por todas', 'animo a los demás', 'juego con alegría'],
  pasos: [
    {
      titulo: 'Preparo mi estación',
      texto: 'Con mi grupo ordenamos el material y ensayamos lo que vamos a mostrar.',
      dibujo: {
        pose: 'agachado',
        x: 0.4,
        objetos: [
          { tipo: 'cono', x: 0.68 },
          { tipo: 'cono', x: 0.86 },
          { tipo: 'futbol', x: 0.12 },
        ],
      },
    },
    {
      titulo: 'Enseño y demuestro',
      texto: 'Muestro el ejercicio y ayudo a los que llegan a mi estación.',
      dibujo: {
        personas: [
          { pose: 'pasePecho', x: 0.16, pelo: 'largo' },
          { pose: 'recibir', x: 0.86, espejo: true, escala: 0.85 },
        ],
        balon: { tipo: 'balon', x: 0.52, y: 0.45 },
        flecha: { desde: [0.36, 0.2], hasta: [0.68, 0.25] },
      },
    },
    {
      titulo: 'Festejo con todos',
      texto: 'Paso por las estaciones y festejo con mi curso y las familias.',
      dibujo: {
        personas: [
          { pose: 'festejar', x: 0.3 },
          { pose: 'brazosArriba', x: 0.66, pelo: 'largo' },
        ],
        objetos: [{ tipo: 'bandera', x: 0.88 }],
      },
    },
  ],
  cancha: [
    'Hacemos el calentamiento que dirige mi curso.',
    `Paso por las estaciones: ${deportes}.`,
    'Mi grupo dirige su estación y ayuda a los visitantes.',
    'Jugamos juntos con la escuela o con las familias.',
  ],
  juego: '«Juego de integración»: toda la escuela o las familias juegan juntas. Ganamos si nadie se queda fuera.',
  casa: {
    texto:
      'Enseña a tu familia un ejercicio del deporte que más te gustó este año. Practíquenlo juntos 10 minutos.',
    pregunta: '¿Qué aprendiste mejor este año en Educación Física?',
  },
  registro: {
    ser: 'Conviví con todos con alegría.',
    saber: 'Puedo enseñar el ejercicio de mi estación.',
    hacer: 'Dirigí o demostré mi estación',
  },
})

export default {
  'fe4-feria': feria('fútbol de salón, balonmano y ajedrez'),
  'fe5-feria': feria('fútbol, tenis de mesa y ajedrez'),
  'fe6-feria': feria('fútbol, tenis de mesa y ajedrez'),
}
