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
    titulo: 'Arma tu plan',
    cuerpo: 'Con estos datos basta. Pulsa «Armar mi plan» para elegir los temas y armarlo.',
    colocacion: 'top',
    interaccion: 'Pulsa «Armar mi plan»…',
    bloqueo: '¿No avanza? Primero debes elegir al menos un área (más arriba) para poder continuar.',
  },
  {
    id: 'temas',
    target: '#sec-temas',
    titulo: '5. Elige tus temas ✨',
    cuerpo:
      'Pulsa «Elegir mis temas» para escogerlos del catálogo, o «Usar los temas sugeridos» y la app arma el objetivo y las 4 semanas en el acto. Después ajustas lo que quieras.',
    colocacion: 'bottom',
  },
  {
    id: 'adaptaciones',
    target: '#sec-adaptaciones',
    titulo: '6. Adaptaciones curriculares',
    cuerpo:
      'Si algún estudiante necesita apoyo, elige para quién y qué necesita: la adaptación se llena sola con el banco oficial. Si nadie lo necesita, sigue de largo.',
    colocacion: 'top',
  },
  {
    id: 'plan',
    target: '#sec-plan',
    titulo: '7. Objetivos y semanas',
    cuerpo:
      'Aquí está tu plan resumido. Tócalo para ver o ajustar el objetivo y cada semana. Si a una materia le falta el objetivo, se abre solo: es lo único obligatorio para descargar.',
    colocacion: 'top',
  },
  {
    id: 'descargar',
    // El panel, no el botón: sin plan armado el botón de descargar no está, y
    // el panel ofrece en su lugar «Armar mi plan».
    target: '[data-tour="acciones"]',
    titulo: '8. Descarga tu PDC',
    cuerpo:
      'Aquí abajo está siempre lo que sigue: primero «Armar mi plan» y, con el plan armado, «Descargar mi PDC». Si quieres mirarlo antes, usa «Vista previa». ¡Y ese es tu primer PDC listo! 🎉',
    colocacion: 'top',
  },
]

// Registro de guías disponibles, indexado por nombre. El nombre se usa también
// para la columna del perfil (guia_<nombre>_completada) y para el localStorage.
export const TOURS = {
  pdc: GUIA_PDC,
}
