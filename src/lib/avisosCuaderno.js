import { dentro, resumenEntregas, semanasDeLaAusencia } from './ausenciasCuaderno.js'
import { desdeISO, aISO } from './calendarioEscolar.js'

/**
 * Lo que conviene hacer ahora en el cuaderno, en una lista corta y accionable.
 *
 * POR QUÉ. Las partes del cuaderno ya estaban conectadas por dentro, pero nada
 * lo decía: el maestro descubría el día del cierre que una semana no tenía PDC,
 * que una lista quedó sin pasar o que las tareas de un ausente nunca se
 * anotaron (revisión del recorrido, 30-09-2026). Cada aviso lleva su acción.
 *
 * @returns [{ tipo, texto, ...lo que necesita la acción }], lo más urgente primero
 */
const ddmm = (iso) => `${iso.slice(8, 10)}/${iso.slice(5, 7)}`
const DIAS_ATRAS = 14

export function avisosDelCuaderno({
  grupos = [],
  periodos = [],
  planDe,
  fechasDe,
  fechasDePeriodo,
  clasesDe,
  marcas = {},
  notas = {},
  ausencias = {},
  diasSinClases = {},
  claveDe,
  usarPDC = true,
  mesesSinConfirmar = [],
  ahora = new Date(),
}) {
  const hoy = aISO(ahora)
  const limite = aISO(new Date(desdeISO(hoy).getTime() - DIAS_ATRAS * 86400000))
  const avisos = []

  for (const g of grupos) {
    // 0. Sin días de clase no hay nada que avisar… salvo eso mismo: sin
    // calendario, «todo al día» mentía.
    if (!(fechasDe?.(g) ?? []).length) {
      avisos.push({
        tipo: 'calendario',
        prioridad: 0,
        cursoId: g.id,
        texto: `${g.label}: todavía no tiene días de clase en el calendario.`,
      })
      continue
    }
    // 1. El PDC de las clases que vienen.
    if (usarPDC) {
      for (const p of periodos) {
        const plan = planDe?.(g, p)
        // Ningún PDC en el trimestre que viene: antes no se decía nada, porque
        // sólo se avisaba del que faltaba entre los tres.
        if (!plan && (fechasDePeriodo?.(g, p) ?? []).some((f) => f >= hoy)) {
          avisos.push({
            tipo: 'pdc',
            prioridad: 1,
            cursoId: g.id,
            periodoId: p.id,
            num: 1,
            texto: `${g.label}: no tiene ningún PDC conectado para ${p.label ?? 'este trimestre'}.`,
          })
          break
        }
        const tramo = plan?.avance?.find((t) => (t.fechas ?? []).some((f) => f >= hoy))
        // Sólo el trimestre en curso: si su PDC está, no se salta al siguiente
        // a reclamar uno que todavía no toca.
        if (tramo?.tienePdc) break
        if (tramo && !tramo.tienePdc) {
          const desde = (tramo.fechas ?? []).find((f) => f >= hoy)
          avisos.push({
            tipo: 'pdc',
            prioridad: 1,
            cursoId: g.id,
            periodoId: p.id,
            num: tramo.num,
            texto: `${g.label}: falta el PDC ${tramo.num} para las clases desde el ${ddmm(desde)}.`,
          })
          break
        }
      }
    }

    // 2. Listas de los últimos días sin pasar. Un día sin clases (reunión,
    // paro…) no tiene lista que pasar.
    const sinLista = (fechasDe?.(g) ?? []).filter(
      (f) => f < hoy && f >= limite && !diasSinClases?.[f] && !Object.keys(marcas?.[g.id]?.[f] ?? {}).length,
    )
    if (sinLista.length) {
      avisos.push({
        tipo: 'lista',
        prioridad: 2,
        cursoId: g.id,
        fecha: sinLista.at(-1),
        texto: `${g.label}: ${
          sinLista.length === 1
            ? `la lista del ${ddmm(sinLista[0])} está sin pasar`
            : `${sinLista.length} listas sin pasar (${sinLista.map(ddmm).join(', ')})`
        }.`,
      })
    }

    // 3. Tareas a distancia cuya foto ya debía llegar y no se anotó.
    // Las clases sólo se arman si el curso tiene ausentes: armarlas cuesta y
    // los avisos se calculan en cada toque de la pantalla.
    const conAusencia = Object.keys(ausencias?.[g.id] ?? {}).length > 0
    const clases = conAusencia ? (clasesDe?.(g) ?? []) : []
    for (const s of conAusencia ? (g.students ?? []) : []) {
      const clave = claveDe(s, g)
      const a = ausencias?.[g.id]?.[clave]
      if (!a) continue
      const vencidas = semanasDeLaAusencia(clases, a).filter((x) => x.entrega < hoy)
      const { pendientes } = resumenEntregas({
        notasCurso: notas?.[g.id],
        clave,
        clases: vencidas.map((x) => x.clases[0]),
      })
      if (pendientes)
        avisos.push({
          tipo: 'tareas',
          prioridad: 3,
          cursoId: g.id,
          texto: `${s.name} (${g.label}): ${pendientes} ${
            pendientes === 1 ? 'semana de tareas' : 'semanas de tareas'
          } sin anotar${dentro(a, hoy) ? '' : ' (ya volvió)'}.`,
        })
    }
  }

  // 4. PDC (meses) con notas que no llegan al registro hasta confirmarlos.
  if (mesesSinConfirmar.length)
    avisos.push({
      tipo: 'confirmar',
      prioridad: 4,
      texto: `${mesesSinConfirmar.length} PDC con notas sin confirmar (${mesesSinConfirmar
        .slice(0, 3)
        .join(', ')}): no llegan a la nota del trimestre hasta que cierres cada PDC.`,
    })

  return avisos.sort((a, b) => a.prioridad - b.prioridad)
}
