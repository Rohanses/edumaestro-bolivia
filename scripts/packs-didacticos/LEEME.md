# Hojas de los Packs didácticos

Cada pack se baja como un solo PDF: la **guía para la maestra** y después las hojas.
Salen de aquí, no se dibujan a mano.

```sh
scripts/packs-didacticos/armar.sh
```

Deja cada pack en dos versiones con el mismo contenido: `public/packs/pdf/<pack>.pdf` (blanco y
negro, para colorear) y `public/packs/pdf/<pack>-color.pdf` (a colores), con sus miniaturas en
`public/packs/hojas/` y `public/packs/hojas-color/` (`<pack>-<n>.jpg`, la 1 es la guía). La
maestra elige la versión en la app; un solo pago sirve para las dos.

## Por qué están hechas así

- **Dos versiones, un solo dibujo.** La de colores no usa otras ilustraciones: `colorear.py`
  pinta cada zona cerrada de los dibujos de línea (`img/color/`), así las dos versiones muestran
  lo mismo. Las caras se reconocen por los ojos y la boca (manchas chicas dentro de la zona);
  si un dibujo nuevo sale con una cara de color, agrégalo a `COLOR` o a `CARAS`.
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
- `etapa3.py`: packs 7 (Problemas de la feria) y 8 (Mi semáforo).
- `etapa4.py`: packs 9 a 20.
- `guias.py`: la guía de la primera página de cada pack. El número del pack es su lugar en
  `PACKS`: el pack N tiene sus hojas en `pdf/pN-*.pdf`.
- `colorear.py`: pinta los dibujos para la versión a colores (`pip install numpy scipy`).
- `img/linea/`: dibujos para colorear (también en el banco de imágenes del proyecto).

Si una hoja nueva no cabe, se corta abajo sin avisar: mira siempre la vista previa
(`pdftoppm -r 40 -png pdf/<hoja>.pdf previa`) antes de subirla. Para armar solo un pack:
`SOLO=p9- node pdf.cjs` (y `PACK_COLOR=1` para la versión a colores).

## Versión casa («Juegos para imprimir» del Espacio familia)

```sh
scripts/packs-didacticos/armar-familia.sh
```

Arma en `public/packs/casa/` los 11 packs que sirven en casa: una guía para papá y mamá
(`familia.py`, datos en `PACKS_CASA`) y las hojas del maestro con el rótulo «Para la familia»,
sin registro ni lista de cotejo y sin palabras de aula (los cambios de texto van por pack y el
script se detiene si uno ya no encuentra su texto). La tiendita tiene hojas propias
(`familia_tiendita.py`). Lo que muestra la app está en `src/lib/packsFamilia.js`: si cambias
un título o los minutos, cambia los dos.
