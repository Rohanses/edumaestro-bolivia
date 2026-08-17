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
- **Criterios de evaluación del PDC** — salen de las CUATRO semanas del área, no sólo de la
  primera, y la carga horaria fija cuántos entran: 2 h/sem → 2·2·2; 4+ h/sem → SER 2 · SABER 3 ·
  HACER 3 (`docs/analisis-pedagogico.md` §4.4). `DECIDIR` no lleva criterio en el PDC (Art. 31.4):
  va a la autoevaluación.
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
a Hostinger y ya salió verde sin publicar. Compara el hash de `/assets/index-*.js` del sitio
en vivo y busca el texto que agregaste dentro del chunk.

## Estado y pendientes

Todo lo de abajo está en `main` y desplegado salvo lo que se indique.

- **E2E en rojo** desde antes de la gestión actual de cambios: falla en
  `e2e/flujo-critico.spec.js:89`, esperando los temas del catálogo (2 de 3 pruebas). No lo
  causaron los cambios recientes, pero es la red de seguridad del flujo crítico.
- **Educación Especial**, siguiente paso natural: vista mensual del PDC —rotulada como
  *organización temporal del PDC*, porque la Guía Metodológica no contempla un «plan mensual»
  como instrumento aparte. El análisis de tarea por pasos ya está (`lib/analisisTarea.js`): el
  apoyo de una rutina es el del paso que más ayuda necesita, nunca el promedio.
- **Núcleo común de multigrado:** de 4 PDCs reales, 3 tenían un núcleo que no cumple los
  criterios (un tema de materia, dos valores abstractos). Hay sugerencias de un clic, pero
  quizá haga falta que la validación avise —sin bloquear— cuando el núcleo parece un tema.
- **Conversión de pago:** ~336 usuarios y muy pocas recargas aprobadas. Antes de volver a
  tocar precios conviene mirar la fricción del flujo de recarga (comprobante manual aprobado
  por admin) y los créditos de bienvenida.

## Convenciones

Español boliviano en todo lo que ve el usuario. Comentarios que explican **por qué**, no qué.
Componentes de `src/components/ui/`, colores por variables (`bg-card`, `text-primary`), nunca
hardcodeados. Los tests fijan reglas normativas, no sólo que el código corra.
