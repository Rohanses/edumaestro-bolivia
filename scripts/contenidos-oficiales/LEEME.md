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

## Perfiles de salida por año

`perfiles.py` es un segundo lector sobre los mismos dos PDF. Saca el **perfil de salida
de cada año**, que no es lo mismo que el que ya había en `cat_perfiles_salida`: aquél es
el del **egresado del nivel** y, puesto en el PDC de un curso concreto, promete lo que ese
curso no da.

```sh
pip install pdfplumber
python scripts/contenidos-oficiales/perfiles.py
```

Escribe `perfiles_por_anio.json` y, con lo de Primaria, la migración
`supabase/migrations/2026-08-25-perfiles-salida-por-anio-primaria.sql`, que se carga con
`cargar.py` como todo lo demás.

Secundaria **ya está cargada**, así que el script avisa si su texto sale distinto del de
la corrida anterior en vez de dejarlo pasar: la migración del 24-08 es un
`INSERT ... WHERE NOT EXISTS` y no aplicaría el cambio. Hace falta mirar los cambios uno a
uno y, si procede, un `UPDATE` aparte —`2026-08-25-perfiles-secundaria-limpiar-lomo.sql`
es uno de ésos—.

El perfil no está maquetado igual en los dos niveles:

- **Secundaria** — una franja a todo el ancho entre «PERFIL DE SALIDA DEL … AÑO» y el
  «CONTENIDOS DEL … AÑO» que le sigue.
- **Primaria** — la columna izquierda de la misma tabla de contenidos, sin rótulo propio:
  el año sale de «4.x. Primer año de escolaridad» y el área del epígrafe «ÁREA DE SABERES
  Y CONOCIMIENTOS: …».

### Las dos trampas de Primaria

- **Una página no es de un área sola.** El epígrafe de la siguiente aparece a media página,
  debajo del último logro de la anterior — la misma trampa que ya está apuntada arriba para
  los contenidos. Quedarse con la última marca y leer la página entera le colgaba a
  «Matemática 1°» el perfil de Ciencias Naturales, y perdía diez de las 54 casillas, porque
  el área que quedaba arriba no llegaba a guardarse nunca. Cada marca abre una franja y
  cierra la de encima.
- **La fuente no mapea las ligaduras.** `ti`, `fi`, `fl`… se componen en un solo glifo que
  no llega a Unicode, así que el PDF entrega «Iden fi ca las caracterís cas». El glifo
  **siempre parte la palabra**; a veces además se pierde. `ligaduras.py` la recompone
  probando a insertar la ligadura y quedándose sólo con lo que da una palabra del lexicón
  —que sale de los literales de las migraciones versionadas, castellano oficial del mismo
  registro—. Lo que no reconoce lo **deja como está y lo delata** al final de la corrida:
  en un documento normativo, un hueco es mejor que una palabra inventada. Cuando el corpus
  no da para decidir (o la tilde se fue con el glifo: «coreogra a» → *coreografía*), va a
  la tabla `REPARACIONES`, que es corta y revisable a propósito. Secundaria no pasa por
  aquí: su PDF usa otra fuente y su extracción ya está cargada.

### Cómo se comprueba sin el PDF delante

```sh
pip install pdfplumber reportlab
python scripts/contenidos-oficiales/prueba_perfiles.py
```

Arma un PDF de mentira con la maqueta de Primaria —dos columnas y el epígrafe de la segunda
área a media página— y comprueba que cada área se queda con lo suyo, que no se cuela ni la
columna de contenidos ni la cabecera de la tabla, y que las ligaduras se reparan. Con el PDF
oficial delante, lo que hay que mirar es la rejilla que imprime `perfiles.py`: **9 áreas × 6
años, sin huecos** (en Primaria la norma no deja ninguno) y la lista de ligaduras sin
resolver.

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
  Vale también para las tablas sin cabecera: Lengua Originaria 3° (pág. 62) no trae su
  «CONTENIDOS DEL TERCER AÑO» y debajo, en la misma página, empieza Lengua Extranjera.
  Tomando el área de la última marca de la página, la tabla se descartaba entera; quedó
  fuera de las migraciones del 18-08 y se cargó aparte el 2026-10-10.
- **El lomo va girado, y ésa es la forma de reconocerlo.** Filtrarlo por nombre
  (`comun.LOMO`) no basta: como el texto va de canto, pdfplumber ordena sus letras por
  posición y «avitcudorP» sale a veces como «avticudorP». Cuatro perfiles de Secundaria
  se cargaron con esa palabra dentro del texto. `comun.lineas()` descarta ahora todo lo
  que venga girado (`upright` falso); la lista de nombres se queda de red.
- **Basura que se cuela**: el texto vertical del lomo, el número de página dentro del marco
  de la tabla —que sólo se quita si coincide con la página, porque hay títulos que terminan
  en número de verdad («…hasta el 100»)— y el *plan de lectura* al final de cada área.
- **Guiones**: uno al final de la línea corta una palabra («mou-» + «se»); el del texto
  («causa- efecto») va en medio y se conserva.

## Cómo se comprueba que quedó bien

`primaria.py` y `secundaria.py` imprimen la rejilla de áreas × años. Debe estar completa
(salvo lo que la norma no contempla: Física y Química arrancan en 3°, Técnica Tecnológica
General llega hasta 3°) y **ningún trimestre puede quedar vacío**.

## El PDF del BTH (`extraer_bth.py`)

Los Planes y Programas del Bachillerato Técnico Humanístico se leen aparte porque su tabla
es distinta: **tres columnas, una por trimestre**, y dentro de cada una los módulos con su
desglose. Lo que trajo de nuevo:

- **Los cortes entre columnas se leen de la tabla, no se estiman.** Medidos a ojo desde los
  encabezados daban 330 y 560; los bordes reales están en 289 y 515. Con los primeros,
  «ADMINISTRACIÓN» —que empieza en x≈300— caía en la columna de al lado y salía «GEOGRAFÍA
  TURÍSTICA ADMINISTRACIÓN»: dos módulos de trimestres distintos pegados en uno.
- **El documento tiene DOS formatos y hay que leer los dos.** Cinco carreras rotulan
  «MÓDULO n» con desglose numerado; las otras treinta y dos no escriben «MÓDULO» en ninguna
  parte —el módulo es la línea en mayúsculas y su desglose son las líneas con viñeta—. La
  gramática se decide **una vez por carrera**: decidiéndola por columna, las páginas de
  continuación (donde no se repite el rótulo) caen en la otra y Turismo pasaba de sus 14
  módulos reales a 44 trozos.
- **La palabra «MÓDULO» suelta no sirve para distinguirlas**: «MÓDULO DE ELASTICIDAD» es un
  contenido real de Construcción Civil. Hay que exigir su número, y admitir los dos puntos
  de «MÓDULO: 9», que el documento escribe una sola vez.
- **Una página puede cerrar un año y abrir el siguiente.** En Agropecuaria, 5° arriba y 6° a
  media página. Dando la página entera al último año leído se perdían los módulos de arriba.
  Se parte por la altura del rótulo, y la franja de arriba **no** tiene encabezado propio:
  su tabla viene abierta de la página anterior.

### Cómo se comprueba que quedó bien

Las cinco carreras del primer formato son verificables contra el propio PDF: contar las
apariciones de «MÓDULO n» en su rango de páginas debe dar exactamente el número de filas
extraídas (18, 16, 15, 15 y 14). Y ningún módulo puede quedar sin desglose.

## El PDF de Técnica EPJA (`extraer_cea.py`)

Hermano del de BTH —comparte gramática y casi todas las trampas—, con una tabla de **cuatro
columnas** que son los cuatro semestres, y que coinciden exactamente con las cuatro etapas
que ya usa la aplicación: Técnico Básico · Auxiliar · Medio I · Medio II. Lo propio de éste:

- **Hay DOS tablas por carrera y sólo sirve la segunda.** La sección 4 es la malla curricular
  (módulos con su carga horaria) y la 5 son los contenidos mínimos, que es la que trae el
  desglose. Leerlas juntas pega el nombre de la malla al del contenido y parte los títulos.
- **La sección se reconoce por su NÚMERO y su posición, no por su texto.** En Fruticultura el
  documento titula la sección 5 «5. ORGANIZACIÓN CURRICULAR», repitiendo por error el título
  de la 4; buscando «CONTENIDOS MÍNIMOS» esa carrera salía con cero módulos.
- **Los cortes de columna se anclan a los canónicos, no se toman los tres primeros bordes.**
  La tabla dibuja también bordes internos de celda —en Parvularia hay uno en x=192— y
  quedarse con ésos partía la primera columna en dos: el título salía desordenado y su
  «MÓDULO I» se perdía. Se busca el borde real más cercano a cada corte canónico.
- **El punto del subinciso es obligatorio.** Sin exigirlo, «6 AÑOS» del título «CRECIMIENTO
  DEL NIÑO HASTA LOS 6 AÑOS» se leía como contenido numerado y cortaba el título ahí.

### Cómo se comprueba que quedó bien

La norma fija **20 módulos por carrera, cinco por semestre**. Diecinueve de las veinte dan
exactamente eso. La excepción es Gastronomía: el documento **salta del módulo XII al XIV** y
su Técnico Medio I se queda con cuatro. Es un salto de la fuente, no de la extracción, y por
eso no se inventa el que falta —es también la explicación del «REPOSTERÍA… II» que parecía
no tener su «I»: el I está en Técnico Básico—.
