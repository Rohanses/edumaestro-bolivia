-- BTH · retira las valoraciones que no cierran el ciclo metacognitivo.
--
-- QUÉ PASABA: el PDC de BTH salía completo pero la revisión de coherencia lo
-- marcaba en ROJO — «Falta la Valoración metacognitiva del estudiante» —, que es
-- un error, no un aviso: puede ser observado por la RM.
--
-- La primera redacción de los momentos de Valoración reflexionaba sobre valores
-- —la responsabilidad del mecánico, el desperdicio en la cocina, la honestidad
-- en el manejo de recursos— pero nunca sobre el PROPIO APRENDIZAJE. En el MESCP
-- la valoración es las dos cosas, y `validarCoherenciaArea` busca justamente esa
-- segunda parte («qué aprendí», «¿cómo lo aprendí?»).
--
-- Se borran las doce viejas para que el fallback no siga rotando entre ellas: el
-- INSERT del desarrollo es idempotente por texto, así que sin este DELETE las
-- nuevas se sumarían a las viejas y las cuatro semanas del PDC podrían tocar
-- justo las que no sirven.
--
-- Sólo alcanza a lo que generó la aplicación (`notas` lo marca) y sólo a BTH.

DELETE FROM public.cat_momentos_formativos
 WHERE nivel = 'BTH'
   AND momento = 'Valoración'
   AND notas LIKE 'Redaccion PDCFast%'
   AND texto NOT LIKE '%aprend%';
