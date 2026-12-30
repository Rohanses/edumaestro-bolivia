/**
 * «¿Para qué me sirve?» de Matemática de Secundaria (1.° a 6.°), por tema.
 *
 * Cada tema trae, escritos de antemano (sin IA, como los bancos de preguntas):
 * - `situacion`: dónde aparece en la vida real de Bolivia;
 * - `oficios`: trabajos y carreras que lo usan;
 * - `reto`: una pregunta para abrir la clase, con su respuesta para el maestro;
 * - `yAMi`: lo que el estudiante escribe en 5 minutos al cerrar el tema.
 *
 * Por qué así (plan «¿Para qué me sirve?», 29-12-2026): abrir con un problema
 * real viene de la Matemática Realista y de la resolución estructurada de
 * Japón, y encaja con la Práctica del MESCP. La escritura del propio
 * estudiante es la parte con mejor evidencia (Hulleman y Harackiewicz): decirle
 * «esto te va a servir» a quien tiene poca confianza puede bajarle el interés,
 * que lo escriba él mismo no.
 *
 * Un tema se reconoce por las palabras del título del contenido (sin tildes ni
 * mayúsculas), igual que en los bancos de preguntas: el catálogo tiene, para
 * el mismo tema, el enunciado oficial y una paráfrasis. La lista va de lo más
 * específico a lo más general, y gana el PRIMER tema que casa: «Progresiones
 * geométricas e interés compuesto» es interés compuesto antes que sucesión, y
 * «Círculo trigonométrico» es trigonometría antes que círculo.
 *
 * Los montos son de ejemplo, no tarifas oficiales.
 */

export const SENTIDO_MATEMATICA_SECUNDARIA = [
  // ── Cálculo (5.° y 6.°) ────────────────────────────────────────────────
  {
    id: 'derivadas',
    fuertes: [
      /deriva(da|cion)/,
      /razon de cambio/,
      /la optimizacion y las aplicaciones/,
      /recta tangente y recta normal/,
    ],
    situacion:
      'El velocímetro de un minibús muestra una derivada: cuánto cambia la distancia en cada instante. En una panadería o una fábrica, la derivada dice cuánto sube el costo por cada unidad más que se produce.',
    oficios: [
      'ingeniero industrial',
      'economista',
      'ingeniero mecánico',
      'médico que dosifica medicamentos',
    ],
    reto: 'Un minibús arranca y su distancia recorrida es d = t² metros (t en segundos). ¿Qué velocidad lleva justo a los 5 segundos? (Respuesta: la derivada de t² es 2t, o sea 10 m/s, unos 36 km/h.)',
    yAMi: '¿Qué cosa de tu vida cambia rápido y qué cosa cambia lento? ¿Cómo medirías qué tan rápido cambia?',
  },
  {
    id: 'integrales',
    fuertes: [/\bla integral\b/, /\bintegrales\b/, /integracion/],
    situacion:
      'Para saber cuánta tierra tiene un terreno con un borde curvo, como la orilla de un río, o cuánta agua entra en un tanque que se llena a ritmo variable, se suma área bajo una curva: eso es integrar.',
    oficios: ['topógrafo', 'ingeniero civil', 'ingeniero hidráulico', 'arquitecto'],
    reto: 'Un auto va a 20 m/s durante 10 segundos. Dibuja la gráfica velocidad-tiempo. ¿Qué representa el área del rectángulo? (Respuesta: la distancia recorrida, 200 m.)',
    yAMi: '¿Qué cantidad de tu casa se va juntando poco a poco (agua, ahorro, luz)? ¿Cómo calcularías el total?',
  },
  // ── Finanzas ───────────────────────────────────────────────────────────
  {
    id: 'interes-compuesto',
    fuertes: [
      /interes compuesto/,
      /valor del dinero/,
      /creditos, inversiones/,
      /crecimiento y las finanzas/,
    ],
    situacion:
      'Con interés compuesto la deuda crece también sobre el interés ya sumado. Bs 1.000 al 2 % mensual llegan a unos Bs 1.268 en 12 meses, no a Bs 1.240.',
    oficios: [
      'asesor de créditos',
      'comerciante',
      'contador',
      'productor que se presta para la semilla',
    ],
    reto: 'Don Pedro se presta Bs 1.000 al 2 % mensual y paga todo al año. ¿Paga Bs 1.240 o más? ¿Por qué? (Respuesta: más, unos Bs 1.268, porque cada mes el 2 % se calcula sobre la deuda ya aumentada.)',
    yAMi: '¿Qué te gustaría comprar ahorrando? ¿Cuánto tiempo te tomaría y qué pasaría si lo compras a crédito?',
  },
  {
    id: 'interes-simple',
    fuertes: [
      /interes simple/,
      /tasa de interes/,
      /interes y tasa/,
      /financier/,
      /descuentos a interes/,
    ],
    situacion:
      'Los microcréditos, las tiendas que venden a cuotas y las cooperativas cobran o pagan interés. Saber calcularlo es saber cuánto cuesta de verdad lo que se compra a plazos.',
    oficios: ['asesor de créditos', 'cajero de cooperativa', 'contador', 'comerciante'],
    reto: 'Una tienda vende un celular de Bs 2.000 a 6 cuotas, con 1,5 % de interés simple mensual. ¿Cuánto se paga en total? (Respuesta: interés 2.000 × 0,015 × 6 = Bs 180; total Bs 2.180.)',
    yAMi: '¿Alguien de tu familia compró algo a cuotas? Escribe cómo averiguarías cuánto pagó de más.',
  },
  {
    id: 'porcentaje',
    fuertes: [/porcentaje/, /descuentos, recargos/],
    situacion:
      'Las rebajas de la feria, el 13 % de IVA de la factura y el aumento del pasaje se dicen en porcentaje. Quien sabe calcularlo no se deja engañar con las ofertas.',
    oficios: ['comerciante', 'contador', 'cajero', 'periodista que informa precios'],
    reto: 'Una chamarra de Bs 240 tiene 25 % de descuento. Una semana después le suben 25 % al nuevo precio. ¿Vuelve a costar Bs 240? (Respuesta: no; 240 × 0,75 = 180 y 180 × 1,25 = Bs 225.)',
    yAMi: 'Busca una oferta con porcentaje (en una tienda, un afiche o el celular) y explica si de verdad conviene.',
  },

  // ── Sucesiones y límites ───────────────────────────────────────────────
  {
    id: 'sucesiones',
    fuertes: [
      /progresion/,
      /sucesion/,
      /sumatoria/,
      /fibonacci/,
      /\bseries?\b/,
      /interpolacion de medios/,
    ],
    situacion:
      'El ahorro que crece igual cada semana, las filas de asientos de un coliseo que aumentan de a dos, o las cuotas de un pasanaku forman sucesiones: con una fórmula se sabe el total sin sumar uno por uno.',
    oficios: ['contador', 'comerciante', 'programador', 'arquitecto de graderías y coliseos'],
    reto: 'Ana ahorra Bs 10 la primera semana y cada semana pone Bs 5 más que la anterior. ¿Cuánto junta en 10 semanas? (Respuesta: de Bs 10 a Bs 55, en total Bs 325.)',
    yAMi: '¿Qué cosa de tu vida se repite aumentando siempre lo mismo? Escribe sus primeros cinco términos.',
  },
  {
    id: 'limites',
    fuertes: [/limite/, /continuidad/, /asintota/],
    situacion:
      'Cuando un medicamento se elimina del cuerpo, cada hora queda una parte de lo que había: la cantidad se acerca a cero sin llegar nunca. Los límites describen hacia dónde va algo que cambia sin parar.',
    oficios: ['médico', 'químico farmacéutico', 'ingeniero', 'economista'],
    reto: 'Si cada día caminas la mitad de lo que te falta para llegar a la puerta, ¿llegas algún día? ¿A qué te acercas? (Respuesta: nunca llegas exactamente, pero la distancia que falta tiende a 0.)',
    yAMi: 'Piensa en algo que se acerca a un valor sin alcanzarlo (una vela que se apaga, el agua caliente que se enfría). Explícalo con tus palabras.',
  },

  // ── Trigonometría ──────────────────────────────────────────────────────
  {
    id: 'oblicuangulos',
    fuertes: [
      /oblicuangul/,
      /ley de (los )?senos/,
      /ley de (los )?cosenos/,
      /teorema de(l)? (seno|coseno)/,
      /area de un triangulo cualquiera/,
    ],
    situacion:
      'Los terrenos casi nunca son rectángulos. El topógrafo mide dos lados y el ángulo entre ellos, y con la ley de cosenos calcula el tercero sin caminarlo; así se mide también la distancia entre dos cerros.',
    oficios: ['topógrafo', 'ingeniero civil', 'agrimensor del catastro municipal', 'piloto'],
    reto: 'Dos lados de un terreno miden 30 m y 40 m y forman un ángulo de 60°. ¿Cuánto alambre hace falta para el tercer lado? (Respuesta: c² = 900 + 1.600 - 2·30·40·0,5 = 1.300; unos 36 m.)',
    yAMi: '¿Qué distancia de tu comunidad no se puede medir caminando en línea recta? ¿Qué medirías para calcularla?',
  },
  {
    id: 'medida-angulos',
    fuertes: [
      /radian/,
      /sexagesimal/,
      /medida angular/,
      /medicion angular/,
      /angulo trigonometrico/,
      /longitud de arco/,
      /sector circular/,
      /conversion de un sistema/,
    ],
    situacion:
      'Las ruedas, los engranajes y las aspas de un molino giran: medir el ángulo en radianes dice cuánto avanza el borde. Por eso las máquinas y las calculadoras científicas trabajan en radianes.',
    oficios: ['mecánico', 'tornero', 'ingeniero mecánico', 'técnico en energía eólica'],
    reto: 'La rueda de una bicicleta tiene 30 cm de radio. ¿Cuánto avanza la bici en una vuelta completa? ¿Y en media vuelta? (Respuesta: 2 · 3,14 · 30, unos 188 cm; media vuelta, unos 94 cm.)',
    yAMi: 'Nombra tres cosas de tu casa o tu calle que giran. ¿Para qué sirve saber cuánto giran?',
  },
  {
    id: 'funciones-trigonometricas',
    fuertes: [
      /funciones trigonometricas/,
      /trigonometricos periodic/,
      /fenomenos periodicos/,
      /propiedades periodicas/,
      /amplitud/,
      /circulo trigonometrico/,
      /lineas trigonometricas/,
      /funciones de cualquier angulo/,
    ],
    situacion:
      'La corriente eléctrica de las casas en Bolivia es de 50 Hz: sube y baja como una onda seno 50 veces por segundo. También son periódicas las horas de luz a lo largo del año y el sonido de una zampoña.',
    oficios: [
      'electricista',
      'técnico de sonido',
      'ingeniero electrónico',
      'músico que afina instrumentos',
    ],
    reto: 'La corriente de casa da 50 ciclos completos por segundo. ¿Cuántos ciclos da en un minuto? (Respuesta: 50 × 60 = 3.000.)',
    yAMi: '¿Qué cosa de tu vida se repite cada cierto tiempo (el día, la semana, la cosecha)? Dibuja cómo sería su gráfica.',
  },
  {
    id: 'identidades-trigonometricas',
    fuertes: [
      /identidad(es)? trigonometric/,
      /ecuacion(es)? trigonometric/,
      /angulos? (doble|mitad)/,
      /angulos dobles/,
      /suma y diferencia de dos/,
      /suma a producto/,
      /expresiones trigonometricas/,
      /identidades de/,
      /raices de una ecuacion trigonometrica/,
    ],
    situacion:
      'Los programas del GPS, de los juegos y de la música transforman fórmulas trigonométricas largas en otras más cortas para que el celular calcule más rápido. Las identidades son esas transformaciones.',
    oficios: [
      'programador',
      'ingeniero de telecomunicaciones',
      'diseñador de videojuegos',
      'físico',
    ],
    reto: 'Con la calculadora, halla sen²(30°) + cos²(30°). Luego prueba con 47° y con 115°. ¿Qué notas? ¿Por qué pasa? (Respuesta: siempre da 1, por el teorema de Pitágoras en el círculo de radio 1.)',
    yAMi: 'Escribe una situación en que convenga cambiar una cuenta larga por otra corta que da lo mismo.',
  },
  {
    id: 'trigonometria-rectangulos',
    fuertes: [
      /razones trigonometricas/,
      /triangulos? rectangulos?/,
      /alturas y distancias/,
      /distancias inaccesibles/,
      /trigonometria/,
      /angulos notables/,
    ],
    situacion:
      'Con la sombra o con un ángulo medido desde el suelo se calcula la altura de una antena, un edificio o una torre de Mi Teleférico sin subir. La rampa de una silla de ruedas también se diseña con un ángulo.',
    oficios: [
      'topógrafo',
      'albañil y maestro de obra',
      'ingeniero civil',
      'técnico de antenas de telefonía',
    ],
    reto: 'Desde 20 m de la base de una antena ves su punta con un ángulo de 60°. ¿Qué altura tiene? (Respuesta: 20 · tan 60°, unos 34,6 m.)',
    yAMi: '¿Qué altura de tu barrio te gustaría medir sin subirte? Explica qué medirías y cómo.',
  },

  // ── Geometría analítica ────────────────────────────────────────────────
  {
    id: 'circunferencia-analitica',
    fuertes: [
      /ecuaciones de la circunferencia/,
      /circunferencia que pasa/,
      /circunferencia por tres puntos/,
      /tangente a una circunferencia/,
      /eje radi/,
      /familia de circunferencias/,
      /definicion de circunferencia/,
      /la circunferencia:/,
      /geometria analitica: la circunferencia/,
    ],
    situacion:
      'Una antena de radio comunitaria o de celular llega hasta cierta distancia: su cobertura es un círculo. Con la ecuación de la circunferencia se sabe si una casa queda dentro o fuera.',
    oficios: [
      'ingeniero de telecomunicaciones',
      'técnico de radio',
      'agrónomo que ubica aspersores',
      'urbanista',
    ],
    reto: 'Una radio comunitaria está en (0, 0) y llega a 5 km. ¿La escucha una casa en (3, 4)? ¿Y una en (4, 4)? (Respuesta: la primera sí, justo en el borde, a 5 km; la segunda no, está a unos 5,66 km.)',
    yAMi: '¿Qué cosa de tu comunidad llega a todos los que están a cierta distancia (un sonido, una señal, el agua de un riego)?',
  },
  {
    id: 'cuadratica',
    fuertes: [
      /ecuacion(es)? (de )?(2do|segundo) grado/,
      /cuadratic/,
      /discriminante/,
      /vieta/,
      /raices de una ecuacion/,
      /segundo grado/,
    ],
    situacion:
      'La pelota que se patea sube y baja en forma de parábola, y la ganancia de un negocio sube con el precio hasta que la gente deja de comprar. La función cuadrática encuentra el punto más alto: la mejor altura o el mejor precio.',
    oficios: ['comerciante', 'ingeniero', 'entrenador deportivo', 'economista'],
    reto: 'Una vendedora vende 100 salteñas a Bs 8. Por cada boliviano que sube el precio vende 10 menos. ¿Qué precio le da más dinero? (Respuesta: ingreso = (8 + x)(100 - 10x); el máximo está en x = 1, a Bs 9 gana Bs 810.)',
    yAMi: '¿Qué cosa de tu vida mejora hasta un punto y después empeora si sigues (estudiar sin dormir, regar mucho una planta)?',
  },
  {
    id: 'parabola',
    fuertes: [/parabola/],
    situacion:
      'Las antenas parabólicas y los faros del auto tienen forma de parábola: todo lo que llega derecho rebota hacia un mismo punto, el foco. Por eso el receptor de la antena va justo ahí.',
    oficios: ['técnico en antenas', 'ingeniero electrónico', 'arquitecto', 'ingeniero de puentes'],
    reto: 'Una antena parabólica mide 60 cm de ancho y 10 cm de hondo. ¿A qué distancia del fondo va el receptor? (Respuesta: con y = x²/(4p), 900/(4p) = 10, entonces p = 22,5 cm.)',
    yAMi: 'Busca una forma de parábola en tu entorno (un chorro de agua, un puente, una pelota) y explica para qué sirve esa forma.',
  },
  {
    id: 'elipse-hiperbola',
    fuertes: [/elipse/, /hiperbola/, /conica/],
    situacion:
      'La Tierra gira alrededor del Sol en una elipse, y algunos puentes y ventanas coloniales tienen arcos elípticos. La hipérbola aparece en la forma de las torres de enfriamiento y en cómo un GPS ubica un celular con varias antenas.',
    oficios: ['astrónomo', 'arquitecto', 'ingeniero de telecomunicaciones', 'piloto'],
    reto: 'En una sala con forma de elipse, si alguien susurra parado en un foco, se le oye clarito en el otro foco. ¿Dónde pondrías el micrófono? (Respuesta: en el otro foco: el sonido rebota en la pared y llega ahí.)',
    yAMi: '¿Dónde viste una forma ovalada o curva que no es un círculo? ¿Por qué crees que la hicieron así?',
  },
  {
    id: 'recta-analitica',
    fuertes: [
      /recta(s)? .*(plano|pendiente|ecuacion)/,
      /ecuaciones de la recta/,
      /pendiente/,
      /geometria analitica: la recta/,
      /linea recta/,
      /paralelismo/,
      /distancia de un punto a una recta/,
      /distancia entre rectas/,
      /bisectrices/,
      /angulo entre dos rectas/,
      /forma normal/,
    ],
    situacion:
      'Las calles de La Paz o de Potosí tienen pendientes fuertes, y la pendiente es una razón: cuánto sube por cada metro que se avanza. Con ella se diseñan rampas, techos y caminos.',
    oficios: ['ingeniero de caminos', 'albañil y maestro de obra', 'arquitecto', 'topógrafo'],
    reto: 'Una calle sube 12 m en 100 m de avance horizontal. ¿Qué pendiente tiene? ¿Serviría como rampa para silla de ruedas? (Respuesta: 12 %; no, lo usual es no pasar de 8 %.)',
    yAMi: '¿Cuál es la calle o el camino más empinado que conoces? ¿Cómo medirías su pendiente?',
  },
  {
    id: 'distancia-coordenadas',
    fuertes: [
      /distancias? entre dos puntos/,
      /geometria analitica: distancia/,
      /division de (un )?segmentos?/,
      /area de (un )?poligono/,
      /coordenadas rectangulares/,
      /geometria analitica del espacio/,
    ],
    situacion:
      'El GPS del celular, los mapas del catastro municipal y las rutas del transporte usan coordenadas: con dos pares de números se calcula la distancia en línea recta entre dos lugares.',
    oficios: [
      'topógrafo',
      'técnico en sistemas de información geográfica',
      'chofer de delivery',
      'urbanista',
    ],
    reto: 'En un mapa con cuadrícula en km, la escuela está en (1, 2) y la posta de salud en (7, 10). ¿Qué distancia hay en línea recta? (Respuesta: raíz de (6² + 8²) = 10 km.)',
    yAMi: 'Dibuja tu barrio en una cuadrícula y escribe las coordenadas de tu casa, tu colegio y una tienda.',
  },

  // ── Álgebra avanzada ───────────────────────────────────────────────────
  {
    id: 'matrices',
    fuertes: [/matri(z|ces)/, /determinante/, /cramer/],
    situacion:
      'Una foto del celular es una matriz: una tabla de números, uno por cada punto de color. Las hojas de cálculo de una tienda, con productos en filas y meses en columnas, también son matrices.',
    oficios: ['programador', 'diseñador gráfico', 'contador', 'ingeniero de sistemas'],
    reto: 'Una foto de 12 megapíxeles es una matriz de 4.000 × 3.000 puntos. ¿Cuántos números guarda si cada punto lleva 3 colores (rojo, verde, azul)? (Respuesta: 12.000.000 × 3 = 36.000.000.)',
    yAMi: 'Arma una tabla de algo de tu casa (gastos, tareas, cosecha) con filas y columnas. ¿Qué te dice que no veías antes?',
  },
  {
    id: 'programacion-lineal',
    fuertes: [/programacion lineal/, /inecuaciones lineales (de|con) dos variables/],
    situacion:
      'Una panadería con harina y horno limitados decide cuántos panes de cada tipo hacer para ganar más. La programación lineal busca la mejor combinación cuando hay límites.',
    oficios: [
      'ingeniero industrial',
      'administrador de empresas',
      'productor agropecuario',
      'transportista',
    ],
    reto: 'Una costurera tiene 12 horas. Una pollera le toma 3 h y le deja Bs 60; una blusa, 2 h y Bs 30. ¿Le conviene hacer sólo polleras o sólo blusas? (Respuesta: 4 polleras dan Bs 240; 6 blusas, Bs 180: polleras.)',
    yAMi: '¿Qué decisión de tu semana tiene un límite (tiempo, plata, fuerza)? ¿Cómo eliges lo que más te conviene?',
  },
  {
    id: 'vectores',
    fuertes: [/vector/],
    situacion:
      'El viento que empuja un avión, la fuerza de dos personas jalando una carga o el recorrido de un delivery tienen tamaño y dirección: son vectores, y se suman con flechas.',
    oficios: ['piloto', 'ingeniero mecánico', 'físico', 'diseñador de videojuegos'],
    reto: 'Caminas 3 cuadras al este y 4 al norte. ¿A cuántas cuadras quedaste del punto de partida en línea recta? (Respuesta: 5 cuadras.)',
    yAMi: 'Describe un movimiento de tu día (ir al colegio, al mercado) con flechas: cuánto y hacia dónde.',
  },
  {
    id: 'complejos',
    fuertes: [/complejo/, /imaginari/, /de moivre/, /impedancia/],
    situacion:
      'Los electricistas e ingenieros usan números complejos para la corriente alterna: la impedancia de un motor o de un transformador se escribe con i. Las señales de radio y de celular también se calculan así.',
    oficios: [
      'ingeniero eléctrico',
      'ingeniero electrónico',
      'técnico de telecomunicaciones',
      'físico',
    ],
    reto: 'Si i² = -1, ¿cuánto vale i elevado a 4? ¿Y i elevado a 10? (Respuesta: i elevado a 4 = 1; i elevado a 10 = -1, porque las potencias de i se repiten cada 4.)',
    yAMi: '¿Qué aparato de tu casa funciona con corriente alterna? Escribe qué pasaría si no se pudiera calcular cómo funciona.',
  },
  {
    id: 'logica',
    fuertes: [
      /logica proposicional/,
      /proposicion/,
      /tablas? de (valor de )?verdad/,
      /tautologia/,
      /conectivos/,
      /equivalencia logica/,
      /algebra de proposiciones/,
    ],
    situacion:
      'Las apps y los cajeros automáticos deciden con reglas «si… entonces…», «y», «o». Los reglamentos y contratos también: leerlos bien es lógica proposicional.',
    oficios: ['programador', 'abogado', 'ingeniero de sistemas', 'electricista que arma tableros'],
    reto: 'La regla dice: «Si llueve, entonces el partido se suspende». Hoy el partido NO se suspendió. ¿Llovió? (Respuesta: no; si hubiera llovido, se habría suspendido.)',
    yAMi: 'Escribe una regla de tu casa o de tu colegio con «si… entonces…». ¿Cuándo se cumple y cuándo no?',
  },
  {
    id: 'conjuntos',
    fuertes: [
      /teoria de conjuntos/,
      /diagramas? de venn/,
      /cardinalidad/,
      /pertenencia/,
      /agrupamiento de elementos/,
      /unitario, vacio/,
      /operaciones entre conjuntos/,
      /operaciones con conjuntos/,
      /relacion entre conjuntos/,
      /algebra de conjuntos/,
      /determinacion de un conjunto/,
      /conjuntos especiales/,
      /conjunto, elemento/,
    ],
    situacion:
      'En una encuesta del curso o en el censo, la misma persona puede estar en dos grupos a la vez. Con diagramas de Venn se cuentan bien sin repetir a nadie.',
    oficios: [
      'estadístico del INE',
      'encuestador',
      'programador de bases de datos',
      'trabajador social',
    ],
    reto: 'En un curso de 30 estudiantes, 18 juegan fútbol, 12 juegan vóley y 5 juegan los dos. ¿Cuántos no juegan ninguno? (Respuesta: 30 - (18 + 12 - 5) = 5.)',
    yAMi: 'Piensa en dos grupos a los que perteneces (tu familia, tu equipo, tu curso). ¿Quiénes están en los dos?',
  },
  {
    id: 'combinatoria',
    fuertes: [
      /binomio de newton/,
      /binomio a la n/,
      /triangulo de pascal/,
      /factorial/,
      /combinatori/,
      /permutacion/,
      /variacion(es)? (simples|con)/,
      /combinaciones/,
      /tecnicas de conteo/,
      /principios? (basicos )?de conteo/,
    ],
    situacion:
      'Las placas de los autos, las contraseñas y los menús del día se arman combinando opciones. Contar todas las posibilidades sin escribirlas es lo que hacen la combinatoria y el triángulo de Pascal.',
    oficios: [
      'programador y especialista en seguridad informática',
      'estadístico',
      'cocinero que arma menús',
      'ingeniero de sistemas',
    ],
    reto: 'El menú del día tiene 3 sopas, 4 segundos y 2 postres. ¿Cuántos almuerzos distintos se pueden armar? (Respuesta: 3 × 4 × 2 = 24.)',
    yAMi: '¿Cuántas formas distintas tienes de vestirte con tu ropa de esta semana? Explica cómo las contaste.',
  },
  {
    id: 'inferencial',
    fuertes: [/inferencial/, /correlacion/, /regresion/, /ajuste de curvas/],
    situacion:
      'Las encuestas antes de una elección preguntan a mil personas para decir algo de millones, siempre con un margen de error. La regresión muestra si dos cosas van juntas, como horas de estudio y notas.',
    oficios: ['estadístico', 'periodista de datos', 'investigador en salud', 'economista'],
    reto: 'Una encuesta a 1.000 personas dice que un candidato tiene 52 %, con margen de error de 3 puntos. ¿Es seguro que gana? (Respuesta: no; su apoyo real podría estar entre 49 % y 55 %.)',
    yAMi: '¿Qué dos cosas de tu vida crees que van juntas (dormir y rendir, entrenar y ganar)? ¿Cómo lo comprobarías con datos?',
  },
  {
    id: 'estadistica',
    fuertes: [
      /estadistic/,
      /frecuencia/,
      /tendencia central/,
      /media, mediana/,
      /dispersion/,
      /varianza/,
      /desviacion/,
      /cuartil/,
      /percentil/,
      /ojiva/,
      /recoleccion y organizacion de datos/,
      /tipos de variable/,
      /censo/,
      /interpretacion de la informacion/,
    ],
    situacion:
      'El Censo 2024 del INE, las notas del curso y el precio del pollo en el mercado se resumen con tablas, gráficos y promedios. Con ellos se decide dónde hacer una escuela o una posta de salud.',
    oficios: [
      'estadístico del INE',
      'médico epidemiólogo',
      'periodista',
      'administrador de una tienda',
    ],
    reto: 'En un taller, 4 ayudantes ganan Bs 2.500 y el dueño Bs 15.000. ¿El promedio representa lo que gana la mayoría? (Respuesta: la media es Bs 5.000 pero la mediana es Bs 2.500: el promedio engaña.)',
    yAMi: '¿Qué dato de tu casa o tu curso te gustaría juntar durante una semana? ¿Qué decidirías con él?',
  },
  {
    id: 'probabilidad',
    fuertes: [/probabilidad/, /laplace/, /toma de decisiones/, /eventos? compuestos/],
    situacion:
      'El pronóstico del SENAMHI dice «70 % de probabilidad de lluvia», y el seguro de un auto se calcula con la probabilidad de un choque. Con ella se decide si sembrar, viajar o asegurarse.',
    oficios: ['meteorólogo', 'agente de seguros', 'agrónomo', 'médico'],
    reto: 'En la rifa del curso se venden 200 boletos y tú compras 5. ¿Qué probabilidad tienes de ganar? (Respuesta: 5/200 = 2,5 %.)',
    yAMi: '¿Qué decisión tomaste pensando en «qué tan posible» era algo (llevar paraguas, estudiar un tema)? ¿Cómo la tomarías ahora?',
  },

  // ── Funciones, exponentes y logaritmos ─────────────────────────────────
  {
    id: 'logaritmos',
    fuertes: [/logaritm/],
    situacion:
      'El pH del agua, la fuerza de un sismo y el volumen del sonido en decibeles se miden en escalas logarítmicas: cada punto más es diez veces más. El sismo de 1994 en Bolivia fue de magnitud 8,2.',
    oficios: ['químico', 'técnico del laboratorio de agua', 'sismólogo', 'técnico de sonido'],
    reto: 'El limón tiene pH 2 y el agua pura pH 7. ¿Cuántas veces más ácido es el limón? (Respuesta: 10 elevado a 5 = 100.000 veces.)',
    yAMi: '¿Qué ruido de tu barrio es el más fuerte? Averigua cuántos decibeles tiene y qué le hace al oído.',
  },
  {
    id: 'exponencial',
    fuertes: [/exponencial/],
    situacion:
      'Una población que crece 2 % al año, un video que se comparte, o una moto que pierde valor cada año cambian de forma exponencial: no suman lo mismo, multiplican por lo mismo.',
    oficios: ['economista', 'biólogo', 'médico epidemiólogo', 'vendedor de autos y motos'],
    reto: 'Una moto de Bs 10.000 pierde 20 % de su valor cada año. ¿Cuánto vale a los 2 años? (Respuesta: 10.000 × 0,8 × 0,8 = Bs 6.400.)',
    yAMi: '¿Qué cosa de tu vida se duplica o se reduce a la mitad una y otra vez? ¿Qué pasa después de muchas veces?',
  },
  {
    id: 'funcion-lineal',
    fuertes: [/funcion lineal/, /relaciones y funciones/],
    situacion:
      'La factura de luz cobra un monto fijo más un monto por cada kWh. Con Bs 10 fijos y Bs 0,80 por kWh, la factura es y = 0,8x + 10.',
    oficios: ['electricista', 'contador', 'transportista que calcula su tarifa'],
    reto: 'El plan A de datos cuesta Bs 20 al mes más Bs 2 por GB; el plan B, Bs 5 por GB. ¿Desde cuántos GB conviene el plan A? (Respuesta: desde unos 6,7 GB.)',
    yAMi: 'Escribe un gasto de tu casa que tenga una parte fija y otra que sube con el uso.',
  },
  {
    id: 'funciones',
    fuertes: [/funcion/, /dominio/, /variables y constantes/],
    situacion:
      'El taxímetro, la tarifa del celular y la cosecha según la lluvia son funciones: un dato depende de otro. Leer su gráfica permite prever y comparar.',
    oficios: ['economista', 'ingeniero', 'programador', 'agrónomo'],
    reto: 'Un taxi cobra Bs 5 al subir y Bs 3 por kilómetro. Escribe la función y di cuánto cuesta un viaje de 7 km. (Respuesta: y = 3x + 5; Bs 26.)',
    yAMi: '¿Qué cosa de tu vida depende de otra (tu nota de tus horas de estudio, tu pasaje de la distancia)? Escríbelo como función.',
  },
  {
    id: 'notacion-cientifica',
    fuertes: [/notacion cientifica/],
    situacion:
      'Las cifras muy grandes o muy chicas, como la población de Bolivia, la distancia al Sol o el tamaño de un virus, se escriben en notación científica para no perderse entre ceros.',
    oficios: ['científico', 'médico de laboratorio', 'ingeniero', 'periodista de ciencia'],
    reto: 'Según el Censo 2024, Bolivia tiene unos 11,3 millones de habitantes. Escríbelo en notación científica. (Respuesta: 1,13 × 10 elevado a 7.)',
    yAMi: 'Busca un número muy grande o muy pequeño de algo que te interese y escríbelo en notación científica.',
  },
  {
    id: 'radicales',
    fuertes: [/radical/, /racionaliz/, /radicacion/, /raiz cuadrada/],
    situacion:
      'El carpintero que arma un marco cuadrado y el albañil que traza una esquina calculan diagonales con raíces. Muchas medidas reales no salen exactas: raíz de 2, raíz de 50.',
    oficios: ['carpintero', 'albañil y maestro de obra', 'arquitecto', 'ingeniero civil'],
    reto: 'Un terreno cuadrado tiene 50 m² de área. ¿Alcanzan 28 m de alambre para darle una vuelta? (Respuesta: el lado mide raíz de 50, unos 7,07 m; el perímetro, unos 28,28 m: faltan unos 30 cm.)',
    yAMi: '¿Dónde viste una medida que no salía exacta? ¿Cómo la redondearías para trabajar?',
  },
  {
    id: 'exponentes',
    fuertes: [/exponente/, /potenciacion algebraica/, /potenciacion y radicacion/, /potenciacion/],
    situacion:
      'La memoria del celular (32, 64, 128 GB), las bacterias que se duplican y un mensaje que se reenvía crecen con potencias. Las leyes de los exponentes ahorran multiplicar una y otra vez.',
    oficios: ['programador', 'técnico en computación', 'biólogo', 'químico'],
    reto: 'Si cada persona reenvía un mensaje a 3 más, ¿cuántas lo reciben en el quinto reenvío? (Respuesta: 3 elevado a 5 = 243.)',
    yAMi: '¿Qué cosa crece multiplicándose (un chisme, una plaga, unos ahorros)? Escribe cómo crecería en cinco pasos.',
  },

  // ── Álgebra de 2.° y 3.° ───────────────────────────────────────────────
  {
    id: 'fracciones-algebraicas',
    fuertes: [/fraccion(es)? algebraic/, /fracciones simples/],
    situacion:
      'Cuando dos llaves llenan un tanque, dos obreros pintan una pared o dos máquinas trabajan juntas, el tiempo juntos se calcula sumando fracciones con letras: lo que hace cada uno en una hora.',
    oficios: ['ingeniero industrial', 'plomero', 'maestro de obra', 'administrador de producción'],
    reto: 'Una llave llena el tanque en 3 horas y otra en 6. Abiertas juntas, ¿en cuánto tiempo lo llenan? (Respuesta: 1/3 + 1/6 = 1/2 de tanque por hora: 2 horas.)',
    yAMi: '¿Qué tarea de tu casa se hace más rápido entre dos? Escribe cómo calcularías cuánto tardan juntos.',
  },
  {
    id: 'productos-notables',
    fuertes: [/producto(s)? notable/, /cocientes notables/, /identidades algebraicas/],
    situacion:
      'Si un patio cuadrado se agranda un poco por cada lado, el área nueva sale de (a + b)². Los productos notables también sirven para calcular mentalmente, como 51² o 99².',
    oficios: [
      'albañil y maestro de obra',
      'arquitecto',
      'comerciante que calcula rápido',
      'programador',
    ],
    reto: 'Calcula 101² sin calculadora usando (100 + 1)². (Respuesta: 10.000 + 200 + 1 = 10.201.)',
    yAMi: 'Inventa un truco de cálculo mental con un producto notable y explícaselo a alguien de tu familia.',
  },
  {
    id: 'factorizacion',
    fuertes: [/factoriz/, /aspa/, /factor comun/, /caja de polinomios/],
    situacion:
      'Factorizar es desarmar algo en piezas: el área de un terreno se vuelve largo por ancho, y una fórmula larga se vuelve una multiplicación fácil de calcular.',
    oficios: ['arquitecto', 'ingeniero', 'programador', 'carpintero que corta piezas'],
    reto: 'Un terreno rectangular tiene un área de x² + 5x + 6 metros cuadrados. ¿Qué medidas pueden tener sus lados? (Respuesta: (x + 2) y (x + 3).)',
    yAMi: '¿Qué cosa de tu casa se arma con piezas iguales (un piso, un muro, un tejido)? Explica cómo la desarmarías.',
  },
  {
    id: 'sistemas-ecuaciones',
    fuertes: [
      /sistemas? de (dos )?ecuaciones/,
      /ecuaciones de primer grado y sistemas/,
      /con (dos|tres) incognitas/,
      /dos y tres incognitas/,
    ],
    situacion:
      'Cuando no se sabe el precio de dos cosas pero sí lo que pagaron dos personas, un sistema de ecuaciones da los dos precios. Así se ajustan mezclas, recetas y presupuestos.',
    oficios: ['comerciante', 'químico', 'contador', 'cocinero'],
    reto: 'Ana paga Bs 17 por 2 salteñas y 1 refresco; Luis paga Bs 28 por 3 salteñas y 2 refrescos. ¿Cuánto cuesta cada cosa? (Respuesta: la salteña Bs 6 y el refresco Bs 5.)',
    yAMi: 'Escribe un problema de tu vida con dos cosas que no conoces y dos datos que sí. Resuélvelo.',
  },
  {
    id: 'inecuaciones',
    fuertes: [/inecuacion/, /desigualdad/, /intervalo/, /valor absoluto/],
    situacion:
      'El límite de velocidad, el peso máximo de un ascensor o de un minibús y el presupuesto del mes no piden un número exacto, sino «como mucho» o «al menos»: eso es una inecuación.',
    oficios: ['ingeniero', 'chofer', 'administrador', 'nutricionista'],
    reto: 'Un ascensor aguanta 630 kg. Suben 6 personas de 70 kg. ¿Cuántas cajas de 25 kg pueden subir con ellas? (Respuesta: 420 + 25c no puede pasar de 630, así que c llega a 8,4: 8 cajas.)',
    yAMi: 'Escribe una regla de tu vida que diga «como mucho» o «al menos» (horas de celular, plata del mes) como inecuación.',
  },
  {
    id: 'ecuaciones',
    fuertes: [/ecuacion/, /igualdad, identidad/, /planteo de problemas/, /incognita/],
    situacion:
      'Saber cuánto cuesta el kilo cuando sólo se conoce el total, o cuánto tiempo falta para juntar un ahorro, es resolver una ecuación. Las fórmulas de física y de la tienda se despejan igual.',
    oficios: ['comerciante', 'técnico electricista', 'contador', 'enfermera que calcula dosis'],
    reto: 'En la feria, 3 kg de papa más Bs 2 de la bolsa cuestan Bs 23. ¿Cuánto cuesta el kilo? (Respuesta: 3x + 2 = 23; Bs 7.)',
    yAMi: 'Escribe un problema de tu casa donde no sabes un dato pero sí el total. Plantea la ecuación.',
  },
  {
    id: 'algebra',
    fuertes: [
      /polinomio/,
      /expresion(es)? algebraic/,
      /terminos? (semejantes|algebraico)/,
      /valor numerico/,
      /monomio/,
      /lenguaje algebraico/,
      /algebra/,
      /ruffini/,
      /horner/,
      /teorema del resto/,
      /modelizacion/,
    ],
    situacion:
      'Una vendedora que cobra Bs 25 por polera más Bs 150 por el diseño usa una expresión algebraica: 25x + 150. Con letras, una sola fórmula sirve para cualquier pedido.',
    oficios: ['comerciante', 'programador', 'contador', 'ingeniero'],
    reto: 'Imprimir x poleras para la promo cuesta 25x + 150 bolivianos. ¿Cuánto cuestan 40 poleras? ¿Y 41? (Respuesta: Bs 1.150 y Bs 1.175.)',
    yAMi: 'Escribe con letras una cuenta que se repite en tu casa (el pasaje de la semana, la compra del pan).',
  },

  // ── Números (1.° y 2.°) ────────────────────────────────────────────────
  {
    id: 'proporcionalidad',
    fuertes: [/regla de tres/, /proporcional/, /razones y proporciones/, /razones, proporciones/],
    situacion:
      'La receta del api para 20 personas que hay que hacer para 75, la mezcla de cemento, arena y grava, o el tiempo de viaje según la velocidad: todo es proporcionalidad, directa o inversa.',
    oficios: ['cocinero', 'albañil y maestro de obra', 'farmacéutico', 'chofer'],
    reto: 'Un minibús va de una ciudad a otra en 2 horas a 60 km/h. ¿Cuánto tarda a 80 km/h? (Respuesta: es inversa: 2 × 60 / 80 = 1,5 horas.)',
    yAMi: '¿Qué receta o mezcla de tu casa tendrías que agrandar para una fiesta? Calcula una cantidad.',
  },
  {
    id: 'decimales',
    fuertes: [/decimal/, /fraccion generatriz/],
    situacion:
      'El dólar a Bs 6,96, el pasaje de Bs 1,50 y el peso en la balanza del mercado vienen con decimales. Sumar y restar bien con coma es no perder plata en el vuelto.',
    oficios: ['cajero', 'comerciante', 'técnico de laboratorio', 'contador'],
    reto: 'Con un billete de Bs 20 compras 3 kg de tomate a Bs 4,50 el kilo. ¿Cuánto te deben dar de vuelto? (Respuesta: 20 - 13,50 = Bs 6,50.)',
    yAMi: 'Anota tres precios con decimales que viste esta semana y calcula cuánto gastarías en todo.',
  },
  {
    id: 'fracciones',
    fuertes: [/fraccion/, /\bracional/],
    situacion:
      'En la chacra se siembra una parte del terreno con papa y otra con haba; en la cocina se usa media taza o un cuarto de arroba. Repartir bien una herencia o una cosecha también es trabajar con fracciones.',
    oficios: ['agricultor', 'cocinero', 'carpintero', 'farmacéutico'],
    reto: 'Una familia siembra 2/5 del terreno con papa y 1/3 con haba. ¿Qué parte queda para la quinua? (Respuesta: 1 - 2/5 - 1/3 = 4/15.)',
    yAMi: '¿Qué cosa se reparte en partes en tu casa (la comida, el terreno, el tiempo del celular)? Escríbelo con fracciones.',
  },
  {
    id: 'enteros',
    fuertes: [/entero/, /negativo/],
    situacion:
      'En el altiplano la madrugada puede estar bajo cero y el mediodía a 15 °C; una tienda tiene deudas y ganancias; un edificio tiene pisos y sótanos. Los números enteros miden lo que está arriba y abajo del cero.',
    oficios: ['meteorólogo del SENAMHI', 'comerciante', 'contador', 'piloto'],
    reto: 'A las 6 de la mañana hay -12 °C y a mediodía 9 °C. ¿Cuántos grados subió la temperatura? (Respuesta: 9 - (-12) = 21 °C.)',
    yAMi: 'Escribe dos situaciones de tu vida con números negativos (frío, deudas, sótanos) y explica qué significa el signo.',
  },
  {
    id: 'divisibilidad',
    fuertes: [
      /divisibilidad/,
      /multiplos/,
      /divisores/,
      /\bm\.?c\.?[dm]\b/,
      /maximo comun divisor/,
      /minimo comun multiplo/,
    ],
    situacion:
      'Para saber cuándo vuelven a coincidir dos minibuses en la parada o cómo armar bolsas iguales sin que sobre nada, se usan el mínimo común múltiplo y el máximo común divisor.',
    oficios: ['despachador de transporte', 'comerciante', 'panadero', 'organizador de turnos'],
    reto: 'Dos minibuses salen juntos de la parada: uno sale cada 12 minutos y el otro cada 18. ¿Cuándo vuelven a salir juntos? (Respuesta: a los 36 minutos, el m.c.m.)',
    yAMi: '¿Qué cosas de tu semana se repiten cada cierto tiempo y a veces coinciden? ¿Cuándo vuelven a coincidir?',
  },
  {
    id: 'numeros-reales',
    fuertes: [
      /conjuntos numericos/,
      /numeros naturales/,
      /numeros reales/,
      /recta real/,
      /irracional/,
      /trascendente/,
      /constantes matematicas/,
      /espiral de teodoro/,
      /operadores binarios/,
    ],
    situacion:
      'La diagonal de una cancha cuadrada, la vuelta de una rueda (con el número pi) y el crecimiento de una población (con e) dan números que no terminan nunca. Con los reales se puede medir todo lo que existe.',
    oficios: ['ingeniero', 'arquitecto', 'científico', 'técnico en computación'],
    reto: 'Una cancha cuadrada mide 10 m de lado. ¿Su diagonal mide un número exacto? (Respuesta: no; mide 10 por raíz de 2, unos 14,14 m, un número irracional.)',
    yAMi: '¿Dónde usas números con coma que no terminan, y cómo los redondeas para que te sirvan?',
  },

  // ── Geometría (1.° y 2.°) ──────────────────────────────────────────────
  {
    id: 'pitagoras',
    fuertes: [/pitagoras/],
    situacion:
      'Para comprobar que la esquina de un cuarto queda recta, el albañil mide 3 m en una pared, 4 m en la otra y revisa que la diagonal sea 5 m. Es el teorema de Pitágoras sin escuadra.',
    oficios: [
      'albañil y maestro de obra',
      'carpintero',
      'topógrafo',
      'electricista que tiende cables',
    ],
    reto: 'Un albañil quiere una esquina recta. Marca 3 m en un muro y 4 m en el otro. ¿Cuánto debe medir la diagonal entre las dos marcas? (Respuesta: 5 m.)',
    yAMi: 'Busca una esquina en tu casa y explica cómo comprobarías con una cinta métrica si es recta.',
  },
  {
    id: 'angulos',
    // Con borde de palabra: «triángulo» también trae «angulo» adentro.
    fuertes: [/\bangulos?\b/],
    situacion:
      'El techo de una casa en el altiplano lleva una inclinación para que corra la lluvia y el granizo; el carpintero corta a 45° para unir un marco. Los ángulos están en cada construcción.',
    oficios: ['carpintero', 'albañil y maestro de obra', 'arquitecto', 'soldador'],
    reto: 'Los dos ángulos que forman las tablas de un techo con la viga suman 180°. Si uno mide 35°, ¿cuánto mide el otro? (Respuesta: 145°, son suplementarios.)',
    yAMi: 'Busca en tu casa un ángulo agudo, uno recto y uno obtuso. ¿Para qué sirve cada uno ahí?',
  },
  {
    id: 'cuerpos-volumen',
    fuertes: [/cuerpos? geometric/, /volumen/, /solidos/, /tridimensional/, /maqueta/],
    situacion:
      'Para saber cuánta agua entra en un tanque, cuántos ladrillos lleva un muro o cuánta tierra hay que sacar para un cimiento, se calculan volúmenes de cuerpos geométricos.',
    oficios: [
      'albañil y maestro de obra',
      'plomero',
      'arquitecto',
      'agricultor que construye atajados',
    ],
    reto: 'Un tanque mide 1 m de largo, 1 m de ancho y 1,5 m de alto. ¿Cuántos litros de agua le entran? (Respuesta: 1,5 m³ = 1.500 litros.)',
    yAMi: '¿Qué recipiente de tu casa te gustaría medir? Calcula cuánto le entra y compruébalo.',
  },
  {
    id: 'segmentos-rectas',
    fuertes: [
      /segmento/,
      /semirecta/,
      /rectas paralelas/,
      /rectas y puntos/,
      /puntos notables/,
      /geometria plana/,
      /definiciones basicas de geometria/,
    ],
    situacion:
      'Las calles paralelas de un barrio, el trazo de un cimiento y la ubicación de un pozo que quede a la misma distancia de tres casas se resuelven con rectas, segmentos y puntos notables.',
    oficios: ['albañil y maestro de obra', 'urbanista', 'topógrafo', 'dibujante técnico'],
    reto: 'Tres familias quieren cavar un pozo que quede a la misma distancia de sus tres casas. ¿Cómo encuentran ese punto? (Respuesta: es el circuncentro: donde se cruzan las mediatrices del triángulo que forman las casas.)',
    yAMi: 'Dibuja el plano de tu cuadra con sus calles y di cuáles son paralelas y cuáles perpendiculares.',
  },
  {
    id: 'plano-cartesiano',
    fuertes: [/plano cartesiano/, /\bpar(es)? ordenados?/],
    situacion:
      'Los asientos de un cine o del estadio, las casillas de un tablero y los puntos de un mapa se ubican con dos números: fila y columna. Eso es el plano cartesiano.',
    oficios: ['diseñador gráfico', 'topógrafo', 'programador de videojuegos', 'piloto'],
    reto: 'Tu entrada del estadio dice «Fila 7, Asiento 12». ¿Qué par ordenado sería? ¿Es lo mismo que (12, 7)? (Respuesta: (7, 12) si va primero la fila; no es lo mismo, el orden importa.)',
    yAMi: 'Dibuja tu aula en una cuadrícula y escribe el par ordenado de tu asiento y el de tu mejor amigo.',
  },
  {
    id: 'perimetro-area',
    fuertes: [/perimetro/, /areas? de/, /areas y/, /circulo/, /circunferencia/, /poligono/],
    situacion:
      'Para cercar un terreno se calcula el perímetro; para saber cuántas cerámicas o cuánta semilla hace falta, el área. Con el número pi (3,14) se mide una mesa redonda o un corral circular.',
    oficios: ['albañil y maestro de obra', 'agricultor', 'carpintero', 'vendedor de cerámica'],
    reto: 'Un terreno mide 20 m por 30 m. ¿Cuántos metros de alambre hacen falta para cercarlo con 3 vueltas? (Respuesta: perímetro 100 m; 3 vueltas, 300 m.)',
    yAMi: 'Mide un espacio de tu casa y calcula cuántas cerámicas de 30 × 30 cm harían falta para cubrirlo.',
  },

  {
    id: 'triangulos',
    fuertes: [/triangulo/, /congruencia/, /semejanza/, /semejantes/],
    situacion:
      'Las torres de luz, los puentes y los techos usan triángulos porque no se deforman. Con triángulos semejantes se calcula la altura de un árbol o de un poste usando su sombra.',
    oficios: ['ingeniero civil', 'carpintero', 'soldador de estructuras', 'topógrafo'],
    reto: 'Mides 1,60 m y tu sombra mide 2 m. A la misma hora, la sombra de un árbol mide 15 m. ¿Qué altura tiene el árbol? (Respuesta: 15 × 1,60 / 2 = 12 m.)',
    yAMi: '¿Dónde ves triángulos en tu barrio (rejas, techos, torres)? ¿Por qué crees que los usan?',
  },
  // ── Talleres ───────────────────────────────────────────────────────────
  {
    id: 'emprendimientos',
    fuertes: [/emprendimiento/],
    situacion:
      'Un emprendimiento del curso, como vender gelatinas en la feria, necesita saber el costo, el precio y cuántas vender para ganar. Es la misma cuenta que hace cualquier negocio de la ciudad.',
    oficios: ['emprendedor', 'administrador de empresas', 'contador', 'comerciante'],
    reto: 'Cada gelatina cuesta Bs 1,20 hacerla y se vende a Bs 2,50. ¿Cuántas hay que vender para ganar Bs 130? (Respuesta: se gana Bs 1,30 por cada una: 100 gelatinas.)',
    yAMi: '¿Qué negocio pequeño te gustaría tener? Escribe cuánto te costaría y a cuánto venderías.',
  },
  {
    id: 'preuniversitario',
    fuertes: [/preuniversitari/, /examenes para/, /instituciones superiores/, /repaso integral/],
    situacion:
      'Las universidades públicas, las escuelas militares y la Academia de Policía toman exámenes de ingreso con matemática. Repasar con preguntas tipo examen es prepararse para la carrera que uno quiere.',
    oficios: [
      'cualquier carrera universitaria',
      'oficial de las Fuerzas Armadas o la Policía',
      'técnico superior',
      'docente',
    ],
    reto: '¿Qué carrera te gustaría estudiar y qué temas de matemática pide su examen de ingreso? (Respuesta: cada estudiante averigua el temario de su institución.)',
    yAMi: '¿Qué tema de matemática te cuesta más para tu examen de ingreso? Escribe un plan de repaso de una semana.',
  },
  {
    id: 'software',
    fuertes: [/geogebra/, /calculadora/, /malmath/, /excel/],
    situacion:
      'Los profesionales casi nunca grafican a mano: arquitectos, topógrafos y contadores usan programas como GeoGebra o una hoja de cálculo para comprobar sus cuentas y mostrarlas.',
    oficios: ['arquitecto', 'contador', 'topógrafo', 'ingeniero de sistemas'],
    reto: 'Grafica en GeoGebra dos planes de datos: y = 2x + 20 e y = 5x. ¿En qué punto se cruzan y qué significa? (Respuesta: cerca de (6,7; 33,3): desde ahí conviene el primer plan.)',
    yAMi: '¿Qué cuenta de tu casa harías más rápido con la calculadora o el celular? Explica cómo.',
  },
  {
    id: 'razonamiento',
    fuertes: [/ajedrez/, /sudoku/, /pensamiento logico/, /razonamiento/],
    situacion:
      'El ajedrez, el sudoku y los acertijos entrenan a pensar varios pasos adelante. Programadores, abogados y médicos usan ese mismo razonamiento para resolver problemas sin adivinar.',
    oficios: ['programador', 'abogado', 'médico', 'ingeniero de sistemas'],
    reto: 'Un campesino debe cruzar el río con un zorro, una gallina y un saco de maíz; en la balsa sólo lleva uno a la vez. El zorro no puede quedarse solo con la gallina, ni la gallina con el maíz. ¿Cómo lo hace? (Respuesta: lleva la gallina, vuelve, lleva el zorro, regresa con la gallina, lleva el maíz, vuelve por la gallina.)',
    yAMi: 'Cuenta un problema de tu vida que resolviste pensando paso a paso, como en el ajedrez.',
  },
]
