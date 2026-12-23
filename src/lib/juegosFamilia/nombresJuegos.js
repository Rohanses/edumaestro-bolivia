/**
 * El nombre de cada juego por aprendizaje. Vive aparte de los generadores para
 * que la escalera, el informe y el inicio no tengan que bajar todos los juegos
 * de todos los grados sólo para saber cómo se llama uno (22-12-2026).
 */

export const JUEGOS_456 = {
  'mat-4-n-f0': 'La tienda de billetes',
  'mat-4-n-f1': 'Fracciones por fracciones',
  'mat-4-g-f0': 'Detective de figuras',
  'mat-4-g-f1': '¿Cuánto mide, cuánto pesa?',
  'mat-4-e-f0': 'Descubre la regla',
  'mat-4-e-f1': 'Tablas del mercado',
  'mat-5-n-f0': '¿Qué va primero?',
  'mat-5-n-f1': 'Tiras que se juntan',
  'mat-5-g-f0': 'Ángulos y rectas',
  'mat-5-g-f1': 'Convierte medidas',
  'mat-5-e-f0': 'Patrones que crecen',
  'mat-5-e-f1': 'La feria en barras',
  'mat-6-n-f0': 'Compras en el mercado',
  'mat-6-n-f1': 'El termómetro',
  'mat-6-g-f0': 'Cuadrículas',
  'mat-6-g-f1': 'Cambia de unidad',
  'mat-6-e-f0': 'El lugar que quieras',
  'mat-6-e-f1': 'La torta de datos',
}

export const JUEGOS_MAS = {
  'mat-1-n-f1': 'Suma y quita',
  'mat-1-g-f0': 'Las figuras de mi casa',
  'mat-1-g-f1': '¿Cuál es más?',
  'mat-1-e-f0': 'Sigue el patrón',
  'mat-1-e-f1': 'Cuenta los dibujos',
  'mat-2-n-f1': 'Grupos y repartos',
  'mat-2-g-f0': 'Lados, esquinas y caras',
  'mat-2-g-f1': 'Mide con la regla',
  'mat-2-e-f1': 'Tablas y pictogramas',
  'cyl-1-co-f0': 'Escucha y haz',
  'cyl-1-cl-f0': 'Lee y responde',
  'cyl-1-go-f0': 'Mayúscula y punto',
  'cyl-2-co-f0': 'Escucha el relato',
  'cyl-2-go-f0': 'Comas y signos',
  'cyl-4-co-f0': 'Escucha y siente',
  'cyl-4-cl-f0': 'Lee, piensa y opina',
  'cyl-4-go-f0': 'Tildes y concordancia',
  'cyl-5-co-f0': '¿Hecho u opinión?',
  'cyl-5-cl-f0': 'Lee y relaciona',
  'cyl-5-go-f0': 'Palabras y acentos',
  'cyl-6-co-f0': '¿Qué quiere el mensaje?',
  'cyl-6-cl-f0': 'Analiza el texto',
  'cyl-6-go-f0': 'Escribe sin errores',
}

// Qué juego tiene cada aprendizaje fundamental. Los que no están aquí se
// trabajan con la actividad en casa (parada «en casa» del camino).
export const JUEGOS = {
  ...JUEGOS_456,
  ...JUEGOS_MAS,
  'mat-1-n-f0': 'Elige la respuesta',
  'mat-2-n-f0': 'Elige la respuesta',
  'mat-2-e-f0': 'Completa la serie',
  'cyl-2-cl-f0': 'Lee y responde',
  'mat-3-n-f0': {
    N: 'El maple de huevos',
    P: 'Los saltos de la rana',
    L: 'Multiplica como experto',
  },
  'mat-3-n-f1': 'Fracciones con tiras',
  'mat-3-g-f0': 'Figuras y cuerpos',
  'mat-3-g-f1': 'Mide con la regla',
  'mat-3-e-f0': 'Completa la serie',
  'mat-3-e-f1': 'Lee el gráfico',
  'cyl-3-co-f0': 'Escucha y responde',
  'cyl-3-cl-f0': 'Lee y responde',
  'cyl-3-go-f0': 'Escribe bien',
}
export const nombreJuego = (id, nivel) => {
  const j = JUEGOS[id]
  return typeof j === 'string' ? j : (j?.[nivel] ?? null)
}
