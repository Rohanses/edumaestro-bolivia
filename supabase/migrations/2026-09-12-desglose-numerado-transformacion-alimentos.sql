-- Transformación de Alimentos · Paso 1 · numerar el desglose
-- Receta: docs/RUTA-CARRERA-BTH.md
--
-- Tercera carrera por uso (2 PDC, 2 maestros). Ninguno de sus 42 módulos
-- estaba numerado.
--
-- ⚠️ CUIDADO CON EL EXTRACTOR EN ESTA CARRERA. `extraer_bth.py` devuelve 54
-- módulos, doce más que la base, y NO faltan doce: son módulos de una página
-- arrastrados a la siguiente. La página 62 del PDF es todavía el CUARTO año y
-- la 63 abre con «CONTENIDOS DEL QUINTO AÑO»; el extractor colgó de 5°·T1 el
-- «SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001» que cierra 4°, y así once veces
-- más. Comprobado columna por columna con `comun.lineas()`: la base tenía
-- razón y el CSV no. Cargar esas doce habría inventado módulos.
--
-- Lo que SÍ faltaba está abajo: los dos módulos de inglés de 5°·T2.

-- ── El módulo de inglés estaba truncado y sin desglose ───────────────────────
-- En la base era «INGLÉS TÉCNICO» con `descripcion` en NULL. En el PDF (pág. 64,
-- columna del segundo trimestre) son DOS módulos con nombre largo, y el segundo
-- no había llegado nunca.
update cat_contenidos
   set titulo = 'INGLÉS TÉCNICO MACHINES AND EQUIPMENTS (MAINTENANCE)',
       descripcion = '• 1. Types of machines and equipments
• 2. Specific information (equipments and machines)
• 3. Maintenance and procedures
• 4. Special vocabulary
• 5. Exercises and activities'
 where nivel='BTH' and area='Transformación de Alimentos' and titulo='INGLÉS TÉCNICO';

insert into cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, notas)
select 'BTH', 'Transformación de Alimentos', '5°', 2,
       'TECHNICAL SPECIFICATIONS, MANUALS AND PROCESS',
       '• 1. Technical worksheets
• 2. Technical processes',
       'Recuperado del PDF oficial 2026-09-12: no estaba en la base'
 where not exists (select 1 from cat_contenidos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and titulo='TECHNICAL SPECIFICATIONS, MANUALS AND PROCESS');

-- ── Módulos con varios enunciados pegados en una viñeta ──────────────────────
-- Éstos se separan a mano; los demás sólo hay que numerarlos y lo hace el
-- bloque automático del final.

update cat_contenidos set descripcion = '• 1. Normas de seguridad industrial; ISO 45001
• 2. Normas técnicas para ambientes de trabajo
• 3. Indumentaria e implementos de seguridad y bioseguridad
• 3.1. Equipos de protección personal
• 3.2. Protectores corporales y de extremidades
• 4. Señalización de seguridad industrial
• 5. Código de colores de seguridad industrial'
 where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD Y SALUD OCUPACIONAL';

update cat_contenidos set descripcion = '• 1. Introducción
• 2. Procesos continuos e intermitentes
• 3. Balance general de materia (entrada y salida)'
 where nivel='BTH' and area='Transformación de Alimentos' and titulo='BALANCE DE MATERIA';

update cat_contenidos set descripcion = '• 1. Definiciones, objetivo y ámbito de aplicación
• 2. Infraestructura e instalaciones
• 3. Materias primas (MP) e insumos
• 4. Procesos y producto terminado
• 5. Maquinaria, equipos y utensilios
• 6. Personal
• 7. Control de aguas, control de plagas y manejo de desechos
• 8. Transporte
• 9. Limpieza y desinfección'
 where nivel='BTH' and area='Transformación de Alimentos' and titulo='BUENAS PRÁCTICAS DE MANUFACTURA (BPM)';

update cat_contenidos set descripcion = '• 1. Inocuidad de los alimentos
• 2. Contaminación cruzada
• 3. Enfermedades transmitidas por los alimentos (ETA)
• 4. Cadena alimentaria
• 5. Seguridad alimentaria
• 6. Normas legislativas nacionales (SENASAG, IBNORCA) e internacionales (codex alimentarius)'
 where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD E INOCUIDAD ALIMENTARIA ISO 22000';

update cat_contenidos set descripcion = '• 1. Proporcionalidad y porcentaje
• 2. Razones y proporciones
• 3. Magnitudes proporcionales
• 4. Regla de tres
• 5. Porcentaje'
 where nivel='BTH' and area='Transformación de Alimentos' and titulo='MATEMÁTICA APLICADA';

update cat_contenidos set descripcion = '• 1. Medida y medición
• 2. Exactitud y precisión
• 3. Tipos de errores'
 where nivel='BTH' and area='Transformación de Alimentos' and titulo='MEDIDAS Y ERRORES';

update cat_contenidos set descripcion = '• 1. Evaporación
• 2. Secado y deshidratado
• 3. Filtración
• 4. Tamizado
• 5. Refrigeración y congelación'
 where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS II';

update cat_contenidos set descripcion = '• 1. Equipos de esterilización
• 2. Equipos para el procesamiento de industria de cereales
• 3. Equipos para el procesamiento de industria de lácteos
• 4. Equipos para el procesamiento de industria de frutas y hortalizas
• 5. Equipos para el procesamiento de industria de cárnicos
• 6. Equipos para el procesamiento de industria de bebidas'
 where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS II';

update cat_contenidos set descripcion = '• 1. Productos de panificación
• 2. Productos de pastelería
• 3. Galletería
• 4. Importancia del gluten
• 5. Leudantes'
 where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS HORNEADOS';

update cat_contenidos set descripcion = '• 1. Creatividad e innovación
• 2. Emprendimiento
• 3. Cualidades de un emprendedor
• 4. Estudio de mercado
• 5. Modelo de negocio
• 6. Plan de negocio
• 7. De la idea a la acción'
 where nivel='BTH' and area='Transformación de Alimentos' and titulo='CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO';

update cat_contenidos set descripcion = '• 1. Introducción
• 2. Composición y propiedades nutricionales de la leche
• 3. Características físicas y microbiológicas
• 4. Control de calidad de la leche'
 where nivel='BTH' and area='Transformación de Alimentos' and titulo='INDUSTRIA DE LÁCTEOS';

update cat_contenidos set descripcion = '• 1. Pasteurización
• 2. Esterilización
• 3. Congelación
• 4. Deshidratación
• 5. Conservación química'
 where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÉTODOS DE CONSERVACIÓN';

update cat_contenidos set descripcion = '• 1. Definición de estadística en la industria alimentaria
• 2. Distribución normal y binomial
• 3. Distribución de frecuencia
• 4. Organización de datos
• 5. Variables
• 6. Tablas estadísticas
• 7. Representaciones gráficas (histogramas, polígonos)'
 where nivel='BTH' and area='Transformación de Alimentos' and titulo='ESTADÍSTICA APLICADA';

-- Este título existe DOS veces con contenidos distintos: en 5°·T3 es el proceso
-- de la leche y en 6°·T1 el de la carne. No es un duplicado; se numeran aparte.
update cat_contenidos set descripcion = '• 1. Recepción y tratamientos previos de la leche
• 2. Homogenización, filtración
• 3. Tratamiento térmico (pasteurización y ultra pasteurización)
• 4. Concentración
• 5. Deshidratación
• 6. Fermentación'
 where nivel='BTH' and area='Transformación de Alimentos'
   and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='5°';

update cat_contenidos set descripcion = '• 1. Refrigeración
• 2. Congelación
• 3. Deshidratación
• 4. Productos cocidos
• 5. Ahumado
• 6. Curado'
 where nivel='BTH' and area='Transformación de Alimentos'
   and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='6°';

update cat_contenidos set descripcion = '• 1. Industria de bebidas
• 2. Sistemas de tratamiento de agua
• 3. Agua embotellada
• 4. Bebidas tipo industriales
• 4.1. Gaseosas
• 4.2. Vinos'
 where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS TIPO INDUSTRIALES';

update cat_contenidos set descripcion = '• 1. Control de calidad
• 2. Variaciones en la calidad del producto
• 3. Herramientas de calidad
• 3.1. Ciclo PDCA
• 3.2. Diagrama de Pareto
• 3.3. Diagrama de Ishikawa
• 4. Sistemas de gestión de la calidad
• 5. Norma ISO 9001
• 6. Taller de control de calidad de productos terminados de acuerdo al contexto educativo'
 where nivel='BTH' and area='Transformación de Alimentos' and titulo='CONTROL DE CALIDAD EN LA INDUSTRIA ALIMENTARIA';

update cat_contenidos set descripcion = '• 1. Modalidades de graduación
• 1.1. Proyecto de Emprendimiento Productivo
• 1.2. Proyecto de Innovación
• 1.3. Práctica Laboral Comunitaria
• 2. Perfil de grado'
 where nivel='BTH' and area='Transformación de Alimentos'
   and titulo='MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO';

update cat_contenidos set descripcion = '• 1. Introducción a máquinas, equipos e instrumentos
• 2. Uso correcto de equipos industriales alimentarios
• 3. Identificación de las partes de máquinas, equipos e instrumentos de uso en la industria alimentaria
• 4. Controles de monitoreo de los equipos
• 5. Máquinas y equipos
• 6. Suministro de agua y vapor
• 7. Equipos para la sección de operaciones preliminares
• 8. Equipos de esterilización'
 where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS I';

-- ── El resto: una viñeta es un enunciado, sólo hay que numerarlos ────────────
-- Se numera con SQL en vez de a mano: son veintitantos módulos en los que el
-- PDF ya traía un enunciado por viñeta, y teclearlos sería copiar sin aportar.
-- La condición `!~ '\d+\.'` deja fuera los de arriba, que ya están hechos.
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
   where c.nivel = 'BTH' and c.area = 'Transformación de Alimentos'
     and c.descripcion is not null
     and c.descripcion !~ '(^|\n)[•\s-]*\d+\.\s+\S'
   group by c.id
)
update cat_contenidos c set descripcion = n.texto
  from numerado n where n.id = c.id;
