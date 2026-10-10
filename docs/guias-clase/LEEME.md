# Guías de clase y cuadernillo del estudiante

Del PDC mensual sale, para cada clase de 80 minutos (2 períodos de 40), una **guía del maestro**
y una **página del cuadernillo** del estudiante. Se descargan desde el Cuaderno pedagógico.

**Cobertura:** Educación Física de Primaria, 4° a 6°. Los 138 temas del catálogo de esos grados
tienen familia, y lo vigila `src/lib/guiasClase/guiasClase.test.js`.

**Matemática de Primaria 4°, 1.er trimestre** (10-10-2026, `matematica.js`): 8 guías de aula
(números de 4 y 5 cifras, suma, resta, combinadas, polígonos y cuerpos). Los temas del 2.º y 3.º
trimestre quedan sin guía a propósito, y lo vigila `matematica.test.js`. La familia lleva
`lugar: 'aula'` (lo que se califica no es «en la cancha»), `rotulos` (cálculo mental en vez de
calentamiento; «Si falta tiempo» en vez de «Si llueve»), `deporte: false` (no entra en «Armar mi
trimestre») y una `clave` por guía con las respuestas de la página.

| Trimestre | Familias | Archivo |
|---|---|---|
| 1.º | Salud · Capacidades físicas · Gimnasia · Juegos | `salud.js`, `capacidadesJuegos.js`, `gimnasia.js` |
| 2.º | Atletismo · Voleibol · Baloncesto | `atletismo.js`, `voleibol.js`, `baloncesto.js` |
| 3.º | Fútbol · Ajedrez · Tenis de mesa · Balonmano · Feria | `futbol.js`, `ajedrez.js`, `tenisMesa.js`, `balonmanoFeria.js` |

## Decisiones del usuario (24-09-2026)

- **Reparto cancha / aula por familia**, 65/35 de promedio (`moldes.js`): deportes 56/24,
  salud cerca de 40/40, ajedrez 24/56.
- **Consignas del estudiante simples**: frases cortas, un paso por línea, de tú (un test las
  limita a 75 caracteres).
- **Metas editables por curso**: la guía da el punto de partida («ajústala a tu curso»).
- **Cuadernillo con QR sólo en la portada**: el interior es igual para todos y se fotocopia.
- **Registro aparte**, que a fin de mes se promedia a las casillas del registro oficial
  (pendiente: fase 4).

## Cuidados que no se negocian

- Peso y talla en privado, sin ranking ni categorías (`salud.js`).
- En resistencia y en la evaluación física, cada estudiante se compara consigo mismo: los
  baremos son de nivel del mar (`atletismo.js`, `capacidadesJuegos.js`).
- Cabeceo con balón liviano; rodamientos sobre colchoneta; formaciones sólo con apoyos bajos.
- Las posiciones de ajedrez se comprobaron con un motor de reglas.

## Agregar una familia

1. Un archivo con `FAMILIA_X` (área, grados, regex de temas, molde) y `GUIAS_X` por grado. Una
   familia de aula necesita además su molde, su glosario (`cartillas/glosario.js`), su escena
   (`cartillas/dibujos.js`) y su entrada en `enCancha.js` con `aula: true`.
2. Registrarla en `FAMILIAS` de `index.js`; el orden importa cuando dos regex casan.
3. Añadir sus temas reales del catálogo al test de cobertura.
