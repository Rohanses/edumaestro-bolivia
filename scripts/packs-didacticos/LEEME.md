# Hojas de los Packs didácticos

Cada pack se baja como un solo PDF: la **guía para la maestra** y después las hojas.
Salen de aquí, no se dibujan a mano.

```sh
scripts/packs-didacticos/armar.sh
```

Deja `public/packs/pdf/<pack>.pdf` y las miniaturas `public/packs/hojas/<pack>-<n>.jpg`
(la 1 es la guía). La app muestra esas miniaturas en «Hojas para imprimir».

## Por qué están hechas así

- **Blanco y negro, trazo grueso.** Casi todas las maestras fotocopian. Las ilustraciones 3D
  en color salían como manchas grises; los dibujos de línea (`img/linea/`) aguantan la
  fotocopia y los niños los pintan. El color del aguayo queda para la pantalla.
- **Letra Andika**, hecha para quien empieza a leer. Se carga de Google Fonts al armar el
  PDF y queda incrustada: sin internet el PDF sale con otra letra y otro largo.
- **La guía sale de `src/lib/packsDidacticos.js`** (vía `guias.json`), para que la guía
  impresa y la pantalla digan lo mismo. Si cambias un momento o un grupo, vuelve a armar.
- **Tablero de la llamita en línea recta.** En Siegler y Ramani (2008) el tablero circular
  no dio el mismo avance: no lo conviertas en espiral.

## Archivos

- `generar.py`: estilo común (`CSS`, `pagina`, `doc`, `registro`) y packs 2 a 4.
- `etapa2.py`: packs 5 (La carrera de la llamita) y 6 (Charla de números).
- `pack1.py`: La tiendita del curso (rehecha desde las hojas originales del dueño).
- `guias.py`: la guía de la primera página de cada pack.
- `img/linea/`: dibujos para colorear (también en el banco de imágenes del proyecto).

Si una hoja nueva no cabe, se corta abajo sin avisar: mira siempre la vista previa
(`pdftoppm -r 40 -png pdf/<hoja>.pdf previa`) antes de subirla.
