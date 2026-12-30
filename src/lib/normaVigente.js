// La norma vigente de Educación Regular, en un solo lugar (revisión del
// 30-12-2026, dueño «Las cuatro»). Los PDC, el Cuaderno, el POA y los informes
// la citan en ~60 textos que ve el maestro; antes cada uno la escribía a mano y,
// cuando salga la resolución de 2027, había que encontrarlos uno por uno.
//
// CUANDO SALGA LA NUEVA RM: cambia `rm`, `rmLarga` y `gestion` aquí y revisa
// los artículos que acompañan cada cita (busca `NORMA.rm`): el número de un
// artículo puede cambiar de una resolución a otra, y lo que dice también
// (ponderación, Decidir, fortalecimiento…). Los textos que explican por qué el
// código es así (comentarios, pruebas) siguen nombrando la RM 0001/2026 a
// propósito: dicen de dónde salió cada regla.
// Sin importar supabase: así lo prueba vitest en Node 20 (ver CLAUDE.md).

export const NORMA = {
  /** Como se cita en el texto corrido: «RM 0001/2026, Art. 29». */
  rm: 'RM 0001/2026',
  /** Como va en un título o en la portada: «RM N° 0001/2026». */
  rmLarga: 'RM N° 0001/2026',
  /** La gestión que regula. */
  gestion: 2026,
}
