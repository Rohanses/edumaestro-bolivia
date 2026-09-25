# Baterías de evaluación del aspecto físico en primaria

Investigación de referencia. 11 de septiembre de 2026.

Documento **separado** de [`BASE-EVALUACION-MOTRIZ.md`](BASE-EVALUACION-MOTRIZ.md), que describe lo ya
implementado (18 ítems propios en `src/lib/seguimiento/evaluacionInicial.js` (retirado el 25-09-2026 junto con «Mi aula»; está en git hasta `4b6179f`)). Aquí está el mapa de
instrumentos existentes, qué mide cada uno, qué cuesta, qué se puede usar y qué no, y una propuesta
de evaluación inicial de aula para primaria en Bolivia.

Nada de lo que sigue es un instrumento validado para Bolivia. Es la base para decidir qué construir.

---

## 1. «Lo físico» no es un dominio, son cinco

El pedido —motricidad gruesa, fina, equilibrio, espacial— mezcla familias que la literatura mide con
instrumentos distintos y que **no se pueden sumar en un solo puntaje**. Separarlas desde el inicio
evita el error más común: promediar equilibrio con fuerza y llamar a eso «desarrollo físico».

| Familia | Qué contiene | Cómo se mide habitualmente |
| --- | --- | --- |
| **Habilidades motrices fundamentales (HMF)** | Locomoción (correr, saltar, galopar), manipulación (lanzar, atrapar, botar, patear), estabilidad (girar, frenar) | Observación por **componentes** (el niño hace o no hace cada parte del movimiento), no por cronómetro |
| **Coordinación corporal global** | Coordinación de todo el cuerpo bajo exigencia de precisión y ritmo | Pruebas cronometradas o por número de repeticiones (KTK, 3JS) |
| **Motricidad fina y visomotricidad** | Prensión, pinza, coordinación bimanual, copia de formas, grafomotricidad | Tareas de mesa con criterios de ejecución (MABC destreza manual, Beery VMI) |
| **Esquema corporal, lateralidad y organización espacio-temporal** | Reconocer derecha/izquierda en sí y en otro, orientarse en el espacio, seguir un ritmo | Consignas verbales y de imitación (Piaget-Head, factores de la BPM) |
| **Condición física relacionada con la salud** | Resistencia cardiorrespiratoria, fuerza, velocidad-agilidad, composición corporal | Pruebas de campo con baremos por edad y sexo (ALPHA-Fitness, FITNESSGRAM) |

Para una **evaluación inicial al comenzar una clase**, las familias 1, 2 y 4 son las pertinentes.
La familia 5 pide condiciones (espacio, tiempo, baremos locales, revisión de salud) que una clase
corriente no tiene, y en altura además cambia de significado (§5).

---

## 2. Mapa de instrumentos

| Instrumento | Qué mide | Edad | Tiempo | Formato | Acceso | ¿Sirve para nuestro caso? |
| --- | --- | --- | --- | --- | --- | --- |
| **MOBAK 1-2 / 3-4 / 5-6** | 8 competencias motrices básicas: equilibrar, rodar, saltar, correr / lanzar, atrapar, botar, conducir | 6-8, 8-10, 10-12 (un test por dos cursos) | Una sesión de Educación Física por grupo | Grupal, en la clase | Manuales publicados y descargables | **Sí. La mejor referencia estructural.** Está pensado para el aula, no para la clínica |
| **Test 3JS** | Coordinación locomotriz y coordinación con objeto (mano y pie) | 6-11/12 | Circuito continuo, pocos minutos por niño | Individual, 7 tareas encadenadas sin descanso | Publicado en revista de acceso abierto | **Sí.** Único circuito en español, validado y descrito con detalle suficiente para replicarlo |
| **Get Skilled: Get Active** (NSW) | 12 habilidades motrices fundamentales descompuestas en componentes observables | K-6 | Observación continua, sin sesión aparte | Rúbrica docente | Recurso público gratuito | **Sí, como modelo de redacción.** Es el mejor ejemplo de descriptores que un docente sin formación deportiva puede aplicar |
| **CAPL-2 / CAMSA** | Alfabetización física: competencia (plancha, PACER, circuito CAMSA), conducta diaria, motivación, conocimiento | 8-12 | Varias sesiones | Estaciones | Manual, guía rápida y videos gratuitos | Parcial. El **circuito CAMSA** y el modelo de devolución sí; PACER y plancha no (§5) |
| **TGMD-3** | 13 HMF: 6 locomotrices + 7 con pelota, por criterios de ejecución | 3-10 | ~15-20 min por niño | Individual, 2 intentos por habilidad | Kit comercial | Referencia conceptual. **No copiar reactivos ni usar sus baremos** |
| **KTK / KTK3+** | Coordinación corporal global: equilibrio hacia atrás, saltos monopodales, saltos laterales, desplazamiento lateral | 5-14 (KTK3+ con valores 6-19) | ~15-20 min por niño | Individual, material específico (barras, bloques, plataformas) | Comercial (alemán) | No en v1: exige material que una escuela boliviana no tiene |
| **MABC-2 / MABC-3** | Destreza manual, puntería y atrape, equilibrio. Banda 2 (7-10 años): 8 pruebas | 3-16 (MABC-3: 3-25) | 20-40 min por niño | Individual, clínico | Kit comercial con requisitos de cualificación | **No digitalizar.** Es tamizaje de trastorno del desarrollo de la coordinación, no evaluación de aula |
| **BOT-2** | Precisión e integración motriz fina, destreza manual, coordinación bilateral, equilibrio, velocidad-agilidad, coordinación de miembros superiores, fuerza | 4-21 | Forma completa larga; forma breve ~20 min | Individual, clínico | Kit comercial | No. Mismo motivo que MABC |
| **BPM de Da Fonseca** | 7 factores: tonicidad, equilibrio, lateralización, noción del cuerpo, estructuración espacio-temporal, praxia global, praxia fina | 4-12 | 30-40 min por niño | Individual | Difundido en formación docente latinoamericana | **Como marco de dominios, sí.** Como puntaje, no: su escala 1-4 por factor y sus perfiles (apráxico / dispráxico / eupráxico / hiperpráxico) etiquetan a la persona |
| **Beery VMI (6.ª ed.)** | Integración visomotriz por copia de formas; suplementos de percepción visual y coordinación motriz | 2-99 (normas escolares) | 10-15 min, admite aplicación colectiva | Lápiz y papel | Comercial | Interesante para la parte fina y grafomotriz, pero es prueba con baremos: fuera del alcance de una ficha de aula |
| **Piaget-Head** (Galifret-Granjon) | Derecha-izquierda en sí mismo, en el otro y entre objetos; imitación de gestos | 6-12 | Corto | Individual, sólo consignas | Difundido en manuales | **Modelo útil** para los ítems de lateralidad y orientación espacial. Sin baremos actuales: usarlo como guion de observación |
| **DCDQ** | Coordinación en la vida diaria, informada por la familia | 5-15 | Cuestionario | Familia | Reproducción íntegra permitida con atribución, sin cobrar; traducción requiere permiso | Complemento, no sustituto. El informante previsto es la familia, no el docente |
| **ALPHA-Fitness / PREFIT** | Condición física: 20 m ida y vuelta, dinamometría, salto horizontal, IMC, cintura, pliegues (+ 4x10 m) | Niñez y adolescencia | ~2 h 30 para 20 personas con un evaluador | Estaciones | Manual libre (Universidad de Granada) | **No para inicio de clase.** Sirve para un plan anual de Educación Física, con consentimiento y baremos |
| **FUPRECOL** (Bogotá) | Los mismos componentes, con percentiles 3-97 por edad y sexo, aplicados por profesores de Educación Física | 9-17 | — | Estaciones | Publicado | La referencia latinoamericana más cercana si algún día se mide condición física. Bogotá está a 2.640 m; La Paz y El Alto, más arriba |
| **Move!** (Finlandia) | Capacidad funcional escolar con devolución a la familia | 5.º y 8.º grado | — | Nacional | Público | Modelo de circuito observar → informar → acompañar. La propia agencia indica **no usar sus resultados para calificar** |

---

## 3. Las tres que conviene mirar de cerca

### 3.1 MOBAK — la estructura correcta para una clase

Divide en dos competencias de ocho ítems: **moverse uno mismo** (equilibrar, rodar, saltar, correr) y
**mover objetos** (lanzar, atrapar, botar, conducir). Cada ítem se puntúa 0, 1 o 2 según los aciertos
en un número fijo de intentos —por ejemplo, en lanzar y atrapar, 6 intentos sin ensayo previo:
0-2 aciertos = 0 puntos, 3-4 = 1, 5-6 = 2—. La dificultad sube por curso, con un test por cada dos
grados.

Lo que hay que copiar no son los ítems: es la **decisión de diseño**. Pocas tareas, criterio binario
por intento, puntuación por conteo y no por juicio, y una tarea que un maestro puede montar con lo
que hay en la cancha. Antes de reproducir ningún ítem hay que verificar la licencia exacta del
manual correspondiente.

### 3.2 Test 3JS — el circuito en español

Siete tareas seguidas, sin descanso entre ellas: salto vertical, giro sobre el eje longitudinal,
lanzamiento, golpeo con el pie, carrera en slalom, conducción con slalom y bote. Las tres primeras
responden a coordinación locomotriz; las de pelota, a coordinación con objeto (mano y pie). Los
autores reportan alfa de Cronbach 0,827, estabilidad temporal 0,99 y acuerdo entre observadores 0,95,
en un rango de 6 a 12 años.

Es el candidato natural si se quiere **un** circuito breve en vez de 18 ítems sueltos. Su límite: el
encadenamiento sin descanso penaliza a quien tiene menor resistencia, y en altura eso se nota.

### 3.3 Get Skilled: Get Active — cómo se redacta un descriptor

Descompone cada habilidad en componentes observables y arranca por la pregunta gruesa: *¿se ve
bien?*, antes de bajar al detalle. El propio recurso sostiene algo que conviene tener presente en el
producto: no hace falta ser especialista en Educación Física para observar y juzgar la ejecución de
una habilidad fundamental; lo que exige mayor destreza de observación es **explicar por qué** algo
no se ve bien.

Esa es exactamente la frontera de nuestro producto: registramos qué se vio, no por qué ocurrió.

---

## 4. Qué cubren nuestros 18 ítems y qué falta

Cotejo de `evaluacionInicial.js` contra los dominios de §1:

| Dominio | Estado en la ficha actual | Falta |
| --- | --- | --- |
| Locomoción | Cubierto (recorrido, cambio de dirección, salto) | Carrera con cambio de ritmo; salto alterno o galope, que en MOBAK y TGMD-3 discriminan bien en 1.º-3.º |
| Manipulación | Cubierto parcialmente (rodar, recibir, transportar) | **Botar**, **lanzar a distancia** y **golpear con el pie**: son 3 de los 8 ítems de MOBAK y 4 de las 7 tareas del 3JS |
| Estabilidad | Cubierto (3 ítems de equilibrio) | Equilibrio dinámico sobre línea angosta y frenado después de una carrera |
| Motricidad fina | Cubierto (traslado, pinza, doblado) | Coordinación bimanual con papel y lápiz; nada grafomotor, que es lo que más pesa en el aula ordinaria |
| Lateralidad y espacio | Cubierto (3 ítems) | Derecha-izquierda **en el otro** y entre objetos, al estilo Piaget-Head |
| Ritmo y estructuración temporal | **Ausente** | Es uno de los 7 factores de la BPM y no está en ningún ítem |
| Tono y postura | **Ausente, y así debe quedar** | Exige mano experta; no es observable con fiabilidad por un docente |
| Condición física | Ausente por decisión | Ver §5 |

Las tres ausencias que más cambiarían el instrumento, por orden: **botar / lanzar / patear**,
**ritmo** y **derecha-izquierda en el otro**.

---

## 5. Trampas del contexto boliviano

**La altura cambia lo que mide una prueba de resistencia.** En escolares bolivianos, la correlación
del test de 20 m ida y vuelta con el VO₂máx medido directamente fue r = 0,93 a 300 msnm y r = 0,84 a
3.700 msnm; el VO₂máx y la distancia recorrida bajan en altura. Consecuencia práctica: **ningún
baremo de nivel del mar es aplicable en La Paz, El Alto, Oruro o Potosí**, y una corrección
automática por altitud sin datos locales sería inventar un número. Es el argumento más fuerte para
dejar la condición física fuera de la evaluación inicial.

**Un docente, 30 a 40 estudiantes, 45 minutos.** La MABC-2 pide 20-40 minutos **por niño**; la BPM,
30-40; ALPHA-Fitness, dos horas y media para veinte personas con un solo evaluador. Cualquier diseño
que no se pueda repartir en varias clases, mientras el resto del grupo hace una actividad conocida y
supervisable, no se va a usar.

**La norma no pide una nota.** La evaluación inicial es diagnóstica: no entra en la ponderación
Ser 10 · Saber 45 · Hacer 40 · Autoevaluación 5 de la RM 0001/2026. En Educación Especial, modalidad
directa, la valoración es cualitativa (RM 0186/2024) y nunca la escala numérica de Regular. Finlandia
llegó a la misma regla por otro camino: los resultados de Move! no son base de calificación.

**Inclusión antes que cobertura.** Si una tarea no es accesible para un estudiante, se registra «no
realizado» con el motivo. Una alternativa distinta **no se puntúa como si fuera la misma tarea**, y
un desempeño motor no dice nada sobre inteligencia, autismo ni TDAH.

**Seguridad.** Nada de pruebas máximas, nada de competir por tiempo, detener ante dolor o malestar y
material adaptado a la talla real del curso.

---

## 6. Propuesta para la evaluación inicial de clase

Diseño derivado de lo anterior, para discutir antes de programar:

**Formato.** Un circuito breve de **8 tareas**, no 18, repartido en dos clases de la primera semana.
Modelo MOBAK: cuatro de moverse uno mismo, cuatro de mover objetos. Cada tarea con número fijo de
intentos y conteo de aciertos, además del descriptor cualitativo que ya usamos.

**Por ciclo** (la exigencia cambia, la tarea no):

| Tarea | 1.º-2.º | 3.º-4.º | 5.º-6.º |
| --- | --- | --- | --- |
| Equilibrio dinámico | Caminar sobre una línea ancha | Línea angosta, con giro | Línea angosta llevando un objeto |
| Salto | Saltar una marca con los dos pies | Saltos alternos sobre tres marcas | Salto y freno estable |
| Carrera con cambio de dirección | Dos conos | Slalom de tres conos | Slalom y regreso |
| Rodar o girar | Giro de pie sobre su eje | Giro y recuperar la postura | Giro y seguir el desplazamiento |
| Lanzar | A dos metros, a una zona ancha | A cuatro metros | A un blanco vertical |
| Atrapar | Pelota grande, con rebote | Pelota grande, directa | Pelota mediana |
| Botar | Dos botes con las dos manos | Cinco botes con una mano | Botar caminando |
| Conducir con el pie | Empujar la pelota hasta una zona | Conducir entre dos conos | Slalom de tres conos |

**Registro.** Se conserva lo que ya funciona: conteo por intentos, nivel («realiza lo acordado» /
«realiza parte de la tarea» / «necesita otra propuesta»), condiciones y ayudas, y motivo de no
observación. Sin puntaje total, sin edad motriz, sin percentil.

**Lateralidad y espacio aparte.** Tres consignas tipo Piaget-Head (muéstrame tu mano derecha; tocá mi
mano izquierda; poné el cono a la derecha de la silla), en el aula y no en la cancha, porque
pertenecen a otra familia y no se promedian con las anteriores.

**Devolución.** Lo que ya hace la ruta de apoyos: de cada tarea marcada «realiza parte de la tarea» o
«necesita otra propuesta», una propuesta de apoyo vinculada a una clase concreta y una fecha de
revisión. Observar → apoyar → volver a observar.

---

## 7. Qué haría falta para que esto sea defendible

1. Revisión de los descriptores con un profesional de desarrollo motor y con maestros de primaria del
   contexto, antes de ampliar.
2. Pilotaje de comprensión de consignas, accesibilidad, tiempo real y **acuerdo entre observadores**
   (dos docentes, los mismos niños, la misma sesión). Sin ese dato, decir que los niveles son
   consistentes es una afirmación sin respaldo. El 3JS publica 0,95; conviene saber cuánto da el
   nuestro.
3. Verificar la licencia de cada manual antes de reproducir un solo ítem ajeno.
4. Si alguna vez se mide condición física: baremos locales o, en su defecto, decir explícitamente que
   no hay comparación posible. FUPRECOL (Bogotá, 2.640 m) es la referencia regional más cercana y aun
   así está bastante más abajo que el altiplano.

---

## Fuentes

- [TGMD-3, WPS](https://www.wpspublish.com/tgmd-3-test-of-gross-motor-development-third-edition) · [TGMD-3, Pro-Ed](https://www.proedinc.com/Products/14805/tgmd3-test-of-gross-motor-developmentthird-edition.aspx)
- [MOBAK-KG, manual en inglés](https://mobak.info/wp-content/uploads/2020/07/MOBAK-KG_englisch.pdf) · [MOBAK-1-2 (Zenodo)](https://zenodo.org/records/17140251) · [MOBAK-3-4 (Zenodo)](https://zenodo.org/records/17140288)
- [Test 3JS: diseño y validación (Revista Internacional de Medicina y Ciencias de la Actividad Física y el Deporte)](http://cdeporte.rediris.es/revista/revista62/artdiseno698.htm)
- [Get Skilled: Get Active, NSW Department of Education](https://education.nsw.gov.au/content/dam/main-education/teaching-and-learning/curriculum/key-learning-areas/pdhpe/media/documents/pdhpe-k-6-get-skilled-get-active-resource.pdf)
- [CAPL-2, manual y materiales](https://www.capl-eclp.ca/capl-manual/) · [CAPL-2, guía rápida](https://www.activehealthykids.org/wp-content/uploads/2022/05/capl-2-quick-reference-guide-en.pdf) · [CAPL-2 en BMC Public Health](https://bmcpublichealth.biomedcentral.com/articles/10.1186/s12889-018-5902-y)
- [MABC-2, Pearson España](https://www.pearsonclinical.es/es-es/Tienda/Evaluaciones-Profesionales/Motor-Sensorial/Desarrollo/Bater%C3%ADa-de-Evaluaci%C3%B3n-del-Movimiento-para-ni%C3%B1os---2/p/P100200031) · [MABC-2 banda 1, confiabilidad de la versión en español (Rev. Chil. Pediatr.)](https://www.scielo.cl/scielo.php?pid=S0370-41062019000500522&script=sci_arttext)
- [KTK, Testzentrale](https://www.testzentrale.de/shop/koerperkoordinationstest-fuer-kinder.html) · [KTK3+, valores normativos 6-19 años](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC8260948/)
- [BOT-2, forma breve: cualidades diagnósticas](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC11425419/) · [Instrumentos para evaluar habilidades motoras (revisión)](https://dialnet.unirioja.es/descarga/articulo/7986364.pdf)
- [Batería Psicomotora (BPM) de Vítor da Fonseca](https://sites.google.com/view/funcionalidad-ecr/escalas-desarrollo-motor-y-psicomotor/bater%C3%ADa-psicomotora-bpm-de-v%C3%ADtor-da-fonseca)
- [Manual ALPHA-Fitness para niños y adolescentes (Universidad de Granada)](http://www.ugr.es/~cts262/ES/documents/ALPHA-FitnessTestManualforChildren-Adolescents.pdf)
- [FUPRECOL: índice general de fuerza y adiposidad, percentiles](https://scielo.isciii.es/scielo.php?script=sci_arttext&pid=S0212-16112016000300009)
- [Test course navette de 20 m: correlaciones a 300 y 3.700 msnm](https://www.apunts.org/es-test-course-navette-20metros-con-articulo-X0213371714492019) · [Caminata de 6 minutos en residentes nativos de altura](https://pmc.ncbi.nlm.nih.gov/articles/PMC10395997/)
- [Move!, Agencia Nacional de Educación de Finlandia](https://www.oph.fi/en/move-0)
- [Programa de Educación Primaria Comunitaria Vocacional, Ministerio de Educación de Bolivia](https://www.minedu.gob.bo/files/publicaciones/ver/dgep/2021/ProgPrimaria2021.pdf)
