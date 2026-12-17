/**
 * Talleres para niños en el Espacio familia (dueño, 24-11-2026).
 *
 * Un taller tiene la teoría en la app (lecciones cortas, en orden) y la
 * práctica presencial un día a la semana. Casi todos gratis; la inscripción es
 * por WhatsApp con quien lo organiza: la app no cobra ni guarda inscripciones.
 * Aquí sólo lo que se calcula sin red (lo prueba talleresFamilia.test.js).
 */

/** «Gratis» o «Bs 20»: el precio que ve el papá, sin decimales de más. */
export function precioTexto(precio) {
  const n = Number(precio) || 0
  if (n <= 0) return 'Gratis'
  return `Bs ${Number.isInteger(n) ? n : n.toFixed(2)}`
}

export const esGratis = (t) => !(Number(t?.precio_bs) > 0)

/** «6 a 9 años», «Desde 10 años», «Hasta 8 años» o nada. */
export function edadTexto(t) {
  const min = Number(t?.edad_min) || 0
  const max = Number(t?.edad_max) || 0
  if (min && max) return min === max ? `${min} años` : `${min} a ${max} años`
  if (min) return `Desde ${min} años`
  if (max) return `Hasta ${max} años`
  return ''
}

const MESES = [
  'enero',
  'febrero',
  'marzo',
  'abril',
  'mayo',
  'junio',
  'julio',
  'agosto',
  'septiembre',
  'octubre',
  'noviembre',
  'diciembre',
]

/** '2026-12-06' → «6 de diciembre». Sin zona horaria: es una fecha del calendario. */
export function fechaCorta(iso) {
  const m = /^(\d{4})-(\d{2})-(\d{2})/.exec(String(iso ?? ''))
  if (!m) return ''
  return `${Number(m[3])} de ${MESES[Number(m[2]) - 1]}`
}

/** «Del 6 al 27 de diciembre», «Desde el 6 de diciembre» o nada. */
export function fechasTexto(t) {
  const ini = fechaCorta(t?.fecha_inicio)
  const fin = fechaCorta(t?.fecha_fin)
  if (ini && fin) {
    // Mismo mes: «Del 6 al 27 de diciembre», no «Del 6 de diciembre al 27 de diciembre».
    const [di, ...mi] = ini.split(' ')
    const mesFin = fin.split(' ').slice(1).join(' ')
    return mi.join(' ') === mesFin ? `Del ${di} al ${fin}` : `Del ${ini} al ${fin}`
  }
  if (ini) return `Desde el ${ini}`
  if (fin) return `Hasta el ${fin}`
  return ''
}

/** ¿Ya terminó? Un taller vencido no se ofrece a las familias. */
export function tallerVencido(t, hoy = new Date()) {
  const fin = /^(\d{4})-(\d{2})-(\d{2})/.exec(String(t?.fecha_fin ?? ''))
  if (!fin) return false
  const ultimo = new Date(Number(fin[1]), Number(fin[2]) - 1, Number(fin[3]), 23, 59, 59)
  return ultimo < hoy
}

/** Los que se muestran a las familias: publicados, sin vencer, gratis primero. */
export function talleresVigentes(lista, hoy = new Date()) {
  return (lista ?? [])
    .filter((t) => t.publicado !== false && !tallerVencido(t, hoy))
    .sort(
      (a, b) =>
        Number(esGratis(b)) - Number(esGratis(a)) ||
        (a.orden ?? 0) - (b.orden ?? 0) ||
        String(a.fecha_inicio ?? '').localeCompare(String(b.fecha_inicio ?? '')),
    )
}

/** «7123 4567» → «59171234567»; '' si no es un número. */
export function numeroWhatsApp(n) {
  const digitos = String(n ?? '')
    .replace(/[^0-9]/g, '')
    .replace(/^0+/, '')
  if (digitos.length < 8) return ''
  return digitos.length === 8 ? `591${digitos}` : digitos
}

/** WhatsApp a un número con el mensaje ya escrito; '' sin número válido. */
export function enlaceWhatsApp(n, texto) {
  const numero = numeroWhatsApp(n)
  return numero ? `https://wa.me/${numero}?text=${encodeURIComponent(texto)}` : ''
}

/** El aviso a los inscritos que el dueño manda desde /admin, ya escrito. */
export function avisoInscritos(t) {
  const pr = practicaDe(t)
  const partes = [`¡Hola! Les escribimos del taller «${t?.titulo ?? ''}» de pdcfaster.`]
  partes.push(
    t?.dia_practica
      ? `La práctica en vivo es ${t.dia_practica}.`
      : 'Pronto les avisamos el día de la práctica en vivo.',
  )
  if (pr.presencial) partes.push(`Lugar: ${t.lugar}.`)
  if (pr.virtual) partes.push(`Link de la clase virtual: ${pr.link}`)
  if (t?.llevar) partes.push(`Tengan a mano: ${t.llevar}`)
  return partes.join('\n')
}

/**
 * El enlace de WhatsApp para inscribirse, con el mensaje ya escrito. Bolivia
 * usa 8 dígitos y wa.me exige el código de país: a un número local se le
 * antepone el 591. Sin número válido no hay botón.
 */
export function enlaceInscripcion(t, nombreHijo = '') {
  const numero = numeroWhatsApp(t?.whatsapp)
  if (!numero) return ''
  const quien = nombreHijo ? ` a ${nombreHijo}` : ''
  const texto = `Hola, quiero inscribir${quien} al taller «${t.titulo}» que vi en pdcfaster.`
  return `https://wa.me/${numero}?text=${encodeURIComponent(texto)}`
}

/**
 * El id de un video de YouTube a partir de cualquier enlace que pegue el
 * dueño (watch?v=, youtu.be/, shorts/, embed/). Lo demás se abre como enlace.
 */
export function idYoutube(url) {
  const s = String(url ?? '').trim()
  const m =
    /(?:youtube\.com\/(?:watch\?(?:.*&)?v=|shorts\/|embed\/|live\/)|youtu\.be\/)([A-Za-z0-9_-]{11})/.exec(
      s,
    )
  return m ? m[1] : ''
}

/** Cuántas lecciones hizo esta cuenta y cuál sigue (la primera sin hacer). */
export function avanceDelTaller(lecciones, hechas) {
  const orden = [...(lecciones ?? [])].sort((a, b) => (a.orden ?? 0) - (b.orden ?? 0))
  const set = hechas instanceof Set ? hechas : new Set(hechas ?? [])
  const n = orden.filter((l) => set.has(l.id)).length
  const sigue = orden.find((l) => !set.has(l.id)) ?? null
  return { total: orden.length, hechas: n, sigue, orden }
}

/**
 * La tabla guarda edades, pero el dueño pide decir el curso con su nivel
 * («1.° de Primaria», regla del 24-11-2026). En Primaria la edad es el grado
 * + 5, así que 6 a 9 años se lee «1.° a 4.° de Primaria». Fuera de Primaria
 * (o sin edades) se queda la edad.
 */
export function cursoTexto(t) {
  const min = Number(t?.edad_min) || 0
  const max = Number(t?.edad_max) || min
  const g1 = min - 5
  const g2 = max - 5
  if (!min || g1 < 1 || g2 > 6 || g2 < g1) return edadTexto(t)
  return g1 === g2 ? `${g1}.° de Primaria` : `${g1}.° a ${g2}.° de Primaria`
}

/** Edad aproximada de un hijo por su curso (para cruzarla con el taller). */
export function edadDelHijo(h) {
  const g = Number(h?.grado) || 0
  if (!g) return 0
  if (h?.nivel === 'Inicial') return g + 3
  if (h?.nivel === 'Secundaria') return g + 11
  return g + 5
}

/** ¿El taller es para el curso de este hijo? Sin edades, es para todos. */
export function tallerParaHijo(t, h) {
  const min = Number(t?.edad_min) || 0
  const max = Number(t?.edad_max) || 0
  if (!min && !max) return true
  const e = edadDelHijo(h)
  if (!e) return true
  return (!min || e >= min) && (!max || e <= max)
}

/** Los talleres de los cursos de estos hijos (si no hay hijos, todos). */
export const talleresDeLosHijos = (lista, hijos) =>
  hijos?.length
    ? (lista ?? []).filter((t) => hijos.some((h) => tallerParaHijo(t, h)))
    : (lista ?? [])

/**
 * La segunda parte del taller (dueño, 12-12-2026: «de manera mixta… una parte
 * teórica en la plataforma y otra presencial o a través de una clase virtual,
 * dando la opción de copiar el link»). Presencial si tiene lugar, virtual si
 * tiene link, las dos si tiene ambos; sin nada, la práctica está por anunciar.
 */
export function practicaDe(t) {
  const presencial = Boolean(String(t?.lugar ?? '').trim())
  const link = String(t?.clase_url ?? '').trim()
  const virtual = /^https?:\/\//i.test(link)
  const modo =
    presencial && virtual
      ? 'Presencial o virtual'
      : presencial
        ? 'Presencial'
        : virtual
          ? 'Clase virtual'
          : ''
  return { presencial, virtual, link: virtual ? link : '', modo, pendiente: !modo }
}

/**
 * El mínimo de inscritos (dueño, 12-12-2026: «que para empezar este taller se
 * decida por la cantidad de inscritos»). Sólo decide cuándo arranca la práctica
 * en vivo: la teoría en la app está abierta desde el primer día.
 */
export function cupoDelTaller(t, inscritos = 0) {
  const minimo = Math.max(0, Number(t?.minimo_inscritos) || 0)
  const n = Math.max(0, Number(inscritos) || 0)
  return {
    minimo,
    inscritos: n,
    faltan: Math.max(0, minimo - n),
    listo: minimo > 0 && n >= minimo,
    porcentaje: minimo ? Math.min(100, Math.round((n / minimo) * 100)) : 0,
  }
}

/** WhatsApp para invitar a otra familia, con el mensaje ya escrito (sin número: elige el papá). */
export function enlaceInvitar(t, sitio = 'https://pdcfaster.com') {
  const para = cursoTexto(t) ? ` para niños de ${cursoTexto(t)}` : ''
  const texto = `¡Hola! Te invito al taller «${t?.titulo ?? ''}»${para}${
    esGratis(t) ? ', gratis' : ''
  }. La teoría es en la app y la práctica en vivo. Entra a ${sitio}, Espacio familia → Talleres, e inscribe a tu hijo: si llegamos al mínimo, empezamos.`
  return `https://wa.me/?text=${encodeURIComponent(texto)}`
}
