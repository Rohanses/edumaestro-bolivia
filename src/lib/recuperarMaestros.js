// Recuperar maestros que dejaron la app (/admin → Recuperar, 29-12-2026).
// La lista sale de admin_recuperar_maestros() (migración 2026-12-29); aquí
// viven los motivos y el mensaje de WhatsApp, que el dueño manda él mismo.
// Nada se envía solo: el botón abre WhatsApp con el texto ya escrito.

import { numeroWhatsApp } from './talleresFamilia.js'

export const MOTIVOS = [
  {
    clave: 'compro_se_fue',
    titulo: '💳 Compró y dejó de usar',
    explica: 'Pagó créditos alguna vez y no entra hace 3 semanas o más.',
  },
  {
    clave: 'cuaderno_sin_lista',
    titulo: '📒 Abrió el Cuaderno sin cargar su lista',
    explica: 'Entró al Cuaderno pedagógico y nunca cargó a sus estudiantes.',
  },
  {
    clave: 'sin_primer_pdc',
    titulo: '🆕 Se registró y no hizo su primer PDC',
    explica: 'Se registró en el último mes y todavía no guardó ningún PDC.',
  },
  {
    clave: 'dejo_los_pdc',
    titulo: '💤 Hacía PDC y dejó',
    explica: 'Hizo 2 o más PDC y el último fue hace 1 a 4 meses.',
  },
]

/** «María Elena Quispe» → «María»; sin nombre, «colega». */
export function primerNombre(nombre) {
  const primero = String(nombre ?? '')
    .trim()
    .split(/\s+/)[0]
  return primero || 'colega'
}

/**
 * El mensaje de cada motivo. Corto, en «usted», con UNA sola cosa que hacer y la oferta de ayuda personal: el
 * maestro que se fue casi siempre se trabó en un paso, no le faltaron ganas.
 */
export function mensajeRecuperar(fila) {
  const nombre = primerNombre(fila?.nombre_completo)
  const hola = `¡Hola, profe ${nombre}! Le escribimos de pdcfaster.com.`
  switch (fila?.motivo) {
    case 'compro_se_fue':
      return [
        hola,
        `Vi que hace un tiempo no entra a la plataforma${
          fila?.creditos > 0 ? ` y todavía tiene ⚡ ${fila.creditos} créditos guardados` : ''
        }.`,
        'Ya estamos preparando todo para la gestión 2027: su PDC sale en minutos con los contenidos oficiales.',
        '¿Hubo algo que no le funcionó o que le gustaría que mejoremos? Le leo y le ayudo personalmente.',
      ].join('\n')
    case 'cuaderno_sin_lista':
      return [
        hola,
        'Vi que abrió el Cuaderno pedagógico pero todavía no cargó a sus estudiantes.',
        'Puede cargar la lista en un minuto: le saca una foto a su lista impresa o pega los nombres, y ya puede pasar lista y poner notas desde el celular.',
        '¿Quiere que le ayude a cargarla? Respóndame por aquí.',
      ].join('\n')
    case 'sin_primer_pdc':
      return [
        hola,
        'Gracias por registrarse. Vi que todavía no hizo su primer PDC.',
        'Se arma paso a paso: elige su año y área, la app le propone los contenidos oficiales y lo baja en Word listo para entregar.',
        '¿Le ayudo a hacer el primero? Dígame su año de escolaridad y área.',
      ].join('\n')
    case 'dejo_los_pdc':
      return [
        hola,
        `Ya hizo ${fila?.pdcs_total ?? 'varios'} PDC con nosotros, ¡gracias por confiar!`,
        'Para la gestión 2027 la app ya le arma el PDC siguiente desde el anterior, con los temas que le tocan.',
        '¿Hay algo que le haría la planificación más fácil? Le leo.',
      ].join('\n')
    default:
      return `${hola}\n¿Cómo le va con la plataforma? Si necesita ayuda, respóndame por aquí.`
  }
}

/**
 * El enlace de WhatsApp. Con número abre el chat de ese maestro; sin número
 * abre WhatsApp para elegir a quién (el dueño puede tenerlo agendado).
 */
export function enlaceRecuperar(fila) {
  const texto = mensajeRecuperar(fila)
  const numero = numeroWhatsApp(fila?.telefono)
  return {
    conNumero: Boolean(numero),
    href: numero
      ? `https://wa.me/${numero}?text=${encodeURIComponent(texto)}`
      : `https://wa.me/?text=${encodeURIComponent(texto)}`,
  }
}

/** Las filas agrupadas por motivo, en el orden de MOTIVOS, sin grupos vacíos. */
export function agruparPorMotivo(filas) {
  return MOTIVOS.map((m) => ({
    ...m,
    filas: (filas ?? []).filter((f) => f.motivo === m.clave),
  })).filter((g) => g.filas.length > 0)
}
