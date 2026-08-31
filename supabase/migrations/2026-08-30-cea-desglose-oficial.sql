-- Desglose oficial de los módulos de CEA técnica ya cargados.
--
-- Las tres carreras que había —Gastronomía, Contaduría General y Mecánica
-- Automotriz— entraban al plan con el título del módulo y nada más. El desglose
-- sale de los Planes y Programas de Educación Técnica EPJA 2023, extraído con
-- `scripts/contenidos-oficiales/extraer_cea.py`.
--
-- Sólo toca filas con la descripción VACÍA y con el título idéntico al oficial.
UPDATE public.cat_contenidos AS c
   SET descripcion = v.descripcion
FROM (VALUES
  ('Contaduría General', 'Técnico Básico', 'MATEMÁTICA FINANCIERA I', '• 1. OPERACIONES BÁSICAS
• 1.1. Números naturales.
• 1.2. Números enteros.
• 1.3. Valor absoluto.
• 1.4. Porcentaje.
• 1.5. Exponentes.
• 1.6. Logaritmos.
• 1.7. Interés simple y compuesto.
• 2. INTERÉS SIMPLE
• 2.1. Introducción.
• 2.2. Cálculo del interés.
• 2.3. Interés simple ordinario o comercial.
• 2.4. Interés real o exacto.
• 2.5. Cálculo aproximado del tiempo.
• 2.6. Cálculo exacto del tiempo.
• 2.7. Relación entre interés ordinario e interés exacto.
• 2.8. Cálculo del valor final.
• 2.9. Cálculo del valor actual o presente.
• 2.10. Ecuaciones de valores equivalentes.
• 3. DESCUENTOS SIMPLE Y PAGOS PARCIALES
• 3.1. Introducción.
• 3.2. Cálculo de valor final, tiempo y tasa de descuento.
• 3.3. Equivalencia entre tasa de interés y tasa de descuento.
• 3.4. Pagos parciales.
• 3.5. Ventas a plazo.
• 4. INTERÉS COMPUESTO
• 4.1. Introducción.
• 4.2. Periodo de capitalización.
• 4.3. Valor final a interés compuesto.
• 4.4. Tasa nominal y tasa efectiva.
• 4.5. Tasas equivalentes.
• 4.6. Cálculo del valor presente.
• 4.7. Ecuaciones de valores equivalentes.'),
  ('Contaduría General', 'Técnico Básico', 'CONTABILIDAD I', '• 1. INTRODUCCIÓN A LA CONTABILIDAD
• 1.1. Introducción.
• 1.2. Historia de la contabilidad.
• 1.3. Empresa.
• 1.4. Clasificación de la empresa.
• 1.5. Definición, objetivo y campo de acción.
• 1.6. División de la contabilidad.
• 1.7. Principios de Contabilidad Generalmente Aceptados (PCGAs).
• 2. ECUACIÓN DE BALANCE
• 2.1. Introducción.
• 2.2. Componentes de la ecuación de balance.
• 2.3. Ecuación fundamental de la contabilidad.
• 2.4. Sistema de partida doble.
• 2.5. Variaciones en el Activo y Pasivo.
• 2.6. Ecuación de resultado.
• 2.7. Hechos contables.
• 2.8. Aplicación práctica.
• 3. PLAN DE CUENTAS Y SU MOVIMIENTO
• 3.1. Definición de las cuentas.
• 3.2. Partes de una cuenta.
• 3.3. Clasificación de las cuentas.
• 3.4. Ley de movimiento de cuentas.
• 3.5. Nomenclatura de las cuentas.
• 4. IMPUESTOS VIGENTES
• 4.1. Introducción
• 4.2. NIT (régimen general y regímenes especiales).
• 4.3. IVA.
• 4.3.1. Libro de compras IVA.
• 4.3.2. Libro de ventas IVA.
• 4.3.3. RC-IVA.
• 4.3.4. IT.'),
  ('Contaduría General', 'Técnico Básico', 'LEGISLACIÓN LABORAL Y SEGURIDAD SOCIAL APLICADA', '• 1. ANTECEDENTES DEL DERECHO LABORAL
• 1.1. Evolución histórica del trabajo.
• 1.2. El derecho laboral y la globalización.
• 1.3. Relación del derecho individual de trabajo.
• 1.4. Clases de trabajo.
• 1.5. Denominaciones.
• 1.6. Principios del derecho laboral.
• 1.7. Fuentes del derecho laboral.
• 2. LEY GENERAL DEL TRABAJO
• 2.1. El contrato de trabajo.
• 2.2. Las jornadas de trabajo.
• 2.3. Clases de jornada de trabajo.
• 2.4. Los descansos laborales.
• 2.5. Días hábiles y feriados.
• 2.6. La remuneración.
• 2.7. Clases de remuneración.
• 2.8. Los conflictos laborales.
• 2.9. La seguridad social.
• 2.10. Cargas y beneficios sociales.
• 3. EL CONTRATO DE TRABAJO RELACIÓN EMPLEADO-EMPLEADOR
• 3.1. Naturaleza jurídica.
• 3.2. Características del contrato de trabajo.
• 3.3. Sujetos del contrato de trabajo.
• 3.4. Requisitos para la celebración del contrato.
• 3.5. Diferencia entre contrato laboral y civil.
• 3.6. Efecto de los contratos de trabajo.
• 3.7. El Ministerio de Trabajo y trámites ante la entidad.
• 4. EL SALARIO (LA REMUNERACIÓN)
• 4.1. Antecedentes históricos denominación.
• 4.2. Clases de salario.
• 4.3. Bono de antigüedad, aguinaldo o sueldo complementario.
• 4.4. Gestión contable de las remuneraciones.
• 4.5. Planillas laborales de sueldos y salarios.
• 4.6. Formularios de presentación virtual de planillas al Ministerio de Trabajo.
• 5. LA SEGURIDAD SOCIAL
• 5.1. Seguro social obligatorio.
• 5.2. Formulario de pago.
• 5.3. Administradoras de Fondos de Pensiones.
• 5.4. Formulario de pagos, plazos y sanciones.
• 6. BENEFICIOS SOCIALES Y FINIQUITOS
• 6.1. Definición.
• 6.2. Subsidios.
• 6.3. Vacaciones anuales, duodécimas.
• 6.4. Quinquenio.
• 6.5. Indemnización.
• 6.6. Finiquitos.
• 6.7. Desahucios por retiro forzoso.
• 7. ÉTICA PROFESIONAL DE LA CARRERA
• 7.1. Códigos deontológicos nacionales e internacionales.
• 7.2. Ética profesional.
• 7.3. Principios profesionales.
• 7.4. Deberes y derechos.
• 8. VALORES SOCIOCOMUNITARIOS
• 8.1. Cuidado y respeto a la Madre Tierra.
• 8.2. Respeto a la diversidad.
• 8.3. Equidad e igualdad.
• 8.4. Políticas contra todo tipo de violencia.'),
  ('Contaduría General', 'Técnico Básico', 'DOCUMENTOS COMERCIALES Y MERCANTILES', '• 1. DOCUMENTO MERCANTILES
• 1.1. Definición.
• 1.2. Clasificación de los documentos según su importancia.
• 1.3. Clasificación de los documentos de acuerdo a su propósito o finalidad.
• 2. LA FACTURA, CARACTERÍSTICAS
• 2.1. Contenido y características.
• 2.2. Resolución normativa de directorio.
• 2.3. Funciones que cumple la factura.
• 2.4. Datos que debe contener una factura.
• 2.5. Habilitación de factura. 2.6.Tipos de factura.
• 2.7. Sistema de facturación.
• 3. RECIBO CARACTERÍSTICAS
• 3.1. Definición y características.
• 3.2. ¿Quién extiende y firma el recibo?
• 3.3. ¿Cuántos ejemplares se emite?
• 3.4. Clases de recibos.
• 4. CHEQUE
• 4.1. Definición y características.
• 4.2. Formas de emisión del cheque.
• 4.3. Personas que intervienen en la emisión del cheque.
• 4.4. Vigencia del cheque.
• 4.5. Cobro del cheque en el banco.
• 4.6. Clases de cheques.
• 4.7. Endoso.
• 4.8. Protesto.
• 5. PAGARÉ
• 5.1. Definición y características.
• 5.2. Modalidades.
• 5.3. Personas que intervienen.
• 5.4. El aval o avalista en el pagaré.
• 5.5. El endoso.
• 5.6. Protesto.
• 6. BOLETA DE GARANTÍA
• 6.1. Definición y características.
• 6.2. Cobro.
• 6.3. Formas de emisión y garantía.
• 7. CERTIFICADOS DE DEPÓSITOS
• 7.1. Definición y características.
• 7.2. Formas de depósito y bono de prenda.
• 7.3. Calidad y crédito de la mercancía.
• 8. TARJETA DE CRÉDITO Y DÉBITO
• 8.1. Definición y características.
• 8.2. Obtención de una tarjeta de crédito.
• 8.3. Aplicaciones.
• 9. NOTAS DE DÉBITO Y CRÉDITO
• 9.1. Definición y características.
• 9.2. Notas de débito o cargo.
• 9.3. Notas de crédito o abono.
• 9.4. Uso de una nota de débito.
• 9.5. Aplicaciones prácticas.
• 10. LETRA DE CAMBIO
• 10.1. Contenido.
• 10.2. Formas de emisión.
• 10.3. Personas que intervienen.
• 10.4. Protesto.
• 11. NOTAS DE CONTABILIDAD NC.11
• 11.1. Concepto.
• 11.2. Contenido.
• 11.3. Notas de débito o cargo.
• 11.4. Notas de crédito o abono.
• 11.5. Nota de remisión.
• 11.6. Nota de vencimiento.
• 11.7. Práctica.'),
  ('Contaduría General', 'Técnico Básico', 'INFORMÁTICA CONTABLE', '• 1. DEFINICIONES
• 1.1. Informática.
• 1.2. Computadora.
• 1.2.1. Hardware.
• 1.2.2. Software.
• 2. INTERNET
• 2.1. Navegadores
• 2.2. Buscadores.
• 2.3. Web social.
• 2.4. Archivos virtuales.
• 3. PROCESADOR DE TEXTO- MICROSOFT WORD.
• 3.1. Introducción.
• 3.2. Ventana de aplicación.
• 3.3. Creación, edición de documentos y configuración de un documento.
• 3.4. Formato. 3.5 Sangrías y tabulaciones.
• 3.6. Tablas.
• 3.7. Estilos de formato.
• 3.8. Uso de herramientas.
• 4. EXCEL INTERMEDIO
• 4.1. Formulas y funciones.
• 4.2. Manipulación de datos.
• 4.3. Seguridad.
• 4.4. Tablas dinámicas.
• 4.5. Gráficos dinámicos.
• 5. SISTEMAS CONTABLES
• 5.1. Nomenclatura de cuentas.
• 5.2. Registro de comprobantes.'),
  ('Contaduría General', 'Técnico Auxiliar', 'MATEMÁTICA FINANCIERA II', '• 1. ANUALIDADES SIMPLES ORDINARIAS
• 1.1. Introducción.
• 1.2. Clasificación de las anualidades.
• 1.3. Anualidad vencida.
• 1.4. Valor final de una anualidad vencida.
• 1.5. Cálculo del valor final o monto de una anualidad vencida.
• 1.6. Valor actual de una anualidad vencida.
• 1.7. Cálculo de la renta de una anualidad vencida.
• 1.8. Cálculo del tiempo o plazo de una anualidad vencida.
• 1.9. Cálculo de la tasa de interés.
• 2. ANTICIPADAS
• 2.1. Introducción.
• 2.2. Valor final de una anualidad anticipada.
• 2.3. Valor actual de una anualidad anticipada.
• 2.4. Cálculo de la renta de una anualidad anticipada.
• 2.5. Cálculo del tiempo de una anualidad anticipada.
• 2.6. Cálculo del interés de una anualidad anticipada.
• 3. DIFERIDAS
• 3.1. Definición.
• 3.2. Cálculo del monto y valor actual.
• 3.3. Cálculo de la renta.
• 3.4. Cálculo del tiempo.
• 4. AMORTIZACIÓN Y FONDOS DE AMORTIZACIONES
• 4.1. Definición.
• 4.2. Cálculo del valor de la amortización.
• 4.3. Saldo insoluto.
• 4.4. Renegociación de la deuda.
• 4.5. Fondos de amortización.
• 4.6. Cálculo del valor de un fondo de amortización.
• 4.7. Cálculo de lo acumulado en el fondo y saldo insoluto.
• 4.8. Número de depósitos en un fondo de amortización.
• 5. MÉTODOS DE DEPRECIACIÓN Y AGOTAMIENTO
• 5.1. Métodos Proporcionales.
• 5.2. Métodos de reducción uniforme.
• 5.3. Métodos de interés compuesto.
• 5.4. Costo capitalizado.'),
  ('Contaduría General', 'Técnico Auxiliar', 'CONTABILIDAD II', '• 1. AJUSTES CONTABLES
• 1.1. Definición y características.
• 1.2. Relación y aplicación de normas contables.
• 1.3. Ajustes de acuerdo a normas contables vigentes.
• 1.4. Clasificación.
• 1.5. Ingresos y gastos acumulados.
• 1.6. Ingresos y gastos diferidos.
• 1.7. Distribución de costos y gastos.
• 1.8. Previsión y provisión.
• 1.9. Inventarios.
• 1.10. Diferencia de cambio mantenimiento de valor.
• 1.11. Liquidación impositiva.
• 1.12. Aplicación práctica.
• 2. HOJA DE TRABAJO (BASE EFECTIVO Y DEVENGADO)
• 2.1. Definición y características.
• 2.2. Diseño y conformación.
• 2.3. Clasificación.
• 2.4. Aplicación práctica.
• 3. ESTADOS FINANCIEROS
• 3.1. Definición y características.
• 3.2. Clasificación.
• 3.3. Elaboración de los Estados Financieros.
• 3.4. Balance General.
• 3.5. Estados de Resultados.
• 3.6. Aplicación práctica.
• 4. CIERRE Y APERTURA DE REGISTROS CONTABLES
• 4.1. Asientos de cierre.
• 4.2. Asientos de reapertura.
• 5. BALANCE DE APERTURA Y REGISTROS CONTABLES
• 5.1. Generalidades.
• 5.2. Libros que obliga el código de comercio.
• 5.2.1. Libros principales.
• 5.2.2. Libros auxiliares.
• 5.3. Condiciones intrínsecas y extrínsecas.
• 5.4. Balance de apertura.
• 5.5. Libro diario (comprobantes diario).
• 5.5.1. Asientos.
• 5.6. Clases de asiento.
• 5.7. Libro mayor.
• 5.7.1. Mayores en T.
• 5.7.2. Mayores analíticos.
• 5.9. Balance de comprobación de sumas y saldos.
• 5.10. Aplicación práctica.
• 6. AJUSTES Y REGULARIZACIÓN DE CUENTAS
• 6.1. Introducción.
• 6.2. Actualización y depreciación del activo fijo.
• 6.3. Ingresos y gastos acumulados.
• 6.4. Ingresos y gastos diferidos.
• 6.5. Registro de inventarios.
• 6.6. Gastos de organización.
• 6.7. Previsión para cuentas incobrables.
• 6.8. Ajustes de gestiones anteriores y/o extraordinarias.
• 6.9. Errores en libros.
• 6.10. Omisión de registros.
• 6.11. Hoja de trabajo de 10 y 12 columnas.
• 6.12. Práctica contable.'),
  ('Contaduría General', 'Técnico Auxiliar', 'ADMINISTRACIÓN GENERAL I Y MIRADA EMPRESARIAL AL DESARROLLO PRODUCTIVO', '• 1. INTRODUCCIÓN A LA ADMINISTRACIÓN
• 1.1. Naturaleza y ámbito de aplicación.
• 1.2. Definición de administración.
• 1.3. Elementos que integran una empresa.
• 2. LOS SISTEMAS ADMINISTRATIVOS Y LA ORGANIZACIÓN
• 2.1. Sistema.
• 2.2. Parámetros de los sistemas.
• 2.3. Estructura de los sistemas.
• 2.4. Características y principios.
• 2.5. Clasificación de los sistemas.
• 3. LA PLANIFICACIÓN
• 3.1. Definición.
• 3.2. Misión y visión.
• 3.3. Valores.
• 3.4. Objetivos organizacionales.
• 3.5. Políticas, metas, estrategias y procesos.
• 3.6. Presupuestos.
• 3.7. Análisis FODA.
• 3.8. Tipos de planificación.
• 3.9. Toma de decisiones.
• 4. LA ORGANIZACIÓN
• 4.1. Definición e importancia.
• 4.2. Criterios de departamentalización.
• 4.3. Sistemas de organización.
• 4.4. Organización formal e informal.
• 4.5. Autoridad y tramo de control.
• 4.6. Centralización y descentralización administrativa.
• 4.7. Organigramas.
• 4.8. Manual administrativo y flujogramas.
• 5. LA DIRECCIÓN
• 5.1. Definición e importancia.
• 5.2. Principios y características.
• 5.3. Proceso de dirección.
• 5.4. Motivación y liderazgo.
• 5.5. La comunicación.
• 6. EL CONTROL
• 6.1. Definición e importancia.
• 6.2. Características, técnicas y estándares de control.
• 6.3. Sistemas de control.
• 6.4. Requisitos previos de control.
• 7. EL PROCESO ADMINISTRATIVO
• 7.1. ¿Qué es el proceso administrativo?.
• 7.2. Características del proceso administrativo.
• 7.3. Dinámica y mecánica del proceso administrativo.
• 7.4. Elementos del proceso administrativo.
• 8. LA EMPRESA Y LA RESPONSABILIDAD SOCIAL
• 8.1. Definición de empresa.
• 8.2. Clasificación.
• 8.3. Áreas funcionales.
• 8.4. La Responsabilidad social.
• 8.5. Aspectos económicos de la Empresa (mercados).
• 8.6. Emprendimientos empresariales.
• 9. EMPRENDIMIENTO
• 9.1. Características del emprendedor.
• 9.2. Perfil del emprendedor.'),
  ('Contaduría General', 'Técnico Auxiliar', 'SISTEMA TRIBUTARIO', '• 1. SISTEMA TRIBUTARIO
• 1.1. Clasificación.
• 1.2. Régimen general.
• 1.3. Regímenes especiales.
• 1.4. Normas fiscales con incidencia.
• 2. EL CONTRIBUYENTE
• 2.1. Derechos y obligaciones.
• 2.2. Número de identificación tributaria NIT.
• 2.3. Tipos de contribuyentes.
• 3. IMPUESTO AL VALOR AGREGADO IVA
• 3.1. Diferencia entre crédito y débito fiscal-IVA.
• 3.2. Libros compras y ventas IVA.
• 3.3. Determinación del impuesto.
• 3.4. Multas y sanciones.
• 3.5. Aplicación práctica.
• 4. IMPUESTO A LAS TRANSACCIONES IT
• 4.1. Alícuota vigente.
• 4.2. Determinación del impuesto.
• 4.3. Multas y sanciones.
• 4.4. Aplicación práctica.
• 5. IMPUESTO SOBRE LAS UTILIDADES DE LAS EMPRESAS IUE
• 5.1. Introducción.
• 5.2. Alícuota vigente.
• 5.3. Determinación del impuesto.
• 5.4. IUE- profesionales.
• 5.5. Multa y sanciones.
• 5.6. Aplicación práctica.
• 6. LEY 843 Y SUS DECRETOS REGLAMENTARIOS
• 7. LEY 1606. Y SUS DECRETOS REGLAMENTARIOS
• 8. LEY 2492 CÓDIGO TRIBUTARIO BOLIVIANO
• 9. OFICINA VIRTUAL S.I.N. SU FORMA DE USO
• 9.1. Marco normativo.
• 9.2. Uso de la oficina virtual.
• 10. PROCEDIMIENTOS TRIBUTARIOS, LLENADO DE FORMULARIOS
• 10.1. Llenado de formularios I.V.A.
• 10.2. Llenado de formulario I.T.
• 10.3. Llenado de formulario R.C. - I.V.A.
• 10.4. Llenado de formulario I.U.E.
• 10.5. Otros formularios.
• 11. AUTORIDAD IMPUGNACIÓN TRIBUTARIA 11.1 Normativa vigente. 1.2 Procedimientos de ejecución. 11.3 Resoluciones de la AIT.
• 12. FORMAS DE IMPUGNACIÓN TRIBUTARIA 12.1 Procedimientos legales y técnicos.'),
  ('Contaduría General', 'Técnico Auxiliar', 'EMERGENTE', '• 1. SISTEMAS CONTABLES.
• 2. LEY DEL TRABAJO.
• 3. SISTEMAS DE REGISTRO DE INVENTARIOS.
• 4. IMPUESTOS VIGENTES.
• 5. BALANCE DE APERTURA Y REGISTROS CONTABLES.
• 6. AJUSTES Y REGULARIZACIÓN DE CUENTAS.
• 7. ESTADOS FINANCIEROS.
• 8. SISTEMAS Y MÉTODOS DE CONTROL DE INVENTARIOS - PLANILLA DE SUELDOS.
• 9. OTROS.'),
  ('Contaduría General', 'Técnico Medio I', 'CONTABILIDAD DE SEGUROS', '• 1. ENTIDADES ASEGURADORAS
• 1.1. Reseña histórica.
• 1.2. Importancia económica del seguro.
• 1.3. Clasificación del seguro.
• 1.4. El contrato de seguro.
• 1.5. Póliza.
• 1.6. Prima.
• 1.7. Franquicia.
• 1.8. Indemnización.
• 1.9. Riesgo.
• 1.10. Declaración jurada.
• 1.11. Siniestro.
• 1.12. Prescripción.
• 1.13. Probabilidades y la Ley de los grandes números.
• 1.14. Distribución de Riesgo: Coaseguro y Reaseguro.
• 1.15. Estudio de los casos prácticos.
• 2. MARCO LEGAL DE LAS ENTIDADES ASEGURADORAS
• 2.1. Introducción (Ley 1883 y D.S. Reglamentario).
• 2.2. Objetivos de la Ley de entidades aseguradoras.
• 2.3. Naturaleza Jurídica de las compañías aseguradoras.
• 2.4. Superintendencia de pensiones, valores y seguros.
• 3. RAMAS DE SEGURO
• 3.1. Seguros Generales.
• 3.2. Seguros de Fianza.
• 3.3. Seguros Obligatorios.
• 3.4. Seguros de Personas.
• 3.5. Seguros de Pre-pago.
• 3.6. Servicios Previsionales.
• 4. SOCIEDADES DE SEGURO
• 4.1. Definición.
• 4.2. Contabilidad de sociedades de seguros.
• 4.3. Principios de contabilidad generalmente aceptados para los entes aseguradores.
• 4.4. Manual y nomenclatura de cuentas.
• 4.5. Tratamiento impositivo.
• 4.6. Procesos contables de los sistemas de seguros.
• 4.7. Estados financieros.'),
  ('Contaduría General', 'Técnico Medio I', 'CONTABILIDAD III', '• 1. CAJA CHICA
• 1.1. Definición y características.
• 1.2. Control interno.
• 1.3. Naturaleza, movimiento, saldo y exposición.
• 1.4. Implantación del fondo fijo.
• 1.5. Arqueo.
• 1.6. Documentación existente.
• 1.7. Recuento del efectivo.
• 1.8. Reposición de fondos.
• 1.9. Preparación del arqueo.
• 1.10. Aplicación práctica.
• 2. CAJA MONEDA NACIONAL
• 2.1. Definición y características.
• 2.2. Control interno.
• 2.3. Naturaleza, movimiento, saldo y exposición.
• 2.4. Registro auxiliar de caja.
• 2.5. Arqueo.
• 2.6. Documentación existente.
• 2.7. Composición del efectivo.
• 2.8. Preparación del arqueo.
• 2.9. Aplicación práctica.
• 3. CAJA MONEDA EXTRANJERA
• 3.1. Definición y características.
• 3.2. Tratamiento contable de las diferencias de cambio y mantenimiento de valor.
• 3.3. Control interno.
• 3.4. Naturaleza, movimiento, saldo y exposición.
• 3.5. Aplicación práctica.
• 4. CONCILIACIÓN BANCARIA
• 4.1. Definición y características.
• 4.2. Cuenta corriente bancaria.
• 4.3. Boletas de depósito.
• 4.4. Notas de Débito y Crédito.
• 4.5. Giros Bancarios.
• 4.6. El cheque.
• 4.7. Extracto bancario.
• 4.8. Registro auxiliar de bancos.
• 4.9. Preparación de la conciliación bancaria.
• 4.10. Aplicación práctica.
• 5. CUENTAS EXIGIBLES
• 5.1. Definición y características.
• 5.2. Naturaleza, movimiento, saldo y exposición.
• 5.3. Cuentas por cobrar M/N y M/E.
• 5.4. Letras por cobrar M/N y M/E.
• 5.5. Documentos por cobrar M/N y M/E.
• 5.6. Actualización.
• 5.7. Métodos de previsión para cuentas incobrables.
• 5.8. Aplicación práctica.
• 6. MARCO NORMATIVO
• 6.1. Disposiciones técnicas vigentes en Bolivia.
• 6.2. Normas de contabilidad vigentes (NC - NIF).
• 6.3. Estados financieros.
• 6.3.1. Balance general (Estado de Situación Patrimonial).
• 6.3.2. Estado de resultados (Estado de Situación económica).
• 6.3.3. Estado de flujos de efectivo.
• 6.3.4. Estado de evolución del patrimonio neto (Estado de cambios en el patrimonio neto).
• 6.3.5. Notas a los estados financieros.
• 6.4. Actividades del proceso de contabilidad.
• 6.5. Hipótesis fundamental.
• 6.5.1. Devengado.
• 6.5.2. Empresa en marcha.
• 6.6. Ciclo de operación.
• 6.7. Importancia de los estados financieros.
• 6.8. Fecha de cierre de gestión.
• 7. ESTUDIO DE LAS CUENTAS DEL DISPONIBLE
• 8. ESTUDIO DE LAS CUENTAS EXIGIBLE
• 9. ESTUDIO DE LAS CUENTAS DE EXISTENCIAS EN ALMACENES - INVENTARIOS
• 10. ESTUDIO DE CUENTAS DEL ACTIVO FIJO (PROPIEDAD, PLANTA Y EQUIPO)
• 11. ESTUDIO DE CUENTAS DE INVERSIONES
• 12. ESTUDIO DE OTROS ACTIVOS
• 13. ESTUDIO DE CUENTAS DEL PASIVO (CORRIENTE Y NO CORRIENTE)
• 14. ESTUDIO DE CUENTAS DEL PATRIMONIO NETO'),
  ('Contaduría General', 'Técnico Medio I', 'CONTABILIDAD DE COSTOS I', '• 1. INTRODUCCIÓN A LA CONTABILIDAD DE COSTOS
• 1.1. Importancia de la contabilidad de costos.
• 1.2. Objetivo de la contabilidad de costos.
• 1.3. Diferencia entre costos y gastos.
• 1.4. Obligaciones de los industriales.
• 1.5. Comparación de las actividades que realizan.
• 1.6. Empresas comerciales.
• 1.7. Empresas industriales.
• 1.8. Empresas de servicio.
• 1.9. Distintos tipos de clasificación de las empresas.
• 1.10. Estados de costos de producción y estados de resultados.
• 1.11. Aplicación práctica.
• 2. COSTOS INDUSTRIALES
• 2.1. Definición y características.
• 2.2. Plan de cuentas.
• 2.3. Elementos del costo de producción.
• 2.4. Determinación del costo de producción.
• 2.5. Costo directo, de conversión, producción, operación, total y unitario.
• 2.6. Determinación del precio de venta y de factura.
• 2.7. Información amplia y oportuna.
• 2.8. Ciclo de la contabilidad de costos.
• 2.9. Elaboración de hoja de costos.
• 2.10. Aplicación práctica.
• 3. ELEMENTOS DEL COSTOS DE PRODUCCIÓN
• 3.1. Materia prima.
• 3.2. Mano de obra.
• 4. MATERIALES 4.1 Clasificación.
• 4.1.1. La materia prima directa.
• 4.1.2. La materia prima indirecta.
• 5. COSTOS INDIRECTOS DE PRODUCCIÓN
• 6. COSTOS POR ÓRDENES DE TRABAJO
• 7. COSTOS POR PROCESOS
• 8. ANÁLISIS DE COSTOS'),
  ('Contaduría General', 'Técnico Medio I', 'INGLÉS TÉCNICO', '• 1. PERSONAL INFORMATION AND OCCUPATIONS
• 1.1. Verb to be.
• 1.2. Pronouns.
• 1.3. Plural-singular.
• 2. MEASUREMENT UNITS
• 2.1. Different types of measurements.
• 2.2. Standard system.
• 2.3. Specific vocabulary.
• 3. AT WORK (SIMPLE PRESENT)
• 3.1. Simple Present.
• 3.2. Affirmative -negative -interrogative structures.
• 3.3. Adjectives (comparative and superlative).
• 4. WHAT DID YOU DO AT WORK YESTERDAY? (PASTTENSE)
• 4.1. Past tense.
• 4.2. Affirmative -negative interrogative structures.
• 4.3. Regular and Irregular Verbs.
• 4.4. Adverbs of time.
• 4.5. Reading Comprehension.
• 5. BUSINESS STRUCTURE AND COMPANY
• 5.1. Sole trader.
• 5.2. Limited company.
• 5.3. Shareholder.
• 5.4. Along product lines, geographic and matrix.
• 6. ACCOUNTING AND FINANCIAL DOCUMENTS
• 6.1. Accounting types ( tax accounting; cost accounting; managerial accounting).
• 6.2. Accounting and financial statements.
• 6.3. Market structure and competition.
• 6.4. Banking.
• 6.5. Stocks and shares.
• 7. COST ACCOUNTING
• 7.1. Costs and cost terminology.
• 7.2. Direct and Indirect costs.
• 7.3. Inventoriable costs and period costs.
• 7.4. Framework for cost management and cost accounting. 8.TECHNICAL SPECIFICATIONS, MANUALS AND PROCESSES
• 8.3. Technical worksheets.
• 8.4. Technical processes.
• 9. AUDITING AND ASSURANCE
• 9.1. Principles of Audits of historical financial information.
• 9.2. Risk Assessment.
• 9.3. Quality control.
• 9.4. International auditing practice and reporting.
• 10. COMMERCIAL SUCCESS AND INDUSTRIAL SECURITY
• 10.1. Advertising.
• 10.2. Products.
• 10.3. Marketing.
• 10.4. Market structure and competition.
• 10.5. Specific vocabulary.
• 10.6. Exercise sand vocabulary.
• 11. TRASLATION AND INTERPRETATION
• 11.1. Translation techniques.
• 11.2. Literal translation.
• 11.3. Communicative and contextual translation.'),
  ('Contaduría General', 'Técnico Medio II', 'ESTADÍSTICA APLICADA', '• 1. INTRODUCCIÓN A LA ESTADÍSTICA
• 1.1. Introducción.
• 1.2. División de la estadística.
• 1.3. Población y muestra.
• 1.4. Tipos de variables y clasificación.
• 1.5. Técnicas de recolección de datos.
• 2. TABULACIÓN Y GRAFICACIÓN DE DATOS
• 2.1. Revisión y corrección de datos.
• 2.2. Distribución de frecuencias.
• 2.3. Datos de variables discretas, continuas y cualitativas.
• 2.4. Representaciones gráficas e interpretación.
• 3. MEDIDAS DE TENDENCIA CENTRAL
• 3.1. Estadígrafos de centralización.
• 3.2. Ventajas y desventajas de las variables.
• 3.3. La media aritmética, armónica y geométrica.
• 3.4. La moda.
• 3.5. La mediana y cuantías.
• 4. MEDIDAS DE DISPERSIÓN
• 4.1. Estadígrafos de dispersión.
• 4.2. Varianza, desviación estándar y coeficiente de variabilidad.
• 4.3. Componentes de la varianza: intervarianza e intravarianza.
• 4.4. Distribución de simetría o asimetría.
• 4.5. Aplicación práctica.
• 5. REGRESIONES
• 5.1. Definición de regresión.
• 5.2. Diferentes tipos de regresión.
• 5.3. Aplicación de las regresiones.
• 6. ESTADÍSTICA INFERENCIAL'),
  ('Contaduría General', 'Técnico Medio II', 'CONTABILIDAD BANCARIA Y COOPERATIVA', '• 1. INTRODUCCIÓN AL SISTEMA FINANCIERO NACIONAL
• 1.1. Sistema financiero nacional.
• 1.2. Estructura del sistema financiero.
• 1.3. Clasificación de la banca.
• 1.4. Organización y operaciones de un banco.
• 1.5. Fondos financieros privados.
• 1.6. Empresas auxiliares de servicios financieros.
• 1.7. Importancia de la contabilidad en las entidades financieras.
• 2. AUTORIDAD DE SUPERVISIÓN DEL SISTEMA FINANCIERO (ASFI)
• 2.1. Introducción.
• 2.2. Origen.
• 2.3. Responsabilidad y estructura orgánica.
• 2.4. Dirección, supervisión y riesgo.
• 2.5. Dirección de normas y principios.
• 2.6. Dirección de asuntos jurídicos.
• 3. CONTABILIDAD BANCARIA
• 3.1. Definición.
• 3.2. Libros contables.
• 3.3. Comprobantes contables.
• 3.4. Plan y manual de cuentas.
• 3.5. Cierre de gestión y estados financieros.
• 3.6. Operaciones a plazo.
• 3.7. Valuación de activos y pasivos en moneda extranjera.
• 3.8. Valuación de activos en moneda nacional.
• 3.9. Cálculo y exposición de productos por cobrar y cargos por pagar.
• 3.10. Partidas pendientes de imputación.
• 3.11. Registro y archivo de documentos.
• 4. CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA
• 4.1. Marco legal.
• 4.2. Constitución y requisitos.
• 4.3. Licencia.
• 4.4. Capital.
• 4.5. Práctica contable.
• 5. DISPONIBILIDADES MARCO LEGAL
• 5.1. Marco legal.
• 5.2. Casos de débito y crédito.
• 5.3. Saldo.
• 5.4. Registros contables.
• 5.5. Práctica contable.
• 6. CÁMARA DE COMPENSACIÓN
• 6.1. Definición.
• 6.2. Automatización de la cámara.
• 6.3. Importancia del encaje legal.
• 6.4. Asociación de bancos.
• 6.5. Diseño, caracteres e impresión de cheques.
• 6.6. Pre marcado.
• 6.7. Requisitos.
• 6.8. Material de los cheques.
• 6.9. Legibilidad de la información.
• 6.10. Post marcado.
• 6.11. Lectura electrónica de cheques.
• 7. ADELANTOS EN CUENTAS CORRIENTES
• 7.1. Definición.
• 7.2. Dinámica.
• 7.3. Saldo.
• 7.4. Clasificación.
• 7.5. Práctica contable.
• 8. DEPÓSITOS EN CAJA DE AHORRO
• 8.1. Aplicación práctica.
• 9. OBLIGACIONES CON EL PÚBLICO A PLAZO
• 10. ENCAJE LEGAL
• 11. CARTERA DE CRÉDITOS
• 12. CARTERA VIGENTE DOCUMENTOS DESCONTADOS
• 13. PRÉSTAMOS A PLAZO FIJO
• 14. PRÉSTAMOS AMORTIZABLES
• 15. PRÉSTAMOS CON RECURSOS DEL BCB
• 16. TARJETAS DE CRÉDITO'),
  ('Contaduría General', 'Técnico Medio II', 'CONTABILIDAD DE COSTOS II', '• 1. ESTUDIO DE MATERIALES DE IMPORTACIÓN
• 1.1. Introducción.
• 1.2. Clasificación de los materiales.
• 1.3. Establecimiento de las bases o volúmenes de producción.
• 1.4. Valuación de los inventarios.
• 1.5. Técnicas de valoración de materiales y aplicación al producto.
• 1.6. Sistemas de inventarios periódico y permanente.
• 1.7. Clasificación de los costos.
• 1.8. Aplicación práctica.
• 2. LA MANO DE OBRA
• 2.1. Definición.
• 2.2. Clasificación de la mano de obra.
• 2.3. Sueldo y salario.
• 2.4. Sueldos departamentos de producción, administración y ventas.
• 2.5. Remuneración.
• 2.6. Formas de remuneración.
• 2.7. Elaboración de planillas de sueldos y salarios, patronales e impositivas.
• 2.8. Proceso contable.
• 2.9. Determinación del costo de la mano de obra directa e indirecta.
• 2.10. Asignaciones familiares.
• 2.11. Finiquitos, quinquenios, indemnizaciones y aguinaldos.
• 2.12. Documentos según el Ministerio de Trabajo.
• 2.13. Aplicación práctica.
• 3. COSTOS INDIRECTOS DE FABRICACIÓN
• 3.1. Definición y características.
• 3.2. Clasificación de los costos indirectos.
• 3.3. Registros contables y acumulación de los cotos indirectos.
• 3.4. Prorrateo primario, secundario y final.
• 3.5. Métodos de distribución de los gastos indirectos de fábrica.
• 3.6. Proceso contable de los costos indirectos.'),
  ('Contaduría General', 'Técnico Medio II', 'CONTABILIDAD DE SOCIEDADES', '• 1. SOCIEDADES COMERCIALES
• 1.1. Introducción.
• 1.2. Persona natural, persona jurídica.
• 1.3. Definición.
• 1.4. Formas de organización de personas y de capital.
• 1.5. Clasificación de las sociedades mercantiles
• 1.6. Contenido de instrumento constitutivo.
• 1.7. Diferencias entre empresas unipersonales, comerciales y en sociedad.
• 2. SOCIEDADES COLECTIVAS.
• 2.1. Definición.
• 2.2. Características.
• 2.3. Denominación.
• 2.4. Constitución.
• 2.5. Aporte de los socios.
• 2.6. Socios que administran.
• 2.7. Formas de aportación.
• 2.8. Distribución del resultado, utilidad y absorción de pérdidas.; Aplicación práctica.
• 3. SOCIEDAD DE RESPONSABILIDAD LIMITADA
• 3.1. Definición y características.
• 3.2. Denominación y razón social.
• 3.3. Constitución.
• 3.4. Formas de aporte de los socios.
• 3.5. Socios que administran.
• 3.6. Distribución del resultado, utilidad y absorción de pérdidas.
• 3.7. Aumento y disminución de capitales.
• 3.8. Aplicación práctica.
• 4. SOCIEDADES ANÓNIMAS
• 4.1. Definición y características.
• 4.2. Denominación y razón social.
• 4.3. Clasificación del capital en las sociedades Anónimas.
• 4.4. Clasificación de las acciones.
• 4.5. Procedimientos de organización de sociedades Anónimas.
• 4.6. Formas de constitución.
• 4.7. Aumento y disminución de capitales.
• 4.8. Admisión y retiro de socios.
• 4.9. Distribución de dividendos.
• 4.10. Emisión y retiro de socios.
• 4.11. Distribución de dividendos.
• 4.12. Emisión de acciones con prima.
• 4.13. Emisión de acciones con descuento.
• 5. SOCIEDADES EN COMANDITA
• 5.1. Definición.
• 5.2. Características.
• 5.3. Clases de socios.
• 5.4. Clases de sociedades en comandita.
• 5.5. Razón social y denominación.
• 5.6. Constitución, distribución de resultados.
• 5.7. Práctica contable.
• 6. ASOCIACIONES ACCIDENTALES O DE CUENTAS EN PARTICIPACIÓN
• 6.1. Definición.
• 6.2. Características.
• 6.3. Constitución.
• 6.4. Clases de socios.
• 6.5. Práctica contables.
• 7. TRANSFORMACIÓN Y FUSIÓN DE SOCIEDADES
• 7.1. Definición.
• 7.2. Requisitos.
• 7.3. Acuerdos.
• 7.4. Capital Social.
• 7.5. Responsabilidad anterior de los socios.
• 7.6. Clases de fusión.
• 7.7. Receso y derecho preferente de los socios.
• 7.8. Revocación o anulación del convenio.
• 7.9. Práctica contable.
• 8. DISOLUCIÓN Y LIQUIDACIÓN DE SOCIEDADES
• 8.1. Definición de disolución.
• 8.2. Requisitos.
• 8.3. Definición de liquidación.
• 8.4. Requisitos.
• 8.5. Causas de disolución.
• 8.6. Quiebra.
• 8.7. Clasificación de la quiebra.
• 8.8. Procedimientos de liquidación. 8.9 Práctica contable.
• 9. CONSOLIDACIÓN DE ESTADOS FINANCIEROS
• 9.1. Agencias y sucursales.
• 9.2. Conceptos.
• 9.3. Estados financieros.'),
  ('Gastronomía', 'Técnico Básico', 'TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I', '• 1. TÉCNICAS Y CORTES
• 1.1. Técnicas básicas de cocina.
• 1.2. Brigada de cocina, equipos mayores y menores.
• 1.2.1. Clasificación de tablas
• 1.3. Manejo de cuchillo y técnicas de corte
• 1.4. Mise en place.
• 1.5. Cortes en verduras, hortalizas y tubérculos.
• 2. CLASIFICACIÓN DE LOS ALIMENTOS
• 2.1. Hortalizas.
• 2.2. Tubérculos.
• 2.3. Legumbres.
• 2.4. Cereales.
• 2.5. Frutas.
• 3. CARNES, PESCADOS Y MARISCOS
• 4. CONDIMENTOS, ESPECIAS Y HIERBAS AROMÁTICAS
• 4.1. Origen y procedencia.
• 4.2. Clasificación de los condimentos, especias y hiervas.
• 4.3. Características de los condimentos, especias y hiervas.
• 4.4. Aplicación en la elaboración del producto.
• 5. TÉCNICAS Y MÉTODOS DE COCCIÓN
• 5.1. Métodos.
• 5.1.1. Expansión y su técnica.
• 5.1.2. Concentración y su técnica.
• 5.1.3. Mixto y sus técnicas.
• 5.2. Técnicas de conservación de alimentos y sus técnicas.
• 5.2.1. Tipos de salsas.
• 5.2.2. Historia y origen de las Salsas.
• 5.2.3. Clasificación.
• 5.2.4. Jugos: Cárnicos (vacuno, aves, peces y mariscos) y vegetales.
• 5.2.5. Roux y medios espesante.
• 5.2.6. Salsas por reducción.
• 5.2.7. Salsas por espesada
• 5.2.8. Salsas por emulsión.
• 5.2.9. Mantequillas compuestas y aceites saborizados.
• 5.2.10. Derivaciones y aplicaciones.
• 6. ELABORACIÓN DE FONDOS
• 6.1. Fondo oscuro.
• 6.2. Fondo claro.
• 6.3. Fondo de fumet.
• 7. ELABORACIÓN DE SALSAS MADRES Y DERIVADAS
• 7.1. Salsas por espesado.
• 7.2. Salsa española y demiglace
• 7.3. Salsa bechamel y demana.
• 7.4. Salsas por emulsión
• 7.5. Salsa holandesa y Bernaisse.
• 7.6. Salsa mayonesa.
• 7.7. Salsa vinagreta.
• 7.8. Mantequillas compuestas y aceites saborizados.
• 8. ELABORACIÓN DE GUARNICIONES SIMPLES Y COMPUESTAS
• 8.1. Elaboración de ensaladas y entremeses.
• 8.2. Elaboración de guarniciones con arroz.
• 8.3. Elaboración de guarniciones con pastas.
• 8.4. Elaboración de guarniciones con tubérculos.
• 8.5. Elaboración de guarniciones con hortalizas.
• 8.6. Elaboración de guarniciones mixtas.
• 9. ELABORACIÓN DE MENÚS
• 9.1. Origen y características.
• 9.2. Clasificación de menús estándar.
• 9.3. Estructura de menú.'),
  ('Gastronomía', 'Técnico Básico', 'INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE', '• 1. INFRAESTRUCTURA ADECUADA
• 1.1. Instalación y montaje de restaurantes.
• 1.2. Cocina fría, caliente y área de cocina caliente área de coctelería.
• 1.3. Área de pastelería - área de panadería.
• 1.4. Instalaciones y diseño de salón.
• 1.5. Área de recepción.
• 1.6. Área de bar y coctelería.
• 1.7. Área de salón.
• 2. NORMAS TÉCNICAS DE SEGURIDAD Y MEDIO AMBIENTE
• 2.1. Cocinas, planchas, freidor.
• 2.2. Cámaras frigoríficas, horno.
• 2.3. Refrigeradores.
• 2.4. Utensilios y herramientas.
• 2.5. Extintores y formas de sofocar incendios.
• 2.6. Uso de extintor.
• 3. EQUIPOS DE PROTECCIÓN PERSONAL
• 3.1. Clasificación de equipos de protección personal.
• 3.2. Protección de vías respiratorias.
• 3.3. Protección de brazos y manos.
• 3.4. Protección de piernas y pies.
• 3.5. Ropa protectora.
• 3.6. Ventajas y limitaciones de los EPPS.
• 4. SOPORTE BÁSICO DE VIDA Y BOTIQUÍN DE PRIMEROS AUXILIOS
• 4.1. Ciclo de eventos adversos(desastres).
• 4.2. Cinemática del trauma.
• 4.3. Etapas del soporte básico de vida.
• 4.4. Escenario de acción (primera etapa).
• 4.5. Acercamiento (segunda etapa).
• 4.6. Evaluación inicial (tercera etapa).
• 4.7. Condiciones de alto riesgo.
• 4.8. Evaluación secundaria.
• 4.9. Transporte de heridos.
• 4.10. Aspectos legales de la atención pre Hospitalaria.
• 4.11. Botiquín de primeros auxilios.
• 5. IDENTIFICACIÓN DE RESIDUOS SÓLIDOS, LÍQUIDOS Y GASEOSOS
• 5.1. Generación de Residuos.
• 5.2. Fuentes de generación.
• 5.3. Actividades generadoras de residuos.
• 6. CLASIFICACIÓN DE RESIDUOS SÓLIDOS: PLÁSTICO, VIDRIO, PAPEL, ORGÁNICOS
• 6.1. Tipo de residuos generados.
• 6.1.1. Plástico.
• 6.1.2. Vidrio.
• 6.1.3. Papel.
• 6.1.4. Orgánicos.
• 6.2. Cantidad de residuos generados.
• 7. RECICLAJE DE RESIDUOS
• 7.1. Objetivos de reciclaje.
• 7.2. Beneficios del reciclaje.
• 7.3. Gestión del reciclaje.
• 7.4. Prácticas de reciclaje.
• 8. PROTECCIÓN DEL ENTORNO
• 8.1. Gestión ambiental.
• 8.2. Ley del Medio Ambiente N° 1333.
• 8.3. Aspectos ambientales.
• 8.4. Actividades y factores susceptibles de degradar el medio ambiente.
• 8.5. Evaluación de impactos ambientales.
• 9. USO EFICIENTE DE GAS Y EFICIENCIA ENERGÉTICA
• 9.1. La eficiencia energética.
• 9.2. Ahorro y eficiencia energética en hornos.
• 9.3. Ahorro y eficiencia energética en iluminación.
• 9.4. Ahorro y eficiencia energética en equipos eléctricos.
• 9.5. Ahorro y eficiencia energética en climatización de instalaciones.
• 10. INTRODUCCIÓN A LA CONTABILIDAD
• 10.1. Antecedentes históricos.
• 10.2. La empresa.
• 10.3. La de contabilidad.
• 10.4. Objetivos e importancia.
• 10.5. Principios de contabilidad.
• 10.6. Definición de costos.
• 10.7. Costo de desplazamiento o/y de sustitución.
• 10.8. Costo incurrido.
• 10.9. Costo de operación.
• 10.10. Definición de contabilidad de costo.
• 10.11. Objetivo de la contabilidad de costos.
• 10.12. Diferencia entre costo y gasto.
• 11. ELEMENTOS DE COSTOS
• 11.1. Definición.
• 11.2. Materia prima y/o material directo.
• 11.3. Sueldo y salarios.
• 11.4. Costos indirectos de producción.
• 11.5. Clasificación de los costos.
• 12. ESTUDIO Y CONTROL DE LOS MATERIALES
• 12.1. Materiales directos.
• 12.2. Materiales indirectos.
• 12.3. Registro y control de materiales.
• 12.4. Departamento de contabilidad.
• 12.5. Consumo y salidas de materiales.
• 12.6. Métodos de control de materiales utilizados en la producción y el inventario.
• 12.7. Costo comercial.
• 13. ESTUDIO Y CONTROL DE SUELDOS Y SALARIOS
• 13.1. Definición.
• 13.2. Salario directo e indirecto.
• 13.3. Determinación del jornal.
• 13.4. Sistema de salarios.
• 13.5. Control de tiempo.
• 13.6. Boleta de trabajo.
• 13.7. Planilla de sueldos y salarios.
• 13.8. Registro contable.
• 13.9. Cargas sociales o responsabilidad social.
• 14. COSTOS INDIRECTOS DE PRODUCCIÓN.
• 14.1. Definición.
• 14.2. Características.
• 14.3. Clasificación.
• 14.4. Departamentalización.
• 14.5. Prorrateo de costos indirectos.'),
  ('Gastronomía', 'Técnico Básico', 'TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II REGIÓN DEL ALTIPLANO-REGIÓN DE LOS VALLES-REGIÓN DEL ORIENTE', '• 1. COCINA NACIONAL
• 1.1. Antología de la gastronomía boliviana.
• 1.2. Época antigua.
• 1.3. Época media.
• 1.4. Época contemporánea.
• 2. LA GASTRONOMÍA EN BOLIVIA
• 2.1. Antes del coloniaje.
• 2.2. En el coloniaje.
• 2.3. Después del coloniaje.
• 2.4. La cocina actual en Bolivia.
• 3. UTENSILIOS DE LA COCINA BOLIVIANA
• 3.1. Tiempo antiguo o ancestral.
• 3.2. En la colonia.
• 3.3. Tiempos modernos.
• 4. GASTRONOMÍA DE COCHABAMBA
• 4.1. Geografía, recursos agrícolas y ganaderos.
• 4.2. Gastronomía de las provincias de Cochabamba.
• 4.3. Historia, origen, características y clasificación de sus platos típicos.
• 4.4. Platos representativos ancestrales y comerciales.
• 4.5. Elaboración y preparación.
• 4.6. Visita a ferias provinciales.
• 5. GASTRONOMÍA DE CHUQUISACA
• 5.1. Geografía, recursos agrícolas y ganaderos.
• 5.2. Gastronomía de las provincias de Chuquisaca.
• 5.3. Historia, origen, características y clasificación de sus platos típicos.
• 5.4. Platos representativos ancestrales y comerciales.
• 5.5. Elaboración y preparación.
• 5.6. Visita a ferias provinciales.
• 6. GASTRONOMÍA DE TARIJA
• 6.1. Geografía, recursos agrícolas y ganaderos.
• 6.2. Gastronomía de las provincias de Tarija zona de los valles y chaco.
• 6.3. Historia, origen, características y clasificación de sus platos típicos.
• 6.4. Platos representativos ancestrales y comerciales.
• 6.5. Elaboración y preparación.
• 6.6. Visita a ferias provinciales.
• 7. TRABAJO DE CAMPO
• 7.1. Visita a centros gastronómicos.
• 7.2. Participación en eventos gastronómicos nacionales.'),
  ('Gastronomía', 'Técnico Básico', 'PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA Y PASTELERÍA', '• 1. LA REPOSTERÍA
• 1.1. Historia de la Repostería.
• 1.2. Insumos de Repostería.
• 1.3. Mantecas y aceites.
• 1.4. Harina y clasificación.
• 1.5. Higiene y seguridad alimentaria.
• 1.6. Bromatología.
• 1.7. Vocabulario Técnica.
• 1.8. Tabla de equivalencia.
• 1.9. Pesos y medidas.
• 2. MASAS QUEBRADAS
• 2.1. Empanadas y rollos.
• 2.2. Galletas integrales.
• 2.3. Galletas con sabores.
• 2.4. Galletas rellenas.
• 2.5. Galletas bicolores.
• 2.6. Alfajores.
• 2.7. Cachitos.
• 2.8. Cuñapes.
• 2.9. Tartaletas dulces.
• 3. MASAS BATIDAS
• 3.1. Queque básico.
• 3.2. Queque mármol.
• 3.3. Queque de frutas.
• 3.4. Muffis.
• 3.5. Bizcochuelos.
• 3.6. Yemitas.
• 4. MASAS FRITAS
• 4.1. Donas.
• 4.2. Berlinés.
• 4.3. Tawa – tawas.
• 4.4. Buñuelos.
• 4.5. Pastel de api.
• 4.6. Gaznates.
• 5. PASTELES EN BASE A MASA QUEBRADA
• 5.1. Pie de limón.
• 5.2. Pie de manzana.
• 5.3. Pie de requesón.
• 5.4. Pie de frutas.
• 5.5. Pie de membrillo.
• 5.6. Alfajores especiales.
• 5.7. Tartaletas.'),
  ('Gastronomía', 'Técnico Básico', 'PROCEDIMIENTOS BÁSICOS DE PANADERIA', '• 1. LA PANADERÍA
• 1.1. Historia.
• 1.2. Tipos de Leudantes.
• 1.3. Tipología de Harinas.
• 1.4. Azúcares.
• 1.5. Materia grasa.
• 1.6. Leudantes.
• 1.7. Masa madre.
• 1.8. Procesos de elaboración.
• 2. PAN BÁSICO
• 2.1. Pan de Sarnita.
• 2.2. Pan de Cauquita.
• 2.3. Pan de Cachito.
• 3. PANES INTEGRALES Y DE CEREALES
• 3.1. Pan de Quinua.
• 3.2. Pan de Soya.
• 3.3. Pan de Maíz.
• 3.4. Pan de Avena.
• 3.4.1. Pan de Arroz.
• 3.4.2. Panes regionales.
• 4. PANES DULCES
• 4.1. Pan de Coco.
• 4.2. Pan de Chocolate.
• 4.3. Pan de Canela.
• 4.4. Biscocho.
• 4.5. Pan de Leche.
• 4.6. Panetones.
• 5. PAN DE BUFFET
• 5.1. Pan de Ajo.
• 5.2. Pan de Cebolla.
• 5.3. Pan de Romero.
• 5.4. Pan de Aceituna.
• 5.5. Pan de Verduras.
• 6. PAN CON RELLENO
• 6.1. Quesos.
• 6.2. Carnes.
• 6.3. Jamón.
• 6.4. Llawcha.
• 6.5. Jawitas.'),
  ('Gastronomía', 'Técnico Auxiliar', 'NUTRICIÓN Y DIETÉTICA I', '• 1. ALIMENTACIÓN Y NUTRICIÓN
• 1.1. Alimentación.
• 1.2. Nutrición.
• 1.3. Hábitos alimentarios.
• 1.4. Clasificación de los alimentos.
• 2. EL METABOLISMO Y EL PROCESO DIGESTIVO
• 2.1. Fases del metabolismo.
• 2.2. Estructura del aparato digestivo.
• 2.3. Proceso de la digestión .
• 2.4. Enzimas digestivas.
• 2.5. Metabolismo celular.
• 3. EL AGUA
• 3.1. Ciclo y estados del agua.
• 3.2. Función del agua en el organismo.
• 3.3. Necesidad diaria.
• 3.4. Aplicación del agua dentro la cocina.
• 4. MACRONUTRIENTES
• 4.1. Carbohidratos.
• 4.2. Grasas.
• 4.3. Proteínas.
• 4.4. Funciones dentro el organismo.
• 4.5. Necesidad diaria.
• 4.6. Aplicación de los macronutrientes dentro la cocina.
• 5. MICRONUTRIENTES
• 5.1. Vitaminas, origen.
• 5.2. Clasificación de las vitaminas.
• 5.3. Función que realizan en el organismo.
• 5.4. Alimentos ricos en vitaminas.
• 5.5. Necesidad diaria de vitaminas.
• 5.6. Minerales.
• 5.7. Función de los minerales en el organismo.
• 5.8. Necesidad diaria de los minerales.
• 5.9. Alimentos ricos en minerales.
• 5.10. Aplicación de los micronutrientes en la cocina.
• 6. CEREALES, LEGUMINOSAS, TUBÉRCULOS, VERDURAS, FRUTAS
• 6.1. Origen y procedencia.
• 6.2. Composición nutricional.
• 6.3. Clasificación y característica.
• 6.4. Digestibilidad
• 6.5. Aplicación culinaria.
• 7. LECHE Y DERIVADOS
• 7.1. Composición nutricional.
• 7.2. Clasificación y características.
• 7.3. Digestibilidad .
• 7.4. Aplicación culinaria.
• 8. CARNES ROJAS, ROSADAS, OSCURAS, BLANCAS
• 8.1. Composición nutricional.
• 8.2. Clasificación y categorías.
• 8.3. Necesidad diaria.
• 8.4. Proceso digestivo. .
• 8.5. Almacenaje.
• 8.6. Aplicación culinaria.
• 9. NECESIDAD DE ENERGÍA
• 9.1. Cálculo de peso corporal.
• 9.2. Necesidad de energía diario.
• 9.3. Cálculo de energía completa.
• 9.4. Distribución de energía .
• 10. ELABORACIÓN DE MENÚ SEMANAL
• 10.1. Componentes del menú.
• 10.2. Normas para elaborar menú.
• 10.3. Secuencia de platos.
• 11. DISTRIBUCIÓN DE ENERGÍA EN EL MENÚ
• 11.1. Tabla de alimentos.
• 11.2. Gramaje de alimentos que intervienen en un menú.
• 11.3. Comparación de necesidades energéticas y nutrimentos.
• 11.4. Aplicación del menú en la cocina.'),
  ('Gastronomía', 'Técnico Auxiliar', 'NUTRICIÓN Y DIETÉTICA II (COCINA VEGETARIANA)', '• 1. COCINA VEGETARIANA
• 1.1. Propiedades y uso de los diferentes insumos vegetarianos.
• 1.2. Clasificación.
• 1.3. Elaboración y preparaciones.
• 1.4. Limpieza, desinfección, conservación y métodos de cocción.
• 2. ELABORACIÓN DEL GLUTEN Y ELABORACIÓN CON CARNE DE SOYA
• 2.1. Guisos.
• 2.2. Asados.
• 2.3. Sopa.
• 3. LECHES VEGETALES
• 3.1. Leche de soja.
• 3.1.1. Elaboración de tofú.
• 3.2. Leche de coco.
• 3.3. Leche de arroz.
• 3.4. Leche de Almendras.
• 4. ENSALADAS
• 5. LICUADOS
• 6. POSTRES
• 7. DESAYUNOS
• 8. REPOSTERÍA VEGETARIANA
• 8.1. Tartas.
• 8.2. Galletas.
• 8.3. Flanes.
• 9. GERMINADOS
• 9.1. Alfalfa.
• 9.2. Alverja.
• 9.3. Quinua.'),
  ('Gastronomía', 'Técnico Auxiliar', 'SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO', '• 1. ETIQUETA SOCIAL
• 1.1. Normas básicas de educación y responsabilidad.
• 1.2. Puntualidad en el trabajo como en la vida social.
• 1.3. Puntualidad para el invitado como para el anfitrión.
• 2. IMAGEN PERSONAL
• 2.1. Cómo vestir para cada ocasión.
• 2.2. Cómo hablar y saludar.
• 2.3. Cómo presentarse a sí mismo.
• 2.4. Cuándo utilizar, la palabra tú o usted.
• 3. RELACIONES PÚBLICAS
• 3.1. Comunicación con las personas.
• 3.2. Comunicación verbal dentro y fuera de la empresa.
• 3.3. Comunicación oral, como hablar un público.
• 3.4. Comunicación gestual y mímica.
• 3.5. Comunicación escrita.
• 4. ETIQUETA EN LA MESA
• 4.1. El correcto uso de los cubiertos.
• 4.2. El correcto uso de la cristalería.
• 4.3. El correcto uso de las servilletas.
• 5. DOCUMENTOS DE SERVICIO
• 5.1. Comanda.
• 5.2. Control interno.
• 5.3. Hoja de traspaso.
• 5.4. Nota de remisión.
• 5.5. Nota de devolución.
• 5.6. Hoja recapitulativa de ventas.
• 5.7. Tabla de sueldo del personal de servicio por puntos.
• 5.8. Tabla de sueldo del personal de servicio por porcentaje.
• 6. MENÚ 6.1 El menú: Composición y elaboración del menú. 6.2 La carta: Clásica y moderna. 6.3 Tipos de menú.
• 7. PLANIFICACIÓN DE SALONES 7.1 Armado de salones. 7.2 Organización de horarios en salones.
• 8. CEREMONIAL ETIQUETA Y PROTOCOLO
• 8.1. La ceremonia, etiqueta y protocolo.
• 8.2. Características.
• 8.3. Reglas ceremoniales.'),
  ('Gastronomía', 'Técnico Auxiliar', 'COCINA INTERNACIONAL BÁSICA', '• 1. COCINA SUD AMERICANA
• 1.1. Geografía y países componentes.
• 1.2. Recursos agrícolas y ganaderos.
• 1.3. Características de la gastronomía europea.
• 1.4. Platos representativos y comerciales.
• 2. COCINA CENTROAMERICANA
• 2.1. Geografía y países componentes.
• 2.2. Recursos agrícolas y ganaderos.
• 2.3. Características de la gastronomía europea.
• 2.4. Platos representativos y comerciales.'),
  ('Gastronomía', 'Técnico Auxiliar', 'ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS', '• 1. ORGANIZACIÓN Y FUNCIONES DEL PERSONAL DEL RESTAURANTE (DE SALA)
• 1.1. Organigrama del área de restaurante (sala).
• 1.2. Funciones del personal del restaurante (sala).
• 1.2.1. Funciones del jefe de sala/ maitre.
• 1.2.2. Funciones del segundo maitre.
• 1.2.3. Funciones del feje de sector.
• 1.2.4. Funciones del jefe de rango.
• 1.2.5. Funciones del sumiller.
• 1.2.6. Funciones del camarero de mesa.
• 1.2.7. Funciones del camarero de barra.
• 1.2.8. Funciones del encargado de caja.
• 2. DOCUMENTOS DEL ÁREA DE RESTAURANTE (SALA).
• 2.1. Organización y funciones en cocina
• 2.1.1. Organigrama del área de cocina.
• 2.2. Funciones del personal del área de cocina.
• 2.2.1. Funciones del chef ejecutivo.
• 2.2.2. Funciones del chef operativo o de cocina.
• 2.2.3. Funciones del sous chef.
• 2.2.4. Funciones del chef de partida.
• 2.2.5. Funciones del garde manger.
• 2.2.6. Funciones del cocinero
• 2.2.7. Funciones del entremetier.
• 2.2.8. Funciones del poissonnier.
• 2.2.9. Funciones del rotisseur.
• 2.2.10. Funciones del sausier.
• 2.2.11. Funciones del ayudante de cocina.
• 2.2.12. Funciones del personal de limpieza.
• 2.3. Documentos del área de cocina.
• 3. ORGANIZACIÓN Y FUNCIONES EN BAR
• 3.1. Organigrama del área de bar.
• 3.2. Funciones del personal de bar
• 3.2.1. Funciones del jefe de bar o bar tender.
• 3.2.2. Funciones del ayudante de barra.
• 3.2.3. Funciones de los coperos.
• 3.3. Documentos del bar.
• 4. ORGANIZACIÓN Y FUNCIONES EN REPOSTERÍA Y PASTELERÍA
• 4.1. Organigrama de la repostería y pastelería.
• 4.2. Funciones del personal de repostería y pastelería.
• 4.2.1. Funciones del chef repostero o pastelero.
• 4.2.2. Funciones del patissier o pastelero.
• 4.2.3. Funciones del ayudante de pastelería.
• 5. ORGANIZACIÓN Y FUNCIONES EN PANADERÍA
• 5.1. Organigrama de la panadería.
• 5.2. Funciones del personal del área de panadería.
• 5.2.1. Funciones del jefe de producción.
• 5.2.2. Funciones del panadero.
• 5.2.3. Funciones del ayudante de panadería.
• 6. ORGANIZACIÓN Y FUNCIONES DEL PERSONAL DE ECONOMATO (COMPRAS Y ALMACENES)
• 6.1. Organigrama del área de economato.
• 6.2. Funciones del personal de economato.
• 6.3. Organización del área de economato y almacenes.
• 7. DOCUMENTACIÓN DE ÁREAS DE COMPRAS, ALMACENAMIENTO Y PRODUCCIÓN
• 7.1. Sistema de control de compras.
• 7.2. Registros de compras.
• 7.3. Registros de almacenamiento.
• 7.4. Registros de producción.'),
  ('Gastronomía', 'Técnico Medio I', 'REPOSTERÍA, PASTELERÍA Y PANADERÍA II', '• 1. TÉCNICAS DE REPOSTERÍA
• 1.1. Almibares.
• 1.2. Elaboración.
• 2. MERENGUES
• 2.1. Elaboración.
• 3. NATILLAS
• 3.1. Elaboración.
• 4. GANACHE
• 4.1. Elaboración.
• 5. SALSAS Y COULIS
• 5.1. Elaboración.
• 6. PASTA CHOUX
• 6.1. Elaboración.
• 7. MASAS QUEBRADAS
• 7.1. Elaboración.
• 8. HOJALDRE
• 8.1. Elaboración.
• 9. MASAS BATIDAS LIVIANAS
• 9.1. Elaboración.
• 9.2. Derivados.
• 10. MASAS BATIDAS DE ESTRUCTURA CREMOSA
• 10.1. Elaboración.
• 10.2. Derivados.
• 11. MASAS PESADAS
• 11.1. Elaboración.
• 11.2. Derivados.
• 12. OTRAS MASAS BATIDAS
• 12.1. Elaboración.
• 12.2. Derivados.
• 13. OTRAS MASAS BATIDAS ESPECIALES
• 13.1. Elaboración.
• 13.2. Clasificación.
• 14. MERENGUES Y MASAS MERENGADAS
• 14.1. Origen e historia.
• 14.2. Clases de merengues (italiano, francés, asiático y suizo).
• 14.3. Tipos de masas merengadas.
• 15. PANADERÍA II
• 15.1. Origen de la panadería.
• 15.2. Materias primas.
• 15.2.1. Tipos y clasificación de harinas
• 15.2.2. Azúcar
• 15.2.3. Materias grasas
• 15.2.4. Lácteos 15.2.5.Leudantes
• 16. MASAS FERMENTADAS
• 16.1. Origen y técnicas.
• 16.2. Tipos de fermentos.
• 16.3. Clasificación de las masas fermentadas.
• 17. PIZZAS MASAS Y RELLENOS
• 17.1. Mozarela.
• 17.2. Hawaiana.
• 17.3. Napolitana.
• 17.4. Vegetariana.
• 17.5. Carnívora.
• 18. PANES REPRESENTATIVOS INTERNACIONALES
• 18.1. Origen, técnicas de proceso y preparación del pan de Estados Unidos.
• 18.2. Origen, técnicas de proceso y preparación del pan de Irlanda.
• 18.3. Origen, técnicas de proceso y preparación del pan de Italia.
• 18.4. Origen, técnicas de proceso y preparación del pan de Austria.
• 18.5. Origen, técnicas de proceso y preparación de Brasil.
• 18.6. Origen, técnicas de proceso y preparación del pan de Francia.
• 18.7. Origen, técnicas de proceso y preparación del pan de España.
• 18.8. Origen, técnicas de proceso y preparación del pan de Inglaterra.
• 18.9. Otras preparaciones.'),
  ('Gastronomía', 'Técnico Medio I', 'GASTRONOMÍA NACIONAL II (OCCIDENTAL Y ORIENTAL)', '• 1. GASTRONOMÍA DEL DEPARTAMENTO DE LA PAZ
• 1.1. Geografía, recursos agrícolas y ganaderos.
• 1.2. Gastronomía de las provincias de La Paz.
• 1.3. Historia, origen, características y clasificación de sus platos típicos.
• 1.4. Platos representativos: ancestrales y comerciales.
• 1.5. Elaboración y preparación.
• 1.6. Visita a ferias provinciales.
• 2. GASTRONOMÍA DEL DEPARTAMENTO DE ORURO
• 2.1. Geografía, recursos agrícolas y ganaderos.
• 2.2. Gastronomía de las provincias de Oruro.
• 2.3. Historia, origen, características y clasificación de sus platos típicos.
• 2.4. Platos representativos: ancestrales y comerciales.
• 2.5. Elaboración y preparación.
• 2.6. Visita a ferias provinciales
• 3. GASTRONOMÍA DEL DEPARTAMENTO DE POTOSÍ
• 3.1. Geografía, recursos agrícolas y ganaderos.
• 3.2. Gastronomía de las provincias de Potosí.
• 3.3. Historia, origen, características y clasificación de sus platos típicos.
• 3.4. Platos representativos: ancestrales y comerciales.
• 3.5. Elaboración y preparación.
• 3.6. Visita a ferias provinciales.
• 4. TRABAJO DE CAMPO
• 4.1. Visita a centros gastronómicos.
• 4.2. Participación en eventos gastronómicos del departamento.
• 4.3. Práctica de cultivo de hierbas y hortalizas.
• 5. SANTA CRUZ
• 5.1. Geografía, recursos agrícolas y ganaderos.
• 5.2. Gastronomía de las provincias de Santa Cruz.
• 5.3. Historia, origen, características y clasificación de sus platos típicos.
• 5.4. Platos representativos: ancestrales y comerciales.
• 5.5. Elaboración y preparación.
• 5.6. Visita a ferias provinciales.
• 6. BENI
• 6.1. Geografía, recursos agrícolas y ganaderos.
• 6.2. Gastronomía de las provincias de Beni: zona de los llanos y amazonia.
• 6.3. Historia, origen, características y clasificación de sus platos típicos.
• 6.4. Platos representativos: ancestrales y comerciales.
• 6.5. Elaboración y preparación.
• 6.6. Visita a ferias provinciales.
• 7. PANDO
• 7.1. Geografía, recursos agrícolas y ganaderos.
• 7.2. Gastronomía de las provincias de Pando: zona de los llanos y amazonia.
• 7.3. Historia, origen, características y clasificación de sus platos típicos.
• 7.4. Platos representativos: ancestrales y comerciales.
• 7.5. Elaboración y preparación.
• 7.6. Visita a ferias provinciales.
• 8. TRABAJO DE CAMPO
• 8.1. Visita a centros gastronómicos.
• 8.2. Participación en eventos gastronómicos del departamento.
• 8.3. Revalorización de platos de antaño de Bolivia.'),
  ('Gastronomía', 'Técnico Medio I', 'BAR Y COCTELERÍA', '• 1. INTRODUCCIÓN A BAR Y COCTELERIA
• 1.1. Origen.
• 1.2. Clasificación y generalización.
• 1.3. Bar familiar.
• 1.4. Bar profesional.
• 2. TIPOS DE BAR Y SERVICIOS QUE OFRECEN
• 2.1. Utensilios, su uso y cuidado.
• 2.2. La coctelera o shaker.
• 2.3. Usos de la coctelera.
• 2.4. Cristalería en el bar copas, vasos y otros.
• 3. EQUIPOS, SU UBICACIÓN Y MANTENIMIENTO
• 3.1. Mobiliario del bar.
• 3.2. Bebidas aperitivas y alcoholes o aguardientes.
• 3.3. Aperitivas.
• 3.4. Licores.
• 3.5. Aguardientes.
• 3.6. Licores y bebidas típicas regionales.
• 4. EL BARTENDER PERFIL Y CARACTERÍSTICAS
• 4.1. El trabajo del bar tender.
• 4.2. El perfil del bar tender.
• 5. EL CÓCTEL PROPIEDADES, TIPOS Y CLASIFICACIÓN
• 5.1. Origen.
• 5.2. Propiedades de los cocteles.
• 5.3. Cocteles aperitivos.
• 5.4. Cocteles refrescantes.
• 5.5. Cocteles digestivos.
• 5.6. Cocteles nutritivos.'),
  ('Gastronomía', 'Técnico Medio I', 'EMPRENDIMIENTO PRODUCTIVO', '• 1. MERCADO Y GENERACIÓN DE IDEAS
• 1.1. Viabilidad del producto.
• 1.2. Generación de idea.
• 2. ESTUDIO DE MERCADO
• 2.1. Planificación.
• 2.2. Muestreo.
• 2.3. Trabajo de campo.
• 2.4. Análisis y tabulación de resultados.
• 3. COSTOS Y PRESUPUESTOS
• 3.1. Identificación de costos fijos.
• 3.2. Identificación de costos variables.
• 3.3. Determinación de punto de equilibrio.
• 3.4. Análisis costo y beneficio.
• 4. EDUCACIÓN EMPRENDEDORA
• 4.1. Idea de negocios.
• 4.2. El espíritu emprendedor.
• 4.3. Emprendimiento.
• 4.4. Emprendimiento en Bolivia.
• 5. PYME Y GESTIÓN DE NEGOCIOS.
• 6. ESTRUCTURA DE PLAN DE NEGOCIOS.'),
  ('Gastronomía', 'Técnico Medio II', 'COCINA INTERNACIONAL II', '• 1. COCINA EUROPEA Y MEDITARRANEA
• 1.1. Geografía y países componentes.
• 1.2. Recursos agrícolas y ganaderos.
• 1.3. Características de la gastronomía europea.
• 1.4. Platos representativos y comerciales
• 2. GASTRONOMÍA FRANCESA
• 2.1. Geografía y países componentes.
• 2.2. Recursos agrícolas y ganaderos.
• 2.3. Características de la gastronomía francesa y su clasificación por regiones.
• 2.4. Origen e historia de los platos típicos.
• 2.5. Platos representativos.
• 3. GASTRONOMÍA ITALIANA
• 3.1. Geografía y países componentes.
• 3.2. Recursos agrícolas y ganaderos.
• 3.3. Características de la gastronomía italiana y su clasificación por regiones.
• 3.4. Origen e historia de los platos típicos.
• 3.5. Platos representativos.
• 4. GASTRONOMÍA ESPAÑOLA
• 4.1. Geografía y países componentes.
• 4.2. Recursos agrícolas y ganaderos.
• 4.3. Características de la gastronomía española y su clasificación por regiones.
• 4.4. Origen e historia de los platos típicos
• 4.5. Platos representativos.
• 5. COCINA ASIÁTICA
• 5.1. Geografía y países componentes.
• 5.2. Características de la gastronomía europea.
• 5.3. Platos representativos y comerciales.
• 6. GASTRONOMÍA MEDITERRANEA
• 6.1. Geografía y países componentes.
• 6.2. Recursos agrícolas y ganaderos.
• 6.3. Características de la gastronomía Mediterránea y su clasificación por.
• 7. REGIONES
• 7.1. Origen e historia de los platos típicos
• 7.2. Platos representativos y comerciales
• 8. GASTRONOMÍA DE OTRAS COCINAS EUROPEAS
• 8.1. Gastronomía de Alemania, Irlanda, Portugal, Suiza y Países bajos.
• 8.2. Características de la gastronomía.
• 8.3. Platos representativos.
• 9. COCINA LATINO AMERICANA
• 9.1. Geografía y países componentes.
• 9.2. Recursos agrícolas y ganaderos.
• 9.3. Características de la gastronomía, latinoamericana.
• 9.4. Platos representativos y comerciales.
• 10. COCINA CENTROAMERICANA
• 10.1. Geografía y países componentes.
• 10.2. Recursos agrícolas y ganaderos.
• 10.3. Características de la gastronomía americana.
• 10.4. Platos representativos y comerciales.'),
  ('Gastronomía', 'Técnico Medio II', 'CHOCOLATERÍA Y DECORADO DE TORTAS - POSTRES', '• 1. PREPARACIÓN DE BAÑOS Y COBERTURAS
• 1.1. Uso de espátulas, peinetas y otros.
• 1.2. Técnicas de decoración básica.
• 2. USO DE CREMAS
• 2.1. Uso de Jaleas.
• 2.2. Manejo de chocolate.
• 2.3. Decoración con uso de mangas y boquillas y otros.
• 3. POSTRES
• 3.1. Flanes.
• 4. MOUSSES Y BABAROAS
• 4.1. Papaya.
• 4.2. Moka.
• 4.3. Mango.
• 4.4. Chocolate.
• 4.5. Frutilla.
• 4.6. Babaroa de Coco al Ron.
• 4.7. Babaroa de Durazno.
• 4.8. Babaroa bicolor.
• 4.9. Suspiro Limeño.
• 5. GELATINAS
• 5.1. Yogurt.
• 5.2. Arlequín.
• 5.3. Áspic de frutas.
• 5.4. Gelatina de Tres Leches.
• 5.5. Gelatina de coco.
• 5.6. Gelatina artística.
• 6. HELADOS Y TORTAS HELADA
• 6.1. Helado de fruta.
• 6.2. Helado de especies.
• 6.3. Torta Helada de Café.
• 6.4. Charlotte.
• 6.5. Tiramisú.
• 6.6. Bomba helada.
• 7. TARTAS
• 7.1. Tarta de frutilla.
• 7.2. Tarta de Yogurt.
• 7.3. Tarta de pinna.
• 7.4. Chesse cake Oreo.
• 7.5. Chesse cake de frutilla
• 7.6. Chesse cake de Maracuyá.
• 8. RELLENOS BAÑOS Y CUBIERTAS BÁSICOS
• 8.1. Dulces de frutas.
• 8.2. Mermeladas
• 8.3. Crema pastelera y otros.
• 8.4. Crema de Leche.
• 8.5. Combinación de cremas vegetales, animales.
• 8.6. Jaleas.
• 8.7. Cobertura de chocolate.
• 8.8. Ganash y otros.
• 8.9. Queso crema.
• 8.10. Crema y praliné
• 8.11. Crema Moka.
• 8.12. Cubierta Espejo.
• 8.13. Cubierta de Chocolate.
• 8.14. Cubierta Fondant clásico.
• 8.15. Baño de Gelatina y otros.
• 9. DECORACIÓN DE TORTAS
• 9.1. La decoración, insumos y materiales.
• 9.2. Uso de mangas y boquillas.
• 9.3. Líneas horizontales.
• 9.4. Bordes laterales
• 9.5. Decoraciones en glasé.
• 9.6. Flores.
• 9.7. Hojas.
• 9.8. Muñecas.
• 9.9. Figuras variadas.
• 9.10. Decoraciones con pasta goma.'),
  ('Gastronomía', 'Técnico Medio II', 'GARNISH', '• 1. EL GARNISH
• 1.1. El arte del Mukimono (Garnish).
• 1.2. Historia del Ikebana y su influencia en el Mukimono.
• 2. DIBUJO TÉCNICO Y PERSPECTIVAS
• 2.1. Herramientas de garnish.
• 2.2. Alto y bajo relieve.
• 2.3. Superficies cóncavas y convexas
• 2.4. Perspectivas en vista 3D.
• 2.5. Conservación de tallados.
• 3. GARNISH COMESTIBLE
• 3.1. Decoración con hortalizas, frutas y otros.
• 3.2. Armado de figuras y diseños.
• 3.3. Conservación de tallados.
• 4. TALLADO EN VEGETALES Y CARVING FRUIT
• 4.1. Técnicas básicas en el tallado.
• 4.2. Tallado de frutas y vegetales respetando el diseño.
• 4.3. Montado
• 4.4. Conservación de tallados.
• 5. ESCULTURA EN MANTEQUILLA
• 5.1. Herramientas para el tallado en mantequilla.
• 5.2. Utensilios que se emplea en el tallado.
• 5.3. Conservación de la escultura
• 6. ESCULTURA EN CHOCOLATE
• 6.1. Técnicas básicas en chocolate.
• 6.2. Herramientas para el tallado en chocolate.
• 6.3. Tallado de chocolate respetando el diseño.
• 6.4. Montado.
• 6.5. Conservación de la escultura.
• 7. MONTAJE DECORATIVOS Y CENTROS DE MESA
• 7.1. Presentación y exposición.
• 7.2. Conocer el lugar de presentación para realizar el montaje.
• 7.3. Cuidar el transporte para el traslado de los tallados.'),
  ('Gastronomía', 'Técnico Medio II', 'INFORMÁTICA APLICADA A LA GASTRONOMÍA', '• 1. OFIMÁTICA APLICADA
• 1.1. Procesadores de texto.
• 1.2. Formatos de menús.
• 1.3. Formatos de comandas.
• 2. MICROSOFF EXCEL APLICADO A LA GASTRONOMÍA
• 2.1. Fórmulas.
• 2.2. Elementos de una formula.
• 2.3. Operadores aritméticos
• 2.4. Prioridad de los operadores.
• 2.5. Fórmulas con funciones.
• 2.6. Elaboración de ingredientes y cantidades con Excel.
• 2.7. Elaboración de los gastos por mes con Excel.
• 2.8. Otros documentos con Excel.
• 3. GRÁFICOS E IMÁGENES EN LA ELABORACIÓN DE MENÚS
• 3.1. Edición de gráficos utilizando aplicaciones.
• 3.1.1. Publisher.
• 3.1.2. Paint.
• 3.1.3. Corel Draw.
• 3.1.4. Photoshop
• 3.1.5. Otros
• 4. FORMATO Y VISTA E IMPRESIÓN DE UNA PUBLICACIÓN
• 4.1. Formato y estilo de una publicación.
• 4.1.1. Márgenes Orientación Tamaño.
• 4.1.2. Encabezado y pie de página.
• 4.1.3. Bordes.
• 4.1.4. Modificación de bordes.
• 5. USO DE APLICACIONES AUDIO VISUALES Y DE EDICIÓN
• 5.1. Edición de fotografías e imágenes.
• 5.2. Edición de videos.
• 6. USO DE PLATAFORMAS VIRTUALES
• 6.1. Herramientas de almacenamiento en la nube.
• 6.2. Herramientas de mensajería.
• 6.3. Herramientas de trabajo colaborativo.
• 6.4. Herramientas para video conferencias.'),
  ('Mecánica Automotriz', 'Técnico Básico', 'SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE', '• 1. INTRODUCCIÓN Y NORMAS NB - OHSA 18001
• 1.1. Definición y generalidades.
• 1.2. Higiene industrial.
• 1.3. Seguridad Industrial.
• 1.4. Características.
• 1.5. Finalidad.
• 2. EPP’S (EQUIPOS DE PROTECCIÓN PERSONAL)
• 2.1. Características y tipos.
• 2.2. Áreas de empleo.
• 2.3. EPP’s
• 2.3.1. Protectores visuales.
• 2.3.2. Protectores auditivos.
• 2.3.3. Protectores faciales.
• 2.3.4. Protectores de cabeza.
• 2.3.5. Protectores de extremidades superiores.
• 2.3.6. Protectores de extremidades inferiores.
• 2.3.7. Otros tipos de protección.
• 3. ÍCONOS DE SEGURIDAD INDUSTRIAL
• 3.1. Íconos de señales de información.
• 3.2. Íconos de señales de prohibición.
• 3.3. Íconos de señales de prevención.
• 3.4. Íconos de señales de salvamento.
• 3.5. Íconos de señales especiales radiactivos etc.
• 4. PRIMEROS AUXILIOS
• 4.1. Principios básicos y normas de actuación en primeros auxilios.
• 4.2. Reconocimiento de signos vitales y reanimación.
• 4.3. Obstrucción de la vía aérea.
• 4.4. Métodos de traslado y hemorragias.
• 4.5. Lesiones en partes blandas, heridas y contusiones.
• 4.6. Lesiones traumatológicas y quemaduras.
• 4.7. Lesiones térmicas, eléctricas, oculares.
• 4.8. Intoxicación.
• 4.9. Material y locales de primeros auxilios.'),
  ('Mecánica Automotriz', 'Técnico Básico', 'METROLOGÍA AUTOMOTRIZ', '• 1. FUNDAMENTOS DE LA METROLOGÍA
• 1.1. Definiciones e introducción.
• 1.2. Tipos de metrología.
• 1.2.1. Aspectos de la ley 1333.
• 1.3. Medidas, mediciones y técnicas para medir.
• 2. SISTEMAS DE UNIDADES
• 2.1. Definición y clasificación de unidades.
• 2.2. Sistemas de unidades.
• 2.3. Tabla de equivalencias y conversiones.
• 3. INSTRUMENTOS DE MEDICIÓN Y COMPROBACIÓN (NOMENCLATURA, CLASIFICACIÓN, TIPOS, MANEJO E INTERPRETACIÓN)
• 3.1. Definición de precisión, exactitud y errores de medición.
• 3.2. Calibrador vernier.
• 3.3. Tornillo micrómetro.
• 3.4. Reloj comparador y alesómetro
• 3.5. Calibrador de láminas.
• 3.6. Plastigage Hilo plástico de tolerancias
• 3.7. Tacómetro.
• 3.8. Manómetros.
• 3.9. Compresímetro
• 3.10. Vacuómetro.
• 3.11. Multitester.
• 3.12. Otros instrumentos.
• 4. MÁQUINAS Y HERRAMIENTAS
• 4.1. Definición de taller de ajuste; áreas de trabajo.
• 4.2. Clasificación y características.
• 4.3. Herramientas manuales.
• 4.4. Herramientas eléctricas.
• 4.5. Maquinas automotrices.
• 4.6. La prensa Descripción, características, clasificación y usos.'),
  ('Mecánica Automotriz', 'Técnico Básico', 'MOTORES A GASOLINA I', '• 1. EL AUTÓMOVIL
• 1.1. Definición y generalidades.
• 1.2. Desarrollo y evolución.
• 1.3. Partes componentes.
• 1.4. Clasificación.
• 2. EL MOTOR
• 2.1. Función y definición.
• 2.2. Constitución y principios de funcionamiento.
• 2.3. Ciclo de funcionamiento.
• 2.4. Motor de dos tiempos.
• 2.5. Motor de cuatro tiempos.
• 2.6. Clasificación de motores.
• 2.7. Diagramas de trabajo y de mando (teórico y práctico).
• 3. COMPONENTES DEL MOTOR
• 3.1. Bloque de cilindros.
• 3.1.1. Características y clasificación.
• 3.1.2. Cilindros y clases.
• 3.1.3. Averías y y mantenimiento.
• 3.1.4. Cigüeñal, émbolo y biela.
• 3.1.5. Cigüeñal, constitución y partes.
• 3.1.6. Émbolo, anillas, constitución y partes.
• 3.1.7. Biela, constitución y partes.
• 3.1.8. Cojinetes, función y clasificación.
• 3.1.9. Volante de inercia.
• 3.1.10. Amortiguadores de vibraciones.
• 3.1.11. Averías y mantenimiento.
• 3.2. La culata.
• 3.2.1. Función e importancia.
• 3.2.2. Partes componentes.
• 3.2.3. Juntas de culatas.
• 3.2.4. Cámaras de combustión.
• 3.2.5. Colectores de admisión y escape.
• 3.2.6. Averías y mantenimiento
• 3.2.7. Árbol de levas.
• 3.2.8. Botadores.
• 3.2.9. Varillas de empuje.
• 3.2.10. Balancines.
• 3.2.11. Válvulas, resortes, platos y seguros.
• 3.2.12. Asientos de válvula.
• 3.2.13. Guiadores de válvula.
• 3.3. Tapa de Carter.
• 3.3.1. Función e importancia.
• 3.3.2. Material de construcción.
• 3.3.3. Averías y cuidados.'),
  ('Mecánica Automotriz', 'Técnico Básico', 'MOTORES A GASOLINA II', '• 1. SISTEMA DE DISTRIBUCIÓN
• 1.1. Clasificación y tipos.
• 1.2. Componentes y sus partes.
• 1.3. Comprobación y diagnóstico.
• 2. SISTEMA DE LUBRICACIÓN
• 2.1. Clasificación y tipos.
• 2.2. Componentes y sus partes.
• 2.3. Comprobación y diagnóstico.
• 3. SISTEMA DE REFRIGERACIÓN
• 3.1. Clasificación y tipos.
• 3.2. Componentes y sus partes.
• 3.3. Comprobación y diagnóstico.
• 4. SISTEMA DE ALIMENTACIÓN
• 4.1. Clasificación y tipos.
• 4.2. Componentes y sus partes.
• 4.3. Comprobación y diagnóstico.
• 5. SISTEMA DE ENCENDIDO
• 5.1. Clasificación y tipos.
• 5.2. Componentes y sus partes.
• 5.3. Comprobación y diagnóstico.
• 6. SISTEMA DE ESCAPE CLASIFICACIÓN Y TIPOS
• 6.1. Clasificación y tipos.
• 6.2. Componentes y sus partes.
• 6.3. Comprobación y diagnóstico.'),
  ('Mecánica Automotriz', 'Técnico Básico', 'MÓDULO EMERGENTE', '• 1. MECÁNICA DE MOTOS
• 2. DIBUJO ASISTIDO POR COMPUTADORA (CAD)
• 3. SOLDADURA
• 4. TRANSMISIONES II
• 5. ENERGÍAS ALTERNATIVAS
• 6. INGLÉS TÉCNICO
• 7. OTROS'),
  ('Mecánica Automotriz', 'Técnico Auxiliar', 'MATEMÁTICA AUTOMOTRIZ', '• 1. UNIDADES EN LA TÉCNICA
• 1.1. Unidades “SI”, longitud, superficie, Volumen, pulgadas.
• 1.2. Unidad de tiempo y unidad de ángulo.
• 1.3. Masa, fuerza, peso, presión y trabajo.
• 2. CÁLCULO DE LONGITUDES
• 2.1. Escalas, división de longitudes.
• 2.2. Longitudes extendidas.
• 2.3. Longitudes de muelles.
• 3. CÁLCULO DE SUPERFICIES
• 3.1. Superficies rectangulares.
• 3.2. Superficies redondas.
• 3.3. Superficies compuestas.
• 4. CÁLCULO DE VOLUMEN
• 4.1. Cuerpos de espesor uniforme, cuerpos puntiagudos.
• 4.2. Cuerpos truncados, cuerpos esféricos, cuerpos anulares.
• 4.3. Cuerpos compuestos.
• 5. OPERACIONES ALGEBRAICAS
• 5.1. Reglas fundamentales de las operaciones algebraicas.
• 5.2. Transposición de fórmulas.
• 6. CÁLCULO EN EL MOTOR.
• 6.1. Cálculo de la cilindrada.
• 6.2. Cálculo de la cámara de compresión.
• 6.3. Cálculo de la compresión y par motor.
• 6.4. Cálculo de potencia.
• 6.5. Cálculo térmico.
• 6.6. Consumo.
• 6.7. Consumo de combustible.
• 6.8. Poder calorífico.'),
  ('Mecánica Automotriz', 'Técnico Auxiliar', 'ELECTRICIDAD AUTOMOTRIZ I', '• 1. FUNDAMENTOS DE ELECTRICIDAD
• 1.1. Composición de las substancias.
• 1.2. Electrones libres.
• 1.3. Definición de electricidad
• 1.4. Electricidad estática y electricidad dinámica.
• 1.5. Corriente eléctrica.
• 1.6. Acciones causadas por la corriente eléctrica.
• 1.7. Aislantes, conductores y semiconductores.
• 1.8. Cables conductores.
• 1.9. Tabla del número y sección de los conductores según la intensidad.
• 1.10. Empalme y unión soldada de cables conductores.
• 1.11. Los fusibles, tipos.
• 2. MAGNITUDES ELÉCTRICAS E INSTRUMENTOS DE MEDICIÓN
• 2.1. Amperaje, unidades de medida y sub múltiplos.
• 2.2. Voltaje, unidades de medida y sub múltiplos.
• 2.3. Resistencia eléctrica unidades de medida y sub múltiplos.
• 2.4. Ley de Ohm.
• 2.5. Ley de Coulombio.
• 2.6. Ley de Kirchoff.
• 2.7. Ley de Potencia eléctrica.
• 2.8. Uso del multímetro analógico y digital.
• 3. TEORÍA BÁSICA DE CIRCUITOS ELÉCTRICOS
• 3.1. Definición de circuito eléctrico.
• 3.2. Carga y consumidores.
• 3.3. Caída de tensión o voltaje.
• 3.4. Circuitos eléctricos automotrices.
• 3.5. Cargas conectadas en serie, prácticas en laboratorio.
• 3.6. Cargas conectadas en paralelo, prácticas en laboratorio.
• 3.7. Conexiones mixtas de cargas o consumidores, prácticas en laboratorio.
• 3.8. Potencia eléctrica y trabajo.
• 4. APLICACIONES DE LA CORRIENTE ELÉCTRICA
• 4.1. Acción generadora de calor de la corriente eléctrica.
• 4.2. Acción magnética de la corriente eléctrica.
• 4.2.1. Naturaleza del magnetismo.
• 4.2.2. Corriente eléctrica y magnetismo.
• 4.2.3. Regla de ampere del tornillo de rosca derecha.
• 4.2.4. Fuerza electromagnética.
• 4.2.5. Regla de Fleming de la mano derecha.
• 4.2.6. Inductancia.
• 4.2.7. Prácticas con bobinas.
• 4.2.8. Práctica con solenoides electromagnéticos.
• 4.2.9. Práctica con motores eléctricos.
• 4.3. Acción química de la corriente eléctrica.
• 5. BATERÍA DE AUTOMÓVIL
• 5.1. Definición de batería.
• 5.2. Partes de la batería.
• 5.3. Construcción de la batería de automóvil.
• 5.4. Tipos de baterías utilizados en móviles.
• 5.4.1. Batería de celdas húmedas.
• 5.4.2. Batería de calcio.
• 5.4.3. Batería VRLA.
• 5.4.4. Batería de ion de litio.
• 5.4.5. Batería de ciclo profundo.
• 5.5. Funcionamiento de la batería.
• 5.6. Probador de batería.
• 5.7. Densímetro.
• 5.8. Mantenimiento de la bateria.'),
  ('Mecánica Automotriz', 'Técnico Auxiliar', 'INYECCIÓN A GASOLINA Y GNV', '• 1. INTRODUCCIÓN A LA INYECCIÓN DE GASOLINA
• 1.1. Evolución de la inyección a gasolina.
• 1.2. Ventajas de la inyección a gasolina.
• 1.3. Clasificación.
• 1.4. Cuidados y precauciones de un sistema de inyección a gasolina.
• 2. SISTEMA DE INDUCCIÓN DE AIRE
• 2.1. Filtro de aire.
• 2.2. Sensor de temperatura de aire.
• 2.3. L-Jetronic; D-Jetronic.
• 2.4. Control de ralenti
• 2.5. Válvula de distribuidor de aire adicional.
• 3. SISTEMA DE ALIMENTACIÓN
• 3.1. Depósito de combustible.
• 3.2. Bombas de combustible.
• 3.3. Filtros de combustible.
• 3.4. Inyector de arranque en frío.
• 3.5. Inyectores de trabajo constante.
• 3.6. Regulador de presión.
• 3.7. Amortiguador de pulsaciones.
• 4. SISTEMA DE CONTROL ELECTRÓNICO
• 4.1. Unidad de control electrónico.
• 4.2. Sensores.
• 4.3. Acuadores.
• 4.4. Diagnóstico.
• 5. SISTEMAS DE ALIMENTACIÓN DE GAS NATURAL PARA USO VEHICULAR
• 5.1. Generalidades.
• 5.2. Clasificación.
• 5.3. Características del gas natural.
• 5.4. Utilización en motores de combustión interna.
• 5.5. Características de uso.
• 5.6. Funcionamiento del sistema en carburadores y sistemas de inyección.
• 5.7. Componentes del sistema GNV.'),
  ('Mecánica Automotriz', 'Técnico Auxiliar', 'REPARACIÓN DE MOTORES', '• 1. COMPROBACIÓN DEL DESGASTE Y AVERÍAS DEL MOTOR
• 1.1. Características de los motores gastados.
• 1.2. Medición de la compresión, diagnóstico de consumo de aceite.
• 1.3. Diagnóstico con analizador de gases.
• 2. VERIFICACIÓN Y REPARACIÓN DEL BLOQUE DE CILINDROS
• 2.1. Definición.
• 2.2. Tolerancias.
• 2.3. Normas de sobremedidas.
• 2.4. Verificación de cilindros.
• 2.5. Verificación y reparación del tren alternativo (eje cigüeñal, biela, pistones).
• 3. VERIFICACIÓN Y REPARACIÓN DE CULATAS
• 3.1. Definición.
• 3.2. Tolerancias.
• 3.3. Verificación y reparación de válvulas, asientos y guías de válvulas.
• 3.4. Verificación y reparación del árbol de levas.
• 4. REEMPLAZO Y ARMADO DE PIEZAS DEL MOTOR
• 4.1. Utilización de instrumentos de medidas.
• 4.2. Reemplazo de piezas fijas y móviles del motor.
• 4.3. Montaje de piezas fijas y móvles del motor.
• 4.4. Cigüeñal, biela, émbolos y aros.
• 4.5. Culata y válvulas.
• 4.6. Ensamblado y torques.
• 5. SINCRONIZACIÓN DE LA DISTRIBUCIÓN.
• 6. REGULACIÓN DE VÁLVULAS
• 7. PUESTA A PUNTO DE IGNICIÓN Y VERIFICACIONES FINALES'),
  ('Mecánica Automotriz', 'Técnico Auxiliar', 'DESARROLLO DE LA CREATIVIDAD Y MIRADA EMPRESARIAL', '• 1. EMPRENDIMIENTO
• 1.1. Idea y estrategia de un emprendimiento “el qué”.
• 1.2. Plan estratégico del emprendimiento “el como”.
• 1.3. El equipo ganador del emprendimiento “con quién”.
• 1.4. Financiamiento y generación de recursos “con qué”.
• 2. LA EMPRESA Y SUS OBLIGACIONES
• 2.1. Fundamentos de una empresa.
• 2.2. Registro de comercio.
• 2.3. Impuestos tributarios.
• 3. PLAN DE NEGOCIO
• 3.1. Observación de la demanda y oferta del mercado laboral.
• 3.2. Recopilación de datos del parque automotor.
• 3.3. Estadística de centros de mantenimiento automotor.'),
  ('Mecánica Automotriz', 'Técnico Medio I', 'FÍSICA-QUÍMICA AUTOMOTRIZ', '• 1. INTRODUCCIÓN A LA MECÁNICA DE FLUIDOS
• 1.1. Definición e importancia de la hidrostática.
• 1.2. Definiciones, fórmulas y unidades relacionadas a la densidad, peso específico.
• 1.3. Definiciones fórmulas y unidades relacionadas a la presión.
• 1.4. Principio de Pascal y sus aplicaciones (la prensa hidráulica).
• 1.5. Empuje y principio de Arquímedes.
• 2. HIDRODINÁMICA
• 2.1. Definiciones, fórmulas y unidades relacionadas al flujo y caudal.
• 2.2. Ecuaciones de continuidad de Bernoulli, Torricelli y sus aplicaciones.
• 3. CALORIMETRÍA
• 3.1. Definiciones e introducción.
• 3.2. Calor específico.
• 3.3. Mediciones de calor.
• 3.4. Principio fundamental de la calorimetría.
• 3.5. Equivalente mecánico de calor.
• 3.6. Propagación de calor.
• 3.7. Cambios de estado.
• 3.8. Calor latente de combustión, emisiones industriales.
• 4. TERMOMETRÍA
• 4.1. Definiciones e introducción.
• 4.2. Temperaturas y energías.
• 4.3. Escalas y mediciones de temperatura.
• 4.4. Dilatación de los cuerpos.
• 4.5. Variación de la densidad en función a la temperatura.
• 4.6. Relaciones entre los coeficientes de dilatación.
• 5. QUÍMICA
• 5.1. Química orgánica
• 5.2. Propiedades.
• 5.3. Compuestos orgánicos.
• 5.4. Isomería.
• 5.5. Síntesis orgánica.
• 5.6. Funciones químicas.
• 5.7. Alcanos, alquenos, alquinos, ácidos, aldehídos, cetonas y funciones nitrogenadas.
• 5.8. Petróleo, estado natural, propiedades, derivados del petróleo.
• 5.9. Gases tóxicos gas: CH4,CFC5, sus efectos en el medio ambiente.
• 6. HIDROCARBUROS
• 6.1. Introducción.
• 6.2. Alcanos y ciclo alcanos: nomenclatura.
• 6.3. Alcohol, éteres, ácidos orgánicos, aldehídos, cetonas, hidrocarburos. Nitrogenados: nomenclatura y derivados.
• 6.4. Ventajas y desventajas de los hidrocarburos dentro el marco medioambiental.
• 7. PETRÓLEO
• 7.1. Estado natural.
• 7.2. Propiedades.
• 7.3. Destilación del petróleo.
• 7.4. Ventajas y desventajas del petróleo.
• 7.5. Energía – Industria.
• 8. PLÁSTICOS
• 8.1. Clasificación.
• 8.2. Materiales termoplásticos.
• 8.3. Materiales termofraguantes.
• 8.4. Plásticos de celulosa.
• 8.5. Plásticos de caseína.
• 8.6. Plásticos de urea.
• 8.7. Plásticos de fenol-formaldehido.
• 8.8. Resinas Clasificación.
• 8.9. Resinas acrílicas.
• 8.10. Polietileno y poli estireno.
• 8.11. Reciclaje de plásticos.
• 8.12. Rehuso de los plásticos.'),
  ('Mecánica Automotriz', 'Técnico Medio I', 'ELECTRICIDAD AUTOMOTRIZ II', '• 1. SISTEMA DE ARRANQUE
• 1.1. Función del sistema de arranque.
• 1.2. Circuitos de arranque.
• 1.3. Principio de funcionamiento del motor eléctrico de corriente contínua.
• 1.4. Constitución del motor de arranque. Descripción de partes.
• 1.5. Funcionamiento.
• 1.6. Montaje y desmontaje.
• 1.7. Pruebas en vacío.
• 1.8. Pruebas internas.
• 1.9. Mecanismos de transmisión
• 1.9.1. Por rueda libre.
• 1.9.2. Por pieza polar deslizante.
• 1.9.3. Otros tipos.
• 1.10. Sistemas de conexión de Campos Serie–Paralelo.
• 1.11. Relevadores.
• 1.12. Solenoide. Constitución.
• 1.13. Medición de la corriente de arranque.
• 1.14. Medición de corriente en los arrollamientos de atracción y retención.
• 1.15. Mantenimiento.
• 1.16. Cuadro de diagnóstico de averías y soluciones.
• 1.17. Circuitos de arranque en vehículos con transmisión automática.
• 2. SISTEMAS DE CARGA
• 2.1. El alternador.
• 2.2. Principio de generación de corriente.
• 2.3. Corriente alterna monofásica.
• 2.4. Corriente alterna trifásica.
• 2.5. Constitución.
• 2.6. Inducido o estator.
• 2.7. Inductor o rotor.
• 2.8. Puente rectificador.
• 2.9. Materiales semiconductores– Diodos.
• 2.9.1. Rectificación de media onda.
• 2.9.2. Rectificación de onda completa.
• 2.9.3. Tipos de alternadores.
• 2.9.4. Reparación del alternador.
• 2.9.5. Desarmado.
• 2.9.6. Limpieza de partes.
• 2.9.7. Pruebas eléctricas.
• 2.9.8. Pruebas del rotor y estator.
• 2.9.9. Pruebas de funcionamiento.
• 2.9.10. Instalación y mantenimiento.
• 2.9.11. Comprobación del alternador.
• 3. REGULACIÓN
• 3.1. Necesidad de los reguladores.
• 3.2. Función.
• 3.3. Reguladores electromagnéticos de una y dos unidades.
• 3.4. Aplicación electrónica a los reguladores.
• 3.5. Reguladores electrónicos.
• 3.5.1. Externos.
• 3.5.2. Incorporados.
• 3.6. Asistencia de regulación de tensión controlada por computadora.
• 3.7. Diagnóstico de averías y mantenimiento.
• 4. SISTEMA DE LUCES DEL VEHÍCULO
• 4.1. Introducción al sistema de alumbrado.
• 4.2. Circuitos de protección y potencia. Centro de distribución de potencia.
• 4.3. Centro de distribución de potencia.
• 4.4. Iluminaciones interiores.
• 4.5. Luces principales.
• 4.6. Regulación de los faros.
• 4.7. Diagramas.
• 5. INSTALACIÓN DE CIRCUITOS.
• 5.1. Circuitos con relevador.
• 5.2. Circuitos de panel de instrumentos.
• 5.3. Circuitos de aparcamiento.'),
  ('Mecánica Automotriz', 'Técnico Medio I', 'ELECTRÓNICA AUTOMOTRIZ', '• 1. FUNDAMENTOS DE LA ELECTRÓNICA DEL AUTOMÓVIL
• 1.1. Resistencias.
• 1.2. Fotoresistencias.
• 1.3. Condensadores.
• 1.4. Potenciómetros.
• 1.5. Termistores.
• 1.6. Led.
• 1.7. Transformadores.
• 1.8. Baterías.
• 1.9. Bobinas.
• 1.10. Reóstatos.
• 1.11. Relé.
• 1.12. Circuitos 555
• 1.13. Circuitos integrados.
• 2. COMPONENTES SEMICONDUCTORES
• 2.1. Diodos.
• 2.2. Diodos Zenner.
• 2.3. Tiristores.
• 2.4. Transistores.
• 2.5. Transistor Mosffet.
• 3. EXPERIMENTACIONES
• 3.1. Circuitos.
• 3.2. Circuitos en placa.'),
  ('Mecánica Automotriz', 'Técnico Medio I', 'SISTEMA DE DIRECCIÓN Y DE FRENOS', '• 1. SISTEMA DE FRENOS
• 1.1. Finalidad del sistema.
• 1.2. Tipos de frenos.
• 1.3. Partes componentes.
• 1.4. Frenos hidráulicos.
• 1.5. Circuito de frenado
• 1.5.1. Cilindros de freno.
• 1.5.2. Cilindro principal.
• 1.5.3. Cilindros receptores.
• 1.6. Clases de frenos sobre las ruedas.
• 1.7. Líquido de frenos.
• 1.8. Circuito con servofreno (mastervac).
• 1.9. Circuito con hidrovac.
• 1.10. Compensador de frenado.
• 1.11. Frenos neumáticos.
• 1.12. Frenos ABS.
• 2. SISTEMA DE SUSPENSIÓN
• 2.1. Introducción.
• 2.2. Clasificación.
• 2.3. Muelles o resortes utilizados en la suspensión.
• 2.4. Muelles de goma.
• 2.5. Suspensión neumática.
• 2.6. Suspensión hidroneumática.
• 2.7. Amortiguadores.
• 2.8. Barra estabilizadora.
• 2.9. Suspensión independiente.
• 2.10. Diagnóstico de fallas, mantenimiento y reparación.
• 2.11. Suspensión controlada electrónicamente.
• 2.12. Acceso y borrado de códigos.
• 3. SISTEMA DE DIRECCIÓN
• 3.1. Introducción.
• 3.2. Finalidad.
• 3.3. Mecanismo de dirección.
• 3.4. Tipos de mecanismo de dirección.
• 3.5. Sistema de varillaje.
• 3.6. Sistema de dirección asistida.
• 3.7. Geometría de la dirección.
• 3.8. Equipos de ajuste de la dirección.
• 3.9. Dirección controlada electrónicamente.'),
  ('Mecánica Automotriz', 'Técnico Medio I', 'EMERGENTE', '• 1. CHAPERÍA Y PINTURA
• 2. MAQUINARIA AGRÍCOLA Y PESADA
• 3. OTROS'),
  ('Mecánica Automotriz', 'Técnico Medio II', 'DIBUJO TÉCNICO AUTOMOTRIZ', '• 1. INTRODUCCIÓN
• 1.1. Planteamiento del programa, definición de Dibujo Técnico.
• 1.2. Características del Dibujo Técnico.
• 1.3. Normas internacionales del Dibujo Técnico.
• 1.4. Tamaño de hojas según normas DIN.
• 1.5. Manejo de instrumentos de dibujo, construcciones geométricas.
• 1.6. Caligrafía normalizada.
• 2. ESCALAS DE DIBUJO
• 2.1. Clases de escalas: natural, de ampliación y reducción.
• 2.2. Determinación de escalas.
• 2.3. Alcalímetro y su uso.
• 3. DIMENSIONAMIENTO, SIGNOS Y ESPECIFICACIONES EN EL ACOTADO
• 3.1. Clases de cotas.
• 3.2. Acotación de aristas rectas y oblicuas.
• 4. PROYECCIÓN DIÉDRICA Y ORTOGONAL
• 4.1. Teoría de la proyección, los cuatro cuadrantes de Monje. (Giros y abatimientos).
• 4.2. Proyección de un cuerpo norma americana.
• 4.3. Proyección de un cuerpo norma europea.
• 4.4. Proyecciones cónicas y cilíndricas.
• 4.5. Representación de cuerpos tridimensionales en un plano, en el Sistema Internacional.
• 5. VISTAS AUXILIARES
• 5.1. Representación de vistas auxiliares en la proyección ortogonal.
• 5.2. Representación de su verdadera forma y medida.
• 5.3. Líneas de proyección.
• 5.4. Vistas auxiliares simples.
• 5.5. Vistas auxiliares dobles.
• 6. PROYECCIONES AXONOMÉTRICAS Y OBLICUAS
• 6.1. Proyección Simétrica.
• 6.2. Proyección Trimétrica.
• 6.3. Proyección Isométrica.
• 6.4. Proyecciones Oblicuas.
• 7. REPRESENTACIÓN DE CORTES, SECCIONES Y ROTURAS
• 7.1. Representación del corte.
• 7.2. Representaciones especiales de secciones.
• 7.3. Trazado de cortes: total, medio y parcial.
• 7.4. Achurado y acotado de las diferentes secciones.
• 7.5. Simbología y restricciones.'),
  ('Mecánica Automotriz', 'Técnico Medio II', 'CHAPERÍA Y SOLDADURA', '• 1. FUNDAMENTOS DE LA SOLDADURA
• 1.1. Principios de la soldadura.
• 1.2. Descripción y clasificación de electrodos.
• 1.3. Revestimiento y preparación de los materiales.
• 1.4. Normas de seguridad.
• 2. TIPOS DE SOLDADURA
• 2.1. Soldadura por arco eléctrico.
• 2.2. Soldadura MIG MAG.
• 2.3. Soldadura TIC.
• 2.4. Soldadura por puntos.
• 2.5. Soldadura oxiacetilénica.
• 3. ENSAYOS Y PROBETAS
• 3.1. Tipos de posiciones 1G, 2G, 3,G Y 4G.
• 3.2. Tipos de uniones 1F, 2F, 3F Y 4F.
• 4. MANTENIMIENTO Y RECONSTRUCCIÓN DE CARROCERÍAS.
• 4.1. Detalle de construcción de la carrocería.
• 4.2. Estructura de la carrocería.
• 4.3. Moldura y dispositivos de sujeción.
• 4.4. Control de deformación de carrocerías.
• 4.5. Equipo hidráulico y herramientas especiales.
• 5. MANTENIMIENTO Y RECONSTRUCCIÓN DE LA PINTURA.
• 5.1. Fases de chaperia.
• 5.2. Abrasivos.
• 5.3. Herramientas manual y eléctrica para lijar.
• 5.4. Tipos de masillas y fibras.
• 5.5. Tipos de pinturas.
• 5.6. Acabado final con cera y pulimentos.'),
  ('Mecánica Automotriz', 'Técnico Medio II', 'MOTOR DIESEL', '• 1. PRINCIPIO DE TRABAJO DE LOS MOTORES DIESEL.
• 1.1. Historia y evolución.
• 1.2. Aplicación del motor diesel.
• 1.3. Principios de operación del motor.
• 1.4. Eficiencias del motor diesel.
• 2. CICLOS DE TRABAJO DEL MOTOR A DIESEL.
• 2.1. El motor de 2 tiempos.
• 2.2. Descripción del diagrama Teórico - Práctico.
• 2.3. El motor de 4 tiempos.
• 2.4. Descripción del diagrama Teórico - Práctico.
• 2.5. Diferencia entre los ciclos.
• 2.6. Características técnicas del ciclo.
• 3. COMPARACIÓN DE UN MOTOR OTTO Y DIESEL
• 3.1. Relación volumétrica.
• 3.2. Combustibles.
• 3.3. Encendido.
• 3.4. Relación de compresión.
• 3.5. Proceso de combustión.
• 3.6. Formación de la mezcla.
• 3.7. Temperatura - Presión en el cilindro.
• 4. CÁLCULO APLICADO AL MOTOR DIESEL
• 4.1. Relación de compresión.
• 4.2. Volumen del cilindro.
• 4.3. Volumen de la cámara.
• 4.4. Distribución valvular.
• 4.5. Potencia.
• 4.6. Torque.
• 4.7. Velocidad del motor.
• 5. DIAGNÓSTICO Y PROCESOS DE REPARACIÓN DEL MOTOR
• 5.1. Pruebas mecánicas al motor.
• 5.1.1. Pruebas de compresión.
• 5.1.2. Pruebas de hermeticidad.
• 5.1.3. Pruebas de vacío.
• 5.2. Desmontaje del motor.
• 5.3. Pruebas y diagnóstico magnitudinal de los componentes del motor.'),
  ('Mecánica Automotriz', 'Técnico Medio II', 'DIAGNÓSTICO ELECTRÓNICO AUTOMOTRIZ', '• 1. EQUIPO DE DIAGNÓSTICO ELECTRÓNICO
• 1.1. Osciloscopio.
• 1.2. Escáner.
• 1.3. Analizador de gases.
• 1.4. Multímetro.
• 2. VERIFICACIÓN DE LOS SENSORES ACTUADORES Y ECU
• 2.1. Unidad de control electrónico.
• 2.2. Sensores.
• 2.3. Acuadores.
• 2.4. Diagnóstico.
• 3. INTERPRETACIÓN DE SEÑALES Y CÓDIGOS DE FALLA
• 3.1. Señales analógicas.
• 3.2. Señales digitales.
• 4. ESTUDIO DEL SISTEMA DE DIAGNÓSTICO OBD1 Y OBD2
• 5. TIPOS DE PROTOCOLOS DE OBD2')
) AS v(area, grado, titulo, descripcion)
WHERE c.nivel = 'CEA' AND c.area = v.area AND c.grado = v.grado
  AND upper(c.titulo) = v.titulo
  AND coalesce(c.descripcion, '') = '';
