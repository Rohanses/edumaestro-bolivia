# PDCFast Bolivia — contexto del proyecto

PWA que genera **Planes de Desarrollo Curricular (PDC)** oficiales del Sistema Educativo
Plurinacional de Bolivia. En producción: **https://pdcfaster.com** · ~336 usuarios reales,
maestras y maestros que entregan estos documentos firmados a su dirección.

> **Lee primero [`docs/GUIA-DESARROLLO.md`](docs/GUIA-DESARROLLO.md).** Es la guía maestra:
> flujo de trabajo, despliegue, base de datos, auth, planes y pagos, y trampas conocidas.
> Este archivo sólo resume lo que no se puede ignorar.

## Lo que hay que saber antes de tocar nada

**Esto es normativa, no preferencias.** Cada campo del PDC responde a una resolución
ministerial. Antes de agregar, quitar o renombrar algo del documento que se entrega, revisa
[`docs/analisis-pedagogico.md`](docs/analisis-pedagogico.md) — ahí está el análisis por
artículo. Ya pasó una vez que se agregó un instrumento derogado (el PSP) teniendo el análisis
correcto escrito en el repositorio: la información estaba, nadie la cruzó.

**Anclas normativas vigentes (gestión 2026):**

- **Art. 5, RM 0001/2026** — el PDC **sustituye y unifica** la intencionalidad del Proyecto
  Socioproductivo (PSP) y del Plan de Convivencia Pacífica y Armónica (PCPA). **El PDC no
  lleva sección de PSP.** A nivel de unidad educativa esas actividades pasaron al POA.
- **RM 0001/2026** — evaluación de Educación Regular: Ser 10 · Saber 45 · Hacer 40 ·
  Autoevaluación 5.
- **Un trimestre son ~12 semanas = 3 PDC de 4.** Los temas del PDC N salen de una ventana
  del catálogo (`ventanaDelPdc`), no siempre de los primeros cuatro: antes los tres PDC del
  trimestre traían los mismos temas. `num_pdc` NO se guarda en el catálogo — cuántos PDC entran
  en un trimestre lo decide el calendario de cada unidad educativa, no la norma.
- **Criterios de evaluación del PDC** — salen de las CUATRO semanas del área, no sólo de la
  primera, y la carga horaria fija cuántos entran: 2 h/sem → 2·2·2; 4+ h/sem → SER 2 · SABER 3 ·
  HACER 3 (`docs/analisis-pedagogico.md` §4.4). `DECIDIR` no lleva criterio en el PDC (Art. 29 II):
  va a la autoevaluación.
- **Fortalecimiento ≠ adaptación curricular ≠ Art. 51.** Fortalecer (Art. 50 + Estrategia
  Nacional 2026) es consolidar **contenidos concretos**: los *aprendizajes fundamentales* del
  grado (Anexo 1, sólo Inicial y Primaria Mat/CyL), por estaciones. Las adaptaciones (Art. 35, 37)
  son para estudiantes con necesidades educativas. Los procesos del Art. 51 II (lógico, lectura,
  científico, creatividad) van en todas las clases, para todos. Ya se publicó una vez lo del Art. 51
  rotulado como «Fortalecimiento» (PR #31) y hubo que retirarlo.
- **Estrategia Nacional desde cualquier materia (Primaria)** — los documentos de la Estrategia sólo
  traen Matemática y Lenguaje; que Música o Ed. Física apoyen esos aprendizajes se sostiene en el
  Art. 50 y el Art. 51 II. Por eso la actividad va rotulada «articulada a» la Estrategia, nombra UN
  aprendizaje fundamental del Anexo 1 (nunca una capacidad general) y su criterio va aparte, sin
  puntaje (`lib/estrategiaEnMateria.js`).
- **Estrategia Nacional en Secundaria** — su documento (DGES 2026) NO trae aprendizajes por año:
  trabaja cinco capacidades con cuatro criterios cada una y 114 actividades por área (Anexo 1).
  Por eso en Secundaria la capacidad SÍ va en el rótulo, siempre con su criterio y la actividad
  del área; no se inventa una lista por año. Valoración Inicial / En proceso / Logrado, sin nota
  (`lib/estrategiaSecundaria.js`, `scripts/estrategia-secundaria/LEEME.md`).
- **RM 0186/2024** — Educación Especial, Modalidad Directa: la evaluación es **cualitativa**
  (`N.A.O.` / `A.O.C.A.` / `A.O.S.A.`), nunca la escala numérica de Regular. `A.O.S.A.` exige
  generalización demostrada (2 ambientes y 2 personas): una ejecución aislada no basta.
- **Multigrado** — un PDC multigrado **no es la suma de planes monogrado**: parte de un
  núcleo común y diferencia demanda y evidencia por año.

## Reglas de trabajo que se rompen solas si no se recuerdan

**Tests: usa Node 20, no el del contenedor.** `.nvmrc` fija Node 20 y CI lo usa. `supabase.js`
crea el cliente al cargar el módulo y en Node 20 revienta por falta de WebSocket nativo, así
que un test que importe (aunque sea en cadena) `catalogoQueries.js` pasa en local con Node 22
y **falla en CI**, dejando el deploy en `skipped`.

```sh
/opt/node20/bin/node ./node_modules/vitest/vitest.mjs run   # reproduce CI exactamente
```

**Orden de despliegue cuando hay migración:** primero el frontend, después la migración.
Al revés, la app promete un comportamiento que la base ya cambió.

**El costo en créditos vive en DOS lugares** que deben coincidir: `costo_creditos_pdc()` en la
base y `costoCreditosPDC()` en `src/lib/planes.js`. Si divergen, la app anuncia un precio y la
base cobra otro.

**`pdcs.pdc_areas` tiene dos formas:** *array* plano (PDC regular multi-área) y *objeto* con
las áreas anidadas bajo una clave raíz (`modular`, `especial`, `multigrado`). Contar sólo el
array da 1 a esas filas. Usa `materias_de_pdc()` / `materiasDePDC()`.

**Verifica en producción bajando los chunks, no confiando en el Action.** El deploy es por FTP
a Hostinger y ya salió verde sin publicar. Baja el chunk del sitio en vivo y busca dentro el
texto que agregaste — **no compares hashes**: tu build y el del runner generan nombres
distintos para el mismo código, así que el hash da falsos negativos. Y el chunk correcto casi
nunca es `index-*.js`: el código va repartido (`NuevoPDC-*.js`, `docxGenerator*-*.js`…).

**El deploy no se dispara con el push:** espera a que el workflow CI termine en verde
(`workflow_run`). Si CI pasa y el deploy no aparece, lánzalo a mano —admite
`workflow_dispatch`—. Ya falló por causas ajenas: un 429 de GitHub al descargar la acción de
FTP, un encadenado que no se disparó, y **cuatro veces el control socket del FTP de
Hostinger**, que corta la conexión antes de subir nada. Esto último ya no debería obligar a
relanzar: el paso de FTP espera hasta dos minutos y reintenta tres veces (2026-08-30). Si aun
así falla, no es el socket y hay que mirar el log.

## Estado y pendientes

Todo lo de abajo está en `main` y desplegado salvo lo que se indique.

- **Perfiles de salida por año: CARGADOS y verificados en la base (2026-08-25).** Las dos
  migraciones del 25-08 ya se aplicaron con `cargar.py` (un lote cada una). Primaria pasó de 0
  a **54 perfiles por año** —la rejilla completa, 9 áreas × 6 años, sin huecos ni duplicados—
  y ya no queda ninguna fila con «avticudorP» ni con la «y» suelta que arrastraba el lomo. El
  perfil por área sigue ahí como respaldo de `fetchPerfilSalida`. Que la limpieza de Secundaria
  fuera un UPDATE no es capricho: la migración de origen es `INSERT ... WHERE NOT EXISTS` y
  reejecutarla no habría tocado esas filas.
- **El lomo del PDF va girado, y así se reconoce.** Filtrarlo por nombre no basta: pdfplumber
  ordena las letras giradas por posición y «avitcudorP» sale a veces «avticudorP». Por eso se
  colaron esas 4 filas. `comun.lineas()` descarta ahora todo lo que no venga derecho
  (`upright`); A/B sobre el mismo PDF: la extracción de contenidos sale con hash idéntico.
- **E2E en verde** desde el 09-10-2026: las 9 pruebas de `e2e/` pasan en CI (la falla de
  `e2e/flujo-critico.spec.js:89`, esperando los temas del catálogo, ya no aparece).
- **Pruebas con hoja de burbujas (estilo ZipGrade, 10-10-2026).** Una prueba escrita es un
  *trabajo* de Saber con puntaje (`lib/pruebasBurbujas.js`): su nota va sola al criterio del
  PDC. La geometría de la hoja vive SÓLO en `lib/hojaRespuestas.js` y la usan el PDF y el
  lector (`lib/leerHojaRespuestas.js`, sin OpenCV: 4 cuadrados negros + homografía). Lo leído
  se guarda en `lecturas`, aparte de `trabajos`, para que corregir la clave recalcule notas.
  **El umbral sale de cada hoja** (`umbralDeLaHoja`, idea de OMRChecker): con el fijo de 0.35 una
  hoja real rellenada con lápiz suave leía 7 de 20; con el de la hoja, 20 de 20. Las preguntas
  dudosas (cerca del umbral o con borrón) se guardan en `lecturas…d` y se piden revisar. Con las
  dos medias hojas en la foto devuelve `{ varias: true }`: las esquinas se mezclaban y salía 0 de 20.
- **Preguntas sugeridas desde el PDC (12-10-2026).** El editor de la clave muestra qué
  contenidos y criterios de SABER del PDC evalúa la prueba (`lib/preguntasSugeridas.js`: lo
  avanzado hasta su fecha) y, donde hay banco, un botón que pone preguntas ya escritas y
  editables. El usuario eligió **banco ya escrito, no IA** (la IA de `generar-pdc` nunca se
  publicó). Hoy sólo Matemática 4.° de Primaria (`lib/bancoPreguntas/`); cada tema se reconoce
  por palabras del título del contenido, no por el título exacto del catálogo.
- **Diagnóstico de inicio 2027 (29-12-2026).** Prueba por año (1.° a 6.° de Primaria y de
  Secundaria) de lectura, escritura y matemática que mide lo del año ANTERIOR
  (`lib/diagnosticoInicioDatos.js`); 1.° de Primaria es individual. Usa la hoja de burbujas y la
  cámara de siempre (la escritura va como preguntas abiertas 0-2 con rúbrica). NO es nota: se
  guarda en `refuerzo[curso]['diag2027']`, que ya se respalda sin nombres en
  `estrategia_respaldos`; sin migración. La nivelación pasa al PDC por el banco de
  fortalecimiento (grado anterior) en Primaria y por la capacidad de la Estrategia en Secundaria.
  Es propuesta de PDCFaster: el Ministerio aún no publicó instrumento ni escala.
- **Educación Especial**, siguiente paso natural: vista mensual del PDC —rotulada como
  *organización temporal del PDC*, porque la Guía Metodológica no contempla un «plan mensual»
  como instrumento aparte. El análisis de tarea por pasos ya está (`lib/analisisTarea.js`): el
  apoyo de una rutina es el del paso que más ayuda necesita, nunca el promedio.
- **Núcleo común de multigrado:** de 4 PDCs reales, 3 tenían un núcleo que no cumple los
  criterios (un tema de materia, dos valores abstractos). Hay sugerencias de un clic, pero
  quizá haga falta que la validación avise —sin bloquear— cuando el núcleo parece un tema.
- **Catálogo de Inicial: nomenclatura.** Estaba escrito con títulos de cuadernillo («Contamos
  hasta el numeral 7», «Jugamos a ser detectives») y los maestros no encontraban los
  contenidos con el nombre de la norma. Se agregaron los **291 enunciados oficiales** de 1° y
  2° (`notas = 'Planes y Programas Inicial 2023 (RM 1040/2022)'`, que es lo que permite
  distinguirlos y revertir); los de cuadernillo se conservan porque aportan la actividad de
  aula.
- **Primaria y Secundaria: el problema es otro, y es peor en Secundaria.** Sus temas también
  son paráfrasis —el encargo pedía «título breve y claro» (`docs/CONTRATO-AMPLIACION-TEMAS.md`)—
  pero, a diferencia de Inicial, la `descripcion` sí arrastra el vocabulario de la norma y se
  muestra bajo el título, así que la búsqueda del maestro no se rompe igual. Lo que sí aparece
  al comparar **área por área y grado por grado** contra el PDF oficial es **contenido que
  falta**: de las palabras propias de la norma, en Primaria falta el 7 % y en Secundaria el
  24 % (Leyes de Exvinculación, serigrafía, calor específico, esqueleto axial…). Los
  enunciados oficiales ya están extraídos y versionados en
  `supabase/migrations/2026-08-18-contenidos-oficiales-*.sql`. Al aplicarlos cambia la
  propuesta por defecto de cada PDC: `ventanaDelPdc` toma los 4 primeros de
  `fetchContenidos`, ordenado por semana y título.
- **Cargar el catálogo: usa `scripts/contenidos-oficiales/cargar.py`, nunca el MCP.** Cargar
  por el MCP de Supabase obliga a que el SQL pase por el contexto del modelo —leerlo y volver
  a escribirlo en la llamada— y cuesta ~20 000 tokens por trozo; los cuatro archivos son
  ~900 KB. El script manda los datos del disco a la Management API sin que el modelo los vea.
  Necesita `SUPABASE_ACCESS_TOKEN` (token personal de Supabase, llamado **eduSEN**) definido
  en las variables de entorno del entorno de nube. Comprueba acceso con `--probar`.
  **Todo aplicado:** Primaria 1°-6° (667 filas) y Secundaria 1° a 6°. Comprobado el
  2026-10-06 fila por fila: las 1668 de `-3y4` y `-5y6` están en la base; 1640 con la nota
  oficial y 28 que ya existían con el mismo título (de la Ampliación 2026), que el
  `WHERE NOT EXISTS` saltó a propósito. Los INSERT son idempotentes, así que volver a correr
  cualquier archivo completo no duplica nada. Ojo: el `SUPABASE_ACCESS_TOKEN` del equipo de
  Windows es uno de los revocados el 31-08 (da `Unauthorized`); hace falta uno nuevo para
  volver a usar el script.
- **Complementarias de Primaria (Artes, Música, Técnica, Valores): 1 tema por PDC.** Son
  2 h/sem con 3 temas por trimestre y secuencias de 4 períodos (= 2 semanas), así que el
  PDC 1 se llevaba los tres y los PDC 2 y 3 salían vacíos. Cada tema tiene ahora una
  **secuencia de continuación** (semanas 3 y 4; `notas` empieza con
  `Ampliación 2026: continuación`): 216 cargadas el 2026-10-06 con
  `public.cargar_continuaciones(jsonb)` (fuentes en `scripts/ampliacion-primaria/`). La lista
  `AREAS_DOS_SEMANAS` de `temasSugeridos.js` sólo debe incluir un área con TODOS sus grados
  cargados.
- **Cuadernos de Actividades 2025 (Primaria: CL, CN, Mate, 1°-6°).** Su índice (378 temas
  con páginas impresas) está en `src/lib/cuadernosActividades2025Datos.js`, generado con
  `scripts/cuadernos-actividades/generar.py`. Cada semana del editor ofrece las páginas del
  tema que se parece (`temaDelCuaderno`, ~57 % de los temas del catálogo); con la casilla
  marcada, `semanaAFormato` suma una línea al final de la Práctica. NO van en Recursos: esa
  columna es de materiales (ver `coherenciaPDC.js`).
- **Extraer contenidos de un PDF oficial:** el pipeline y sus trampas están en
  `scripts/contenidos-oficiales/LEEME.md`. En una línea: `pdfplumber`, nunca texto plano —las
  columnas se entremezclan y mandan contenidos al trimestre equivocado— y nunca `crop()`, que
  arrastra palabras de la columna vecina: una palabra es de la columna donde **empieza**.
- **Conversión de pago:** ~336 usuarios y muy pocas recargas aprobadas. Antes de volver a
  tocar precios conviene mirar la fricción del flujo de recarga (comprobante manual aprobado
  por admin) y los créditos de bienvenida.

## Convenciones

Español boliviano en todo lo que ve el usuario. Comentarios que explican **por qué**, no qué.
Componentes de `src/components/ui/`, colores por variables (`bg-card`, `text-primary`), nunca
hardcodeados. Los tests fijan reglas normativas, no sólo que el código corra.
