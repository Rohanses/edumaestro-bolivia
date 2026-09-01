-- Adaptaciones curriculares: del diagnóstico a la BARRERA observable
--
-- POR QUÉ. El banco tenía 36 filas para todo el sistema —5 para dificultades de
-- aprendizaje, 5 para TEA, 4 para TDAH— y estaba organizado por etiqueta
-- diagnóstica. Con tan poco, el maestro copia la misma lista genérica para
-- todos, que es el primer error que señala la guía normativa 2026: «copiar una
-- lista genérica no responde a barreras reales ni permite evaluar eficacia».
--
-- La RM 0001/2026 (art. 5.I.b) obliga a incorporar las adaptaciones pertinentes
-- en el PDC cuando hay necesidades o potencialidades educativas, y los
-- Lineamientos de Educación Inclusiva 2023 (RM 1040/2022) piden que la
-- adaptación se decida por la interacción entre estudiante, tarea y contexto
-- —no por el diagnóstico—.
--
-- QUÉ CAMBIA:
--   · Cada adaptación guarda AHORA la barrera que elimina y el indicador con el
--     que se comprueba si funcionó. Sin esas dos cosas, una adaptación no se
--     puede evaluar y la guía la considera mal formulada.
--   · Las categorías pasan de 4 a 9, en el orden de la «regla de mínima
--     alteración»: primero lo que no toca el objetivo (acceso, organización,
--     metodología, tiempo, materiales, evaluación) y sólo al final lo que sí
--     (enriquecimiento, priorización, contenido).
--   · Entran los dos grupos que la norma nombra y el banco ignoraba:
--     vulnerabilidad o desventaja social (art. 38) y situaciones temporales.
--   · Las dificultades específicas (dislexia, discalculia, lenguaje, art. 35)
--     dejan de estar amontonadas en «Dificultad de aprendizaje» y usan
--     `subtipo`, igual que las discapacidades por tipo.

-- ── 1. Más categorías y más tipos ───────────────────────────────────────────
ALTER TABLE public.cat_adaptaciones DROP CONSTRAINT IF EXISTS cat_adaptaciones_categoria_check;
ALTER TABLE public.cat_adaptaciones ADD CONSTRAINT cat_adaptaciones_categoria_check
  CHECK (categoria = ANY (ARRAY[
    -- No tocan el objetivo ni el contenido: se agotan primero.
    'acceso', 'organizacion', 'metodologia', 'tiempo', 'materiales', 'evaluacion',
    -- Sí alteran el alcance: exigen justificación y seguimiento.
    'enriquecimiento', 'priorizacion', 'contenido']));

ALTER TABLE public.cat_adaptaciones DROP CONSTRAINT IF EXISTS cat_adaptaciones_tipo_nee_check;
ALTER TABLE public.cat_adaptaciones ADD CONSTRAINT cat_adaptaciones_tipo_nee_check
  CHECK (tipo_nee = ANY (ARRAY[
    'Discapacidad', 'Talento extraordinario', 'TDAH', 'TEA',
    'Dificultad de aprendizaje', 'Vulnerabilidad', 'Situación temporal', 'Otro']));

-- ── 2. Barrera e indicador: lo que convierte una lista en una adaptación ────
ALTER TABLE public.cat_adaptaciones
  ADD COLUMN IF NOT EXISTS barrera text DEFAULT '',
  ADD COLUMN IF NOT EXISTS indicador text DEFAULT '';

-- ── 3. El banco nuevo ───────────────────────────────────────────────────────
-- Redactado desde los ejemplos del §10 de la guía 2026, uno por barrera
-- concreta. `notas` los identifica para poder revisarlos o revertirlos.
INSERT INTO public.cat_adaptaciones
  (tipo_nee, subtipo, ambito, categoria, etiqueta, adaptacion, criterio, barrera, indicador, orden, notas)
SELECT * 
FROM (VALUES

-- ═══ Diseño Plural para los Aprendizajes: para TODO el grupo ═══════════════
-- Van primero porque la guía exige agotar el diseño común antes de
-- individualizar: previene barreras sin señalar a nadie.
('Otro','','general','metodologia','Explicación por tres vías',
 'La explicación se ofrece en tres formatos a la vez: oral, escrita en la pizarra y con un esquema o dibujo, para que cada estudiante entre por donde le resulte más claro.',
 'Todos comprenden la consigna antes de empezar la tarea.',
 'Una sola vía de explicación deja fuera a quien no la procesa.',
 'Nadie pide repetir la consigna más de una vez.',1,'Guía de adaptaciones 2026'),
('Otro','','general','metodologia','Respuesta a elección',
 'La misma tarea se puede entregar por escrito, en audio, con un dibujo o explicándola oralmente: se evalúa el aprendizaje, no el canal.',
 'Demuestra el aprendizaje por el canal que domina.',
 'Exigir un único formato de respuesta mide la forma, no el aprendizaje.',
 'Todos entregan evidencia, aunque sea en formatos distintos.',2,'Guía de adaptaciones 2026'),
('Otro','','general','organizacion','Consigna en pasos numerados',
 'Las instrucciones se dan numeradas y visibles durante toda la actividad, con verificación después del primer paso.',
 'Ejecuta la secuencia completa de la tarea.',
 'Instrucciones orales largas se pierden a la mitad.',
 'Completa los pasos sin volver a preguntar qué sigue.',3,'Guía de adaptaciones 2026'),
('Otro','','general','organizacion','Roles dentro del equipo',
 'En el trabajo en grupo cada integrante toma un rol (registrar, contar, verificar, explicar) para que todos participen desde su fortaleza.',
 'Participa activamente en la construcción colectiva.',
 'En los grupos siempre trabajan los mismos y el resto observa.',
 'Cada integrante aporta una parte identificable del producto.',4,'Guía de adaptaciones 2026'),
('Otro','','general','materiales','Material concreto disponible',
 'Se dispone de material manipulable y objetos reales del contexto para quien lo necesite, sin pedirlo ni justificarlo.',
 'Representa la idea con el apoyo que necesite.',
 'Lo abstracto sin soporte concreto excluye a quien aún no lo alcanza.',
 'Usa el material y luego resuelve sin él.',5,'Guía de adaptaciones 2026'),
('Otro','','general','tiempo','Ritmo con margen',
 'La actividad tiene una parte esencial y una de profundización, para que el ritmo distinto no deje a nadie sin terminar lo importante.',
 'Alcanza el aprendizaje esencial previsto.',
 'Un único ritmo deja incompleta la tarea de los más lentos.',
 'Todos terminan la parte esencial dentro de la clase.',6,'Guía de adaptaciones 2026'),

-- ═══ Discapacidad visual ═══════════════════════════════════════════════════
('Discapacidad','Discapacidad visual','significativa','acceso','Material en macrotipo o braille',
 'El material se entrega en el sistema de acceso del estudiante (braille, macrotipo o audio), preparado con anticipación a la clase.',
 'Accede al mismo contenido que el grupo.',
 'El material impreso estándar no es legible para el estudiante.',
 'Trabaja con el material desde el inicio de la clase, sin esperar apoyo.',10,'Guía de adaptaciones 2026'),
('Discapacidad','Discapacidad visual','significativa','acceso','Alto contraste y tipografía legible',
 'Fichas y pizarra con alto contraste, tipografía sin adornos, cuerpo grande y espaciado suficiente entre líneas.',
 'Lee la consigna de forma autónoma.',
 'El bajo contraste y la letra pequeña impiden leer la consigna.',
 'Lee sin acercarse en exceso ni pedir que se le lea.',11,'Guía de adaptaciones 2026'),
('Discapacidad','Discapacidad visual','significativa','metodologia','Verbalizar lo que se escribe',
 'Todo lo que se escribe en la pizarra o se señala en una imagen se dice en voz alta, describiendo gráficos y demostraciones.',
 'Sigue la explicación al mismo tiempo que el grupo.',
 'La información sólo visual no llega al estudiante.',
 'Responde preguntas sobre lo presentado en la pizarra.',12,'Guía de adaptaciones 2026'),
('Discapacidad','Discapacidad visual','significativa','materiales','Modelos táctiles y objetos reales',
 'Los conceptos se acompañan de objetos reales, maquetas o material en alto y bajo relieve para explorar con las manos.',
 'Comprende la forma, la relación o el proceso estudiado.',
 'Los diagramas planos no transmiten la información al tacto.',
 'Explica el concepto a partir del modelo explorado.',13,'Guía de adaptaciones 2026'),
('Discapacidad','Discapacidad visual','significativa','acceso','Tecnología tiflotécnica permitida',
 'Se permite y prevé el uso de lector de pantalla, grabadora o regleta, con los archivos en formatos compatibles.',
 'Produce y consulta información de forma autónoma.',
 'Los archivos en imagen no los lee el lector de pantalla.',
 'Entrega el trabajo usando su propia tecnología de apoyo.',14,'Guía de adaptaciones 2026'),
('Discapacidad','Discapacidad visual','significativa','evaluacion','Evaluación por canal accesible',
 'La prueba se toma en su sistema de acceso (oral, braille, macrotipo o digital), con el mismo contenido y criterios que la del grupo.',
 'Se evalúa el mismo aprendizaje que al resto del curso.',
 'El formato de la prueba mide la visión y no el aprendizaje.',
 'Obtiene resultados comparables con el criterio común.',15,'Guía de adaptaciones 2026'),

-- ═══ Discapacidad auditiva ═════════════════════════════════════════════════
('Discapacidad','Discapacidad auditiva','significativa','acceso','Lengua de Señas Boliviana',
 'La clase cuenta con intérprete de LSB o con la maestra de apoyo, y el estudiante se ubica con línea visual clara hacia quien explica.',
 'Accede a la explicación completa.',
 'La explicación hablada no llega al estudiante.',
 'Responde y pregunta durante la clase, no sólo al final.',20,'Guía de adaptaciones 2026'),
('Discapacidad','Discapacidad auditiva','significativa','organizacion','Vocabulario por anticipado',
 'Los términos y conceptos clave se entregan por escrito antes de la clase, para que lleguen conocidos.',
 'Sigue la clase con el vocabulario del área.',
 'Aprender el término y el concepto a la vez duplica la carga.',
 'Usa correctamente los términos nuevos en la actividad.',21,'Guía de adaptaciones 2026'),
('Discapacidad','Discapacidad auditiva','significativa','organizacion','Turnos visibles de palabra',
 'Se habla de uno en uno y se señala quién tiene la palabra, para que el estudiante pueda seguir la conversación.',
 'Participa en el diálogo de valoración.',
 'Varias voces a la vez hacen imposible seguir el intercambio.',
 'Interviene en el momento correspondiente del diálogo.',22,'Guía de adaptaciones 2026'),
('Discapacidad','Discapacidad auditiva','significativa','materiales','Consignas escritas y apoyo visual',
 'Toda instrucción oral se acompaña de su versión escrita en la pizarra o en ficha, con esquemas e imágenes de apoyo.',
 'Ejecuta la tarea solicitada.',
 'La consigna sólo oral se pierde por completo.',
 'Empieza la tarea correcta sin necesidad de repetición.',23,'Guía de adaptaciones 2026'),
('Discapacidad','Discapacidad auditiva','significativa','evaluacion','Prueba con enunciado visual',
 'El enunciado de la evaluación se entrega por escrito con apoyo gráfico y se aclaran las dudas por seña o por escrito.',
 'Demuestra el aprendizaje sin barrera comunicativa.',
 'La consigna hablada durante la prueba no llega.',
 'Resuelve lo pedido sin errores por mala comprensión del enunciado.',24,'Guía de adaptaciones 2026'),

-- ═══ Discapacidad física o motora ══════════════════════════════════════════
('Discapacidad','Discapacidad física o motora','significativa','acceso','Aula y materiales alcanzables',
 'Ruta, mesa y materiales se disponen de modo que el estudiante llegue a ellos por sí mismo, con espacio para desplazarse.',
 'Participa en la actividad con autonomía.',
 'El mobiliario y la ubicación impiden alcanzar el material.',
 'Toma y devuelve los materiales sin ayuda de terceros.',30,'Guía de adaptaciones 2026'),
('Discapacidad','Discapacidad física o motora','significativa','acceso','Alternativa a la escritura manual',
 'Se admite teclado, dictado por voz, pulsador o un compañero que transcriba lo que el estudiante dicta.',
 'Registra sus ideas y su procedimiento.',
 'Copiar grandes cantidades a mano agota o resulta imposible.',
 'Entrega el mismo contenido por la vía que le resulta viable.',31,'Guía de adaptaciones 2026'),
('Discapacidad','Discapacidad física o motora','significativa','tiempo','Tiempo y pausas por fatiga',
 'Se prevé tiempo adicional y pausas pactadas, y se reduce la copia repetitiva sin reducir el contenido.',
 'Completa la tarea sin que la fatiga determine el resultado.',
 'La fatiga motora corta la tarea antes de terminarla.',
 'Termina la actividad usando las pausas previstas.',32,'Guía de adaptaciones 2026'),
('Discapacidad','Discapacidad física o motora','significativa','organizacion','Rol equivalente en la práctica',
 'En las actividades prácticas asume un rol académicamente equivalente (dirigir, verificar, registrar, explicar) en lugar de quedar fuera.',
 'Participa del trabajo práctico con el mismo propósito.',
 'La manipulación fina lo deja al margen de la actividad.',
 'Aporta al producto del grupo desde su rol.',33,'Guía de adaptaciones 2026'),

-- ═══ Discapacidad intelectual ══════════════════════════════════════════════
('Discapacidad','Discapacidad intelectual','significativa','metodologia','Modelado y práctica guiada',
 'La maestra ejecuta primero la tarea paso a paso, luego la hacen juntos y por último el estudiante solo, con el modelo a la vista.',
 'Ejecuta el procedimiento enseñado.',
 'La instrucción verbal sin demostración no basta para iniciar la tarea.',
 'Realiza la tarea solo después de dos prácticas guiadas.',40,'Guía de adaptaciones 2026'),
('Discapacidad','Discapacidad intelectual','significativa','organizacion','Instrucciones breves y secuenciadas',
 'Una instrucción por vez, concreta y en el orden de ejecución, comprobando la anterior antes de dar la siguiente.',
 'Sigue la secuencia completa de la actividad.',
 'Las consignas encadenadas se pierden después del primer paso.',
 'Ejecuta los pasos con una sola señal de apoyo.',41,'Guía de adaptaciones 2026'),
('Discapacidad','Discapacidad intelectual','significativa','materiales','Ejemplos de la vida diaria',
 'El contenido se trabaja con objetos, situaciones y ejemplos de la casa, el mercado o la comunidad del estudiante.',
 'Aplica el aprendizaje a una situación real.',
 'Lo abstracto sin referente cotidiano no se retiene.',
 'Resuelve una situación equivalente fuera del ejemplo enseñado.',42,'Guía de adaptaciones 2026'),
('Discapacidad','Discapacidad intelectual','significativa','evaluacion','Evaluación en situación funcional',
 'Se evalúa en una situación de uso real del aprendizaje (comprar, medir, organizar) en lugar de con una prueba escrita descontextualizada.',
 'Demuestra el aprendizaje en una situación de vida.',
 'La prueba escrita mide lectura y no el aprendizaje logrado.',
 'Resuelve la situación funcional con el apoyo previsto.',43,'Guía de adaptaciones 2026'),
('Discapacidad','Discapacidad intelectual','significativa','priorizacion','Priorizar aprendizajes funcionales',
 'Se priorizan los contenidos con mayor valor funcional y se gradúa su dificultad, manteniendo la variedad conceptual del área. Requiere respaldo del informe pedagógico y coordinación con el CEE.',
 'Alcanza los aprendizajes priorizados y su transferencia.',
 'El alcance completo del trimestre no es abordable en el tiempo disponible.',
 'Logra los contenidos priorizados y los aplica en otra tarea.',44,'Guía de adaptaciones 2026'),

-- ═══ TEA ═══════════════════════════════════════════════════════════════════
('TEA','','significativa','organizacion','Agenda visual de la clase',
 'La secuencia de la clase queda a la vista con imágenes o palabras, y los cambios se anticipan antes de que ocurran.',
 'Participa en cada momento de la clase.',
 'Lo imprevisible genera ansiedad y bloquea la participación.',
 'Transita entre actividades sin necesidad de mediación.',50,'Guía de adaptaciones 2026'),
('TEA','','significativa','metodologia','Consignas explícitas y literales',
 'Las instrucciones se dan de forma directa y sin lenguaje figurado, indicando exactamente qué hacer, con qué y hasta dónde.',
 'Ejecuta lo solicitado.',
 'Las consignas ambiguas o figuradas se interpretan literalmente.',
 'Entrega lo pedido sin desviarse de la consigna.',51,'Guía de adaptaciones 2026'),
('TEA','','significativa','organizacion','Inicio y final visibles',
 'La tarea se divide en partes con un inicio y un final marcados (bandeja de terminado, casillas para tachar), para saber cuándo acaba.',
 'Completa la tarea hasta el final.',
 'Sin un final definido la tarea no se cierra.',
 'Marca la tarea como terminada sin preguntar si ya acabó.',52,'Guía de adaptaciones 2026'),
('TEA','','significativa','acceso','Regulación sensorial',
 'Se reduce el ruido y la luz intensa y se acuerda un espacio o una pausa de regulación, sin carácter de castigo.',
 'Permanece y participa en la actividad.',
 'La sobrecarga sensorial obliga a salir del aula.',
 'Usa la pausa acordada y regresa a la actividad.',53,'Guía de adaptaciones 2026'),
('TEA','','significativa','metodologia','Interés propio como puerta de entrada',
 'El contenido se presenta enlazado con un interés profundo del estudiante, como vía de implicación y no como premio.',
 'Se implica en el contenido del área.',
 'El contenido no conecta con nada que le resulte significativo.',
 'Inicia la actividad por su cuenta cuando se enlaza a su interés.',54,'Guía de adaptaciones 2026'),
('TEA','','significativa','evaluacion','Alternativa a la exposición improvisada',
 'La exposición oral ante el curso puede sustituirse por una grabación, una presentación a la maestra o un producto escrito, cuando lo evaluado no es la oratoria.',
 'Demuestra el dominio del contenido.',
 'La exigencia social de exponer impide mostrar lo aprendido.',
 'Presenta el contenido completo por la vía elegida.',55,'Guía de adaptaciones 2026'),

-- ═══ Dislexia (dificultad específica, art. 35) ═════════════════════════════
('Dificultad de aprendizaje','Dislexia','significativa','acceso','Texto legible y de extensión medida',
 'Los textos se entregan con tipografía clara, buen espaciado y en fragmentos manejables, evitando bloques largos sin cortes.',
 'Accede al contenido del texto.',
 'El texto denso y apretado impide sostener la lectura.',
 'Termina la lectura del fragmento en el tiempo de la clase.',60,'Guía de adaptaciones 2026'),
('Dificultad de aprendizaje','Dislexia','significativa','acceso','Lectura acompañada o en audio',
 'Cuando lo evaluado es el contenido y no la decodificación, el texto se ofrece en audio o con lectura acompañada.',
 'Comprende y usa la información del texto.',
 'La decodificación consume el esfuerzo y la comprensión se pierde.',
 'Responde correctamente sobre el contenido escuchado.',61,'Guía de adaptaciones 2026'),
('Dificultad de aprendizaje','Dislexia','significativa','evaluacion','No penalizar dos veces la misma dificultad',
 'La ortografía no descuenta en las áreas donde no es el objeto de evaluación; se valora el contenido y se trabaja la escritura aparte.',
 'La calificación refleja el aprendizaje del área.',
 'Los errores de escritura bajan la nota en todas las áreas a la vez.',
 'La nota del área se corresponde con lo que sabe del contenido.',62,'Guía de adaptaciones 2026'),
('Dificultad de aprendizaje','Dislexia','significativa','tiempo','Tiempo adicional razonable',
 'Se otorga tiempo adicional en lectura y escritura, o se reduce la cantidad de ítems conservando todos los tipos de razonamiento.',
 'Completa la evaluación prevista.',
 'El tiempo estándar no alcanza para leer y responder.',
 'Termina la prueba dentro del tiempo ampliado.',63,'Guía de adaptaciones 2026'),
('Dificultad de aprendizaje','Dislexia','significativa','metodologia','Enseñanza explícita de lectura y escritura',
 'Además de la adaptación, se enseña de forma explícita y sistemática la relación entre sonidos y letras, con práctica breve y diaria.',
 'Progresa en precisión lectora.',
 'La adaptación sola no enseña a leer mejor.',
 'Mejora la lectura de palabras en registros sucesivos.',64,'Guía de adaptaciones 2026'),

-- ═══ Discalculia ═══════════════════════════════════════════════════════════
('Dificultad de aprendizaje','Discalculia','significativa','materiales','Recta numérica y material concreto',
 'Se trabaja con regletas, agrupadores, recta numérica y tablas de apoyo permanentes durante la actividad.',
 'Representa y opera con las cantidades.',
 'El número sin soporte concreto no representa cantidad para el estudiante.',
 'Representa la operación con material y luego la escribe.',70,'Guía de adaptaciones 2026'),
('Dificultad de aprendizaje','Discalculia','significativa','metodologia','Separar comprensión y cálculo',
 'Primero se trabaja qué pide el problema y qué operación corresponde; el cálculo se resuelve después, con apoyo si hace falta.',
 'Elige la operación pertinente al problema.',
 'El error de cálculo esconde que sí comprendió el problema.',
 'Identifica la operación correcta aun cuando el cálculo falle.',71,'Guía de adaptaciones 2026'),
('Dificultad de aprendizaje','Discalculia','significativa','evaluacion','Calculadora cuando el cálculo no es el objetivo',
 'Se permite calculadora o tabla en las tareas donde lo evaluado es el razonamiento y no la operación básica.',
 'Demuestra el razonamiento matemático previsto.',
 'El cálculo básico bloquea la resolución del problema.',
 'Resuelve problemas de varios pasos con la herramienta permitida.',72,'Guía de adaptaciones 2026'),
('Dificultad de aprendizaje','Discalculia','significativa','tiempo','Menos repetición, misma variedad',
 'Se reduce la cantidad de ejercicios iguales conservando todos los tipos de razonamiento del contenido.',
 'Domina cada tipo de situación trabajada.',
 'La repetición extensa agota antes de llegar a los ejercicios distintos.',
 'Resuelve al menos una situación de cada tipo previsto.',73,'Guía de adaptaciones 2026'),

-- ═══ Dificultades del lenguaje ═════════════════════════════════════════════
('Dificultad de aprendizaje','Dificultad del lenguaje','significativa','acceso','Apoyo visual a la instrucción',
 'Las instrucciones se acompañan de imágenes, gestos o demostración, y se comprueba la comprensión pidiendo que muestre qué hará.',
 'Comprende lo que debe hacer.',
 'La instrucción sólo verbal no se procesa completa.',
 'Inicia la tarea correcta tras la primera instrucción.',80,'Guía de adaptaciones 2026'),
('Dificultad de aprendizaje','Dificultad del lenguaje','significativa','tiempo','Tiempo de procesamiento y respuesta',
 'Se espera sin interrumpir ni completar las frases, dando tiempo para organizar y emitir la respuesta.',
 'Expresa su respuesta con sus propias palabras.',
 'La prisa del turno hace que abandone la intervención.',
 'Completa su intervención sin que otro la termine por él.',81,'Guía de adaptaciones 2026'),
('Dificultad de aprendizaje','Dificultad del lenguaje','significativa','evaluacion','Valorar contenido aparte de la forma',
 'En las áreas distintas de Comunicación se valora la idea expresada y no la corrección gramatical o la fluidez.',
 'La calificación refleja lo que sabe del contenido.',
 'La forma del lenguaje esconde el dominio del contenido.',
 'Su nota del área coincide con lo demostrado oralmente o por otro canal.',82,'Guía de adaptaciones 2026'),
('Dificultad de aprendizaje','Dificultad del lenguaje','significativa','acceso','Señalar, elegir o usar imágenes',
 'Se admite responder señalando, eligiendo entre opciones, con tarjetas o con un sistema aumentativo de comunicación.',
 'Comunica su respuesta.',
 'La exigencia de respuesta hablada deja al estudiante sin voz.',
 'Responde por su sistema en todos los momentos de la clase.',83,'Guía de adaptaciones 2026'),

-- ═══ TDAH ══════════════════════════════════════════════════════════════════
('TDAH','','significativa','organizacion','Tarea fragmentada con control',
 'La actividad se divide en tramos cortos con una comprobación al final de cada uno, en vez de una tarea larga sin cortes.',
 'Completa la actividad prevista.',
 'La tarea larga se abandona a la mitad.',
 'Termina los tramos con una sola indicación de retomar.',90,'Guía de adaptaciones 2026'),
('TDAH','','significativa','acceso','Ubicación con menos estímulos',
 'Se ubica al estudiante lejos de puertas y ventanas y cerca de la maestra, con la mesa despejada de lo que no usa.',
 'Sostiene la atención en la tarea.',
 'El movimiento y el ruido del entorno interrumpen constantemente.',
 'Sostiene la tarea sin interrupciones externas por tramos completos.',91,'Guía de adaptaciones 2026'),
('TDAH','','significativa','organizacion','Movimiento con propósito',
 'Se prevén tareas que impliquen levantarse con un fin (repartir material, escribir en la pizarra) en lugar de exigir quietud prolongada.',
 'Participa durante toda la clase.',
 'Permanecer sentado una hora seguida es insostenible.',
 'Regresa a la tarea después de cada desplazamiento previsto.',92,'Guía de adaptaciones 2026'),
('TDAH','','significativa','evaluacion','Prueba en dos bloques',
 'La evaluación se toma en dos partes con una pausa entre ellas, o con tiempo adicional.',
 'Demuestra todo lo que sabe.',
 'La atención decae antes de terminar la prueba y las últimas respuestas quedan vacías.',
 'Responde la prueba completa, no sólo la primera mitad.',93,'Guía de adaptaciones 2026'),

-- ═══ Talento extraordinario (potencialidad, no dificultad) ═════════════════
('Talento extraordinario','','significativa','enriquecimiento','Problema abierto con varias soluciones',
 'Se propone un problema del mismo contenido con más de una solución posible, pidiendo comparar cuál es más eficiente y por qué.',
 'Modela, argumenta y justifica su elección.',
 'Repetir ejercicios ya dominados no genera aprendizaje nuevo.',
 'Compara al menos dos estrategias y defiende una con razones.',100,'Guía de adaptaciones 2026'),
('Talento extraordinario','','significativa','enriquecimiento','Compactación de lo ya dominado',
 'Se comprueba con evidencia lo que ya domina y ese tiempo se destina a profundizar o investigar, en lugar de repetirlo.',
 'Avanza en profundidad sobre el mismo contenido.',
 'Volver sobre lo dominado desmotiva y desperdicia el tiempo de clase.',
 'Presenta un producto de profundización en el mismo periodo.',101,'Guía de adaptaciones 2026'),
('Talento extraordinario','','significativa','enriquecimiento','Investigación con producto real',
 'Se acuerda una investigación breve sobre una pregunta propia del estudiante, con un producto que se comparte con la comunidad educativa.',
 'Investiga, concluye y comunica sus resultados.',
 'La tarea estándar no ofrece reto ni autonomía.',
 'Entrega la investigación y la expone al grupo.',102,'Guía de adaptaciones 2026'),
('Talento extraordinario','','significativa','organizacion','Agrupamiento flexible por dominio',
 'Se forman grupos por nivel de dominio para una parte de la clase, de modo que trabaje con pares de su ritmo sin salir del aula.',
 'Trabaja con exigencia acorde a su dominio.',
 'El grupo heterogéneo fijo lo relega al papel de ayudante permanente.',
 'Produce con el grupo de dominio y regresa al trabajo común.',103,'Guía de adaptaciones 2026'),
('Talento extraordinario','','significativa','metodologia','Mentoría o tutoría entre pares',
 'Explica a compañeros como estrategia de profundización, sin que sustituya su propio avance ni ocupe toda la clase.',
 'Consolida el contenido explicándolo.',
 'Terminar antes deja tiempo muerto sin propósito.',
 'Explica el procedimiento y además avanza en su propio reto.',104,'Guía de adaptaciones 2026'),

-- ═══ Vulnerabilidad o desventaja social (art. 38) ══════════════════════════
('Vulnerabilidad','','significativa','organizacion','Flexibilidad de horario y calendario',
 'Se acuerdan horarios y fechas de entrega compatibles con el trabajo o la movilidad familiar del estudiante, con registro del acuerdo.',
 'Cumple con los aprendizajes previstos del periodo.',
 'El horario fijo choca con la jornada laboral o los traslados.',
 'Entrega las evidencias acordadas en las fechas pactadas.',110,'Guía de adaptaciones 2026'),
('Vulnerabilidad','','significativa','priorizacion','Aprendizajes esenciales priorizados',
 'Se identifican los aprendizajes imprescindibles del periodo y se concentran en ellos las tareas cuando la asistencia es irregular.',
 'Logra los aprendizajes imprescindibles del periodo.',
 'La inasistencia intermitente impide cubrir todo el contenido.',
 'Demuestra los aprendizajes priorizados al reincorporarse.',111,'Guía de adaptaciones 2026'),
('Vulnerabilidad','','significativa','evaluacion','Varias oportunidades de evidencia',
 'Se ofrecen distintos momentos y formatos para presentar la evidencia, sin acumularlo todo en una fecha única.',
 'Demuestra su aprendizaje aunque falte algún día.',
 'Una sola fecha de entrega excluye a quien ese día no puede asistir.',
 'Presenta la evidencia en alguna de las oportunidades previstas.',112,'Guía de adaptaciones 2026'),
('Vulnerabilidad','','significativa','metodologia','Material para trabajar fuera del aula',
 'Se entrega el material necesario para avanzar fuera del aula, con instrucciones autoexplicativas que no dependan de la clase.',
 'Avanza en los contenidos durante la ausencia.',
 'Perder la clase equivale a perder el contenido completo.',
 'Regresa con la tarea avanzada y se reincorpora al ritmo del grupo.',113,'Guía de adaptaciones 2026'),

-- ═══ Situaciones temporales ════════════════════════════════════════════════
('Situación temporal','','significativa','organizacion','Plan de reincorporación',
 'Tras una ausencia larga por salud, embarazo o duelo, se acuerda un plan escalonado de reincorporación que evita la acumulación de tareas atrasadas.',
 'Retoma los aprendizajes del periodo.',
 'La carga acumulada al regresar hace abandonar de nuevo.',
 'Se reincorpora al ritmo del grupo en el plazo acordado.',120,'Guía de adaptaciones 2026'),
('Situación temporal','','significativa','tiempo','Ampliación de plazos por salud',
 'Se amplían los plazos de entrega mientras dure la condición temporal, con fecha de revisión del acuerdo.',
 'Cumple con las evidencias del periodo.',
 'La condición de salud impide cumplir los plazos ordinarios.',
 'Entrega dentro del plazo ampliado y se revisa el acuerdo en la fecha fijada.',121,'Guía de adaptaciones 2026'),
('Situación temporal','','significativa','acceso','Continuidad a distancia',
 'Se habilita el seguimiento a distancia (material enviado, consultas por mensaje) durante la hospitalización o el reposo.',
 'Mantiene el vínculo con el proceso educativo.',
 'La ausencia física corta todo contacto con la clase.',
 'Participa en al menos una actividad semanal durante la ausencia.',122,'Guía de adaptaciones 2026')

) AS v(tipo_nee, subtipo, ambito, categoria, etiqueta, adaptacion, criterio, barrera, indicador, orden, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_adaptaciones a
   WHERE a.tipo_nee = v.tipo_nee
     AND COALESCE(a.subtipo,'') = v.subtipo
     AND a.etiqueta = v.etiqueta
);
