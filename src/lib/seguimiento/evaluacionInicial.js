import { fechaValida } from './domain.js'
// Ítems originales de observación educativa. No reproducen pruebas comerciales.
export const VERSION_INICIAL = 'edu-observacion-1.0'
export const AVISO_INICIAL =
  'Registro educativo original, pendiente de validación. Describe esta sesión; no diagnostica, no estima edad motriz y no aplica baremos ni notas.'
const item = (id, name, task, achieved, partial, exploring, support) => ({
  id,
  name,
  task,
  support,
  levels: [
    { id: 'logrado', label: 'Realiza lo acordado', description: achieved },
    { id: 'parcial', label: 'Realiza parte de la tarea', description: partial },
    { id: 'explorando', label: 'Necesita otra propuesta', description: exploring },
  ],
})
export const MOTORES = [
  {
    id: 'gruesa',
    name: 'Motricidad gruesa',
    domain: 'Motricidad gruesa',
    materials: 'Conos, marcas en el suelo y pelota blanda grande. Espacio despejado.',
    items: [
      item(
        'recorrido',
        'Desplazamiento y parada',
        'Caminar entre tres conos separados y detenerse en una zona marcada, a ritmo cómodo. Acordar y registrar distancias.',
        'Recorre los tres conos y se detiene dentro de la zona acordada.',
        'Recorre parte del trayecto o necesita reajustar la parada fuera de la zona.',
        'No completa todavía un tramo de la propuesta acordada; necesita simplificar el recorrido.',
        'Ampliar el paso entre conos y mostrar el recorrido. Registrar ayudas habituales de movilidad.',
      ),
      item(
        'direccion',
        'Cambio de dirección',
        'Recorrer dos tramos formando una L, sin correr. Mostrar antes el cambio de dirección.',
        'Completa ambos tramos y el giro dentro del camino acordado.',
        'Completa un tramo o sale del camino al girar.',
        'El giro no resulta accesible en esta propuesta y se necesita modificar el recorrido.',
        'Usar marcas de color y ampliar el giro; no comparar recorridos con condiciones distintas.',
      ),
      item(
        'salto',
        'Salto y aterrizaje',
        'En suelo plano, si es una actividad accesible y permitida, saltar una marca cercana con ambos pies y detenerse. Sin buscar altura o distancia máxima.',
        'Supera la marca y termina en una postura estable sin pasos adicionales.',
        'Supera la marca y necesita pasos adicionales para estabilizarse.',
        'No supera la marca mediante el salto acordado en esta observación.',
        'Acercar la marca. Si saltar no es accesible, registrar no realizado y ofrecer otra actividad; no puntuar esa alternativa como el mismo salto.',
      ),
      item(
        'rodar',
        'Dirigir una pelota',
        'Rodar una pelota blanda hacia una puerta de dos conos desde una marca. Registrar distancia, tamaño de pelota y anchura de puerta.',
        'La pelota atraviesa la puerta acordada.',
        'La pelota avanza hacia la puerta pero pasa por fuera o se detiene antes.',
        'No se observa todavía un rodamiento dirigido hacia la puerta.',
        'Ampliar la puerta, usar ambas manos o una posición sentada estable.',
      ),
      item(
        'recibir',
        'Recibir una pelota',
        'Desde una posición cómoda, recibir con ambas manos una pelota blanda enviada suavemente al alcance del estudiante. Acordar la distancia.',
        'Recibe y conserva la pelota en las manos.',
        'Contacta con la pelota pero necesita apoyarla en el cuerpo o recogerla después.',
        'No establece contacto con la pelota en la propuesta acordada.',
        'Utilizar una pelota mayor, reducir distancia y anticipar verbal o visualmente el envío.',
      ),
      item(
        'transportar',
        'Transportar y colocar',
        'Llevar una pelota grande hasta una zona cercana y depositarla en un recipiente ancho, sin competir por velocidad.',
        'Transporta y deposita la pelota en el lugar acordado.',
        'Completa el transporte o la colocación, pero no ambas partes de forma continua.',
        'La combinación requiere dividir la actividad o cambiar material para participar.',
        'Separar transporte y colocación; ajustar altura y tamaño del recipiente.',
      ),
    ],
  },
  {
    id: 'fina',
    name: 'Motricidad fina',
    domain: 'Motricidad fina',
    materials:
      'Objetos grandes seguros, recipientes, paño y pinzas de tamaño accesible; supervisión.',
    items: [
      item(
        'trasladar',
        'Tomar y soltar',
        'Trasladar tres objetos grandes uno a uno entre dos recipientes próximos.',
        'Coloca los tres objetos de forma intencional en el recipiente de destino.',
        'Traslada uno o dos objetos o deja caer alguno fuera del recipiente.',
        'Necesita un cambio de tamaño, agarre o posición para iniciar el traslado.',
        'Ajustar diámetro del objeto, postura y proximidad de recipientes.',
      ),
      item(
        'pinza',
        'Manipular una pinza',
        'Abrir una pinza grande y sujetarla al borde de una caja estable.',
        'Abre la pinza y la coloca sujeta al borde.',
        'Abre la pinza o la acerca al borde, pero no completa la sujeción.',
        'La resistencia o el agarre no permiten explorar la pinza en esta propuesta.',
        'Usar una pinza de poca resistencia y permitir el agarre elegido.',
      ),
      item(
        'doblar',
        'Coordinar las manos',
        'Doblar un paño por la mitad después de una demostración.',
        'Sujeta y aproxima ambos bordes para formar el doblez.',
        'Sujeta el paño y forma parte del doblez sin aproximar ambos bordes.',
        'Necesita dividir la tarea o estabilizar el material para iniciar el doblez.',
        'Usar un paño pequeño con bordes de colores y mesa a altura accesible.',
      ),
    ],
  },
  {
    id: 'equilibrio',
    name: 'Equilibrio',
    domain: 'Equilibrio',
    materials: 'Marcas anchas en suelo plano; apoyo estable si se utiliza habitualmente.',
    items: [
      item(
        'postura',
        'Estabilidad en postura',
        'Elegir una postura accesible, sentada o de pie, y mantenerla durante cinco segundos. Registrar postura y apoyos.',
        'Mantiene la postura acordada durante los cinco segundos.',
        'Mantiene la postura durante parte del intervalo y la reajusta.',
        'Necesita otra posición o apoyo para comenzar la observación de forma segura.',
        'No retirar ayudas habituales; registrar postura y duración para repetir bajo las mismas condiciones.',
      ),
      item(
        'linea',
        'Camino marcado',
        'Recorrer un camino ancho de dos metros al nivel del suelo a ritmo cómodo; registrar anchura y forma de desplazamiento.',
        'Completa el camino dentro de los límites acordados.',
        'Completa parte del camino o sale de sus límites.',
        'Necesita una propuesta de mayor anchura o diferente apoyo para iniciar.',
        'Ampliar la anchura y disponer de un apoyo estable; nunca usar superficies elevadas.',
      ),
      item(
        'alcance',
        'Alcanzar y volver',
        'Desde una posición estable, alcanzar un objeto cercano al frente y volver a la posición inicial.',
        'Alcanza el objeto y vuelve manteniendo la base de apoyo acordada.',
        'Alcanza el objeto o vuelve, pero necesita recolocar su base de apoyo.',
        'La ubicación del objeto requiere un ajuste para realizar el alcance con seguridad.',
        'Acercar el objeto y permitir apoyo estable; no provocar pérdida de equilibrio.',
      ),
    ],
  },
  {
    id: 'espacio',
    name: 'Orientación espacial y lateralidad',
    domain: 'Orientación espacial',
    materials: 'Conos, silla y marcas de color.',
    items: [
      item(
        'posiciones',
        'Ubicaciones espaciales',
        'Colocar un cono delante, detrás y al lado de una silla tras comprobar que entiende las consignas.',
        'Ubica el cono en las tres posiciones acordadas.',
        'Ubica el cono en una o dos posiciones.',
        'Necesita otra forma de presentar la consigna antes de poder observar las ubicaciones.',
        'Demostrar sin exigir respuesta verbal; diferenciar comprensión de consigna y ejecución.',
      ),
      item(
        'lados',
        'Uso de referencias laterales',
        'Con una marca de color en cada lado, tocar alternativamente la marca indicada dos veces por lado.',
        'Responde a las cuatro señales laterales acordadas.',
        'Responde a una parte de las señales.',
        'Necesita reducir señales o cambiar su presentación para comprender la actividad.',
        'Usar colores o gestos; no imponer mano dominante ni interpretar lateralidad cruzada como trastorno.',
      ),
      item(
        'secuencia',
        'Secuencia de posiciones',
        'Seguir una secuencia visible de dos marcas en el suelo, en el orden mostrado.',
        'Visita ambas marcas en el orden acordado.',
        'Visita una marca o invierte el orden de las dos.',
        'Necesita presentar una marca por vez o una consigna accesible.',
        'Mantener las señales visibles y aceptar el medio de desplazamiento habitual.',
      ),
    ],
  },
  {
    id: 'bilateral',
    name: 'Coordinación bilateral',
    domain: 'Coordinación bilateral',
    materials: 'Pelota grande, paño y mesa.',
    items: [
      item(
        'palmas',
        'Secuencia de manos',
        'Imitar una secuencia lenta de palma con palma y manos sobre muslos, dos veces.',
        'Realiza los cuatro gestos en el orden mostrado.',
        'Realiza algunos gestos o altera su orden.',
        'Necesita explorar un gesto por vez con otra presentación.',
        'Realizar gestos equivalentes accesibles y dejar constancia de la adaptación.',
      ),
      item(
        'dosmanos',
        'Acción con ambas manos',
        'Elevar una pelota grande desde la mesa y devolverla usando ambas manos, en un rango cómodo.',
        'Eleva y devuelve la pelota manteniendo contacto de ambas manos.',
        'Completa una fase con ambas manos y necesita reajustar la otra.',
        'Necesita cambiar el objeto o la posición para explorar la acción.',
        'Usar pelota ligera y apoyar antebrazos si lo necesita.',
      ),
      item(
        'alternar',
        'Movimientos alternados',
        'Tocar lentamente la mesa alternando una mano y otra durante cuatro contactos.',
        'Alterna las manos en los cuatro contactos acordados.',
        'Alterna una parte de los contactos y repite el mismo lado en otros.',
        'Necesita observar un contacto por turno o cambiar la presentación.',
        'Usar marcas visuales y tiempo adicional; no interpretar el resultado como prueba de atención.',
      ),
    ],
  },
]
export const SITUACIONES = [
  {
    id: 'no_observado',
    label: 'No observado',
    description: 'No hubo oportunidad de observar esta tarea.',
  },
  {
    id: 'no_realizado',
    label: 'No realizado',
    description: 'No se realizó por decisión, accesibilidad, materiales u otro motivo.',
  },
  {
    id: 'interrumpido',
    label: 'Interrumpido',
    description:
      'Se detuvo la actividad. Describe el motivo; ante dolor o malestar no continuar la prueba.',
  },
]
export function validarInicial(draft, motor, complete = false) {
  if (!draft.studentId || !fechaValida(draft.date) || !draft.context?.trim())
    throw new Error('Completa estudiante, fecha y condiciones de aplicación.')
  for (const entry of motor.items) {
    const answer = draft.answers?.[entry.id]
    if (!answer?.level) {
      if (complete)
        throw new Error('Selecciona un resultado o un motivo de no observación en cada ítem.')
      continue
    }
    if (![...entry.levels, ...SITUACIONES].some((l) => l.id === answer.level))
      throw new Error('Resultado no válido.')
    if (SITUACIONES.some((l) => l.id === answer.level) && !answer.note?.trim())
      throw new Error(
        'Describe el motivo de los ítems no observados, no realizados o interrumpidos.',
      )
  }
  return draft
}
export function resumirInicial(draft, motor) {
  const answered = motor.items.filter((i) => draft.answers?.[i.id]?.level)
  const observed = answered.filter((i) => i.levels.some((l) => l.id === draft.answers[i.id].level))
  return {
    total: motor.items.length,
    answered: answered.length,
    observed: observed.length,
    notObserved: answered.length - observed.length,
    strengths: observed.filter((i) => draft.answers[i.id].level === 'logrado').map((i) => i.name),
    practice: observed
      .filter((i) => draft.answers[i.id].level !== 'logrado')
      .map((i) => ({ name: i.name, support: i.support })),
  }
}
export function registroInicial(draft, motor, complete = false) {
  validarInicial(draft, motor, complete)
  return {
    ...draft,
    assessmentType: 'inicial',
    motorId: motor.id,
    motorVersion: draft.motorVersion || VERSION_INICIAL,
    motorSnapshot: structuredClone(motor),
    assessmentComplete: complete,
    activity: `Evaluación inicial: ${motor.name}`,
    domain: motor.domain,
    purpose: 'diagnostica',
    status: resumirInicial(draft, motor).observed > 0 ? 'observado' : 'no evaluado',
    protocol: draft.motorVersion || VERSION_INICIAL,
    graded: false,
    score: '',
    shareFamily: false,
  }
}
