# Análisis pedagógico — Base del catálogo SEP

> **Documento de calibración** del catálogo de EduMaestro Bolivia.
> Producido tras lectura profunda de:
> RM N°0001/2026, Reglamento de Evaluación del Desarrollo Curricular,
> Currículo Base 2023, Lineamientos Curriculares 2023,
> Plantillas oficiales PDC 2026 (Inicial · Primaria · Secundaria · Multigrado),
> y 6 PDCs llenos reales (Inicial, Primaria, Multigrado, 3 de Secundaria).
>
> **Fecha:** 2026-06-11
> **Estado:** A validar por el usuario antes de producir el catálogo completo.

---

## 1. Marco normativo vigente

### 1.1 Normas confirmadas para 2026

| Documento | Estado | Aplica a |
|---|---|---|
| RM N°0001/2026 (Normas Generales Gestión Educativa) | **VIGENTE** | Todo el Subsistema de Educación Regular |
| Reglamento de Evaluación del Desarrollo Curricular (gestión 2024) | **VIGENTE** | Evaluación de las 4 dimensiones |
| Currículo Base SEP 2023 (RM 1040/2022) | **VIGENTE** | Bases, fundamentos y principios del MESCP |
| Planes y Programas 2023 (Inicial/Primaria/Secundaria) | **VIGENTES** | Contenidos curriculares por nivel y grado |
| Plantillas PDC 2026 | **VIGENTES** | Formato del documento `.docx` final |

### 1.2 Calendario oficial 2026 (Art. 4 RM)

- **Trimestre 1**: 2 de febrero – 8 de mayo (66 días hábiles)
- **Trimestre 2**: 11 de mayo – 31 de agosto (68 días hábiles, incluye 10 días de descanso pedagógico)
- **Trimestre 3**: 1 de septiembre – 2 de diciembre (66 días hábiles)
- **Total**: 200 días hábiles

Estas fechas se pueden precargar en el formulario de "Nuevo PDC" como sugerencias por trimestre, dejando al docente ajustar el rango exacto.

### 1.3 Cambio normativo importante (Art. 5 RM 0001/2026)

> El **PDC sustituye y unifica** la intencionalidad que antes cumplían el Proyecto Socioproductivo (PSP) y el Plan de Convivencia Pacífica y Armónica (PCPA).

**Implicación en el catálogo:** los momentos formativos y criterios deben integrar componentes sociocomunitario y de convivencia, no solo académicos. El SER puede expresarse en términos de convivencia, no solo de actitud individual.

> **Aplicado en el código (2026-08-17).** El nivel Multigrado había llegado con una sección de
> Proyecto Socioproductivo —dos campos en el formulario, dos filas en el Word y dos columnas en
> `users`— que contradecía este mismo artículo, ya escrito aquí desde antes. Se eliminó por
> completo (migración `2026-08-17-quitar-psp.sql`). En multigrado esa intencionalidad la carga
> el **núcleo común**, que es obligatorio por `validarMultigrado()`.
>
> A nivel de unidad educativa, las actividades del PSP pasaron al **POA**; a nivel de aula las
> absorbe el PDC. Ambas lecturas son compatibles: el POA es el plan de la escuela, el PDC el
> del aula.
>
> **Lección de proceso:** la información correcta estaba en este archivo y aun así se mezcló lo
> contrario. Antes de agregar o quitar campos del documento entregable, hay que cruzarlo con
> esta sección. Por eso existe `CLAUDE.md` en la raíz.

### 1.4 Multi-área en Primaria e Inicial (CONFIRMADO)

Tras revisar 3 PDCs llenos reales:

- **Primaria**: el PDC real cubre 5 áreas en un solo documento (Comunicación, Matemática, Ciencias Naturales, Ciencias Sociales, Artes Plásticas).
- **Inicial**: organizado por **CAMPOS** (Cosmos y Pensamiento, Comunidad y Sociedad, Vida Tierra Territorio, Ciencia Tecnología y Producción), no por áreas individuales. Cada campo agrupa varias áreas.
- **Secundaria**: 1 PDC = 1 área = 1 docente especialista.
- **Multigrado**: 1 PDC cubre varios años de escolaridad (1°+2°+3° de Primaria juntos) con contenidos integrados por semana y objetivos diferenciados por año.

> **Precisión (2026-08-16, fuente actualizada el 2026-09-03).** Esta descripción se quedaba
> corta. Según `docs/referencias/pdc-multigrado-2026.md` §3 —apoyado en la RM 0001/2026—, **un PDC multigrado no
> es la suma de varios planes monogrado**: parte de un NÚCLEO COMÚN (experiencia,
> problema o producto que viven todos los años) y diferencia demanda, mediación y
> evidencia por año. Implementado en `src/constants/multigrado.js` (escalera de
> demanda por año y ejes de diferenciación) y `src/lib/multigradoDiferenciacion.js`.
>
> Ojo con los tres "multigrado" que la guía pide no confundir:
> 1. **Multiaño de Inicial/Primaria** — nivel `Multigrado` de la app.
> 2. **Modalidad de Atención Modular Multigrado de Secundaria** — nivel `Modular`.
> 3. **Maestros itinerantes de EPJA** (R.M. 0718/2025) — fuera de alcance: es
>    Educación Alternativa, con sus propios módulos y evaluación.
>
> Otro dato de la guía que afecta a TODA la app, no solo a multigrado: en 2026 el
> uso de celulares está prohibido para estudiantes y docentes durante el
> desarrollo educativo, así que los recursos deben priorizar material impreso,
> escritura a mano y material del contexto. Pendiente revisar el orden de
> prioridad del banco de recursos con ese criterio.

**Decisión:** Opción B (multi-área en Primaria/Inicial, mono-área en Secundaria) confirmada por evidencia oficial.

---

## 2. Dimensiones de evaluación (Art. 30-31 Reglamento)

El MESCP evalúa **CUATRO dimensiones integradas**: SER, SABER, HACER y DECIDIR. En el PDC sólo se redactan criterios para SER/SABER/HACER. DECIDIR se valora principalmente en la **Autoevaluación del estudiante** (Art. 29) y se integra con SER (Art. 29 II.f).

### SER — Valores observables en el comportamiento
- Práctica de principios y valores sociocomunitarios
- Actitudes, sentimientos y emociones
- Identidades y relaciones interculturales
- Espiritualidades en intra e interculturalidad

✅ **Patrón redaccional confirmado** (extraído de PDCs reales):
- *"Respeta el turno de palabra y escucha con atención e interés las producciones de sus compañeros."*
- *"Demuestra actitudes de responsabilidad durante los procesos de aprendizaje."*
- *"Evidencia compromiso, actitud colaborativa al trabajar en equipo."*
- *"Demuestra respeto al participar activamente en las actividades individuales y grupales."*

### SABER — Conocimiento teórico-conceptual verificable
- Saberes propios y científicos (planes y programas)
- Saberes técnico-tecnológicos y artísticos
- Conocimientos según nivel y grado

✅ **Patrón redaccional confirmado:**
- *"Identifica y describe las estructuras anatómicas del esqueleto."*
- *"Explica el concepto de términos semejantes y de las operaciones."*
- *"Reconoce al emisor, receptor, mensaje, canal y código."*
- *"Reconoce las características de los textos que lee."*

### HACER — Habilidades y destrezas demostrables
- Habilidades y destrezas en aplicación
- Uso de conocimientos para resolución de problemas
- Procesos técnicos orientados a la producción
- Investigación y experimentación

✅ **Patrón redaccional confirmado:**
- *"Identifica y agrupa términos semejantes y resuelve operaciones con expresiones algebraicas."*
- *"Resuelve ecuaciones de primer grado mediante el equilibrio de la igualdad."*
- *"Aplica los conceptos físicos en actividades prácticas y en la resolución de problemas."*

### DECIDIR — Voluntad comunitaria y compromiso (Art. 29 II)
NO se redacta como criterio separado en el PDC. Se valora:
- Voluntad con sentido comunitario
- Pensamiento crítico y propositivo
- Participación y compromiso social
- Emprendimiento socio-económico comunitario

**Va a la Autoevaluación del estudiante y al Cuaderno Pedagógico**, no al PDC mensual.

---

## 3. Estilo y tono del catálogo (basado en PDCs reales)

### 3.1 Objetivo de aprendizaje

**Estructura confirmada:**
```
[verbo en presente indicativo 3ª persona singular]
+ [contenido específico del mes]
+ [mediante / aplicando + estrategia metodológica]
+ [para qué finalidad práctica o social]
```

**Ejemplos extraídos:**
- *"Desarrolla capacidades de expresión oral y escrita mediante el análisis del cuento y la anécdota, aplicando los elementos de la comunicación y el uso del orden alfabético y series de palabras."*
- *"Comprende la anatomía y fisiología del sistema de locomoción: esqueleto de los animales en el aula."*
- *"Aplica y resuelve los términos semejantes y las operaciones con expresiones algebraicas para resolver ecuaciones de primer grado, utilizando procedimientos ordenados, con el propósito de interpretar resultados en el aula."*
- *"Comprende el movimiento como principio fundamental del Universo y del entorno cotidiano, identificando sus elementos, mediante la observación, la experimentación y la resolución de problemas en el aula."*

**Verbos recomendados:** Practica · Comprende · Desarrolla · Analiza · Aplica · Resuelve · Identifica · Reconoce · Demuestra · Explica · Construye · Produce.

### 3.2 Contenidos

Estructura: forma nominal (título + subtítulos), no oraciones. Pueden estar agrupados por bloque temático.

**Ejemplos extraídos:**
- *"La comunicación. La comunicación verbal y no verbal."*
- *"Tipos de esqueletos en las especies animales. Conformación general del esqueleto: número de huesos y peso del esqueleto humano. Terminología de planos y posiciones anatómicas."*
- *"Términos semejantes y su relación con la producción. Operaciones con expresiones algebraicas. Resolución de ecuaciones de primer grado."*

### 3.3 Momentos del proceso formativo

**Confirmación crítica:** redacción en **1ª persona plural inclusiva** (siempre). Etiqueta del momento al final entre paréntesis: (Práctica), (Teoría), (Producción), (Valoración).

**Verbos por momento (extraídos de PDCs reales):**

| Momento | Verbos típicos |
|---|---|
| **Práctica** | Observamos, Realizamos, Dialogamos, Exploramos, Recuperamos saberes previos, Jugamos, Nos organizamos, Cantamos, Identificamos, Conversamos |
| **Teoría** | Explicamos, Construimos el concepto, Conceptualizamos, Desarrollamos, Describimos, Analizamos, Diferenciamos, Sistematizamos, Definimos |
| **Producción** | Elaboramos, Generamos, Creamos, Diseñamos, Aplicamos, Resolvemos, Construimos, Producimos, Redactamos, Dibujamos |
| **Valoración** | Reflexionamos + preguntas metacognitivas (¿qué aprendí?, ¿cómo lo aprendí?, ¿qué dificultades tuve?, ¿cómo puedo aplicarlo?) |

### 3.4 Valoración metacognitiva — patrón verificado

✅ **CORRECTO (de PDC real, Primaria):**
> *"Reflexionamos: ¿Por qué es importante escuchar antes de responder? ¿qué aprendí? ¿cómo puedo aprender mejor? (Valoración)"*

✅ **CORRECTO (de PDC real, Secundaria - Biología):**
> *"Reflexionamos sobre la importancia de tener conocimientos sobre el esqueleto de los animales y respondemos lo siguiente: ¿Qué he aprendido sobre la estructura ósea? ¿cómo puedo aplicar este conocimiento en mi vida diaria? ¿qué preguntas o dudas me quedan sobre la estructura ósea? ¿Qué dificultades tuve con el contenido? (Valoración)"*

✅ **CORRECTO (de PDC real, Secundaria - Matemática):**
> *"Reflexionamos los aprendizajes alcanzados, identificando dificultades y fortalezas en el reconocimiento de términos semejantes mediante la evaluación, (Valoración)."*

### 3.5 Recursos didácticos

**Patrón confirmado:** recursos **específicos**, con autor y año cuando es texto.

✅ **Ejemplos válidos (de PDCs reales):**
- *Baldor, A. (2010). Álgebra (Edición revisada). Grupo Editorial Patria.*
- *Solomon. Biología (2013).*
- *Hewitt, P. G. (2019). Física conceptual (13.ª ed.). Capítulo 2: Descripción del movimiento.*
- *Ministerio de Educación. Texto de aprendizaje (2025).* ← **REPETIDO en TODOS los PDCs reales**
- *Ministerio de Educación. Prontuario de mis aprendizajes (2024).* ← **REPETIDO**
- *Video corto: "Términos semejantes y operaciones."*
- *Muestra de descalcificación; huesos de pollo, vinagre, recipientes de vidrio.*
- *Regla, cinta métrica, carritos, hojas milimetradas.*

❌ **A evitar (regla del system prompt):**
- *cuaderno, lápiz, bolígrafo, borrador* (asumidos como básicos).

🔥 **Hallazgo importante:** todos los PDCs reales mencionan el **Texto de aprendizaje (2025)** y el **Prontuario de mis aprendizajes (2024)** del Ministerio de Educación. Estos deben **estar precargados como recursos por defecto** en cada área del catálogo.

---

## 4. Decisiones de diseño para el catálogo

Con base en lo anterior, definimos las siguientes reglas para producir las ~600 piezas:

### 4.1 Tabla `cat_objetivos_aprendizaje`
- Redactar 2-3 **variantes** por (nivel, área, grado, trimestre).
- Verbo central en presente indicativo 3ª persona singular.
- Incluir "mediante / aplicando" para mostrar la estrategia.
- Finalizar con propósito ("para...", "con el propósito de...", "para resolver problemas en...").

### 4.2 Tabla `cat_contenidos`
- Para Inicial: organizar por **campo** + áreas dentro.
- Para Primaria/Secundaria: por área.
- Formato nominal con subtítulos.
- Asignar `semana_sugerida` (1-4) y `periodos_sugeridos` según carga horaria del área.
- Incluir `eje_articulador` cuando aplique (descolonización, despatriarcalización, productiva, etc.).

### 4.3 Tabla `cat_momentos_formativos`
- 3-5 actividades por contenido, distribuidas en los 4 momentos.
- **Siempre** en 1ª persona plural inclusiva.
- **Siempre** etiqueta del momento al final, entre paréntesis.
- **Para Valoración:** SIEMPRE preguntas metacognitivas (no "valoración del contenido").

### 4.4 Tabla `cat_criterios_evaluacion`
- Cantidad mínima por carga horaria (regla del system prompt):
  - 2 períodos/sem: SER 2 · SABER 2 · HACER 2
  - 4+ períodos/sem: SER 2 · SABER 3 · HACER 3
- **SER:** valores observables, no contenido académico. 1-2 valores por criterio.
- **SABER:** verbos: identifica, reconoce, explica, describe, comprende.
- **HACER:** verbos: aplica, resuelve, demuestra, ejecuta, elabora, produce.
- **DECIDIR:** NO se redacta como criterio en el PDC. Va al Cuaderno Pedagógico/Autoevaluación.

### 4.5 Tabla `cat_recursos_didacticos`
- Cada área tiene ~10-15 recursos: textos con autor/año, materiales específicos, videos con URL cuando aplique.
- **2 recursos transversales** precargados para TODAS las áreas:
  1. *Ministerio de Educación. Texto de aprendizaje (2025).*
  2. *Ministerio de Educación. Prontuario de mis aprendizajes (2024).*

---

## 5. Hallazgos importantes y advertencias

### 5.1 La autoevaluación y la evaluación comunitaria son obligatorias

- **Autoevaluación** (Art. 29): cada estudiante se autoevalúa cada trimestre. Valora SER y DECIDIR. Esto va al Cuaderno Pedagógico.
- **Evaluación comunitaria** (Art. 28): una vez por trimestre, con padres, director y comisión técnico pedagógica. Va al Cuaderno Pedagógico.

➡️ **Implicación para el módulo de Cuaderno Pedagógico:** ambas deben ser hojas dedicadas en el Excel.

### 5.2 Evaluación cualitativa con escala ED–DA–DO–DP (Art. 24)

La evaluación cualitativa usa cuatro rangos. Es trimestral. Estos rangos deben aparecer en la hoja de evaluación del Cuaderno Pedagógico Excel.

### 5.3 La cantidad de PDC al año

Según los PDCs reales: en el **Trimestre 1** hay 1 PDC mensual (PDC N° 1 para el mes de febrero, PDC N° 2 para marzo-abril, etc.). El campo `num_pdc` en nuestro schema (1-3) puede ser insuficiente — el calendario 2026 tiene ~3 meses por trimestre, por lo que serían 3 PDC mensuales por trimestre = **9 PDC al año**.

**Acción sugerida:** ampliar el CHECK constraint del schema:
```sql
ALTER TABLE pdcs DROP CONSTRAINT pdcs_num_pdc_check;
ALTER TABLE pdcs ADD CONSTRAINT pdcs_num_pdc_check CHECK (num_pdc BETWEEN 1 AND 9);
```

Y en `cat_objetivos_aprendizaje` también.

### 5.4 Tono del PDC: PRÁCTICO antes que ABSTRACTO

Los PDCs reales son mucho más **concretos y operacionales** que el lenguaje del Currículo Base. Las actividades describen pasos específicos (jugar Simón pide, llevar el recado a la dirección, usar caja de tizas como balanza). El catálogo debe mantener ese tono.

### 5.5 Recursos del Ministerio: precargados como predeterminados

Todos los PDCs reales repiten los mismos dos recursos base. En la app, estos deben aparecer **automáticamente seleccionados** cuando el docente elige una semana, y debe poder agregar otros del catálogo.

---

## 6. Lo que necesito validar contigo antes de producir las ~600 piezas

1. ¿El **tono y estilo** detectado se alinea con tu expectativa? Revisa la muestra de calibración adjunta.
2. ¿Confirmas que **DECIDIR NO va en el PDC** (sólo en autoevaluación)? Esto es lo que dicen las plantillas oficiales y el Reglamento.
3. ¿Ampliamos `num_pdc` a **1-9** para cubrir los 9 PDCs anuales (3 por trimestre)? Recomiendo sí.
4. ¿Precargamos los **2 recursos base del Ministerio** como por defecto en cada PDC? Recomiendo sí.
5. ¿Algún ajuste regional/cultural específico que quieras incorporar (ej. ejemplos del altiplano, valles, oriente)? Por ahora redactaré en lenguaje universal boliviano.
