-- Limpia la basura del lomo en los perfiles de salida de Secundaria.
--
-- QUÉ PASABA: el PDF lleva impreso de canto, en el margen, «Educación Secundaria
-- Comunitaria Productiva», y ese texto girado cae dentro del marco de la tabla.
-- El extractor lo filtraba por nombre (comun.LOMO), pero como va girado
-- pdfplumber ordena sus letras por posición y «avitcudorP» sale a veces como
-- «avticudorP», que no estaba en la lista. Resultado: cuatro perfiles se
-- cargaron con «avticudorP» dentro del texto, y otros tres con una «y» suelta
-- que se coló de la columna vecina («preservando y la salud comunitaria»).
--
-- Son textos que la maestra imprime y entrega firmados a su dirección.
--
-- QUÉ SE CORRIGE: siete filas, ninguna otra. El texto nuevo es el mismo de
-- siempre sin lo que sobraba; no se reescribe ningún enunciado.
--
-- El extractor ya no puede repetirlo: `comun.lineas()` descarta ahora todo lo que
-- venga girado (`upright` falso), sin depender de cómo queden ordenadas sus letras.
--
-- La migración de Secundaria del 24-08 es un INSERT ... WHERE NOT EXISTS, así que
-- reejecutarla NO arregla estas filas: hay que actualizarlas, que es lo que hace
-- este archivo. Idempotente: sólo toca lo que aún difiere.

UPDATE public.cat_perfiles_salida AS p
   SET texto = v.texto
FROM (VALUES
  ('Secundaria', 'Biología-Geografía', '1°', '• Identifica los elementos de transformación sustentable, autonomía, autogestión, democracia, participación como forma de expresión del biocentrismo en el estudio de las ciencias naturales y los sistemas de clasificación de los seres vivos en convivencia armónica con la Madre Tierra
• Define la relación de cuidado socioambiental con los fenómenos físicos químicos del mundo natural y tecnológico, exponiendo sus ideas con fluidez oral, orientado a la erradicación de la violencia
• Describe las relaciones de interdependencia en la Madre Tierra y su cuidado considerando el estudio del universo y la corteza terrestre en las relaciones de los seres vivos y el cosmos en convivencia armónica con la Madre Tierra
• Explora hechos y fenómenos desde sus experiencias prácticas productivas de su cotidianidad, analizando los problemas identificados, con curiosidad y honestidad en la recolección de datos y su validación en el estudio de las ciencias naturales, preservando los recursos de la Madre Tierra'),
  ('Secundaria', 'Biología-Geografía', '2°', '• Describe características biológicas de los seres vivos relacionadas con la función de reproducción y relación cuidando la Salud Integral y Comunitaria
• Comprende el cuidado socioambiental en el estudio de los fenómenos presentes en la naturaleza y el Cosmos que son percibidos por los sentidos de manera experimental cuidando la salud integral comunitaria
• Identifica con propiedad las características de la interacción de los seres vivos con los fenómenos fisicoquímicos que muestra la naturaleza con respeto de interdependencia y sustentado en las leyes que rigen estos procesos en convivencia armónica con la Madre Tierra
• Indaga sobre sucesos científicos a partir de la experiencia y experimentación asociados al estudio de los sistemas sensoriales y su relación con el medio, preservando la salud comunitaria integral'),
  ('Secundaria', 'Comunicación y Lenguajes', '4°', '• Interpreta, desde su propia realidad, la intención o propósito del autor en diversas obras
• Grafica fichas audiovisuales de textos literarios orales y escritos
• Manifiesta su postura contra la desigualdad social en ensayos y textos de interacción social'),
  ('Secundaria', 'Educación Musical', '3°', '• Expresa habilidades corporales e interpreta instrumentos del acervo nacional pertenecientes a su contexto
• Interpreta música con mensajes y acordes a la realidad nacional, de acuerdo a su región
• Practica técnicas de aprestamiento vocal para entonar himnos, marchas y canciones patrióticas, a través del fortalecimiento del saber ser y el saber hacer con identidad cultural
• Interpreta ejercicios rítmicos en compases compuestos, emplea el solfeo entonado y rezado'),
  ('Secundaria', 'Lengua Originaria', '3°', '• Conoce las costumbres, tradiciones y festividades del contexto, investigando, dialogando e interpretando textos orales y escritos
• Comprende la relación del hombre con la naturaleza y el cosmos, sistematizando procesos del ciclo agrícola de la siembra de variedad de productos de la región
• Produce textos a partir de la historia oral de las comunidades; dialogando y sistematizando los saberes y conocimientos de la región. PRIMER TRIMESTRE SEGUNDO TRIMESTRE TERCER TRIMESTRE
• Gastronomía típica de las Naciones y Pueblos Indígena originaria según contexto) culturales) Originario y Afroboliviano
• Soberanía alimentaria en las diversas vivencias
• Educación generacional (Testimonio en tiempo pasado)
• Herencia Lingüística intergeneracional según contexto
• Producción de textos narrativos con el uso de la y Afroboliviano cultural
• Herramientas de trabajo productivo
• Tierra y territorio para la producción cultural y tecnológica (construcción de objetos con el uso de materia prima)'),
  ('Secundaria', 'Química', '4°', '• Precisa mediante la investigación los elementos existentes de la tabla periódica
• Establece los métodos de igualación en la práctica de laboratorio fortaleciendo el balance de ecuaciones Químicas
• Categoriza de manera creativa la configuración electrónica y reacciones Químicas de la naturaleza
• Valora la preservación del medio ambiente en el proceso de reacciones Químicas'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '2°', '• Analiza críticamente las consecuencias nocivas del consumismo, individualismo, hedonismo, egoísmo competencia desleal que rompen el equilibrio, proponiendo acciones responsables en el cuidado y protección de la Madre Tierra
• Identifica su identidad espiritual, fortaleciendo hábitos de contemplación, meditación y oración en su vida diaria
• Describe sus intereses vocacionales, conociendo testimonios de vidas ejemplares, para el servicio a la comunidad')
) AS v(nivel, area, grado, texto)
WHERE p.nivel = v.nivel AND p.area = v.area AND COALESCE(p.grado, '') = v.grado
  AND p.texto IS DISTINCT FROM v.texto;
