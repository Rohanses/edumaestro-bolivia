# Plan Técnico — Fase 1 (MVP comercializable)

> Documento maestro de ejecución. Para cada feature describe **archivos
> afectados, dependencias, esfuerzo y orden recomendado**. Pensado para
> que cualquier desarrollador (o yo mismo en otra sesión) pueda
> continuar sin perder contexto.

**Última actualización:** 2026-06-11  ·  **Estado:** Plan aprobado, ejecución pendiente

---

## 0. Decisiones de producto ya firmadas

| Decisión | Valor |
|---|---|
| Motor de contenido | Catálogo curado (sin IA en MVP) |
| Idioma | Español estándar boliviano |
| Plan Free | Bs. 0/mes — 3 PDCs/mes |
| Plan Pro | **Bs. 39/mes** — ilimitado + features Fase 1 |
| Plan Institucional | **Bs. 199/mes** — hasta 10 docentes + panel director |
| Stack | React 19 + Vite 6 + Tailwind v4 + Supabase (sin Edge Function de IA en MVP) |

---

## 1. Schema de base de datos (✅ aplicado)

Detalle de las 9 tablas en producción. Ver [`supabase/catalogo-schema.sql`](../supabase/catalogo-schema.sql) para el DDL exacto.

### Tablas catálogo SEP (lectura pública para usuarios autenticados)

| Tabla | Propósito | Columnas clave |
|---|---|---|
| `cat_objetivos_aprendizaje` | Objetivos mensuales redactados | `nivel`, `area`, `grado`, `trimestre`, `num_pdc?`, `texto`, `variante`, `ejes[]` |
| `cat_contenidos` | Contenidos curriculares oficiales | `nivel`, `area`, `grado`, `trimestre`, `titulo`, `semana_sugerida?`, `periodos_sugeridos`, `eje_articulador` |
| `cat_momentos_formativos` | Actividades en 1ª persona plural | `nivel`, `area`, `momento`, `contenido_id?`, `texto`, `recursos_ids[]` |
| `cat_criterios_evaluacion` | Criterios SER/SABER/HACER | `nivel`, `area`, `dimension`, `texto`, `contenido_id?` |
| `cat_recursos_didacticos` | Recursos por área | `area`, `nivel?`, `tipo`, `titulo`, `autor?`, `url?` |

**RLS de catálogo:** `FOR SELECT TO authenticated USING (true)` en las 5 tablas. Solo `service_role` puede insertar (los seeds se aplican vía Management API).

### Tablas operativas nuevas

- `borradores_pdc` — 1 borrador por usuario (PK `user_id`), columna `datos jsonb` con el estado completo del formulario + `paso smallint`. Trigger `trg_touch_borrador` actualiza `updated_at` en cada cambio.
- `unidades_educativas` — base mínima para Fase 2 (panel del director). Incluye `codigo_invitacion text UNIQUE`.

### Columnas añadidas

- `pdcs.clonado_de uuid` — FK al PDC origen cuando se duplica.
- `pdcs.origen text` — `manual` | `catalogo` | `ia` | `clonado` (default `manual`).
- `users.unidad_educativa_id uuid` — FK a la UE del docente.
- `users.rol text` — `docente` | `director` | `admin` (default `docente`).

### Índices creados

`idx_objetivos_filtros`, `idx_contenidos_filtros`, `idx_momentos_filtros`, `idx_momentos_contenido`, `idx_criterios_filtros`, `idx_recursos_filtros`, `idx_pdcs_user_fecha`. Cubren los filtros más frecuentes del frontend.

---

## 2. Features Fase 1 — orden de ejecución

Las features se construyen en este orden porque cada una desbloquea a la siguiente.

### 2.1 Selector del catálogo SEP (★ habilitador)

**Por qué primero:** Sin selectores conectados al catálogo, el resto de features funcionan sobre texto libre y se sienten genéricas.

**Archivos a crear:**
- `src/hooks/useCatalogoSEP.js` — fetch + caché en memoria de las 5 tablas, filtros por `nivel`/`area`/`grado`/`trimestre`.
- `src/components/SelectorCatalogo.jsx` — combo con búsqueda (input de texto + lista filtrada) + botón "+ Personalizar" que pasa a textarea libre.

**Archivos a modificar:**
- `src/pages/NuevoPDC.jsx` Paso 2 — los textareas pasan a `<SelectorCatalogo>` con prop `categoria`.

**Modelo de interacción:**
1. Usuario llega al campo "Contenido Semana 1" → la app sugiere automáticamente las 3-5 piezas del catálogo que coinciden con su nivel/área/grado/trimestre.
2. Click en una → se inserta en el campo.
3. Botón "Cambiar" → rota a la siguiente variante.
4. Botón "Escribir el mío" → convierte el campo en textarea libre.

**Esfuerzo:** 6-8 horas.

---

### 2.2 Modo edición inline post-generación

**Por qué:** Sin esto el usuario debe regenerar todo si quiere cambiar una frase. Mata la usabilidad.

**Archivos a modificar:**
- `src/pages/NuevoPDC.jsx` Paso 3 — el botón "Generar" ahora **rellena el formulario** (no crea texto bloqueado). El visor de stream existente (`StreamBox`) queda como overlay opcional; al terminar, el contenido pasa a los campos del Paso 2 ya editables.
- `src/lib/docxGenerator.js` — pequeño ajuste: usar siempre el estado actual del formulario, no el `texto_generado`.

**Cambio mental clave:** El flujo se vuelve "rellenar formulario → exportar". La IA o el catálogo son **una forma de pre-rellenar**, no el producto final.

**Esfuerzo:** 4-6 horas (es más refactor que código nuevo).

---

### 2.3 Auto-guardado del borrador

**Por qué:** Imprescindible para confianza. Cero retrabajo si se cae la luz/conexión.

**Estrategia híbrida:**
- `localStorage` cada 3 segundos (instantáneo, funciona offline).
- Sincroniza con `borradores_pdc` cada 30 segundos o al hacer pausa de ≥5s sin teclear.

**Archivos a crear:**
- `src/hooks/useAutoguardado.js` — recibe `(datos, paso)`, hace debounce de localStorage y syncea a Supabase. Devuelve `{ ultimoGuardado, sincronizado, error }`.

**Archivos a modificar:**
- `src/pages/NuevoPDC.jsx` — usa el hook; muestra "Guardado hace X seg" en el footer del formulario.
- `src/pages/Dashboard.jsx` — botón "Continuar borrador" si existe `borradores_pdc` para el usuario.

**Esfuerzo:** 3-4 horas.

---

### 2.4 Clonar PDC del historial

**Por qué:** Feature más rentable del Pro. Un docente con 12 PDCs/trimestre se ahorra horas.

**Archivos a crear:**
- `src/lib/pdcUtils.js` — función `clonarPDC(pdcOriginal)` que devuelve un objeto listo para `setF` del formulario, con `clonado_de = pdcOriginal.id` y `origen = 'clonado'`.

**Archivos a modificar:**
- `src/components/PDCCard.jsx` — botón "Duplicar" (icono de copiar).
- `src/pages/Historial.jsx` — acción "Duplicar" en cada fila.
- `src/pages/NuevoPDC.jsx` — acepta `?clonarDe=<id>` por URL search param: si está, busca el PDC y prellena el formulario.

**Esfuerzo:** 3-4 horas.

---

### 2.5 Dictado por voz

**API:** Web Speech API nativa (`SpeechRecognition` / `webkitSpeechRecognition`). Sin servicios externos, cero costo.

**Archivos a crear:**
- `src/hooks/useDictado.js` — wrapper de Web Speech API con `{ escuchando, transcripcion, iniciar, parar, soportado, error }`. Idioma `es-BO`.
- `src/components/BotonDictado.jsx` — botón de micrófono que aparece junto a los textareas. Estado visual: idle / escuchando (pulso rojo) / no soportado (deshabilitado con tooltip).

**Archivos a modificar:**
- `src/pages/NuevoPDC.jsx` Paso 2 — agregar `<BotonDictado>` junto a los textareas de objetivo y momentos.
- `src/components/SelectorCatalogo.jsx` — cuando está en modo "Escribir el mío", aparece el botón de dictado.

**Notas técnicas:**
- iOS Safari: requiere user gesture explícito en cada inicio.
- Firefox no soporta; mostrar el botón deshabilitado con tooltip "Funciona mejor en Chrome o Edge".
- El reconocimiento online sufre con mala conexión; tener mensaje claro de error.

**Esfuerzo:** 4-6 horas.

---

### 2.6 Vista previa antes de descargar

**Estrategia:** HTML que replica la estructura del `.docx` (tablas SEP), no preview real del Word. Visual idéntico al ojo.

**Archivos a crear:**
- `src/components/PDCPreview.jsx` — recibe los mismos `datos` que `docxGenerator` y renderiza HTML con clases Tailwind que imitan: A4 (`max-w-[816px]`), tabla de datos referenciales, tabla principal de desarrollo, tabla de adaptaciones.

**Archivos a modificar:**
- `src/pages/NuevoPDC.jsx` Paso 3 — botón "Ver vista previa" antes de "Descargar .docx". Abre modal a pantalla completa con `<PDCPreview>`.

**Detalles visuales:**
- Mismos colores que el .docx: encabezados `#003DA5`, etiquetas `#D6E4FF`, gris `#F2F2F2`.
- Fuente `Arial` (no Inter) en el preview para fidelidad.
- Botón "Editar" lleva al paso 2 con scroll al campo correcto.

**Esfuerzo:** 6-8 horas.

---

### 2.7 Compartir por WhatsApp

**Implementación:** Enlace `https://wa.me/?text=<mensaje>` con un mensaje pre-armado. WhatsApp Web abre en pestaña nueva.

**Caveat importante:** `wa.me` **no permite adjuntar archivos**. La estrategia es:
1. Descargar el `.docx` automáticamente.
2. Abrir WhatsApp con el mensaje pre-redactado.
3. El docente arrastra el archivo al chat (instrucción clara en un toast: "Adjunta el archivo que se acaba de descargar").

**Archivos a modificar:**
- `src/pages/NuevoPDC.jsx` Paso 3 — botón "Enviar por WhatsApp" (verde) al lado de "Descargar .docx".
- `src/components/PDCCard.jsx` y `src/pages/Historial.jsx` — misma acción para PDCs guardados.

**Texto pre-armado:**
```
Buenos días, le comparto mi PDC del [Mes] - [Área] - [Grado].
Generado con EduMaestro Bolivia. Saludos cordiales.
```

**Esfuerzo:** 2 horas.

---

## 3. Orden global recomendado y semana de trabajo

| Día | Feature | Horas | Acumulado |
|---|---|---|---|
| 1 | 2.1 Selector catálogo SEP | 7h | 7h |
| 2 | 2.2 Edición inline post-generación | 5h | 12h |
| 3 | 2.3 Auto-guardado | 4h | 16h |
| 4 (mañana) | 2.4 Clonar PDC | 4h | 20h |
| 4 (tarde) | 2.5 Dictado por voz (parte 1) | 3h | 23h |
| 5 (mañana) | 2.5 Dictado por voz (parte 2) + ajustes | 3h | 26h |
| 5 (tarde) | 2.7 WhatsApp | 2h | 28h |
| 6 | 2.6 Vista previa | 7h | 35h |
| 7 | QA, polish, pruebas en móvil real | 6h | 41h |

**Total estimado:** ~40 horas. Una semana intensa o 2 semanas a ritmo cómodo.

---

## 4. Dependencias entre features

```
2.1 Catálogo ──┬──> 2.2 Edición inline ──┐
               │                          ├──> 2.6 Vista previa
               └──> 2.3 Auto-guardado ───┘            │
                          │                            v
2.4 Clonar ────────────────┴───────────────────> 2.7 WhatsApp
2.5 Dictado (independiente, puede ir en cualquier momento ≥2.1)
```

- **2.6 Vista previa requiere 2.2** porque debe poder mostrar el estado editado del formulario.
- **2.7 WhatsApp requiere 2.6** ideal porque el docente quiere verificar antes de compartir, pero técnicamente puede ir antes.
- **2.4 Clonar requiere `clonado_de` y `origen`** (ya en la base de datos ✅).
- **2.5 Dictado es independiente** una vez que los textareas existen (2.1 trae los selectores y los reemplazos por textareas libres).

---

## 5. Métricas para validar el MVP en producción

Una vez desplegado, monitorear semanalmente:

| Métrica | Objetivo MVP |
|---|---|
| % de PDCs generados desde catálogo (vs en blanco) | > 70% |
| % de PDCs duplicados de uno anterior | > 30% (a los 2 meses) |
| Tiempo medio para completar un PDC | < 8 min (vs 2-3h sin la app) |
| Uso del dictado por voz | > 15% de usuarios lo prueban al menos una vez |
| Conversión Free → Pro | > 5% en los primeros 60 días |
| % PDCs descargados pero no guardados en historial | < 25% (síntoma de problema de confianza) |

Implementar telemetría mínima: registrar en `pdcs.origen` ya da bastante visibilidad. Para uso de dictado/preview/whatsapp se puede añadir un `events` table en Fase 2 o usar [Plausible](https://plausible.io) (gratis hasta 10k eventos/mes).

---

## 6. Riesgos identificados y mitigación

| Riesgo | Probabilidad | Impacto | Mitigación |
|---|---|---|---|
| Catálogo SEP queda corto (no cubre todas las áreas) | Media | Alto | Se inicia con áreas más usadas (Mate/Comu/EF Primaria) y se completa por demanda |
| Web Speech API no funciona en navegadores específicos del público (UC, Samsung Browser) | Media | Bajo | Detección con `('webkitSpeechRecognition' in window)` y deshabilitar botón con mensaje claro |
| Usuarios suben PDCs idénticos al banco (poca personalización) | Alta | Bajo | No es problema; es lo que esperan. Los directores no comparan PDCs entre docentes |
| Auto-guardado choca con cambios manuales del usuario | Baja | Medio | Debounce de 3s + indicador visual "Guardando…" → "Guardado hace 3s" |
| WhatsApp Web bloquea el método `wa.me` en el futuro | Baja | Medio | Alternativa: usar `mailto:` para email al director |
| Conflicto entre dictado y auto-guardado | Media | Bajo | El dictado modifica el state como una entrada normal, dispara el auto-guardado natural |

---

## 7. Checklist pre-ejecución

Antes de empezar a codear Fase 1, confirmar:

- [x] Schema aplicado en Supabase (9 tablas en `public`)
- [x] Precios actualizados en `Perfil.jsx` y `UpgradeModal.jsx`
- [x] Documento técnico aprobado por el product owner (este archivo)
- [ ] Repo GitHub con documentos SEP recibido (URL: `_________________`)
- [ ] Muestra de calibración del catálogo (10 piezas) aprobada
- [ ] Catálogo completo (~600 piezas) cargado en las 5 tablas
- [ ] Tests manuales en Chrome desktop, Chrome Android, Safari iOS

Una vez los 3 últimos checks estén marcados, **arranca la implementación de la sección 2** en el orden propuesto.

---

## 8. Lo que NO va en Fase 1 (recordatorio)

Postergado a Fase 2 o más adelante, en orden de prioridad esperada:

1. **Generador de Plan Anual Bimestralizado (PAB)** — diferencial enorme para Pro.
2. **Panel del director** (justifica el plan Institucional).
3. **Frases tipo en lenguas originarias** (Aymara/Quechua/Guaraní).
4. **Banco compartido de PDCs entre docentes** (modo marketplace).
5. **Comentarios y aprobación digital** del director.
6. **Calendario escolar oficial integrado**.
7. **App nativa** (la PWA debe demostrar limitaciones primero).
8. **Generador de plan de aula diario** + **informes a padres**.

---

**Aprobado para ejecución.** Próximo paso: recibir el link del repo GitHub con los documentos SEP y comenzar la **fase pedagógica**: muestra de calibración de 10 piezas para Matemática-Primaria-3°-Trim 1.
