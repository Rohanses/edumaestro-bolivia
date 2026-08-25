// ─────────────────────────────────────────────────────────────────────────
// Guías en vivo (tours con spotlight). Cada guía es una lista ordenada de
// pasos que el TourOverlay resalta uno por uno sobre la interfaz REAL.
//
// Forma de un paso:
//   id          identificador corto (único dentro de la guía)
//   ruta        (opcional) si la ruta actual no coincide, el overlay navega a ella
//   target      selector CSS del elemento a resaltar (data-tour="…" o #id)
//   titulo      encabezado del globo
//   cuerpo      texto explicativo
//   colocacion  'auto' | 'top' | 'bottom'  (dónde poner el globo respecto al target)
//   interaccion (opcional) texto de espera: en vez de depender sólo del botón
//               «Siguiente», el paso AVANZA SOLO cuando aparece el target del
//               paso siguiente (p. ej. tras pulsar un botón que cambia de
//               pantalla). Úsalo únicamente cuando el target del paso siguiente
//               NO esté presente todavía en el DOM.
// ─────────────────────────────────────────────────────────────────────────

export const GUIA_PDC = [
  {
    id: 'crear',
    ruta: '/dashboard',
    target: '[data-tour="crear-pdc"]',
    titulo: 'Crea tu primer PDC',
    cuerpo:
      'Todo empieza aquí. Pulsa «Crear nuevo PDC» y te acompaño paso a paso hasta descargarlo.',
    colocacion: 'bottom',
    interaccion: 'Pulsa «Crear nuevo PDC» para continuar…',
  },
  {
    id: 'nivel',
    ruta: '/nuevo-pdc',
    target: '[data-tour="nivel"]',
    titulo: '1. Elige el nivel',
    cuerpo:
      'Selecciona el nivel de tu clase (Inicial, Primaria o Secundaria). Ya viene uno marcado; puedes cambiarlo con un toque.',
    colocacion: 'bottom',
  },
  {
    id: 'areas',
    target: '[data-tour="areas"]',
    titulo: '2. Elige el área',
    cuerpo:
      'Marca el área o campo que vas a planificar. En Primaria e Inicial puedes elegir varias a la vez y todas irán en el mismo PDC.',
    colocacion: 'bottom',
  },
  {
    id: 'grado',
    target: '[data-tour="grado"]',
    titulo: '3. Grado y trimestre',
    cuerpo:
      'Indica el grado y el trimestre. El N° de PDC se sugiere solo según lo que ya tengas guardado, así no repites números.',
    colocacion: 'top',
  },
  {
    // El formato se elige aquí desde que dejó de preguntarse en la vista previa:
    // si el tour no lo nombra, la maestra nueva lo pasa de largo y descubre al
    // final que su dirección distrital pedía la otra tabla.
    id: 'formato',
    target: '[data-tour="formato"]',
    titulo: '4. El formato del documento',
    cuerpo:
      'Elige con qué tabla quieres tu PDC: cada dibujo muestra las columnas que tendrá el documento. Si tu dirección distrital te pide los perfiles de salida en vez de los períodos, es aquí donde se cambia.',
    colocacion: 'top',
  },
  {
    id: 'continuar',
    target: '[data-tour="continuar"]',
    titulo: 'Pasa al editor',
    cuerpo: 'Con estos datos basta para empezar. Pulsa «Continuar al editor» para armar el plan.',
    colocacion: 'top',
    interaccion: 'Pulsa «Continuar al editor»…',
    bloqueo: '¿No avanza? Primero debes elegir al menos un área (más arriba) para poder continuar.',
  },
  {
    id: 'temas',
    target: '#sec-temas',
    titulo: '5. Tus materias y sus temas',
    cuerpo:
      'Aquí están las materias que elegiste, cada una con los temas que sugiere el catálogo para este trimestre. Toca una materia para abrirla y marca de 1 a 4 temas: son la base con la que la app armará el plan.',
    colocacion: 'bottom',
  },
  {
    id: 'autocompletar',
    target: '[data-tour="autocompletar"]',
    titulo: '6. Arma el plan ✨ (¡el paso clave!)',
    cuerpo:
      'Este es el botón más importante: pulsa «Armar mi plan automáticamente» y la app llena el objetivo y las 4 semanas de TODAS tus materias según la carga horaria. Luego puedes revisar y ajustar lo que quieras.',
    colocacion: 'top',
    bloqueo:
      'Si el botón está en espera, aguarda a que terminen de cargar los temas del catálogo (paso anterior).',
  },
  {
    id: 'objetivo',
    target: '#sec-objetivo',
    titulo: '7. Objetivo de aprendizaje',
    cuerpo:
      'Revisa o elige el objetivo. Es lo único obligatorio para poder descargar: si falta, la app te avisará antes de bajar el documento.',
    colocacion: 'top',
    bloqueo:
      'Para descargar necesitas un objetivo elegido. Usa «Elegir el objetivo» si está vacío.',
  },
  {
    id: 'semanas',
    target: '#sec-semanas',
    titulo: '8. Tu plan, semana a semana',
    cuerpo:
      'Aquí ves el desarrollo por semanas con su contenido y secuencia didáctica. Puedes ajustar cualquier celda si quieres personalizarlo.',
    colocacion: 'top',
  },
  {
    id: 'vista-previa',
    target: '[data-tour="vista-previa"]',
    titulo: '9. Vista previa y descarga',
    cuerpo:
      'Cuando estés conforme, abre la «Vista previa» para revisarlo y descargar tu PDC en Word. ¡Y ese es tu primer PDC listo! 🎉',
    colocacion: 'top',
  },
]

// Registro de guías disponibles, indexado por nombre. El nombre se usa también
// para la columna del perfil (guia_<nombre>_completada) y para el localStorage.
export const TOURS = {
  pdc: GUIA_PDC,
}
