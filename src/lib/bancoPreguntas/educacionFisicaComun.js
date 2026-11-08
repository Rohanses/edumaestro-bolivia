/**
 * Lo que comparten los bancos de Educación Física 4.°, 5.° y 6.° de Primaria
 * (pedido del dueño, 08-11-2026: «para educación física de 4.° a 6.° de
 * primaria… apóyate de las imágenes que ya tenemos y crea más si lo necesitas»).
 *
 * DE DÓNDE SALEN. Las preguntas siguen lo que enseñan las guías de clase de EF
 * (lib/guiasClase) y las clases ilustradas del cuadernillo
 * (lib/cuadernillo/clases): el mismo vocabulario («la tabla», «manos en W»,
 * «pie, el mismo pie, el otro pie»), para que la prueba pregunte lo que el
 * estudiante vio en la cancha y en su cuadernillo. Son del SABER (RM 0001/2026,
 * Art. 29: Saber 45): reglas, fundamentos, salud y por qué se hace cada cosa.
 * El HACER se evalúa en la cancha con las listas de cotejo, no aquí.
 *
 * LOS DIBUJOS. Una pregunta puede llevar `d`, el dibujo que se imprime a su
 * lado en el cuestionario (ver lib/dibujoPregunta.js):
 *  · 'vo4-saque/2' — el paso 2 de la clase ilustrada vo4-saque, el mismo dibujo
 *    de libro de colorear del cuadernillo, en blanco y negro para fotocopiar.
 *  · { tablero: {…} } — un tablero de ajedrez hecho para la pregunta, sin la
 *    flecha que delataría la respuesta.
 * Con dibujo, el enunciado dice «Mira el dibujo» para que el estudiante sepa
 * que la respuesta está ahí.
 *
 * LOS DEPORTES. Un contenido del PDC se reconoce por sus palabras, como en
 * Matemática 4.°, pero en EF muchas se repiten entre deportes: el «saque» es de
 * vóley y de tenis de mesa, el «pase» de casi todos. `deporte` evita la mezcla:
 * si el contenido nombra otro deporte y no éste, el tema no entra (ver
 * bancoPreguntas/index.js). Si no nombra ninguno, entran todos los que casan.
 */
export const DEPORTE = {
  voley: /vole[iy]|voleo|mini vole/,
  basquet: /baloncesto|basquet/,
  futbol: /futbol/,
  atletismo: /atletismo/,
  balonmano: /balonmano|handball/,
  ajedrez: /ajedrez/,
  tenis: /tenis de mesa|ping ?pong/,
  gimnasia: /gimnasi/,
}
