# Cómo se deja una carrera de BTH en condiciones

Receta probada en **Contaduría General** el 6 de septiembre de 2026, que fue la
primera. Quedan 36 carreras de BTH y 24 áreas de CEA por el mismo camino.

Antes de empezar, lo que hay que tener claro: **BTH y CEA no tienen ninguna
secuencia didáctica** (0 de 1.295 y 0 de 660). Sus semanas se arman con los
momentos y criterios del ÁREA a través de `secuenciasSinteticasSinCatalogo`.
Ésa es la razón de casi todo lo que hay que arreglar.

---

## Paso 0 · Diagnóstico

Una consulta dice en qué grupo cae la carrera:

```sql
select area,
  (select count(*) from cat_momentos_formativos m where m.nivel='BTH' and m.area=a.area) as momentos,
  (select count(*) from cat_criterios_evaluacion c where c.nivel='BTH' and c.area=a.area) as criterios,
  (select count(*) from cat_objetivos_holisticos o where o.nivel='BTH' and o.area=a.area) as objetivos,
  (select count(*) from cat_perfiles_salida p where p.nivel='BTH' and p.area=a.area) as perfiles,
  count(*) as modulos
from cat_contenidos a where nivel='BTH' group by area order by area;
```

> **El reparto de abajo se quedó viejo en seis días.** Medido de nuevo el
> 12-09-2026: son **14** las carreras con objetivos y perfiles (no 17) y **23**
> las del mínimo genérico (no 20); y el desglose numerado no lo tiene sólo
> Contaduría, sino **seis**: Agropecuaria, Turismo y Hotelería, Viticultura y
> Enología, Gastronomía y Mecánica Automotriz ya traen el Paso 1 hecho. De las
> tres «trabajadas a fondo», sólo Contaduría y Mecánica Automotriz tienen los
> momentos atados al módulo. **Corre la consulta antes de elegir carrera.**
>
> Y elige por USO, no sólo por estado:
> `select area, count(*) from pdcs where nivel='BTH' group by area order by 2 desc`.
> Mecánica Automotriz se hizo la segunda porque es la que más maestros usan:
> 5 de los 11 que han hecho un PDC de BTH.

Al 6 de septiembre de 2026 las 37 carreras se reparten así:

| Grupo | Carreras | Momentos | Criterios | Objetivos | Perfiles |
|---|---:|---:|---:|---:|---:|
| Trabajadas a fondo | 3 | 40 | 16 | 9 | 3 |
| Con material propio | 14 | 24 | 8 | 9 | 3 |
| **Con el mínimo genérico** | **20** | 12 | 8 | **0** | **0** |

Las 20 del último grupo necesitan además objetivos holísticos y perfiles, que
Contaduría ya tenía.

---

## Paso 1 · Numerar el desglose para que los módulos se abran

**El más importante, y el que más se nota.** Sin esto el maestro ve dos o cuatro
opciones para cuatro semanas.

`temasDeModulo` (`src/lib/contenidosModulares.js`) reconoce desgloses
**numerados** — `1. …`, `1.1. …` —. En 32 de las 37 carreras el desglose son
viñetas sueltas y no se abre nada:

```sql
select count(*) filter (where descripcion ~ '(^|\n)[•\s-]*\d+\.\s+\S') as se_abren,
       count(*) as total
from cat_contenidos where nivel='BTH' and area='LA CARRERA';
```

**Se arregla en los DATOS, nunca en el código.** Hacer que el código abra
cualquier viñeta cambiaría de golpe 32 carreras sin revisar ninguna, y con peor
resultado: «Activo», «Pasivo» y «Patrimonio» son subtemas de las reglas del
movimiento de cuentas, no temas de una semana.

Reglas al numerar:

- **Los enunciados son los oficiales, uno por uno.** No se añade ni se quita
  ninguno.
- **Separar lo que el PDF pegó.** «Introducción La factura El cheque Letra de
  cambio» son cuatro enunciados en una viñeta, no uno.
- **Segundo nivel sólo donde el documento subordina.** Si el original trae
  guiones o una lista que claramente depende de otro enunciado, va como `1.1`.
- **Cada número de primer nivel debería poder ocupar una semana.** Si quedan
  muchos minúsculos, agruparlos bajo el enunciado que los cobija.
- **Ninguna celda (grado × trimestre) debe quedar con menos de 4 temas**, que es
  lo que pide un PDC.

Ejemplo: `supabase/migrations/2026-09-06-desglose-numerado-contaduria.sql`.

---

## Un módulo puede estar SIN desglose y no ser culpa del PDF

En Mecánica Automotriz, `TRANSMISIONES I` (módulo 13, 6°·T1) tenía
`descripcion` en **NULL**: la celda ofrecía 3 temas para 4 semanas. El desglose
sí está en el PDF; lo perdió la extracción, porque el «1.» de
«1. SISTEMA DE DIRECCIÓN» va en otra posición de la línea y el renglón salió
como «TRANSMISIONES I SISTEMA DE DIRECCIÓN 1.», con el número al final y el
título comiéndose el primer enunciado.

Antes de dar por buena una carrera:

```sql
-- módulos sin desglose
select titulo from cat_contenidos
 where nivel='BTH' and area='LA CARRERA' and descripcion is null;
```

Y no todo hueco es un error: en `FISICOQUÍMICA AUTOMOTRIZ` el desglose empieza
en el punto **2** —comprobado contra la columna del PDF—. Es así en el documento
oficial y **se respeta**.

## Paso 2 · Momentos atados a su módulo

`cat_momentos_formativos.contenido_id` existe y estaba **sin usar en todo BTH**.
Con él, el momento nombra lo que se ve esa semana en vez de hablar en abstracto
(«registramos las operaciones **del contenido de la semana**»).

El motor prefiere el del módulo y cae al del área sólo en el momento que falte,
así que se puede avanzar por partes sin romper nada.

Se escriben cuatro por cada **TEMA de primer nivel** del módulo —no cuatro por
módulo— para los módulos **propios de la carrera**.

**Por qué por tema y no por módulo (lección de Mecánica Automotriz, 12-09-2026).**
`secuenciasSinteticasSinCatalogo` toma `arr[idx % N]` con el **mismo `idx` para
los cuatro tipos**. Con cuatro momentos por módulo, `N = 1`: un PDC cuyas cuatro
semanas salen del mismo módulo repite el mismo texto cuatro veces. Con uno por
tema, cada semana recibe un tema distinto y, como los cuatro tipos se ordenan
igual, la Práctica y la Valoración de esa semana hablan **del mismo tema**.
Requisito: insertarlos **agrupados por tema y en el mismo orden** en los cuatro
tipos, porque PostgREST devuelve sin `ORDER BY` y el orden que llega es el de
inserción. Contaduría se quedó con cuatro por módulo y **se corrigió el 12-09-2026**: además
de la repetición, 17 de sus 36 módulos no tenían NINGÚN momento propio y tres
trimestres enteros —4°·T1, 5°·T1 y 6°·T1— se armaban con los del área.

⚠️ **Un solo momento propio es PEOR que ninguno.** `poolsDe` prefiere el del
módulo: con uno, esas semanas repiten siempre el mismo texto; sin ninguno, caen
a los del área, que son seis o siete y al menos rotan. Si a un módulo se le
escribe un momento propio, hay que escribirle varios. Los transversales —Primeros auxilios,
Números reales, Inglés comercial, Estadística— se dejan con los del área: para
ellos son apropiados, no son contenido de la especialidad.

Cómo se redacta cada momento está en
[`docs/analisis-pedagogico.md`](analisis-pedagogico.md) §3.3 y en el informe
[Los cuatro momentos del PDC](https://claude.ai/code/artifact/24e3b022-b0cc-4ab0-bff9-5387acb5cee9).
Lo mínimo:

- Primera persona del plural, siempre.
- Una acción **observable**, con su material concreto.
- Anclada al contexto: el negocio del barrio, la feria, la chacra.
- **Etiqueta al final**, entre paréntesis.
- La **Valoración lleva las dos caras**: el juicio ético o comunitario Y la
  metacognición. Sin signos de interrogación se lee mejor en bachillerato
  («Evaluamos qué aprendimos al…»).
- **Engancha su recurso** en `recursos_ids`: eso es lo que hace que la columna
  Recursos diga lo que corresponde a esa semana.

Ejemplo: `supabase/migrations/2026-09-06-momentos-por-modulo-contaduria.sql`.

---

## Paso 3 · Limpieza

Cuatro cosas que aparecen en todas las carreras. Se comprueba **antes** de
borrar.

**a) La etiqueta del momento.** En Contaduría no la llevaba ninguno de los 40.

```sql
update cat_momentos_formativos
   set texto = texto || case when texto ~ '\.\s*$' then '' else '.' end || ' (' || momento || ')'
 where nivel='BTH' and area='LA CARRERA'
   and texto !~ '\((Práctica|Teoría|Valoración|Producción)\)\s*\.?\s*$';
```

**b) Momentos repetidos.** De diez por momento sólo seis o siete eran distintos.
Se conserva la fila más antigua de cada texto (`min(ctid)`).

**c) Recursos duplicados.** «Calculadora» y «Calculadora y planillas de cálculo»
son el mismo y acababan en semanas distintas del mismo PDC. **Sólo se borran los
que no referencia ningún momento**:

```sql
select r.titulo, (select count(*) from cat_momentos_formativos m where m.recursos_ids @> array[r.id]) as usos
from cat_recursos_didacticos r where r.nivel='BTH' and r.area='LA CARRERA' order by usos;
```

**d) El relleno de los objetivos.** «, entre otros del trimestre,» y « y otros
contenidos oficiales del trimestre» **ya se quitaron de las 61 carreras** el
6-09-2026 (`2e3535c`). No debería volver a aparecer.

Ejemplo: `supabase/migrations/2026-09-06-limpieza-contaduria.sql`.

---

## Paso 4 · Objetivos holístico y de aprendizaje

**Los dos salen en el mismo documento, así que no pueden decir lo mismo.** Es el
error más fácil de cometer: al reescribir uno, se pisa con el otro.

| | Lleva |
|---|---|
| **Holístico** | El valor (SER) · el saber · la práctica · **para qué le sirve a la comunidad**. Las cuatro dimensiones. |
| **De aprendizaje** | **La capacidad técnica** que se adquiere · con qué contenido · con qué se practica · para qué del oficio. |

Otras dos reglas:

- **El «mediante» tiene que ser el del trimestre.** En Contaduría decía
  «mediante el registro de operaciones reales y el manejo de documentos del
  comercio» también en el trimestre de Números reales y en el de Estadística.
  Eso no es impreciso: es falso, y va en un documento que se firma.
- **El valor tiene que ser el del contenido.** «La honestidad» no es el valor de
  un trimestre de seguridad ocupacional y primeros auxilios; ahí es el cuidado
  de la vida.
- **Dos variantes por contexto**, como tienen Primaria, Secundaria e Inicial.
  BTH y CEA tenían una sola. La segunda entra por el caso concreto donde la
  primera entra por la norma.

Ejemplos: `2026-09-06-limpieza-contaduria.sql` (holísticos) y
`2026-09-06-objetivos-aprendizaje-contaduria.sql`.

---

## Paso 5 · Comprobar sobre el documento, no sobre la base

> Sin las credenciales del E2E (`E2E_EMAIL` / `E2E_PASSWORD`) no hay sesión, y
> RLS deja el catálogo vacío en anónimo: el camino real no se puede ejecutar
> desde un script. Lo que sí se puede, y basta, son dos cosas: simular el
> reparto `arr[idx % N]` con SQL sobre los datos reales —para ver qué momento
> cae en cada semana— y pasar una semana real por `generarDocxBlob` en un test,
> que es lo que hace `src/lib/docxBTHMomentos.test.js`.

Generar el `.docx` por el camino real y abrir su XML. **La vista previa no
prueba la descarga** — ésa fue la lección de CEA.

Lo que se mira:

- Los módulos elegidos aparecen y **son los del trimestre**.
- Los cuatro momentos, **hablando de su módulo**.
- La columna Recursos con el material que toca, **sin repetirse entre semanas**.
- Criterios `2·2·2` o `2·3·3` según la carga horaria (BTH suele ir a `2·3·3`).
- **DECIDIR ausente** — es de CEA, no de BTH.
- Nombre de archivo sin huecos ni `undefined`.

---

## Cómo se aplican las migraciones

`cargar.py` sólo sirve para archivos con un `INSERT ... VALUES` gigante. Para
estas —que llevan CTE, JOIN o UPDATE— el SQL va del disco a la Management API
sin pasar por el contexto del modelo:

```py
import io, sys
sys.path.insert(0, 'scripts/contenidos-oficiales')
from cargar import consultar
ok, cuerpo = consultar(io.open(sys.argv[1], encoding='utf-8').read())
print('OK' if ok else 'FALLÓ', cuerpo[:400])
```

Necesita `SUPABASE_ACCESS_TOKEN` en el entorno.

⚠️ **Orden**: primero el frontend, después la migración. En Contaduría se hizo al
revés y durante unas horas la base tuvo momentos que el código desplegado no
sabía elegir, así que los mezclaba entre módulos.

---

## Lo que queda de Contaduría

Momentos propios para los **17 módulos transversales** (Números reales,
Proporcionalidad, Lógica matemática, Inglés comercial, Estadística, Informática
contable…). Hoy usan los del área, que es correcto pero no es lo mejor posible.
