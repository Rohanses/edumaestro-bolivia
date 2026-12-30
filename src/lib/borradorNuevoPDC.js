/**
 * El borrador con el que «Nuevo PDC» arranca ya configurado.
 *
 * POR QUÉ. En el cuaderno, un PDC que falta sólo decía «Falta»: el maestro tenía
 * que ir a «Nuevo PDC» y volver a escribir nivel, grado, área, trimestre y N°
 * —los cinco datos que el cuaderno ya sabe— o perder la lista al salir. Aquí se
 * deja listo el borrador para abrir el editor en otra pestaña (pedido del
 * usuario, 22-09-2026).
 *
 * Es la misma clave que usa `clonarPDC.js`: el editor restaura lo que encuentre.
 */
import { borradorSiguiente, rutaDelBorrador } from './siguientePDC.js'

export const CLAVE_BORRADOR_PDC = 'edumaestro:borrador-pdc'

const SEMANAS_VACIAS = () =>
  [0, 1, 2, 3].map(() => ({ contenido: null, secuencia: null, periodos: null }))

/** El nivel del SIE («Primaria Comunitaria Vocacional») como lo nombra el editor. */
export function nivelDelEditor(nivel) {
  const n = String(nivel ?? '').toLowerCase()
  if (n.includes('inicial')) return 'Inicial'
  if (n.includes('secundaria')) return 'Secundaria'
  if (n.includes('primaria')) return 'Primaria'
  return ''
}

/** El grado como lo espera el editor: sólo el número y el símbolo («4°»). */
export const gradoDelEditor = (grado) => {
  const n = String(grado ?? '').match(/\d{1,2}/)?.[0]
  return n ? `${n}°` : ''
}

/**
 * Arma el borrador de un PDC que todavía no existe. Devuelve null si falta algo
 * imprescindible: sin nivel, grado o área el editor abriría en blanco y sería
 * peor que no ofrecerlo.
 */
export function borradorNuevoPDC({ nivel, grado, paralelo, area, trimestre, numPdc, config = {} }) {
  const nivelEditor = nivelDelEditor(nivel)
  const gradoEditor = gradoDelEditor(grado)
  if (!nivelEditor || !gradoEditor || !area) return null
  return {
    datos: {
      nivel: nivelEditor,
      areas_iniciales: [area],
      grado: gradoEditor,
      paralelo: String(paralelo ?? '')
        .replace(/pendiente/i, '')
        .trim(),
      // Acepta el número o el id del periodo del cuaderno («trimestre-3»).
      trimestre: Number(String(trimestre ?? '').match(/\d+/)?.[0]) || 1,
      num_pdc: Number(numPdc) || 1,
      periodos_semana: 4,
      fecha_inicio: '',
      fecha_fin: '',
      distrito: config.distrito ?? '',
      unidad_educativa: config.institucion ?? '',
      director: config.director ?? '',
      maestro: config.maestro ?? '',
      // Lo pide el cuaderno para su curso: es de los del maestro (05-11-2026).
      destino: 'mios',
    },
    pdc: {
      areas: [
        {
          area,
          objetivo: null,
          objetivoHolistico: '',
          temas: [],
          periodos: null,
          semanas: SEMANAS_VACIAS(),
        },
      ],
    },
    ts: Date.now(),
  }
}

/**
 * El PDC que falta en el cuaderno, armado como el siguiente de su anterior
 * (dueño, 30-12-2026: «pueden armar PDC secuencialmente para los 3 meses de
 * cada trimestre y para los 3 trimestres, pero que solo se arme para el
 * cuaderno desde el cuaderno y con la misma cualidad»). Del anterior trae lo
 * que «Sigue donde quedaste» trae en Mis PDC: sus áreas, adaptaciones, formato
 * y hoja, y abre con un solo botón para armarlo. Del cuaderno, el curso, el
 * N° y el encabezado. Si el anterior no encaja (otro número, otro editor), el
 * borrador del cuaderno queda como estaba.
 */
export function siguienteEnElCuaderno(base, anterior) {
  if (!base || !anterior) return base
  const sig = borradorSiguiente(anterior, { paraCuaderno: true })
  if (!sig || rutaDelBorrador(sig) !== '/nuevo-pdc') return base
  if (
    sig.datos.trimestre !== base.datos.trimestre ||
    Number(sig.datos.num_pdc) !== Number(base.datos.num_pdc) ||
    sig.datos.nivel !== base.datos.nivel ||
    gradoDelEditor(sig.datos.grado) !== base.datos.grado
  )
    return base
  const deCuaderno = Object.fromEntries(
    ['paralelo', 'distrito', 'unidad_educativa', 'director', 'maestro']
      .filter((k) => base.datos[k])
      .map((k) => [k, base.datos[k]]),
  )
  return {
    ...sig,
    datos: { ...sig.datos, grado: base.datos.grado, ...deCuaderno, destino: 'mios' },
    // El N° es el del lugar vacío del cuaderno: el editor no lo vuelve a sugerir.
    numFijo: true,
    ts: Date.now(),
  }
}

/** Deja el borrador en este equipo para que «Nuevo PDC» lo restaure. */
export function guardarBorradorNuevoPDC(borrador) {
  if (!borrador) return false
  try {
    localStorage.setItem(CLAVE_BORRADOR_PDC, JSON.stringify(borrador))
    return true
  } catch {
    return false
  }
}

/**
 * Deja en este equipo un borrador que vino de la cuenta, para que «Nuevo PDC»
 * lo abra donde el maestro lo dejó (aunque haya sido en otro aparato).
 */
export function restaurarBorradorDeCuenta({ id, payload }) {
  // El plan semestral de CEA, a su página (06-10-2026).
  if (payload?.tipo === 'cea-semestral') {
    try {
      localStorage.setItem(
        'edumaestro:borrador-cea-semestral',
        JSON.stringify({ ...payload, borradorId: id, ts: Date.now() }),
      )
    } catch {
      /* sin almacenamiento: se abre la página vacía */
    }
    return '/plan-semestral-cea'
  }
  // El multigrado tiene su editor y su borrador (05-10-2026): devuelve a dónde ir.
  if (payload?.tipo === 'multigrado') {
    try {
      localStorage.setItem(
        'edumaestro:borrador-pdc-multigrado',
        JSON.stringify({ ...payload, borradorId: id, ts: Date.now() }),
      )
    } catch {
      /* sin almacenamiento: se abre el editor vacío */
    }
    return '/nuevo-pdc-multigrado'
  }
  guardarBorradorNuevoPDC({ ...payload, borradorId: id, ts: Date.now() })
  return '/nuevo-pdc'
}
