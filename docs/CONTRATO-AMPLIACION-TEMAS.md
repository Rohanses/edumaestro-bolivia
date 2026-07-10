# Contrato para ampliar el catálogo de temas (encargo a otra IA)

Este documento tiene DOS partes:

1. **PROMPT MAESTRO** — cópialo tal cual a la otra IA (ChatGPT, Gemini, etc.), junto con el
   markdown de los Planes y Programas 2025 de la materia y la lista de temas ya existentes.
2. **Qué te devuelve** — un único bloque JSON que me pasas a mí; yo lo valido, genero el SQL,
   lo aplico en Supabase (idempotente, doble ejecución), verifico y despliego.

El objetivo por contexto (nivel·área·grado·trimestre) es llegar a **12 temas** = 4 por mes × 3
meses. Se SUMA a lo existente (no reemplaza): por eso te paso la lista de los que ya hay, para
que la otra IA solo redacte los que faltan.

---

## 1) PROMPT MAESTRO (copiar a la otra IA)

> Eres redactor curricular del Sistema Educativo Plurinacional de Bolivia (SEP/MESCP). Vas a
> redactar temas de catálogo para una app que arma Planes de Desarrollo Curricular (PDC). Te
> adjunto (A) el temario oficial de una materia de los **Planes y Programas 2025** y (B) la lista
> de temas que YA existen en la app para cada trimestre. Tu tarea: redactar SOLO los temas que
> faltan para llegar a **12 temas por trimestre** (4 por cada uno de los 3 trimestres, es decir
> completa cada trimestre hasta 12 en total), anclados al temario oficial, SIN repetir los que
> ya existen.
>
> **Formato de salida OBLIGATORIO**: un único bloque de código JSON con esta forma exacta (un
> objeto por área·grado, con su arreglo de temas). No agregues texto fuera del JSON.
>
> ```json
> {
>   "LOTE": [
>     {
>       "nivel": "Secundaria",
>       "area": "Física",
>       "grado": "3°",
>       "periodos": 4,
>       "fuente": "Planes y Programas 2025 (Física, Secundaria)",
>       "temas": [
>         {
>           "trimestre": 1,
>           "semana": 3,
>           "mes": 3,
>           "eje": "Educación científica y tecnológica",
>           "titulo": "Título breve y claro del tema",
>           "descripcion": "2-4 frases con los subtemas oficiales que abarca el tema.",
>           "seqTitulo": "Título evocador de la secuencia (con punto final).",
>           "seqCorta": "Una frase que resume la secuencia.",
>           "enfoque": "investigativa",
>           "materiales": "basicos",
>           "practica": "PARTIDA desde una experiencia/situación concreta y nombrada; describe QUÉ se hace con ejemplos entre paréntesis. 2 cláusulas, ~140-180 caracteres. 1a persona plural.",
>           "teoria": "SISTEMATIZACIÓN: nombra el CONCEPTO CLAVE (puede en mayúsculas) seguido de ':' y enumera sus elementos/subtemas oficiales, cerrando con el para qué. ~140-180 caracteres. 1a persona plural.",
>           "produccion": "ELABORACIÓN de un producto observable + CÓMO se hace (en parejas/grupos/con la comunidad) + nota de participación o inclusión. ~140-180 caracteres. 1a persona plural.",
>           "valoracion": "Reflexión METACOGNITIVA con 4 preguntas (¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve?) MÁS una frase de síntesis de cierre ('Valoramos X como Y.' / 'Asumimos X.').",
>           "ser": "Criterio actitudinal (valora/asume/respeta...).",
>           "saber": "Criterio conceptual (comprende/identifica/distingue...).",
>           "hacer": "Criterio procedimental (resuelve/elabora/construye...)."
>         }
>       ]
>     }
>   ]
> }
> ```
>
> **CALIDAD (no entregues textos genéricos):** cada tema debe leerse como un plan de clase real y
> boliviano. `descripcion` de 2-3 frases (qué se trabaja y para qué). Momentos anclados al
> contexto boliviano y comunitario (juegos/saberes/lugares reales, la comunidad, la Madre Tierra,
> el ayni), no frases abstractas tipo "realizamos ejercicios". La `practica` parte de una
> experiencia o situación CONCRETA y nombrada; la `produccion` rinde un logro observable.
> Terminología técnica correcta. Varía el `eje` según el tema.
>
> **DESGLOSE DE LOS MOMENTOS (crítico — no entregues frases sueltas):** cada momento debe estar
> DESGLOSADO, no ser una sola frase escueta. Apunta a **2 cláusulas / ~140-180 caracteres** por
> momento. Compara:
> - ❌ POBRE (una frase plana): *«Explicamos la importancia de la coordinación de piezas para dar mate.»*
> - ✅ RICO (desglosado): *«Analizamos el JAQUE MATE como final de la partida: la coordinación de piezas, el control de las casillas de escape y la diferencia entre jaque (amenaza) y mate (sin salida).»*
> La `teoria` nombra el concepto clave y ENUMERA sus elementos con «:»; la `practica` da ejemplos
> concretos entre paréntesis; la `produccion` dice el producto Y cómo se elabora; la `valoracion`
> cierra con una frase de síntesis después de las 4 preguntas.
>
> **REGLAS ESTRICTAS (si no se cumplen, el tema se rechaza):**
>
> 1. **Valores permitidos (exactos, en minúscula):**
>    - `enfoque`: `ludica` | `investigativa` | `cultural` | `productiva` | `creativa` | `integrada`
>    - `materiales`: `basicos` | `naturales` | `tecnologicos` | `mixto`
>    - `trimestre`: `1` | `2` | `3` (número, no texto)
>    - `semana`: número **1 a 4** (posición del tema dentro de un PDC mensual, NO la semana del
>      trimestre). Usa 3 y 4 para los temas nuevos si los existentes ya ocupan 1 y 2.
>    - `mes`: número **1 a 12** (mes calendario aproximado: T1≈2-4, T2≈5-7, T3≈9-11).
> 2. **Momentos del proceso formativo** (`practica`, `teoria`, `produccion`, `valoracion`):
>    - Redactados en **1.ª persona del plural** ("Observamos…", "Sistematizamos…", "Elaboramos…").
>    - **DESGLOSADOS: 2 cláusulas, ~140-180 caracteres cada uno** (no una frase corta y plana).
>    - NO escribas la etiqueta "(Práctica)" etc. al final: la app la añade sola.
>    - `teoria`: nombra el CONCEPTO CLAVE y enumera sus elementos/subtemas con «:».
>    - `practica`: parte de una situación concreta y da ejemplos entre paréntesis.
>    - `produccion` rinde un producto concreto y observable (lámina, maqueta, texto, experimento,
>      campaña, etc.) e indica CÓMO se elabora (en parejas/grupos/con la comunidad).
>    - La `valoracion` SIEMPRE es metacognición del estudiante sobre SU aprendizaje (las 4
>      preguntas de arriba) y CIERRA con una frase de síntesis ("Valoramos X como Y." / "Asumimos X.").
> 3. **Criterios** `ser`/`saber`/`hacer`: uno por dimensión, una frase, coherentes con el tema.
> 4. **Ortografía**: NO uses apóstrofos tipográficos ('), comillas curvas (" "), ni contracciones
>    con apóstrofo. Usa comillas latinas «» si necesitas entrecomillar. (El sistema rechaza el
>    patrón letra-apóstrofo-letra.)
> 5. **Tono por nivel**:
>    - **Inicial y Primaria**: lenguaje sencillo, juego, material concreto, el cuerpo, la familia,
>      la comunidad, la Madre Tierra.
>    - **Secundaria**: más analítico, con laboratorio, proyecto, investigación, pensamiento crítico.
> 6. **Ejes articuladores** (`eje`): usa uno de los ejes del SEP coherente con el área. Ejemplos
>    frecuentes: "Educación científica y tecnológica", "Educación productiva territorial",
>    "Educación intracultural, intercultural y plurilingüe", "Educación para la convivencia con
>    valores sociocomunitarios", "Educación comunitaria", "Vida Tierra Territorio",
>    "Despatriarcalización".
> 7. **`periodos`** por grupo: úsalo tal como te lo indique (por defecto **4**; Matemática de
>    Primaria 1°-3°=5 y 4°-6°=7; Secundaria=6).
> 8. **No repitas** ningún tema (ni con otro título) que ya esté en la lista de existentes que te
>    paso. Completa cada trimestre hasta tener 12 en total (existentes + nuevos).
>
> Entrega SOLO el JSON, listo para copiar.

---

## 2) Qué haces tú (el usuario) y qué hago yo

**Tú (puente):**
1. Por cada materia, me pides la **lista de temas existentes** (yo la saco de Supabase en 1
   consulta) o me dices "dame el encargo de <materia>": te devuelvo el prompt de arriba ya
   rellenado con los existentes.
2. Se lo das a la otra IA junto con el markdown 2025 de esa materia.
3. Me pegas el JSON que te devuelva (puede ser de varias materias/grados en un solo bloque).

**Yo (brazo operativo), al recibir el JSON:**
1. Lo guardo como `datos.json` y corro `node scripts/generar-ampliacion.mjs datos.json`
   (ya acepta JSON; valida enfoque, materiales, semana, mes, apóstrofos y campos faltantes).
2. **QA de integración**: consulto Supabase y descarto cualquier tema cuyo título ya exista en
   ese contexto (evita duplicados aunque el patrón ya es idempotente), y reviso que cada
   contexto quede en 12.
3. Aplico el/los seed(s) en Supabase con **doble ejecución** (prueba de idempotencia) y verifico
   conteos.
4. `git commit` + `push` (deploy automático) y actualizo la memoria del proyecto.

---

## 3) Qué conviene delegar y qué NO

| Trabajo | ¿Delegar a otra IA? | Por qué |
|---|---|---|
| Redactar los temas (texto de secuencias, criterios) | **SÍ** | Es generación de texto pura; no necesita acceso al repo ni a Supabase. Es lo más voluminoso. |
| Decidir qué temas faltan por contexto | Compartido | La otra IA propone desde el temario oficial; yo confirmo contra el estado real en Supabase. |
| Generar el SQL idempotente | **NO** | Formato exacto, escapes, constraints. Lo hace mi generador. |
| Aplicar en Supabase, verificar, git, deploy | **NO** | Requiere credenciales, Management API, idempotencia y trazabilidad. |
| Mantener coherencia/QA (no duplicar, 12 por contexto, constraints) | **NO** | Es control de calidad técnico; lo hago yo al integrar. |

En resumen: **la otra IA redacta, yo integro y despliego.**
