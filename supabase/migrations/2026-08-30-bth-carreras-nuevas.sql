-- BTH · las dos carreras que faltaban en el catálogo.
--
-- Los Planes y Programas del Bachillerato Técnico Humanístico 2023 traen nueve
-- carreras y la aplicación sólo tenía tres: Gastronomía, Mecánica Automotriz y
-- Contaduría General. Se cargan todas; las ya presentes no se duplican.
--
-- `periodos_sugeridos` NO es el del CSV —ahí son horas del año— sino el
-- equivalente semanal que fija el Reglamento BTH y que ya usan las otras tres
-- carreras: 8 en 4°, 12 en 5° y 6°.
--
-- `descripcion` va en NULL como en el resto de BTH: el CSV repite ahí el título
-- y duplicarlo no aportaría nada.
--
-- `semana_sugerida` tampoco es la del CSV: ahí numera las ~12 semanas del
-- trimestre y aquí son las CUATRO de un PDC (hay un CHECK que lo exige). Se
-- reparten en 1-4 por orden dentro de cada trimestre.
--
-- Idempotente: WHERE NOT EXISTS.
INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida,
   periodos_sugeridos, eje_articulador, notas)
SELECT v.*
FROM (VALUES
  ('BTH', 'Carpintería en Madera y Metal', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '4°', 1, 'PRIMEROS AUXILIOS', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '4°', 1, 'DERECHO LABORAL', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', NULL, 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '4°', 2, 'INTRODUCCIÓN A LA CARPINTERÍA EN MADERA Y METAL', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '4°', 2, 'LA MADERA Y SUS DERIVADOS', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '4°', 2, 'TRATAMIENTO DE LA MADERA', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '4°', 2, 'PLANCHA LISA Y PERFILES DE METAL', NULL, 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '4°', 2, 'COMERCIALIZACIÓN DE LA MADERA Y METAL', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '4°', 2, 'DIBUJO TÉCNICO APLICADO EN MADERA Y METAL', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '4°', 2, 'UNIONES Y ENSAMBLES EN MADERA', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '4°', 3, 'CILINDRADO DE PLANCHAS Y PERFILES', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '4°', 3, 'TECNOLOGÍA DE LAS HERRAMIENTAS Y NORMAS DE SEGURIDAD INDUSTRIAL', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '4°', 3, 'MÁQUINAS PORTÁTILES PARA MADERA', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '4°', 3, 'MÁQUINAS PORTÁTILES PARA METAL', NULL, 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '4°', 3, 'TECNOLOGÍA DE LAS MÁQUINAS', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '5°', 1, 'TRANSFORMACIÓN DE LA MATRIZ PRODUCTIVA', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '5°', 1, 'SEGURIDAD INDUSTRIAL Y MANTENIMIENTO I', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '5°', 1, 'TALLER DE MÁQUINAS INDUSTRIALES PARA MADERA', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '5°', 1, 'ARITMÉTICA Y GEOMETRÍA', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '5°', 1, 'CUBICACIONES I', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '5°', 1, 'OFIMÁTICA APLICADA', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '5°', 1, 'INGLÉS TÉCNICO MACHINES AND EQUIPMENTS', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '5°', 2, 'TALLER DE MÁQUINAS INDUSTRIALES PARA METAL', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '5°', 2, 'MANEJO DE MÁQUINAS PORTÁTILES, MAQUINARIA Y HERRAMIENTAS MANUALES', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '5°', 2, 'DIBUJO TÉCNICO ESPECIALIZADO I', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '5°', 2, 'DISEÑO Y LECTURA DE PLANOS', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '5°', 2, 'COSTOS Y PRESUPUESTOS', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '5°', 2, 'PRÁCTICA DE TALLER CONSTRUCCIÓN DE MUEBLE EN PLANCHA LISA', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '5°', 2, 'MATERIALES AUXILIARES DE TRABAJO', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '5°', 3, 'TÉCNICAS DE ACABADO EN MADERA Y PROCESO DE APLICACIÓN', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '5°', 3, 'TÉCNICAS DE ACABADO EN METAL Y PROCESO DE APLICACIÓN', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '5°', 3, 'PRÁCTICA DE TALLER', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDEDURISMO', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '6°', 1, 'SEGURIDAD INDUSTRIAL Y MANTENIMIENTO II', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '6°', 1, 'MANTENIMIENTO DE HERRAMIENTAS AFILADO DE ACCESORIOS', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '6°', 1, 'TECNOLOGÍA DE LAS MÁQUINAS', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '6°', 1, 'CUBICACIONES II', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '6°', 1, 'CONTROL DE CALIDAD DE MUEBLES EN MADERA Y METAL', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '6°', 1, 'ELABORACIÓN Y GESTIÓN DE PROYECTOS SOCIOPRODUCTIVOS EN MADERA Y METAL', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '6°', 2, 'DIBUJO TÉCNICO ESPECIALIZADO II', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '6°', 2, 'LECTURA DE PLANOS', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '6°', 2, 'DISEÑO DE PROYECTO DE TRABAJO', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '6°', 2, 'PROCESO DE CONSTRUCCIÓN DE MUEBLE EN MADERA Y METAL', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '6°', 2, 'PROCESO DE INSTALACIÓN DE HERRAJES', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '6°', 2, 'PRÁCTICA DE TALLER', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '6°', 3, 'APLICACIÓN DE NUEVAS TECNOLOGÍAS DERIVADOS DE LA MADERA', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '6°', 3, 'TRATAMIENTO SUPERFICIAL DE LA MADERA, TÉCNICAS DE DIFERENTES ACABADOS EN MADERA Y METAL', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '6°', 3, 'TRATAMIENTO Y RESTAURACIÓN DE METALES', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '6°', 3, 'PRÁCTICA DE TALLER', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Carpintería en Madera y Metal', '6°', 3, 'DEFENSA DE GRADO', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '4°', 1, 'PRIMEROS AUXILIOS', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '4°', 1, 'DERECHO LABORAL', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', NULL, 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '4°', 2, 'CONSTRUCCIONES CIVILES I', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '4°', 2, 'MATERIALES DE CONSTRUCCIÓN CIVIL I', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '4°', 3, 'DIBUJO TÉCNICO', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '4°', 3, 'ARITMÉTICA Y GEOMETRÍA', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 1, 'MATEMÁTICA APLICADA A LA CONSTRUCCIÓN CIVIL', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 1, 'MATERIALES DE CONSTRUCCIÓN CIVIL II', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 1, 'MATERIALES PÉTREOS', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 1, 'AGREGADOS', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 1, 'MORTEROS Y HORMIGONES', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 1, 'MATERIALES ORGÁNICOS', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 1, 'MATERIALES CERÁMICOS', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 1, 'MATERIALES FERROSOS Y NO FERROSOS', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 1, 'PLÁSTICOS Y POLÍMEROS', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 1, 'PINTURAS Y BARNICES', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 2, 'FÍSICA APLICADA A CONSTRUCCIÓN CIVIL', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 2, 'MEDICIONES Y UNIDADES', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 2, 'VECTORES', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 2, 'ESTÁTICA', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 2, 'CONSTRUCCIONES CIVILES II', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 2, 'OBRAS PRELIMINARES: TRAZADO Y REPLANTEO', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 2, 'EXCAVACIONES Y CIMENTACIONES', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 2, 'SOBRECIMIENTOS E IMPERMEABILIZACIÓN', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 2, 'CERRAMIENTOS VERTICALES', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 2, 'ESTRUCTURAS DE HORMIGÓN ARMADO', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 2, 'CERRAMIENTOS HORIZONTALES', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 2, 'CUBIERTAS', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 3, 'INTERPRETACIÓN DE PLANOS TÉCNICOS', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 3, 'DIBUJO ARQUITECTÓNICO COMPUTARIZADO AUTOCAD (2D)', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 3, 'METODOLOGÍA DE INVESTIGACIÓN', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 1, 'CONSTRUCCIONES CIVILES III', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 1, 'ANÁLISIS DE PRECIOS UNITARIOS', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 1, 'CÓMPUTOS MÉTRICOS', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 1, 'PRESUPUESTO', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 1, 'ESPECIFICACIONES TÉCNICAS', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 1, 'SISTEMAS DE CONTROL MEDIANTE APLICACIÓN INFORMÁTICA', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 1, 'REVOQUES Y ENLUCIDOS', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 1, 'REVESTIMIENTOS DE PISOS Y MUROS', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 1, 'CIELOS', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 1, 'PINTURA Y TEXTURA', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 2, 'CARPINTERÍA EN MADERA, ALUMINIO, METAL', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 2, 'COMPOSICIÓN Y EQUILIBRIO DE SISTEMAS DE FUERZA', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 2, 'ESTRUCTURAS ISOSTÁTICAS', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 2, 'FUERZAS CORTANTES, NORMALES Y MOMENTOS FLECTORES', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 2, 'HIDROSTÁTICA E HIDRODINÁMICA', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 2, 'INSTALACIONES SANITARIAS Y ELÉCTRICAS', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 2, 'INGLÉS TÉCNICO MACHINES AND EQUIPMENTS', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 3, 'MATERIALES COMPONENTES DEL HORMIGÓN', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 3, 'ENSAYO DEL CEMENTO Y AGREGADOS', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 3, 'DOSIFICACIÓN DE MEZCLAS', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 3, 'PROPIEDADES DEL HORMIGÓN', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 3, 'ENSAYOS DEL HORMIGÓN', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 3, 'PREPARACIÓN PUESTA EN OBRA Y CURADO', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 3, 'CONTROL DE CALIDAD EN OBRA', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 3, 'NOCIONES DE MECÁNICA DE SUELOS Y ENSAYOS', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Construcción Civil', '6°', 3, 'DEFENSA DE GRADO', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '4°', 1, 'PRIMEROS AUXILIOS', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '4°', 1, 'DERECHO LABORAL', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', NULL, 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '4°', 2, 'REALIDAD ECONÓMICA EN LAS SOCIEDADES', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '4°', 2, 'ADMINISTRACIÓN COMERCIAL', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '4°', 3, 'DOCUMENTOS MERCANTILES', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '4°', 3, 'DERECHO DE COMERCIO', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '5°', 1, 'NÚMEROS REALES', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '5°', 1, 'PROPORCIONALIDAD', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '5°', 1, 'OPERACIONES ALGEBRAICAS', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '5°', 1, 'ECUACIONES LINEALES Y CUADRÁTICAS', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '5°', 1, 'PROGRESIONES', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '5°', 1, 'LÓGICA MATEMÁTICA', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '5°', 1, 'INTRODUCCIÓN A LA CONTABILIDAD', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '5°', 1, 'ECUACIÓN DE BALANCE', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '5°', 2, 'MANUAL Y PLAN DE CUENTAS', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '5°', 2, 'TRATAMIENTO CONTABLE DE LOS IMPUESTOS VIGENTES', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '5°', 2, 'REGISTRO CONTABLES', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '5°', 2, 'AJUSTE Y REGULARIZACIÓN DE CUENTAS', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '5°', 3, 'ESTADOS FINANCIEROS', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '5°', 3, 'SISTEMAS Y MÉTODOS DE INVENTARIOS', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '5°', 3, 'PLANILLA DE SUELDOS', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '5°', 3, 'BURÓ DE CONTABILIDAD', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '6°', 1, 'INFORMÁTICA CONTABLE', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '6°', 1, 'INTRODUCCIÓN A LA ESTADÍSTICA', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '6°', 1, 'ORGANIZACIÓN DE DATOS', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '6°', 1, 'ESTADÍSTICA APLICADA: ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '6°', 1, 'INGLÉS COMERCIAL', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '6°', 2, 'ECONOMÍA APLICADA', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '6°', 2, 'CONTABILIDAD INTERMEDIA MARCO NORMATIVO Y GENERALIDADES DE LA CONTABILIDAD', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '6°', 3, 'SISTEMA FINANCIERO NACIONAL', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '6°', 3, 'CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Contaduría General', '6°', 3, 'DEFENSA DE GRADO', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad
• Equipos de protección personal
• Protectores corporales y de extremidades
• Señalización de seguridad industrial
• Código de colores de seguridad industrial', 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '4°', 1, 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos', 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '4°', 1, 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador', 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001
• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia', 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '4°', 2, 'MAGNITUDES ELÉCTRICAS', '• Introducción
• Cargas eléctricas
• Tensión y voltaje
• Intensidad de corriente
• Resistencia eléctrica
• Potencia eléctrica', 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '4°', 2, 'HERRAMIENTAS BÁSICAS DEL ELECTRICISTA', '• Herramientas
• Alicates (universal, corte y punta)
• Destornilladores (plano y estrella)
• Destornillador detector de corriente
• Pelacables
• Remachadora
• Flexómetro
• Martillo del electricista
• Pasa cable
• Cinta aislante
• Elementos complementarios', 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '4°', 2, 'MEDIDAS ELÉCTRICAS', '• Generalidades en medidas
• Errores sobre las medidas
• Errores en los instrumentos
• Equipos de medida
• Ohmímetro
• Voltímetro
• Amperímetro
• Pinza amperimétrica
• Instrumentos eléctricos de medición (multitester digital y analógico)
• Vatímetro
• Telurómetro', 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '4°', 3, 'ENERGÍAS ALTERNATIVAS Y SU TRANSFORMACIÓN A ENERGÍA ELÉCTRICA', '• Tipos de energía
• Energía fotovoltaica
• Energía eólica
• Energía hidráulica
• Energía geotérmica', 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '4°', 3, 'DIBUJO DE ESPECIALIDAD', '• Normas nacionales e internacionales
• Simbología eléctrica
• Diseño de planos arquitectónicos
• Diseño de planos eléctricos
• Lectura e interpretación de planos eléctricos', 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '4°', 3, 'MAGNETISMO Y ELECTROMAGNETISMO', '• Imanes
• Propiedades magnéticas
• Clases de imanes
• Campo magnético (bobinas)
• Inducción magnética (FEM)', 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '4°', 3, 'PILAS ELÉCTRICAS', '• Partes constitutivas
• Principio de funcionamiento
• Acoplamiento (serie y paralelo)', 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '4°', 3, 'BATERÍAS Y ACUMULADORES ACIDO DE PLOMO', '• Introducción
• Partes de la batería
• Componentes de funcionamiento
• Acoplamientos', 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022) · Nota de la fuente: En el PDF aparece «ACIDO» sin tilde.'),
  ('BTH', 'Electricidad Industrial', '5°', 1, 'TEORÍA ELECTRÓNICA', '• Producción de la electricidad.
• Corriente eléctrica
• Conductores eléctricos
• Codificación de conductores AWG, CM y MCM
• Tipos de aislantes y sus propiedades
• Análisis del circuito eléctrico ( en serie, paralelo y mixto)
• Ley de Ohm.
• Ley de potencias
• Ley de Kirchhoff
• Prácticas de aplicación', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '5°', 1, 'EMPALMES DE CONDUCTORES ELÉCTRICOS', '• Tipos de empalmes
• Empalme sencillo
• Empalme wester unión
• Empalme de T o derivación
• Tipos de empalmes trenzados
• Empalme anudado
• Tipos de empalme en derivación
• Empalme de accesorios
• Empalme recto britania
• Empalme de un cable en derivación
• Empalme telefónico
• Empalme unión doble vuelta', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '5°', 1, 'CORRIENTE ALTERNA', '• Generación de CA
• Función periódica
• Función senoidal
• Valor medio y eficaz', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '5°', 1, 'IMPEDANCIA ELÉCTRICA', '• Circuito inductivo
• Circuito capacitivo
• Circuito RL
• Circuito RC
• Ejercicios de aplicación', 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '5°', 2, 'INTRODUCCIÓN A LAS INSTALACIONES DOMICILIARIAS', '• Introducción
• Normas y reglamento de trabajo en instalaciones eléctricas domiciliarias (norma NB777, DIN, UNE, ANSI)
• Uso de herramientas del electricista
• Tipos de esquemas en instalaciones eléctricas (unifilar, multifilar)
• Elaboración de planos eléctricos', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '5°', 2, 'INSTALACIONES ELÉCTRICAS DOMICILIARIAS I', '• Acometidas según NB777
• Contador de energía eléctrica (digital y analógico)
• Cuadros de control y protección
• Descripción general de los cuadros eléctricos
• Elementos y componentes de los tableros
• Tipos de montajes
• Protección puesta a tierra
• Realización de esquemas en prácticas eléctricas con lámparas incandescentes', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '5°', 2, 'ELECTRÓNICA BÁSICA', '• Resistores lineales y no lineales
• Condensadores
• Rectificadores
• Transistores
• Tiristores
• Triac
• Circuitos integrados
• Elaboración de proyectos electrónicos', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '5°', 3, 'INGLÉS TÉCNICO MACHINES AND EQUIPMENTS', '• Types of machines and equipments
• Specific information (equipments and machines)
• Maintenance and procedures
• Special vocabulary
• Exercises and activities
• Technical worksheets
• Technical processes', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '5°', 3, 'ROBÓTICA BÁSICA', '• Lenguaje de programación Arduino
• Componentes de accionamiento (sensores, motores no convencionales)
• Aplicación con micro controlador Arduino
• Formas de ruteo y programación
• Ejemplos aplicados (seguidores de línea, evasores de obstáculos y seguidores de luz)
• Proyectos de robótica', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación
• Proyecto de Emprendimiento Productivo
• Proyecto de Innovación
• Práctica Laboral Comunitaria
• Perfil de grado', 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '6°', 1, 'LUMINOTECNIA', '• Magnitudes y medidas
• Luz y visión
• Fotometría del color
• Lámparas y luminarias
• Tipos de lámparas
• Iluminación de interiores
• Métodos de cálculo
• Iluminación de exteriores', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '6°', 1, 'INSTALACIONES ELÉCTRICAS DOMICILIARIAS II', '• Introducción
• Circuitos derivados
• Circuitos de iluminación
• Circuitos de tomacorrientes
• Circuitos de fuerza
• Elaboración de esquemas y prácticas con: lámparas incandescentes
• Elaboración de esquemas y prácticas con: lámparas fluorescentes y leds
• Elaboración de esquemas y prácticas con: tomacorrientes
• Elaboración de esquemas y prácticas con: timbres
• Elaboración de esquemas y prácticas con: sensores
• Elaboración de esquemas y prácticas con: equipos de fuerza
• Proyecto de instalaciones eléctricas domiciliarias', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '6°', 2, 'DOMÓTICA', '• Introducción
• Elementos y componentes
• Tipos de sensores
• Tipos de controladores (reloj digital y analógico)', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '6°', 2, 'REPARACIÓN DE ARTEFACTOS ELECTRODOMÉSTICOS', '• Reparación de artefactos resistivos.
• Planchas eléctricas
• Duchas eléctricas.
• Detección de fallas.
• Cambio de repuestos y accesorios', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '6°', 2, 'REPARACIÓN DE ARTEFACTOS INDUCTIVOS', '• Licuadoras
• Ventiladoras
• Zumidoras
• Refrigerador', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '6°', 2, 'MOTORES MONOFÁSICOS Y TRIFÁSICOS', '• Clasificación
• Partes principales
• Funcionamiento
• Simuladores (CADE SIMU)
• Inversión de sentido de giro
• Dispositivos de protección contra sobre cargas', 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '6°', 2, 'MONTAJE Y DESMONTAJE DE MÁQUINAS ELÉCTRICAS', '• Toma de datos
• Mantenimiento de máquinas eléctricas
• Cambio de componentes
• Pruebas y mediciones', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '6°', 3, 'CUADROS DE CONTROL Y PROTECCIÓN INDUSTRIAL', '• Descripción general de tableros eléctricos
• Elementos y componentes de los tableros
• Tipos de montaje (estrella y delta)
• Esquemas eléctricos industriales', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '6°', 3, 'INSTALACIONES INDUSTRIALES', '• Control de motores eléctricos
• Selección de elementos de protección
• Fusibles
• Interruptor automático magnético
• Relé de protección de desequilibrio
• Arranque de motores eléctricos
• Arranque directo para motores monofásicos
• Arranque directo para motores trifásicos
• Arranque con inversión de giro
• Arranque estrella y triangulo
• Proyecto de instalación en baja tensión', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '6°', 3, 'AUTOMATIZACIÓN INDUSTRIAL BÁSICA', '• Esquemas eléctricos industriales
• Circuitos con pulsadores, contactores y relés
• Circuitos con conmutación de funciones
• Circuitos con sensores', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electricidad Industrial', '6°', 3, 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado', 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad
• Equipos de protección personal
• Protectores corporales y de extremidades
• Señalización de seguridad industrial
• Código de colores de seguridad industrial', 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '4°', 1, 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos', 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '4°', 1, 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador', 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001
• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia', 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '4°', 2, 'METROLOGÍA Y MEDICIONES ELÉCTRICAS', '• Introducción a la metrología
• Uso del calibrador (vernier/pie de rey).
• Uso del tornillo micrométrico.
• Uso del multímetro (multitester)
• El protfoboard
• Mediciones eléctricas (voltaje, corriente alterna y continua)', 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '4°', 2, 'CIRCUITOS ELÉCTRICOS', '• Componentes pasivos
• Corriente voltaje y resistencia
• Análisis de circuitos eléctricos
• Análisis de circuitos de corriente CC y leyes de procedimientos de aplicación
• Formas de onda senoidal alterna', 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '4°', 2, 'MATEMÁTICA APLICADA', '• Proporcionalidad y porcentaje
• Razones y proporciones
• Magnitudes proporcionales
• Regla de tres
• Porcentaje', 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '4°', 3, 'FÍSICA APLICADA A ELECTROMECÁNICA', '• Magnitudes y unidades
• Vectores
• Cinemática y dinámica
• Trabajo, energía y potencia', 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '4°', 3, 'DIBUJO ELECTROMECÁNICO', '• Introducción al dibujo técnico
• Geometría, figuras planas y vistas isométricas
• Acotaciones
• Ajustes, tolerancias y acabado de superficies
• Ruedas dentadas
• Dibujo eléctrico
• Diseño electromecánico en otro software CAD', 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '4°', 3, 'TECNOLOGÍA MECÁNICA I', '• Condiciones de trabajo
• Instrumentos de medición mecánica
• Banco de trabajo
• Herramientas manuales de taller
• Instrumentos y herramientas de trazado
• Herramientas de corte
• Herramientas de desbaste
• El taladro
• Afilado de herramientas de corte y perforado', 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '5°', 1, 'MATEMÁTICA APLICADA A ELECTROMECÁNICA', '• Algebra y lógica funcional
• Sistemas lineales
• Trigonometría
• Determinantes
• Números complejos', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '5°', 1, 'SOLDADURA', '• Introducción a la soldadura eléctrica
• Máquinas eléctricas de soldar
• Posiciones de soldadura por arco eléctrico
• Electrodos
• Soldadura eléctrica
• Soldadura oxiacetilénica
• Equipos y accesorios', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '5°', 1, 'INSTALACIONES ELÉCTRICAS DOMICILIARIAS', '• Conceptos generales
• Herramientas de instalaciones eléctricas
• Norma NB-777
• Potencia eléctrica
• Dimensionamiento e instalación de conductores
• Dispositivos de protección
• Planos eléctricos
• Luminotecnia
• Empalmes y doblado de tubos PVC
• Instalación de circuitos (iluminación, toma corrientes, fuerza y especiales)
• Instalación de dispositivos de protección (principal y secundaria)
• Domótica', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '5°', 2, 'ELECTRÓNICA I', '• Simbología electrónica
• Componentes pasivos
• Diodos semiconductores
• Transistores
• Otros semiconductores
• Fuente de regulación variable', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '5°', 2, 'QUÍMICA APLICADA A ELECTROMECÁNICA', '• Conceptos fundamentales
• Nomenclatura orgánica e inorgánica
• Estructura electrónica de los átomos
• Estados de agregación
• Reacciones de oxidación y reducción
• Electroquímica', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '5°', 2, 'CIENCIA DE LOS MATERIALES', '• Caracterización de los tipos de materiales: Utilidad y aplicación
• Clases de materiales: metales y no metales.
• Metales ferrosos y no ferrosos
• Materiales conductores, aislantes y semiconductores
• Estructuras metalográfica: estados de la materia
• Polímeros: utilidad y aplicación
• Clases de: polimerización y grado de polimerización
• Plásticos y termoplásticos', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '5°', 3, 'INTRODUCCIÓN A LOS TRATAMIENTOS TÉRMICOS', '• Características de los materiales metálicos y hornos de fundición
• Conformado de metales
• Ensayo y tratamientos de materiales
• Tratamientos termoquímicos y electrolíticos
• Fundición de metales', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación
• Proyecto de Emprendimiento Productivo
• Proyecto de Innovación
• Práctica Laboral Comunitaria
• Perfil de grado', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '6°', 1, 'ELECTRÓNICA II', '• Circuitos integrados 555
• Circuitos integrados 4017
• TRIAC
• SCR
• Arduino
• Programación en software libre
• Proyectos de aplicación a través de Arduino', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '6°', 1, 'INTRODUCCIÓN A LAS MÁQUINAS ELÉCTRICAS', '• Magnetismo y electromagnetismo
• Características constructivas de las máquinas de CC y CA
• Generadores de CC
• Dínamos
• Motores de CC y CA
• Transformadores y bobinado de transformadores
• Generadores de corriente alterna
• Diagnóstico de fallas y prueba de funcionamiento', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '6°', 1, 'INGLÉS TÉCNICO MACHINES AND EQUIPMENTS', '• Types of machines and equipments
• Specific information (equipments and machines)
• Maintenance and procedures
• Special vocabulary
• Exercises and activities
• Technical worksheets
• Technical processes', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '6°', 2, 'INSTALACIONES ELÉCTRICAS INDUSTRIALES', '• Elementos de instalaciones industriales
• Elementos de maniobra y protecciones industriales
• Tableros de distribución
• Factor de potencia', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '6°', 2, 'TECNOLOGÍA MECÁNICA II', '• El torno mecánico
• Accesorios del torno
• Herramientas de corte
• Montaje de piezas
• Aceros para el mecanizado
• Operaciones en el torno
• Tipos de torneado
• La máquina fresadora (accesorios y herramientas)
• Introducción al control numérico computarizado, tipos de CNC (plotter, router, 3D, etc.)
• Proyecto de aplicación (CNC)', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '6°', 2, 'REFRIGERACIÓN BÁSICA', '• Componentes básicos de la refrigeración
• Dispositivos periféricos
• Diagnóstico y reparación de averías
• Carga y descarga da gas refrigerante', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '6°', 3, 'DIBUJO ELECTROMECÁNICO', '• Normas nacionales e internacionales para el dibujo técnico
• Formatos (tamaños, rótulos, márgenes y recuadros)
• Líneas
• Escalas
• Perspectivas
• Dibujos ortográficos
• Cortes
• Secciones
• Acotación, ajustes y tolerancias
• Dibujo de ensamble', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '6°', 3, 'CIRCUITOS ELÉCTRICOS', '• Elementos de un circuito eléctrico
• Generadores y acumuladores
• Conductores
• Receptores
• Elementos de maniobra y control
• Elementos de protección
• Tipos de circuito eléctrico
• Esquemas eléctricos
• Medidas en circuitos eléctricos
• Las instalaciones eléctricas', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '6°', 3, 'SOLDADURA, TECNOLOGÍA Y TALLER ELECTROMECÁNICO', '• Procesos termo químicos
• Procesos de arco eléctrico
• Características comunes
• Principales procesos
• Procesos de resistencia eléctrica
• Ejemplos de aplicabilidad', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electromecánica', '6°', 3, 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado', 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad
• Equipos de protección personal
• Protectores corporales y extremidades
• Normas y cuidados específicos
• Señalización de Seguridad
• Colores de seguridad
• Tipos de señales
• Prevención de incendios
• Primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Trabajo en taller
• Trabajo en altura
• Trabajo en campo
• Trabajo en lugares confinados', 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '4°', 1, 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador', 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia', 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '4°', 2, 'INTRODUCCIÓN A LA ELECTRÓNICA', '• Introducción
• Antecedentes históricos de la electrónica
• La automática
• Avanzando a una nueva era', 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '4°', 2, 'MATEMÁTICA APLICADA A ELECTRÓNICA I', '• Proporcionalidad y porcentaje
• Razones y proporciones
• Magnitudes proporcionales
• Regla de tres
• Porcentaje
• Aplicaciones a la electrónica', 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '4°', 2, 'MANEJO APLICACIÓN DE DISPOSITIVOS MÓVILES O CALCULADORAS PARA LA TECNOLOGÍA ELECTRÓNICA', '• Texas instruments voyage 200
• HP prime', 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '4°', 3, 'COMPONENTES ELECTRÓNICOS', '• Componentes electrónicos y sus funciones
• Laboratorio', 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '4°', 3, 'FÍSICA PARA ELECTRÓNICA', '• Magnetismo
• Electrostática
• Electromagnetismo.
• Radiación electromagnética', 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '4°', 3, 'PRODUCTO TECNOLÓGICO CON ELECTROIMÁN', '• Relé
• Cerradura eléctrica', 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '5°', 1, 'MATEMÁTICA APLICADA A ELECTRÓNICA II', '• Algebra lineal aplicada
• Números complejos
• Geometría analítica y del espacio', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '5°', 1, 'ANÁLISIS DE CIRCUITOS', '• Definiciones y unidades
• Circuitos en serie, paralelo y mixto
• Métodos de análisis de circuitos
• Teoremas de redes
• Análisis en régimen transitorio', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '5°', 1, 'ELECTRÓNICA ANALÓGICA', '• El diodo semiconductor
• El transistor bipolar (BJT)
• Amplificadores de potencia
• Fuentes reguladas
• Circuitos integrados', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '5°', 1, 'PRODUCTO DE CIRCUITOS ANALÓGICOS BÁSICOS', '• Generador de onda cuadrada con el CI NE555
• Amplificador de audio con el CI LM380N', 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '5°', 2, 'INSTRUMENTOS Y COMPONENTES ELECTRÓNICOS PARA LA PRODUCCIÓN', '• Unidades de medida en electrónica
• Instrumentos básicos de medición
• Técnicas de soldadura
• Componentes pasivos
• Resistores especiales (LDR, TDR y VDR)
• Capacitores polarizados y no polarizados
• Componentes activos
• Diseño y montaje de circuitos impresos
• El osciloscopio y generador de funciones', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '5°', 2, 'PRODUCTO TECNOLÓGICO', '• Fuente regulable de 0 a 30V
• Fuente simétrica de +12V/-12V', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '5°', 2, 'INGLÉS TÉCNICO MACHINES AND EQUIPMENTS', '• Types of machines and equipments
• Specific information (equipments and machines)
• Maintenance and procedures
• Special vocabulary
• Exercises and activities
• Technical worksheets
• Technical processes', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '5°', 3, 'ELECTRÓNICA DIGITAL', '• Conceptos digitales
• Sistemas de numeración, operaciones y códigos
• Compuertas lógicas
• Algebra de boole y simplificación lógica
• Circuitos combinacionales
• Dispositivos lógico programables
• Simuladores (programas de simulación en software)', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '5°', 3, 'PRODUCTO DE CIRCUITOS DIGITAL BÁSICOS', '• Semáforo
• Decodificador BCD a 7 segmentos', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación
• Proyecto de Emprendimiento Productivo
• Proyecto de Innovación
• Práctica Laboral Comunitaria
• Perfil de grado', 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '6°', 1, 'PROGRAMACIÓN APLICADO A ELECTRÓNICA', '• Algoritmos
• Lenguajes de programación
• Estructuras secuenciales
• Estructuras condicionales
• Estructuras repetitivas
• Arreglos
• Programación y microcontroladores en proyectos de innovación
• Microcontrolador Arduino
• Programación de Arduino
• Proyectos de aplicación: elaboración de un robot (robótica)', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '6°', 1, 'MATEMÁTICA APLICADA A ELECTRÓNICA III', '• Ecuaciones diferenciales ordinarias
• La transformada de Laplace
• Series de Fourier', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '6°', 2, 'ANÁLISIS DE CIRCUITOS II', '• Formas de ondas senoidal alterna
• Análisis fasorial
• Métodos de análisis de circuitos alternas
• Potencia compleja
• Circuitos resonantes
• Análisis de redes trifásicas
• Análisis del diagrama en bloques de receptor de radio AM y FM
• Análisis del diagrama en bloques de TV', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '6°', 2, 'INSTALACIONES ELÉCTRICAS SIMBOLOGÍA ELÉCTRICA SISTEMAS DE BAJA, MEDIA Y ALTA TENSIÓN', '• Norma boliviana NB-777
• Cableado eléctrico
• Instalaciones eléctricas
• Auxiliares y especiales
• Sistemas de protección eléctrica', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '6°', 3, 'MANTENIMIENTO CORRECTIVO Y PREVENTIVO DE ELECTRÓNICOS PARA LA COMUNIDAD', '• Ensamblaje y reparación de computadoras
• Mantenimiento de equipo de computación instalación de sistemas operativos
• Tecnología de redes topología y cableado estructurado', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '6°', 3, 'CABLEADO ESTRUCTURADO BÁSICO', '• Introducción
• Componentes de un cableado estructurado
• Cables norma T568A y norma T568B
• Estándares de red', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Electrónica', '6°', 3, 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Gastronomía', '4°', 1, 'INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Gastronomía', '4°', 2, 'INFORMÁTICA APLICADA A LA GASTRONOMÍA', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Gastronomía', '4°', 2, 'NUTRICIÓN Y DIETÉTICA I', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Gastronomía', '4°', 3, 'TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Gastronomía', '5°', 1, 'TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Gastronomía', '5°', 1, 'PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA I', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Gastronomía', '5°', 2, 'PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA II', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Gastronomía', '5°', 3, 'NUTRICIÓN Y DIETÉTICA II', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Gastronomía', '5°', 3, 'TALLER DE MODALIDAD DE GRADUACIÓN Y DESARROLLO DE LA CREATIVIDAD', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Gastronomía', '6°', 1, 'SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Gastronomía', '6°', 1, 'INTRODUCCIÓN A GASTRONOMÍA NACIONAL', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Gastronomía', '6°', 2, 'INGLÉS TÉCNICO', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Gastronomía', '6°', 2, 'INTRODUCCIÓN A GASTRONOMÍA INTERNACIONAL', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Gastronomía', '6°', 3, 'ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Gastronomía', '6°', 3, 'TALLER DE MODALIDAD DE GRADUACIÓN', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Automotriz', '4°', 1, 'SEGURIDAD OCUPACIONAL Y MEDIOAMBIENTE', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Automotriz', '4°', 1, 'MOTORES A GASOLINA I', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Automotriz', '4°', 2, 'CHAPERÍA Y SOLDADURA I', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Automotriz', '4°', 2, 'DIBUJO TÉCNICO AUTOMOTRIZ', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Automotriz', '4°', 3, 'METROLOGÍA AUTOMOTRIZ I', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Automotriz', '5°', 1, 'METROLOGÍA AUTOMOTRIZ II', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Automotriz', '5°', 1, 'MOTORES A GASOLINA II', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Automotriz', '5°', 2, 'ELECTRICIDAD AUTOMOTRIZ I', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Automotriz', '5°', 2, 'MATEMÁTICA AUTOMOTRIZ', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Automotriz', '5°', 3, 'FISICOQUÍMICA AUTOMOTRIZ', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Automotriz', '5°', 3, 'DESARROLLO DE LA CREATIVIDAD Y MIRADA EMPRESARIAL', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Automotriz', '6°', 1, 'MOTORES A GASOLINA III', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Automotriz', '6°', 1, 'TRANSMISIONES I', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Automotriz', '6°', 2, 'CHAPERÍA Y SOLDADURA II', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Automotriz', '6°', 2, 'ELECTRICIDAD AUTOMOTRIZ II', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Automotriz', '6°', 3, 'INTRODUCCIÓN A INYECCIONES A GASOLINA I Y GAS NATURAL VEHICULAR', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Automotriz', '6°', 3, 'INTRODUCCIÓN A MOTORES A DIESEL I', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Automotriz', '6°', 3, 'TALLER DE MODALIDAD DE GRADUACIÓN', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad
• Equipos de protección personal
• Protectores corporales y extremidades
• Normas y cuidados específicos
• Señalización de Seguridad
• Colores de seguridad
• Tipos de señales
• Prevención de incendios
• Primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Trabajo en taller
• Trabajo en altura
• Trabajo en campo
• Trabajo en lugares confinados', 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '4°', 1, 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador', 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia', 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '4°', 2, 'MÁQUINAS Y HERRAMIENTAS', '• Historia de las herramientas y máquinas y herramientas
• Diseño y uso de máquinas herramientas', 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '4°', 2, 'TECNOLOGÍA Y TALLER', '• Herramientas de sujeción: tornillos de banco y prensas
• Operaciones básicas de sujeción
• Operaciones en los tornillos de banco', 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '4°', 2, 'MECÁNICA DE BANCO', '• Limas, destornilladores, alicates y llaves
• Martillos, cinceles y cortafríos
• Arcos de sierra', 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '4°', 2, 'METROLOGÍA', '• Introducción
• Teorización
• Sistemas de medidas
• Instrumentos de medición
• Medidas ancestrales', 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '4°', 2, 'INSTRUMENTOS DE MEDIDA NO PRECISAS', '• Medición con regla
• Medición con flexómetro
• Medición con escuadras
• Medición con transportador', 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '4°', 2, 'MEDIDAS CON INSTRUMENTOS DE PRECISIÓN', '• Medición con calibrador vernier
• Micrómetro
• Reloj comparador
• Multímetro', 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '4°', 2, 'CUIDADOS PRESERVACIÓN DE LOS INSTRUMENTOS DE MEDICIÓN', '• Medidas de SST para la aplicación de Instrumentos de medición
• Demostración
• Experimentación o aplicación', 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '4°', 3, 'INSTRUMENTOS DE TRAZADO', '• Trazado: plano y trazado al aire
• Instrumentos de trazado: reglas, escuadras, gramiles, niveles y granetes', 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '4°', 3, 'DIBUJO TÉCNICO Y LECTURA DE PLANOS', '• Reconocimiento de símbolos
• Elaboración de un cajetín o carimbo y plegado de plano', 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '4°', 3, 'HERRAMIENTAS Y MÁQUINAS MANUALES DE CORTE', '• Tijeras, clasificación y técnicas
• Técnicas de trabajo
• Técnicas de operación con las herramientas y equipos
• Cizallas manuales, cortes rectas y curvas
• Cizallas mecánicas. de aire comprimidos, guillotina y sacabocados', 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '4°', 3, 'NORMAS DE SEGURIDAD EN EL MANEJO DE MÁQUINAS', '• Señalética
• Ergonomía', 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '4°', 3, 'ROSCADO MANUAL', '• Machos y tarrajas
• Tablas de roscar', 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '5°', 1, 'TRATAMIENTOS TÉRMICOS Y ALEACIONES', '• Metales tecnológicos en la industria
• Calentamiento, punto crítico inferior y superior del tratamiento térmico
• Variación de propiedades de las aleaciones
• Curvas de enfriamiento de los materiales', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '5°', 1, 'SOLDADURA EN PROCESOS INDUSTRIALES', '• Soldadura blanda
• Soldadura con estaño
• Soldadura oxiacetilénica (autógena)', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '5°', 1, 'SOLDADURA ELÉCTRICA Y MÁQUINAS DE SOLDAR', '• Soldadura eléctrica con electrodo revestido (SMAW)
• Soldadura eléctrica con electrodo no revestido (GMAW, GTAW)', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '5°', 1, 'TÉCNICAS Y NORMAS SOBRE POSICIONES DE TRABAJO EN SOLDADURA (IBNORCA)', '• Posición plano horizontal (1–G)
• Posición cornisa (2–G)
• Posición vertical ascendente y descendente (3–G)
• Posición sobre cabeza (4–G)', 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '5°', 1, 'DIBUJO TÉCNICO Y AUTOCAD', '• Diseño de estructuras metálicas
• Tipos de perfiles
• Cálculo estructural
• Tipos estructuras
• AutoCAD
• Diseños planos', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '5°', 2, 'TIPOS DE ELECTRODOS', '• Electrodos revestidos y funciones
• Cálculo de amperaje, clasificación y codificación según norma AWS
• Selección y aplicación correcta del electrodo: Material base: espesor, forma, tipo de junta', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '5°', 2, 'ELECTRICIDAD EN LA INDUSTRIA', '• Corriente continua
• Corrientes alterna', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '5°', 2, 'CIRCUITOS ELÉCTRICOS', '• Circuito elemental
• Circuito en serie
• Circuito en paralelo
• Circuito mixto', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '5°', 2, 'CONEXIONES ELÉCTRICAS', '• Monofásico
• Trifásico', 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '5°', 2, 'CIRCUITOS DE CONTROL ELÉCTRICO', '• Circuito de control de mando
• Circuito de fuerza
• Aplicación práctica en una maquina', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '5°', 3, 'EQUIPOS BÁSICOS EN UNA MAESTRANZA', '• Torno
• Fresadora
• Taladro de banco
• Amoladora
• Ingletadora
• Esmeril
• Prensa hidráulica
• Plegadora
• Cepilladora', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '5°', 3, 'MANTENIMIENTO MÁQUINAS', '• Tipos de mantenimiento
• Fichas técnicas y kardex
• Lubricantes', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación
• Proyecto de Emprendimiento Productivo
• Proyecto de Innovación
• Práctica Laboral Comunitaria
• Perfil de grado', 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '6°', 1, 'EL TORNO EN LA INDUSTRIA', '• Tipos de torno y descripción
• Normas de seguridad en el manejo del torno
• Montaje, nivelación y verificación del torno
• Ajustes en torno
• Afilado de cuchillas', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '6°', 1, 'OPERACIONES EN EL TORNO MECÁNICO', '• Cilindrado
• Refrentado
• Torneado cónico
• Tronzado
• Torneado de forma
• Tipos de rosca
• Moleteado
• Roscado en el torno', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '6°', 1, 'SISTEMA DE ROSCAS EN EL TORNO', '• Clasificación de roscas
• Técnicas y métodos de roscado exterior e interior
• Técnicas de verificación plantillas y cuenta hilos', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '6°', 2, 'CONTABILIDAD BÁSICA APLICADA A UNIDAD PRODUCTIVA', '• Diferencia entre ingresos, egresos, costos, gastos y perdidas
• Elementos del costo de un producto (materiales, costos indirectos de producción y utilidades)
• Presupuesto', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '6°', 2, 'NORMAS DE CALIDAD', '• ISO 9001
• ISO 14001
• Aplicación a los proceso productivos', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '6°', 2, 'INGLÉS TÉCNICO MACHINES AND EQUIPMENTS', '• Types of machines and equipments
• Specific information (equipments and machines)
• Maintenance and procedures
• Special vocabulary
• Exercises and activities
• Technical worksheets
• Technical processes', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '6°', 3, 'APLICACIÓN DE PROYECTO DE EMPRENDIMIENTO PRODUCTIVO', '• Introducción
• Generación de emprendimientos
• La micro y mediana empresa', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Mecánica Industrial', '6°', 3, 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '4°', 1, 'PRIMEROS AUXILIOS', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '4°', 1, 'DERECHO LABORAL', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', NULL, 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '4°', 2, 'MATEMÁTICA PARA QUÍMICA INDUSTRIAL', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '4°', 2, 'QUÍMICA GENERAL', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '4°', 3, 'MATERIALES Y EQUIPOS DE LABORATORIO', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '4°', 3, 'QUÍMICA INORGÁNICA', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '5°', 1, 'INGLÉS TÉCNICO MACHINES AND EQUIPMENTS', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '5°', 1, 'ANÁLISIS QUÍMICO CUALITATIVO', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '5°', 1, 'OPERACIONES Y PROCESOS UNITARIOS', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '5°', 2, 'QUÍMICA ORGÁNICA I', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '5°', 2, 'APLICACIÓN DE LA QUÍMICA INDUSTRIAL', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '5°', 2, 'OFIMÁTICA APLICADA', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '5°', 3, 'MICROBIOLOGÍA INDUSTRIAL', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '6°', 1, 'FISICOQUÍMICA APLICADA', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '6°', 1, 'QUÍMICA GENERAL II', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '6°', 1, 'TERMODINÁMICA', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '6°', 2, 'ANÁLISIS CUANTITATIVO', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '6°', 2, 'PROYECTOS', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '6°', 3, 'QUÍMICA ORGÁNICA II', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Química Industrial', '6°', 3, 'DEFENSA DE GRADO', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad
• Equipos de protección personal
• Protectores corporales y de extremidades
• Señalización de seguridad industrial
• Código de colores de seguridad industrial', 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '4°', 1, 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos', 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '4°', 1, 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador', 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001
• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia', 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '4°', 2, 'INTRODUCCIÓN A LA ROBÓTICA', '• Historia de la robótica
• Las leyes de la robótica
• Aplicaciones del robot
• Máquinas automáticas
• Sistemas de control', 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '4°', 2, 'TIPOS Y PARTES DE UN ROBOT', '• El robot
• Clasificación
• Electrónica del robot
• Mecánica del robot
• Programa del robot
• Fuente de energía', 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '4°', 2, 'HERRAMIENTAS Y MÁQUINAS', '• Herramientas simpes y compuestas
• La instrumentación
• Elementos mecánicos de transmisión
• Elementos mínimos
• El mantenimiento', 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022) · Nota de la fuente: En el PDF aparece «simpes» en vez de «simples».'),
  ('BTH', 'Robótica', '4°', 2, 'ELECTRÓNICA DEL ROBOT', '• Componentes electrónicos
• Circuitos integrados
• Simbología electrónica
• Acoplamientos de entrada y salida
• El circuito eléctrico', 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '4°', 2, 'PROYECTO TRIMESTRAL', '• “Construcción de un robot con material reciclado”', 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '4°', 3, 'MECÁNICA DEL ROBOT', '• Principios generales de las máquinas
• Elementos motrices: neumáticos, hidráulicos y eléctricos', 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '4°', 3, 'PROGRAMACIÓN DE ROBOTS', '• Leguajes de programación
• Las instrucciones
• Estructura y diagrama de flujo
• Lógica secuencial
• Lógica condicional
• Lógica repetitiva', 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022) · Nota de la fuente: En el PDF aparece «Leguajes de programación».'),
  ('BTH', 'Robótica', '4°', 3, 'INTRODUCCIÓN AL DIBUJO 3D', '• Dibujo técnico
• La imagen vectorial y digital
• Diseño gráfico 3D', 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '4°', 3, 'DISEÑO CAD/CAM', '• Software de dibujo 3D
• Exportación de archivos
• Impresión de piezas en una impresora 3D', 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '4°', 3, 'PROYECTO TRIMESTRAL', '• “Diseño e impresión de piezas en 3D”', 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '5°', 1, 'LENGUAJES DE PROGRAMACIÓN PARA ROBOTS', '• Lenguaje escrito y grafico
• Variables
• Instrucciones
• Estructura de control
• Leguaje gráfico
• Lenguaje escrito', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022) · Nota de la fuente: En el PDF aparecen «grafico» sin tilde y «Leguaje gráfico».'),
  ('BTH', 'Robótica', '5°', 1, 'PLATAFORMAS Y SIMULADORES', '• Plataformas Online
• Plataformas Offline
• Taller de simuladores', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '5°', 1, 'MICROCONTROLADOR Y MICROPROCESADOR', '• El microcontrolador
• El microprocesador
• Comparación', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '5°', 1, 'INGLÉS TÉCNICO', '• Personal information and occupations
• Measurement units
• At work (simple present)
• Industrial security
• During the work (present progresive)
• Materials
• Machines and equipments
• What did you do at work yesterday?', 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '5°', 1, 'PROYECTO TRIMESTRAL', '• “Simulación de un proyecto en computadora”', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '5°', 2, 'MÓDULOS Y SENSORES', '• Funcionamiento del sensor
• Sensores digitales
• Sensores reflectivos
• QTR-TCRT5000-CNY70
• Sensor de temperatura y humedad relativa DHT11
• Sensor de distancia ultrasónico HC-SR04
• Sensor de proximidad PIR
• Sensores analógicos
• Sensor de temperatura LM35', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '5°', 2, 'ACTUADORES', '• Tipos de motores
• Motores DC
• Motores pasos a paso
• Motores servo
• Salida a relé', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '5°', 2, 'SISTEMAS DE CONTROL', '• Control On-Off
• Control PID', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '5°', 2, 'PROYECTO TRIMESTRAL', '• “Monitorear el medioambiente”', 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '5°', 3, 'ADMINISTRACIÓN COSTOS DE PRESUPUESTOS', '• Elaboración de planillas de presupuestos
• Costos de producción', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '5°', 3, 'ROBÓTICA PROGRAMADA', '• IDE de Arduino
• La estructura del programa de Arduino
• Variables
• Instrucciones
• Estructuras de control en Arduino', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '5°', 3, 'PROYECTO TRIMESTRAL', '• “Robot autónomo con capacidad de seguir línea con control automático”', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción', 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación
• Proyecto de Emprendimiento Productivo
• Proyecto de Innovación
• Práctica Laboral Comunitaria
• Perfil de grado', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '6°', 1, 'ROBOT AUTÓNOMO CON MÚLTIPLES SENSORES', '• Robot-seguidor de línea y evasor de obstáculos', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '6°', 1, 'BRAZO ROBOT CON VARIOS GRADOS DE LIBERTAD', '• Área de incidencia o campo de acción con servos
• Sensores de fin de carrera', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '6°', 1, 'INTRODUCCIÓN A LA DOMÓTICA', '• Uso de relés
• Control a distancia', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '6°', 1, 'PROYECTO TRIMESTRAL', '• “Programar un brazo robot para que realice una tarea”', 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '6°', 2, 'RECOLECCIÓN Y PROCESAMIENTO DE DATOS (ROBOT-DATA LOGGER)', '• Estructuras de datos
• Almacenamiento de datos en memoria EEPROM y SD
• Análisis de datos', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '6°', 2, 'TELECONTROL (ROBOT EXPLORADOR)', '• Comunicación por bluetooth
• Comunicación por RF
• Comunicación por Wi-Fi', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '6°', 2, 'APERTURA DE UNIDADES PRODUCTIVAS', '• Emprendimientos productivos
• El internet de las cosas', 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '6°', 2, 'PROYECTO TRIMESTRAL', '• “Elaborar un robot de rescate en zonas de difícil acceso”', 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '6°', 3, 'AUTOMATIZACIÓN INDUSTRIAL', '• Dispositivos de control y automatización
• Tableros de control
• Programación de PLC', 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Robótica', '6°', 3, 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado', 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 1, 'PRIMEROS AUXILIOS', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 1, 'DERECHO LABORAL', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', NULL, 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 1, 'INFORMÁTICA BÁSICA', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 1, 'EVOLUCIÓN HISTÓRICA', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 1, 'SISTEMAS OPERATIVOS', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 1, 'ADMINISTRACIÓN DE MEMORIA', NULL, 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 2, 'LA INFORMACIÓN Y SU REPRESENTACIÓN', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 2, 'HARDWARE DE COMPUTADORAS', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 2, 'NOCIONES DE ELECTRÓNICA BÁSICA', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 2, 'TALLER DE ELECTRÓNICA BÁSICA', NULL, 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 2, 'ARQUITECTURA DE COMPUTADORAS', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 2, 'ENSAMBLAJE DE UNA COMPUTADORA', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 2, 'INSTALACIÓN DE SOFTWARE', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 2, 'MANTENIMIENTO PREVENTIVO Y CORRECTIVO', NULL, 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 3, 'SISTEMAS DE ARCHIVOS', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 3, 'SISTEMAS OPERATIVOS CON LICENCIA', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 3, 'SISTEMAS OPERATIVOS LIBRES', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 3, 'UTILITARIOS', NULL, 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 3, 'INFORMÁTICA APLICADA', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 3, 'PROCESADORES DE TEXTO', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 3, 'HOJAS ELECTRÓNICAS', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 3, 'DISEÑADORES DE DIAPOSITIVAS', NULL, 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '4°', 3, 'INTERNET Y APLICACIONES', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '5°', 1, 'ÁLGEBRA BOOLEANA', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '5°', 1, 'INTRODUCCIÓN A LA TECNOLOGÍA GRÁFICA Y MULTIMEDIA', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '5°', 1, 'TRATAMIENTOS DE IMÁGENES VECTORIALES', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '5°', 1, 'TRATAMIENTOS DE IMÁGENES MATRICIALES', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '5°', 1, 'DISEÑO EDITORIAL', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '5°', 1, 'INGLÉS TÉCNICO', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '5°', 2, 'INTRODUCCIÓN A LA PROGRAMACIÓN', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '5°', 2, 'DISEÑO DE ALGORITMOS', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '5°', 2, 'INTRODUCCIÓN AL LENGUAJE DE PROGRAMACIÓN', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '5°', 2, 'PROGRAMACIÓN ESTRUCTURADA', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '5°', 2, 'ARREGLOS UNIDIMENSIONALES Y BIDIMENSIONALES', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '5°', 2, 'MANEJO DE CADENAS', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '5°', 3, 'INTRODUCCIÓN AL LENGUAJE DE PROGRAMACIÓN', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '5°', 3, 'DESCRIPCIÓN Y USO DEL ENTORNO DE UN LENGUAJE DE PROGRAMACIÓN', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '5°', 3, 'CODIFICACIÓN Y EJECUCIÓN DE UN PROGRAMA', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '5°', 3, 'PROCEDIMIENTOS Y FUNCIONES', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '5°', 3, 'DISEÑO Y PROGRAMACIÓN WEB I', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '5°', 3, 'INTRODUCCIÓN A APLICACIONES WEB', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 1, 'REDES DE COMPUTADORAS', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 1, 'INTRODUCCIÓN A REDES', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 1, 'TIPOS DE REDES Y TOPOLOGÍA', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 1, 'MEDIOS DE TRANSMISIÓN Y DISPOSITIVOS', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 1, 'MODELOS DE REFERENCIA OSI', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 1, 'MODELO TCP/IP', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 1, 'DIRECCIONAMIENTO IP Y SUBREDES', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 1, 'SERVICIOS TCP/IP', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 1, 'CABLEADO ESTRUCTURADO', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 1, 'REDES INALÁMBRICAS', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 2, 'DISEÑO Y PROGRAMACIÓN WEB II', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 2, 'APLICACIONES WEB', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 2, 'DISEÑO WEB RESPONSIVO', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 2, 'JQUERY', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 2, 'DESARROLLO DE APLICACIONES WEB CLIENTE SERVIDOR', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 2, 'BASE DE DATOS', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 2, 'FUNDAMENTOS DE BASE DE DATOS', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 2, 'MODELO ENTIDAD RELACIÓN', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 2, 'GESTORES DE BASE DE DATOS', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 2, 'EL LENGUAJE SQL', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 3, 'TECNOLOGÍAS DE DISPOSITIVOS MÓVILES', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 3, 'MODELOS DE NEGOCIO EN APPS', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 3, 'DESARROLLO DE APLICACIONES EN ANDROID', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 3, 'ARQUITECTURA DE DESARROLLO CON ANDROID', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 3, 'PUBLICACIÓN DE APLICACIONES PARA DISPOSITIVOS MÓVILES', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Sistemas Informáticos', '6°', 3, 'DEFENSA DE GRADO', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '4°', 1, 'PRIMEROS AUXILIOS', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '4°', 1, 'DERECHO LABORAL', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', NULL, 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '4°', 2, 'HERRAMIENTAS, EQUIPOS Y MÁQUINAS EN INDUSTRIA TEXTIL Y CONFECCIÓN', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '4°', 2, 'INTRODUCCIÓN A LA INDUSTRIA TEXTIL', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '4°', 2, 'OPERATIVIDAD DE MÁQUINAS INDUSTRIALES', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '4°', 2, 'INGLÉS TÉCNICO MACHINES AND EQUIPMENTS', NULL, 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '4°', 3, 'CONFECCIÓN BÁSICA DE PRENDAS', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '4°', 3, 'ELABORACIÓN DE PRENDAS TEJIDAS', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '5°', 1, 'INTRODUCCIÓN TEXTIL', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '5°', 1, 'MATEMÁTICA PARA LA INDUSTRIA DEL TEJIDO', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '5°', 2, 'OPERATIVIDAD DE MANTENIMIENTO DE MÁQUINAS INDUSTRIALES DE CONFECCIÓN', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '5°', 2, 'OFIMÁTICA APLICADA', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '5°', 2, 'DISEÑO DE MODAS Y SOFTWARE TEXTIL', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '5°', 3, 'TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '6°', 1, 'PRE TRATAMIENTO TEXTIL', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '6°', 2, 'PATRONAJE ESCALONADO Y SOFTWARE TEXTIL', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '6°', 2, 'CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '6°', 3, 'TEJIDO DE PUNTO', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Textiles y Confecciones', '6°', 3, 'DEFENSA DE GRADO', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '4°', 1, 'PRIMEROS AUXILIOS', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '4°', 1, 'DERECHO LABORAL', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', NULL, 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '4°', 2, 'OPERACIONES UNITARIAS I', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '4°', 2, 'BALANCE DE MATERIA', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '4°', 2, 'MÁQUINAS Y EQUIPOS I', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '4°', 2, 'BUENAS PRÁCTICAS DE MANUFACTURA (BPM)', NULL, 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '4°', 2, 'ANÁLISIS DE PELIGROS Y PUNTOS CRÍTICOS DE CONTROL (APPCC Y HACCP)', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '4°', 3, 'SEGURIDAD E INOCUIDAD ALIMENTARIA ISO 22000', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '4°', 3, 'ANÁLISIS DE ALIMENTOS BROMATOLÓGICO', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '4°', 3, 'ANÁLISIS MICROBIOLÓGICO DE LOS ALIMENTOS', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '5°', 1, 'MATEMÁTICA APLICADA', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '5°', 1, 'COSTOS DE PRODUCCIÓN', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '5°', 1, 'FÍSICA APLICADA', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '5°', 1, 'MEDIDAS Y ERRORES', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '5°', 1, 'QUÍMICA APLICADA', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '5°', 1, 'DISOLUCIONES', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '5°', 1, 'OPERACIONES UNITARIAS II', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '5°', 2, 'INGLÉS TÉCNICO', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '5°', 2, 'MÁQUINAS Y EQUIPOS II', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '5°', 2, 'INDUSTRIA DE CEREALES Y SUS DERIVADOS', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '5°', 2, 'OBTENCIÓN DE LA HARINA SEGÚN EL CONTEXTO', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '5°', 2, 'PRODUCTOS HORNEADOS', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '5°', 2, 'PRODUCTOS DERIVADOS DE CEREALES', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '5°', 3, 'INDUSTRIA DE FRUTAS Y HORTALIZAS', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '5°', 3, 'MÉTODOS DE CONSERVACIÓN', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '5°', 3, 'PRODUCTOS DERIVADOS DE FRUTAS Y HORTALIZAS', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '5°', 3, 'INDUSTRIA DE LÁCTEOS', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '5°', 3, 'MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '5°', 3, 'PRODUCTOS DERIVADOS DE LA LECHE', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '6°', 1, 'ESTADÍSTICA APLICADA', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '6°', 1, 'INDUSTRIA CÁRNICA', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '6°', 1, 'MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '6°', 1, 'PRODUCTOS CÁRNICOS', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '6°', 2, 'PRODUCTOS TIPO INDUSTRIALES', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '6°', 2, 'INDUSTRIA DE AZUCARES', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '6°', 2, 'INDUSTRIALIZACIÓN DE PRODUCTOS ALIMENTICIOS SEGÚN EL CONTEXTO', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '6°', 3, 'CONTROL DE CALIDAD EN LA INDUSTRIA ALIMENTARIA', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'Transformación de Alimentos', '6°', 3, 'DEFENSA DE GRADO', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)')
) AS v(nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida,
       periodos_sugeridos, eje_articulador, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_contenidos c
   WHERE c.nivel = v.nivel AND c.area = v.area AND c.grado = v.grado
     AND c.titulo = v.titulo);
