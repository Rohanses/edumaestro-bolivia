-- Química Industrial · Paso 1 · numerar el desglose y recuperar lo que faltaba
-- Receta: docs/RUTA-CARRERA-BTH.md
--
-- Sexta carrera de la ruta y la última con un PDC real de por medio. Ninguno de
-- sus 24 módulos estaba numerado, dos estaban SIN desglose y, al comparar celda
-- por celda con el PDF (págs. 80-83), aparecieron tres contenidos perdidos.
--
-- Todo lo de abajo está comprobado leyendo la columna del PDF con
-- `comun.lineas()`, no el texto plano.

-- ── Lo que faltaba ──────────────────────────────────────────────────────────

-- TERMODINÁMICA (6°·T1) estaba con `descripcion` en NULL. Está en la pág. 83,
-- columna del primer trimestre, justo debajo de Química General II.
update cat_contenidos set descripcion = '• 1. Principios de la termodinámica
• 2. Equilibrio termodinámico
• 3. Conductores y aislantes térmicos
• 4. Transferencia de calor en la industria
• 5. Sistemas de refrigeración en la industria'
 where nivel='BTH' and area='Química Industrial' and titulo='TERMODINÁMICA';

-- DEFENSA DE GRADO (6°·T3), también en NULL.
update cat_contenidos set descripcion = '• 1. Ejecución de las modalidades de graduación
• 2. Defensa de grado'
 where nivel='BTH' and area='Química Industrial' and titulo='DEFENSA DE GRADO';

-- ANÁLISIS QUÍMICO CUALITATIVO venía TRUNCADO: la clasificación de cationes se
-- cortaba en «grupo I – II» (el PDF dice «I – II – III – IV – V», partido en dos
-- renglones) y faltaba entero el «Control de calidad cualitativo».
update cat_contenidos set descripcion = '• 1. Introducción al análisis cualitativo
• 2. Propiedades organolépticas de la materia
• 3. Potencial hidrogeno
• 4. Operaciones generales del análisis químico cualitativo
• 5. Ensayos y reacciones por vía seca y vía húmeda
• 6. Clasificación analítica de los cationes grupo I – II – III – IV – V
• 7. Control de calidad cualitativo'
 where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS QUÍMICO CUALITATIVO';

-- QUÍMICA GENERAL II perdió «Electroquímica», que quedó sola al principio de la
-- página siguiente y el extractor no supo de qué módulo era.
update cat_contenidos set descripcion = '• 1. Propiedades coligativas de la materia
• 2. Equilibrio químico
• 3. Equilibrio iónico
• 4. Electroquímica'
 where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL II';

-- ── Módulos con varios enunciados pegados en una viñeta ─────────────────────

update cat_contenidos set descripcion = '• 1. Normas de seguridad industrial; ISO 45001
• 2. Normas técnicas para ambientes de trabajo
• 3. Indumentaria e implementos de seguridad y bioseguridad
• 3.1. Equipos de protección personal
• 3.2. Protectores corporales y de extremidades
• 4. Señalización de seguridad industrial
• 5. Código de colores de seguridad industrial'
 where nivel='BTH' and area='Química Industrial' and titulo='SEGURIDAD Y SALUD OCUPACIONAL';

update cat_contenidos set descripcion = '• 1. Proporcionalidad y porcentaje
• 1.1. Razones y proporciones
• 1.2. Magnitudes proporcionales
• 1.3. Regla de tres
• 1.4. Porcentaje
• 2. Determinación de costos unitarios y costos de producción
• 3. Determinación del punto de equilibrio
• 4. Manejo de costos con hojas de cálculo'
 where nivel='BTH' and area='Química Industrial' and titulo='MATEMÁTICA PARA QUÍMICA INDUSTRIAL';

update cat_contenidos set descripcion = '• 1. Estructura atómica
• 2. Enlace químico
• 3. Nomenclatura de compuestos complejos
• 4. Estequiometria
• 5. Estudio de los principales compuestos C, H, O, N, S'
 where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA INORGÁNICA';

update cat_contenidos set descripcion = '• 1. Destilación
• 2. Evaporación
• 3. Absorción
• 4. Extracción
• 5. Oxidación y reducción
• 6. Cristalización
• 7. Combustión
• 8. Fermentación
• 9. Saponificación'
 where nivel='BTH' and area='Química Industrial' and titulo='OPERACIONES Y PROCESOS UNITARIOS';

update cat_contenidos set descripcion = '• 1. Types of machines and equipments
• 2. Specific information (equipments and machines)
• 3. Maintenance and procedures
• 4. Special vocabulary
• 5. Exercises and activities
• 6. Technical worksheets
• 7. Technical processes'
 where nivel='BTH' and area='Química Industrial' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS';

update cat_contenidos set descripcion = '• 1. Hidrocarburos lineales y cíclicos
• 2. Aminas y amidas
• 3. Alcoholes
• 4. Polímeros y plásticos
• 5. Crakeo
• 6. Biomasa'
 where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA I';

update cat_contenidos set descripcion = '• 1. Procesadores de texto
• 2. Hojas de cálculo
• 3. Presentaciones multimedia
• 4. Aplicaciones de la ofimática aplicada'
 where nivel='BTH' and area='Química Industrial' and titulo='OFIMÁTICA APLICADA';

update cat_contenidos set descripcion = '• 1. Microbiología general
• 2. Influencia del medio sobre los microorganismos
• 3. Fermentación alcohólica y láctica
• 4. Microbiología de alimentos
• 5. Análisis microbiológico de los alimentos'
 where nivel='BTH' and area='Química Industrial' and titulo='MICROBIOLOGÍA INDUSTRIAL';

update cat_contenidos set descripcion = '• 1. Modalidades de graduación
• 1.1. Proyecto de Emprendimiento Productivo
• 1.2. Proyecto de Innovación
• 1.3. Práctica Laboral Comunitaria
• 2. Perfil de grado'
 where nivel='BTH' and area='Química Industrial'
   and titulo='MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO';

-- QUÍMICA ORGÁNICA II: «cidos sulfónicos» perdió su «Á» al extraer —se la comió
-- el carácter de viñeta—. El PDF dice «Ácidos sulfónicos y derivados».
update cat_contenidos set descripcion = '• 1. Petroquímica
• 2. Gas natural y petróleo
• 3. Aceites y grasas
• 4. Éteres y ésteres
• 5. Ácidos sulfónicos y derivados
• 6. Hidratos de carbono
• 7. Aminoácidos, péptidos y proteínas
• 8. Contaminantes orgánicos y tratamientos
• 9. Aplicaciones en la productividad'
 where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA II';

-- ── El resto: una viñeta es un enunciado, sólo hay que numerarlos ────────────
with numerado as (
  select c.id,
         string_agg('• ' || v.n || '. ' || v.linea, chr(10) order by v.n) as texto
    from cat_contenidos c
    cross join lateral (
      select row_number() over () as n,
             btrim(regexp_replace(l, '^[•\s-]+', '')) as linea
        from regexp_split_to_table(c.descripcion, chr(10)) as l
       where btrim(regexp_replace(l, '^[•\s-]+', '')) <> ''
    ) as v
   where c.nivel = 'BTH' and c.area = 'Química Industrial'
     and c.descripcion is not null
     and c.descripcion !~ '(^|\n)[•\s-]*\d+\.\s+\S'
   group by c.id
)
update cat_contenidos c set descripcion = n.texto
  from numerado n where n.id = c.id;
