/**
 * Carga horaria oficial SEP/MESCP en horas (= períodos) por SEMANA.
 * Fuente: documentos oficiales (horas mensuales / 4). Ver memoria reference-carga-horaria.
 *
 * `cargaHorariaSemanal({ nivel, area, grado })` devuelve el nº de períodos/semana
 * para el contexto, o null si no se puede determinar (el docente lo pone a mano).
 *
 * Notas de mapeo (decisiones del usuario, 2026-06-27):
 *  - Inicial: carga INTEGRADA (no por campo) = 25 h/sem. La RM 0001/2026 Art. 7.a fija
 *    5 horas pedagógicas diarias SIN distinguir zona urbana o rural (antes la app usaba
 *    urbana 22 / rural 25; alineado a la norma el 2026-07-21).
 *  - "Comunicación y Lenguajes" toma el valor oficial agrupado; "Lengua Originaria" se trata
 *    como "otra área" (2). Igual criterio para Lengua Extranjera.
 *  - Técnica Tecnológica (General/Especializada) se mapea por curso: 4 (1°-2°), 8 (3°-4°), 12 (5°-6°).
 */

const OTRAS_AREAS = 2 // carga fija de las áreas de 2 h/sem en Primaria y Secundaria

const gradoNum = (grado) => parseInt(String(grado).replace(/\D/g, ''), 10) || 0

// Primaria: total 30 h/sem.
function cargaPrimaria(area, g) {
  switch (area) {
    case 'Comunicación y Lenguajes':
      return g <= 3 ? 11 : 9
    case 'Matemática':
      return g <= 3 ? 5 : 7
    default:
      // Ciencias Naturales, Ciencias Sociales, Ed. Física, Ed. Musical, Artes,
      // Valores, Técnica Tecnológica, Lengua Originaria → 2 h fijas.
      return OTRAS_AREAS
  }
}

// Secundaria: totales crecientes por curso.
function cargaSecundaria(area, g) {
  switch (area) {
    case 'Comunicación y Lenguajes':
      return g <= 3 ? 6 : g === 4 ? 4 : 3
    case 'Ciencias Sociales':
      return g <= 2 ? 3 : g <= 4 ? 5 : 8
    case 'Biología-Geografía': // Ciencias Naturales (Biología-Geografía)
      return 4
    case 'Matemática':
      return 5
    case 'Física':
    case 'Química':
      return g >= 3 ? 2 : null // se imparten recién desde 3°
    case 'Técnica Tecnológica General':
      return g <= 2 ? 4 : g === 3 ? 8 : g === 4 ? 8 : 12
    default:
      // Lengua Originaria, Lengua Extranjera, Cosmovisiones/Filosofía/Psicología,
      // Valores/Espiritualidades/Religiones, Ed. Física, Ed. Musical, Artes → 2 h fijas.
      return OTRAS_AREAS
  }
}

// Inicial: 5 horas pedagógicas al día × 5 días (RM 0001/2026, Art. 7.a).
export const CARGA_INICIAL = 25

/**
 * Cuántos períodos ocupa UNA SEMANA del PDC en un área.
 *
 * MANDA LA CARGA HORARIA OFICIAL, no lo que traiga la secuencia del catálogo.
 * Las secuencias llevan ese número puesto por lote —4 en casi toda Primaria, 6
 * en casi toda Secundaria— sin mirar el área: de las 4.127 del catálogo, sólo
 * 272 coincidían con la carga que fija la norma (medido el 23-09-2026). Y ese
 * número no se queda en la pantalla: es la columna «Períodos» del PDC que el
 * maestro entrega firmado a su dirección, donde significa, literalmente,
 * cuántos períodos ocupa esa semana.
 *
 * El caso que lo destapó: Educación Física de Primaria son 2 períodos a la
 * semana y las secuencias decían 3 o 4. El maestro entregaba un plan con una
 * carga horaria que no le corresponde.
 *
 * Sigue siendo editable: esto es sólo el valor con el que llega la casilla, y
 * una unidad educativa puede repartir su carga de otra forma.
 *
 * PRIMARIA Y SECUNDARIA, que son los niveles cuya carga por área fija la
 * norma (Lineamientos Curriculares 2023, Cuadros 4 y 5, en horas al MES: lo
 * rotula así la RM 0244/2023, Art. 14). Y la Guía del PDC de Secundaria (p. 15)
 * dice qué va en la casilla: «los periodos por semana de acuerdo al área de
 * saberes y conocimientos y año de escolaridad».
 *
 * Ojo, verificado el 24-09-2026: en Secundaria los totales de los Lineamientos
 * no caben en las 30 horas semanales de la RM 0001/2026 (Art. 7.b), ni quitando
 * Técnica, que desde 3° va en horario alterno (RM 0244/2023, Art. 15). Eso es
 * cosa del horario del colegio, no de la casilla, y por eso sigue editable.
 */
export function periodosDeLaSemana({ nivel, area, grado, secuencia } = {}) {
  const oficial =
    nivel === 'Primaria' || nivel === 'Secundaria'
      ? cargaHorariaSemanal({ nivel, area, grado })
      : null
  return oficial ?? secuencia?.duracion_periodos ?? 4
}

export function cargaHorariaSemanal({ nivel, area, grado } = {}) {
  const g = gradoNum(grado)
  if (nivel === 'Inicial') return CARGA_INICIAL // integrada, igual en zona urbana y rural
  if (nivel === 'Primaria') return cargaPrimaria(area, g)
  if (nivel === 'Secundaria') return cargaSecundaria(area, g)
  // BTH: la Técnica Tecnológica Especializada tiene su propia carga, la misma
  // para las tres carreras. El Reglamento BTH (art. 14) la publica en horas
  // MENSUALES —32 en 4°, 48 en 5° y 6°—; el equivalente semanal es esa cifra
  // entre cuatro. La app trabaja en períodos por semana.
  if (nivel === 'BTH') return g === 4 ? 8 : g === 5 || g === 6 ? 12 : null
  // CEA técnico: cinco períodos diarios de lunes a viernes (RM 0001/2026
  // Alternativa, art. 31.I). No depende de la carrera ni de la etapa.
  if (nivel === 'CEA') return 25
  return null
}
