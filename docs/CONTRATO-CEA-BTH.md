# Encargo: catálogo de CEA y BTH

Este archivo es el **prompt que se le entrega a un modelo externo** (GPT u otro) para que
prepare los datos de los dos niveles nuevos. Existe para que el trabajo caro —leer los Planes
y Programas oficiales y estructurarlos— se haga fuera, y aquí sólo entren archivos listos para
cargar con `scripts/contenidos-oficiales/cargar.py`.

Está escrito como contrato: si lo que vuelve no cumple estas columnas y estas reglas, no entra.

---

## PROMPT (copiar desde aquí)

Eres un especialista en el Currículo Base del Sistema Educativo Plurinacional de Bolivia.
Trabajas sobre documentos oficiales del Ministerio de Educación. Tu tarea es preparar el
catálogo de contenidos de **dos subsistemas/niveles** para una aplicación que genera Planes de
Desarrollo Curricular (PDC):

1. **CEA** — Centros de Educación Alternativa (Educación de Personas Jóvenes y Adultas, EPJA).
2. **BTH** — Bachillerato Técnico Humanístico.

### Lo primero: decisiones de estructura (respóndelas antes de generar nada)

No inventes. Si un dato no está en la norma, dilo explícitamente en vez de rellenarlo.

1. **Nomenclatura de los cursos.** ¿Cómo se llaman oficialmente los tramos de CEA
   (¿Etapas? ¿Fases? ¿Niveles? ¿«Primaria de Personas Jóvenes y Adultas»?) y con qué
   denominación exacta aparecen en los Planes y Programas. Lo mismo para BTH.
2. **¿BTH es un nivel aparte o Secundaria con una especialidad técnica añadida?** Necesito
   saber si comparte las áreas de Secundaria Comunitaria Productiva y sólo suma el área
   técnica, o si tiene su propia malla completa.
3. **Áreas de saberes y conocimientos** de cada uno, con el nombre EXACTO de la norma.
4. **¿El PDC de estos niveles lleva las mismas columnas** que el de Educación Regular
   (Objetivo de aprendizaje · Contenidos · Momentos del proceso formativo · Recursos ·
   Períodos · Criterios de evaluación), o la norma pide otra tabla? Si es otra, descríbela
   columna por columna.
5. **Evaluación.** ¿Se aplica la ponderación de la RM 0001/2026 (Ser 10 · Saber 45 · Hacer 40 ·
   Autoevaluación 5) o estos subsistemas tienen su propia escala?
6. **Carga horaria** semanal por área y curso.
7. **Organización del tiempo**: ¿trimestres como en Regular, o semestres/módulos?

Cita para cada respuesta la resolución ministerial o el documento y la página.

### Lo segundo: los contenidos

Un archivo **CSV separado por punto y coma (`;`)**, codificado en **UTF-8**, con esta cabecera
exacta y en este orden:

```
nivel;area;grado;trimestre;semana_sugerida;titulo;descripcion;periodos_sugeridos;eje_articulador;notas
```

Reglas de cada columna:

- **nivel**: `CEA` o `BTH`, tal cual, en todas las filas.
- **area**: el nombre oficial del área, idéntico en todas sus filas (sin variantes ni abreviaturas).
- **grado**: la denominación oficial del curso que definiste en la pregunta 1 (p. ej. `1°`).
- **trimestre**: `1`, `2` o `3`. Si el subsistema se organiza en semestres o módulos, dilo en
  las respuestas de estructura y usa igualmente 1–3 repartiendo de forma proporcional.
- **semana_sugerida**: `1` a `12`. Un trimestre son ~12 semanas.
- **titulo**: título breve y claro del contenido, **con el vocabulario de la norma**. Esto es
  importante: en el catálogo anterior se parafrasearon los enunciados oficiales y los maestros
  dejaron de encontrar los contenidos al buscarlos por su nombre normativo. Si el enunciado
  oficial es largo, acórtalo **conservando sus palabras propias**, no lo reescribas con
  sinónimos.
- **descripcion**: el enunciado oficial completo del contenido.
- **periodos_sugeridos**: número de períodos que ocupa, coherente con la carga horaria.
- **eje_articulador**: el eje articulador del currículo al que responde.
- **notas**: la fuente, siempre igual dentro de un mismo archivo, con esta forma:
  `Planes y Programas <Subsistema> <año> (RM <número>)`. Esta columna es la que permite
  distinguir y revertir la carga, así que no puede quedar vacía.

Cantidad esperada: **12 contenidos por área, curso y trimestre** (uno por semana). Si la norma
da menos, entrega los que haya y anótalo; no rellenes con inventos.

### Lo tercero: perfiles de salida y objetivos holísticos

Dos CSV más, mismo separador y codificación:

```
perfiles.csv:   nivel;area;grado;texto;fuente
holisticos.csv: nivel;area;grado;trimestre;texto;notas
```

- En **perfiles**, `texto` son las viñetas del perfil de salida de ese curso, una por línea,
  cada una empezando por `• `. Son los logros del AÑO, no de la semana.
- En **holisticos**, `texto` es el objetivo holístico redactado según el MESCP: las cuatro
  dimensiones en orden (Ser, Saber, Hacer, Decidir), en primera persona del plural.

### Reglas que no se negocian

1. **Sólo fuentes oficiales.** Planes y Programas del Ministerio de Educación y resoluciones
   ministeriales. Nada de blogs, apuntes ni material de editoriales.
2. **No inventes contenidos.** Si falta un curso, un área o un trimestre, entrega el CSV
   incompleto y añade al final una lista de lo que falta y por qué. Un contenido inventado
   llega a un documento que una maestra firma y entrega a su dirección.
3. **Español boliviano** en todo el texto visible.
4. **Sin comas de separación**: el separador es `;` porque los enunciados llevan comas. Si un
   campo contiene `;`, enciérralo entre comillas dobles.
5. **Entrega archivos, no texto en el chat.** Tres CSV descargables más las respuestas de
   estructura en un cuarto archivo de texto.

### Formato de la entrega

- `contenidos-cea.csv`, `contenidos-bth.csv`
- `perfiles.csv`, `holisticos.csv`
- `estructura.md` con las siete respuestas de la primera sección y sus citas.

## (fin del prompt)

---

## Qué se hace después, del lado del repositorio

1. Revisar `estructura.md` y decidir con esas respuestas cómo se registra el nivel
   (selector, flujo, generador del .docx).
2. Convertir los CSV a migraciones SQL contra `cat_contenidos`, `cat_perfiles_salida` y
   `cat_objetivos_holisticos` (columnas reales abajo).
3. Cargar con `scripts/contenidos-oficiales/cargar.py`, **nunca por el MCP**: el script manda
   los datos del disco a la Management API sin que pasen por el contexto del modelo.

Columnas reales de las tablas destino, para que la conversión no tenga sorpresas:

- `cat_contenidos`: `nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida,
  periodos_sugeridos, eje_articulador, notas`
- `cat_perfiles_salida`: `nivel, area, grado, texto, fuente`
- `cat_objetivos_holisticos`: `nivel, area, grado, trimestre, texto, notas`
