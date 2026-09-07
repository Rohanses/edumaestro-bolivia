-- Limpieza de BTH · Contaduría General: lo que la revisión del 6 de septiembre
-- dejó anotado y que no era de redacción sino de higiene del catálogo.
--
-- Se comprobó antes de borrar: los cuatro recursos que salen no los referencia
-- ningún momento (`veces_usado = 0`), y los momentos que se quitan son copias
-- EXACTAS de otro que se conserva.

-- ── 1. Momentos del área repetidos ───────────────────────────────────────────
--
-- De los diez de cada momento, sólo seis o siete eran distintos: «Revisamos
-- registros con errores» y «Trabajamos con documentos reales del comercio»
-- estaban dos veces. Un PDC de cuatro semanas podía sacar el mismo texto dos
-- veces. Se conserva la fila más antigua de cada texto.
DELETE FROM public.cat_momentos_formativos m
 WHERE m.nivel = 'BTH' AND m.area = 'Contaduría General' AND m.contenido_id IS NULL
   AND m.ctid <> (
     SELECT min(x.ctid) FROM public.cat_momentos_formativos x
      WHERE x.nivel = m.nivel AND x.area = m.area AND x.contenido_id IS NULL
        AND x.momento = m.momento AND x.texto = m.texto
   );

-- ── 2. La etiqueta del momento ───────────────────────────────────────────────
--
-- Ninguno de los 40 la llevaba, cuando el resto del catálogo va al 93 %. El
-- documento oficial cierra cada bloque con «(Práctica)», y sin ella el director
-- no ve dónde termina un momento y empieza el otro.
UPDATE public.cat_momentos_formativos
   SET texto = texto || CASE WHEN texto ~ '\.\s*$' THEN '' ELSE '.' END
                     || ' (' || momento || ')'
 WHERE nivel = 'BTH' AND area = 'Contaduría General'
   AND texto !~ '\((Práctica|Teoría|Valoración|Producción)\)\s*\.?\s*$';

-- ── 3. Recursos duplicados ───────────────────────────────────────────────────
--
-- Cuatro pares decían lo mismo con otras palabras y ensuciaban la columna
-- Recursos, que reparte los materiales del área entre las semanas: «Calculadora»
-- y «Calculadora y planillas de cálculo» acababan en semanas distintas del mismo
-- PDC. Se van los que no usa ningún momento.
DELETE FROM public.cat_recursos_didacticos r
 WHERE r.nivel = 'BTH' AND r.area = 'Contaduría General'
   AND r.titulo IN (
     'Calculadora y planillas de cálculo',
     'Documentos mercantiles: facturas, recibos y notas de remisión',
     'Libros y formularios contables',
     'Plan de cuentas y normativa tributaria vigente'
   )
   AND NOT EXISTS (
     SELECT 1 FROM public.cat_momentos_formativos m WHERE m.recursos_ids @> ARRAY[r.id]
   );

-- ── 4. Objetivos holísticos con voz propia ───────────────────────────────────
--
-- Los nueve eran la misma plantilla con la lista de módulos pegada en
-- MAYÚSCULAS y rematada con «y otros contenidos oficiales del trimestre». No
-- decían nada que un contador reconociera como suyo, teniendo el área criterios
-- y perfiles que sí saben hablar de contabilidad.
--
-- Se redactan con las cuatro dimensiones en su orden —el valor, el saber, la
-- práctica y para qué sirve a la comunidad— como pide el MESCP.
UPDATE public.cat_objetivos_holisticos o SET texto = v.texto
  FROM (VALUES
    ('4°', 1, 'Asumimos la responsabilidad por nuestra seguridad y la de quienes trabajan con nosotros, conociendo las normas de seguridad y salud ocupacional, los primeros auxilios y los derechos que la ley reconoce a toda trabajadora y trabajador, aplicándolos en las prácticas del taller contable y en el cuidado del ambiente, para que ningún puesto de trabajo de nuestra comunidad cueste la salud de quien lo ocupa.'),
    ('4°', 2, 'Fortalecemos el respeto y la complementariedad en el trabajo organizado, comprendiendo cómo funciona la economía de nuestras comunidades y cómo se administra una actividad comercial, mediante el estudio de negocios reales de nuestro entorno, para aportar a iniciativas productivas que sostengan a las familias del lugar donde vivimos.'),
    ('4°', 3, 'Practicamos la transparencia en toda transacción, identificando los documentos mercantiles que la respaldan y las obligaciones que el Código de Comercio impone al comerciante, mediante el manejo de facturas, recibos y notas de compras reales, para exigir y entregar respaldo en cada operación como forma concreta de honradez.'),
    ('5°', 1, 'Desarrollamos el pensamiento lógico con honestidad en el cálculo, comprendiendo los números reales, la proporcionalidad, las operaciones algebraicas y la ecuación fundamental del balance, aplicándolos a las primeras cuentas de un emprendimiento, para que las cifras que presentemos digan siempre lo que de verdad ocurrió.'),
    ('5°', 2, 'Asumimos la honestidad en el manejo de recursos que son de otras personas, comprendiendo el plan y manual de cuentas, los registros contables, los ajustes de fin de período y el tratamiento de los impuestos vigentes, mediante el registro de operaciones reales con su documentación de respaldo, para que cualquier emprendimiento de nuestra comunidad sepa con certeza dónde está parado.'),
    ('5°', 3, 'Fortalecemos la responsabilidad y la reserva sobre la información que se nos confía, interpretando los estados financieros, los métodos de inventario y la planilla de sueldos, mediante la atención de casos reales en el buró contable del curso, para que las iniciativas productivas de nuestro entorno cuenten con información clara al momento de decidir.'),
    ('6°', 1, 'Practicamos el orden y la exactitud en el manejo de la información, conociendo las herramientas informáticas de la contabilidad, la organización de datos y los estadígrafos de tendencia central, aplicándolos al tratamiento de datos económicos de nuestro contexto, para presentar información que se entienda y se pueda comprobar.'),
    ('6°', 2, 'Asumimos una mirada crítica sobre la realidad económica, comprendiendo el marco normativo de la contabilidad y los factores que mueven los precios de la canasta familiar, mediante el seguimiento de precios en el mercado de nuestra zona, para explicar a nuestras familias qué hay detrás de lo que pagan cada día.'),
    ('6°', 3, 'Fortalecemos la transparencia y el compromiso con el bien común, conociendo cómo se organiza el sistema financiero nacional y qué se exige para constituir una entidad que administra el dinero de otros, mediante el proyecto de una cooperativa de ahorro escolar y la defensa de nuestro trabajo de grado, para aportar como técnicos al desarrollo productivo del Estado Plurinacional.')
  ) AS v(grado, trimestre, texto)
 WHERE o.nivel = 'BTH' AND o.area = 'Contaduría General'
   AND o.grado = v.grado AND o.trimestre = v.trimestre;
