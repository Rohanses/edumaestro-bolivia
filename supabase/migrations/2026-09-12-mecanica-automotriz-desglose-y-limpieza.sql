-- Mecánica Automotriz · Paso 1 (lo que faltaba) y Paso 3 (limpieza)
-- Receta: docs/RUTA-CARRERA-BTH.md
--
-- POR QUÉ ESTA CARRERA PRIMERO: es la más usada de las 37 de BTH —5 maestros
-- distintos, casi la mitad de los PDC de BTH— y ya tenía el desglose numerado,
-- los 9 objetivos y los 3 perfiles. Le faltaba lo de abajo y el Paso 2.

-- ── 1. TRANSMISIONES I se quedó SIN desglose ────────────────────────────────
-- El módulo 13 (6° año, 1er trimestre) estaba con `descripcion` en NULL, así que
-- no se abría en temas: la celda 6°·T1 ofrecía 3 temas para 4 semanas, por
-- debajo del mínimo que pide un PDC.
--
-- El desglose SÍ está en el PDF oficial (pág. 16, columna del 1er trimestre). Se
-- perdió al extraerlo: el «1.» de «1. SISTEMA DE DIRECCIÓN» va en otra posición
-- de la línea y el extractor lo arrastró al título, dejando el enunciado 1 sin
-- número y el título como «TRANSMISIONES I SISTEMA DE DIRECCIÓN 1.». Verificado
-- palabra por palabra contra la columna con `comun.lineas()`.
update cat_contenidos
   set descripcion = '• 1. SISTEMA DE DIRECCIÓN
• 1.1. Tipos de dirección
• 1.2. Mantenimiento
• 2. SISTEMA DE FRENOS
• 2.1. Tipos de frenos
• 2.2. Mantenimiento
• 3. SISTEMA DE SUSPENSIÓN
• 3.1. Tipos de suspensión
• 3.2. Mantenimiento'
 where nivel = 'BTH' and area = 'Mecánica Automotriz'
   and titulo = 'TRANSMISIONES I'
   and descripcion is null;  -- idempotente: si ya se cargó, no lo pisa

-- ── 2. Momentos repetidos del área ──────────────────────────────────────────
-- De 10 filas por momento sólo 7 eran textos distintos en Práctica, Teoría y
-- Producción. Se conserva la más antigua de cada texto (`min(ctid)`). Estos
-- momentos del ÁREA siguen haciendo falta: son el respaldo de los módulos que
-- no tienen los suyos (Creatividad y Taller de graduación, comunes a las 37).
delete from cat_momentos_formativos m
 where m.nivel = 'BTH' and m.area = 'Mecánica Automotriz'
   and m.contenido_id is null
   and m.ctid <> (select min(m2.ctid) from cat_momentos_formativos m2
                   where m2.nivel = m.nivel and m2.area = m.area
                     and m2.contenido_id is null
                     and m2.momento = m.momento and m2.texto = m.texto);

-- ── 3. La etiqueta del momento ──────────────────────────────────────────────
-- No la llevaba ninguno de los 40. Sin ella, en el documento no se distingue
-- qué momento es cuál.
update cat_momentos_formativos
   set texto = texto || case when texto ~ '\.\s*$' then '' else '.' end
               || ' (' || momento || ')'
 where nivel = 'BTH' and area = 'Mecánica Automotriz'
   and texto !~ '\((Práctica|Teoría|Valoración|Producción)\)\s*\.?\s*$';
