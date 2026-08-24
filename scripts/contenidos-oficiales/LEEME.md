# Contenidos oficiales: del PDF del Ministerio al catálogo

Extrae las tablas de contenidos de los **Planes y Programas 2023 (RM 1040/2022)** y
genera las migraciones que los cargan en `cat_contenidos`.

Los PDF pesados no se versionan. El extractor los busca en las ubicaciones canónicas del
repositorio:

- `_material-fuente/fuentes-oficiales-sep/01-prioridad-b/programas-primaria/planes-programas-primaria-2023.pdf`
- `_material-fuente/fuentes-oficiales-sep/01-prioridad-b/programas-secundaria/planes-programas-secundaria-2023.pdf`

Las rutas se resuelven desde el propio script, por lo que el pipeline puede ejecutarse desde
cualquier directorio y funciona tanto en Windows como en Linux:

```sh
pip install pdfplumber
python scripts/contenidos-oficiales/primaria.py
python scripts/contenidos-oficiales/secundaria.py
python scripts/contenidos-oficiales/generar.py
python scripts/contenidos-oficiales/escribir_migracion.py
```

Los JSON y SQL intermedios quedan junto a los scripts; las migraciones finales se escriben en
`supabase/migrations/`. Antes de regenerarlas, ejecuta
`python scripts/contenidos-oficiales/comparar_extraccion.py`: Secundaria debe coincidir exactamente
con las migraciones versionadas. La copia local de Primaria tiene diferencias de maquetación/cortes
de línea respecto de la descarga usada originalmente, por lo que su migración ya aplicada no debe
regenerarse automáticamente desde esa copia.

## Por qué no se lee el PDF como texto plano

Los contenidos están en columnas y el texto plano las entremezcla línea a línea, así que
los contenidos acaban en el trimestre equivocado. Cada nivel además maqueta distinto:

- **Primaria** — dos columnas: *perfil de salida* y *contenidos*. La de contenidos empieza
  siempre en la raya de x≈341. Los trimestres se separan con un rótulo («Primer trimestre»).
- **Secundaria** — tres columnas, **una por trimestre**, con el año en una cabecera
  («CONTENIDOS DEL PRIMER AÑO DE ESCOLARIDAD») y el área en un epígrafe numerado (`2.4.`).

Y el recorte por caja (`crop`) no sirve: arrastra palabras de la columna vecina. Una palabra
pertenece a la columna donde **empieza** (su `x0`), que es lo que hace `comun.lineas()`.

## Las trampas que ya costaron tiempo

- **Los rótulos de trimestre van centrados**, así que su `x0` no es el borde de la columna.
  El corte real es la raya vertical de la tabla que cae en el hueco entre dos rótulos
  (`comun.columnas()`). Usar el `x0` del rótulo parte los contenidos por la mitad.
- **La raya de la izquierda** a veces trae una vertical intermedia junto al rótulo; si se
  toma esa, se pierden las viñetas de la primera columna — y con ellas todo el trimestre 1.
- **El PDF omite cabeceras**: hay tablas sin su «CONTENIDOS DEL … AÑO», y otras cuya cabecera
  queda al pie de la página anterior. El año se deduce por orden dentro del área.
- **El área se asigna por posición**, no por página: el epígrafe de la siguiente área suele
  aparecer *debajo* del último año de la anterior.
- **Basura que se cuela**: el texto vertical del lomo, el número de página dentro del marco
  de la tabla —que sólo se quita si coincide con la página, porque hay títulos que terminan
  en número de verdad («…hasta el 100»)— y el *plan de lectura* al final de cada área.
- **Guiones**: uno al final de la línea corta una palabra («mou-» + «se»); el del texto
  («causa- efecto») va en medio y se conserva.

## Cómo se comprueba que quedó bien

`primaria.py` y `secundaria.py` imprimen la rejilla de áreas × años. Debe estar completa
(salvo lo que la norma no contempla: Física y Química arrancan en 3°, Técnica Tecnológica
General llega hasta 3°) y **ningún trimestre puede quedar vacío**.
