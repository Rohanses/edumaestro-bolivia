import { useEffect, useState } from 'react'
import Modal from './ui/Modal.jsx'
import { useToast } from './ui/Toast.jsx'
import { claveEstudiante } from '../lib/asistenciaCuaderno.js'
import { productoDeTrabajo } from '../lib/clasesDelMes.js'
import { completarClase, ponerNota } from '../lib/notasDeClase.js'
import { borrarFoto, fotosDelGrupo, grupoTrabajo, guardarFoto, idFotoTrabajo } from '../lib/fotosCuaderno.js'
import { AvisoCopiaFotos, BotonCamara, VisorFoto } from './FotosCuaderno.jsx'
import { useUrlsDeFotos } from '../hooks/useUrlsDeFotos.js'

const ddmm = (iso) => (iso ? `${iso.slice(8, 10)}/${iso.slice(5, 7)}` : '')
const ENTREGA = [
  { valor: 'S', texto: 'Sí', activa: 'border-success bg-success text-white' },
  { valor: 'P', texto: 'P', titulo: 'En proceso', activa: 'border-amber-600 bg-amber-600 text-white' },
  { valor: 'N', texto: 'No', activa: 'border-danger bg-danger text-white' },
]

/**
 * Una tarea, estudiante por estudiante: lo que entregó y la foto de su trabajo
 * en la misma fila (pedido del dueño, 29, 30 y 31-10-2026: «no pude encontrar»
 * las fotos). Antes la nota se ponía en «Evaluar la clase» y la foto en otra
 * ventana, a la que sólo se llegaba volviendo a abrir la herramienta.
 *
 * Las fotos se quedan en este celular, no en la cuenta: ver lib/fotosCuaderno.js.
 */
export default function FotosTrabajo({
  abierto,
  onCerrar,
  userId,
  curso,
  trabajo,
  notas,
  onNotas,
  onCalificar,
  cursos,
  trabajos,
  onCambio,
}) {
  const { toast } = useToast()
  const [fotos, setFotos] = useState([])
  const [viendo, setViendo] = useState(null)
  // «Fotografiar uno tras otro»: quiénes se saltaron en esta vuelta.
  const [seguido, setSeguido] = useState(false)
  const [saltados, setSaltados] = useState(() => new Set())
  const urls = useUrlsDeFotos(fotos)

  const [version, setVersion] = useState(0)
  const cargar = () => setVersion((v) => v + 1)
  useEffect(() => {
    let vivo = true
    fotosDelGrupo(userId, grupoTrabajo(curso.id, trabajo.id)).then((f) => vivo && setFotos(f))
    return () => {
      vivo = false
    }
  }, [userId, curso.id, trabajo.id, version])

  const porClave = new Map(fotos.map((f) => [f.clave, f]))
  const guardar = async (clave, archivo) => {
    try {
      await guardarFoto(
        userId,
        { id: idFotoTrabajo(curso.id, trabajo.id, clave), tipo: 'trabajo', cursoId: curso.id, trabajoId: trabajo.id, fecha: trabajo.fecha, clave },
        archivo,
      )
      cargar()
      onCambio?.()
    } catch (e) {
      toast(`No se pudo guardar la foto: ${e.message}`, 'error')
    }
  }
  const quitar = async (foto) => {
    setViendo(null)
    await borrarFoto(userId, foto.id)
    cargar()
    onCambio?.()
  }

  const producto = productoDeTrabajo(trabajo)
  const marcaDe = (clave) => notas?.[curso.id]?.[trabajo.fecha]?.[clave]?.[producto.id]
  const marcar = (clave, valor) =>
    onNotas?.(ponerNota(notas, { cursoId: curso.id, fecha: trabajo.fecha, clave, productoId: producto.id, valor }))
  const losDemas = () => {
    onNotas?.(
      completarClase(notas, {
        cursoId: curso.id,
        fecha: trabajo.fecha,
        curso,
        producto,
        claveDe: (e) => claveEstudiante(e, curso),
      }),
    )
  }
  const total = curso.students.length
  const conMarca = curso.students.filter((s) => {
    const m = marcaDe(claveEstudiante(s, curso))
    return m !== undefined && m !== ''
  }).length
  const entregaron = curso.students.filter((s) => {
    const m = String(marcaDe(claveEstudiante(s, curso)) ?? '').toUpperCase()
    return trabajo.medicion === 'entrega' ? m === 'S' || m === 'P' : m !== ''
  }).length
  const conCamara = Boolean(userId)
  // El que sigue sin foto (y que no dijo «No» ni se saltó).
  const siguiente = curso.students.find((s) => {
    const clave = claveEstudiante(s, curso)
    return !porClave.has(clave) && !saltados.has(clave) && String(marcaDe(clave) ?? '').toUpperCase() !== 'N'
  })

  return (
    <Modal open={abierto} onClose={onCerrar} title={`📷 ${trabajo.titulo}`} size="lg">
      <div className="space-y-3">
        <div className="rounded-xl border border-border bg-surface p-3">
          <div className="flex items-baseline justify-between gap-2 text-sm">
            <span className="font-semibold text-slate-800">
              {curso.label} · {ddmm(trabajo.fecha)}
            </span>
            <span className="text-slate-600">
              {conCamara ? `${fotos.length} de ${total} con foto · ` : ''}
              {trabajo.medicion === 'entrega' ? `${entregaron} entregaron` : `${conMarca} con nota`}
            </span>
          </div>
          {conCamara ? (
            <div className="mt-2 h-2 rounded-full bg-slate-200">
              <div
                className="h-2 rounded-full bg-primary"
                style={{ width: `${total ? Math.round((fotos.length / total) * 100) : 0}%` }}
              />
            </div>
          ) : null}
        </div>

        {seguido && conCamara ? (
          <div className="rounded-xl border-2 border-accent bg-accent-soft p-3">
            {siguiente ? (
              <>
                <p className="text-xs text-slate-600">Ahora:</p>
                <p className="text-base font-bold text-slate-800">{siguiente.name}</p>
                <div className="mt-2 flex gap-2">
                  <BotonCamara
                    onFoto={(a) => guardar(claveEstudiante(siguiente, curso), a)}
                    etiqueta={`Tomar foto del trabajo de ${siguiente.name}`}
                    className="flex-1 rounded-xl bg-primary px-3 py-3 text-sm font-bold text-white"
                  >
                    📷 Tomar la foto
                  </BotonCamara>
                  <button
                    type="button"
                    onClick={() => setSaltados((x) => new Set(x).add(claveEstudiante(siguiente, curso)))}
                    className="rounded-xl border border-border bg-card px-3 py-3 text-sm font-semibold text-slate-700"
                  >
                    Saltar
                  </button>
                </div>
              </>
            ) : (
              <p className="text-sm font-semibold text-slate-800">
                ✅ Listo: ya no queda nadie sin foto{saltados.size ? ` (saltaste ${saltados.size})` : ''}.
              </p>
            )}
            <button
              type="button"
              onClick={() => {
                setSeguido(false)
                setSaltados(new Set())
              }}
              className="mt-2 text-xs font-semibold text-primary underline"
            >
              Terminar
            </button>
          </div>
        ) : null}

        <ul className="divide-y divide-border rounded-xl border border-border">
          {curso.students.map((s) => {
            const clave = claveEstudiante(s, curso)
            const foto = porClave.get(clave)
            const marca = marcaDe(clave)
            return (
              <li key={clave} className="flex items-center gap-1.5 px-2 py-2 sm:gap-2 sm:px-3">
                <span className="min-w-0 flex-1 text-sm text-slate-800">{s.name}</span>
                {trabajo.medicion === 'entrega' ? (
                  <span className="flex shrink-0 gap-1" role="group" aria-label={`Entrega de ${s.name}`}>
                    {ENTREGA.map((e) => {
                      const activa = String(marca ?? '').toUpperCase() === e.valor
                      return (
                        <button
                          key={e.valor}
                          type="button"
                          aria-pressed={activa}
                          aria-label={`${s.name}: ${e.titulo ?? e.texto}`}
                          title={e.titulo ?? e.texto}
                          onClick={() => marcar(clave, activa ? '' : e.valor)}
                          className={`h-9 min-w-9 rounded-lg border px-1.5 text-xs font-bold ${activa ? e.activa : 'border-border bg-card text-slate-500'}`}
                        >
                          {e.texto}
                        </button>
                      )
                    })}
                  </span>
                ) : (
                  <label className="flex shrink-0 items-center gap-1 text-xs text-slate-500">
                    <input
                      type="text"
                      inputMode="numeric"
                      aria-label={`Puntaje de ${s.name}`}
                      value={marca ?? ''}
                      onChange={(event) => {
                        const v = event.target.value.replace(/\D/g, '')
                        marcar(clave, v === '' ? '' : String(Math.min(Number(v), Number(trabajo.sobre) || Number(v))))
                      }}
                      className="h-9 w-12 rounded-lg border border-slate-300 bg-card text-center text-sm text-slate-800"
                    />
                    /{trabajo.sobre}
                  </label>
                )}
                {!conCamara ? null : foto ? (
                  <button
                    type="button"
                    aria-label={`Ver el trabajo de ${s.name}`}
                    onClick={() => setViendo({ foto, nombre: s.name })}
                    className="h-11 w-10 shrink-0 overflow-hidden rounded-md border-2 border-success"
                  >
                    <img src={urls[foto.id]} alt="" className="h-full w-full object-cover" />
                  </button>
                ) : (
                  <BotonCamara
                    onFoto={(a) => guardar(clave, a)}
                    etiqueta={`Tomar foto del trabajo de ${s.name}`}
                    className="flex h-11 w-10 shrink-0 items-center justify-center rounded-md border-2 border-dashed border-accent bg-accent-soft text-lg"
                  >
                    📷
                  </BotonCamara>
                )}
              </li>
            )
          })}
        </ul>

        <div className="grid gap-2 sm:grid-cols-2">
          {onNotas && conMarca < total ? (
            <button
              type="button"
              onClick={losDemas}
              className="rounded-xl border border-border bg-card px-3 py-2.5 text-sm font-semibold text-slate-700 hover:border-primary hover:text-primary"
            >
              {trabajo.medicion === 'entrega' ? '✅ Los demás entregaron' : `✅ Los demás con ${trabajo.sobre}/${trabajo.sobre}`}
            </button>
          ) : null}
          {conCamara && !seguido && fotos.length < total ? (
            <button
              type="button"
              onClick={() => setSeguido(true)}
              className="rounded-xl border-2 border-accent bg-accent-soft px-3 py-2.5 text-sm font-bold text-accent-strong"
            >
              📷 Fotografiar uno tras otro
            </button>
          ) : null}
        </div>

        {conCamara ? (
          <p className="text-xs text-slate-500">
            📱 Las fotos se guardan en este celular, achicadas (unos 100 KB cada una). No ocupan
            espacio en pdcfaster.
          </p>
        ) : null}
        <AvisoCopiaFotos userId={userId} cursos={cursos} trabajos={trabajos} hayFotos={fotos.length > 0} />
        {onCalificar ? (
          <button
            type="button"
            onClick={() => onCalificar(curso.id, trabajo.fecha, producto.id)}
            className="text-xs font-semibold text-primary underline"
          >
            Ver en «Evaluar la clase»
          </button>
        ) : null}
      </div>

      <VisorFoto
        url={viendo ? urls[viendo.foto.id] : null}
        titulo={viendo ? `${viendo.nombre} · ${trabajo.titulo}` : ''}
        onCerrar={() => setViendo(null)}
        acciones={
          viendo ? (
            <>
              <BotonCamara
                onFoto={(a) => {
                  const clave = viendo.foto.clave
                  setViendo(null)
                  guardar(clave, a)
                }}
                className="rounded-lg bg-white px-3 py-2 text-sm font-semibold text-slate-800"
              >
                Tomar otra
              </BotonCamara>
              <button
                type="button"
                onClick={() => quitar(viendo.foto)}
                className="rounded-lg border border-white/50 px-3 py-2 text-sm font-semibold text-white"
              >
                Quitar la foto
              </button>
            </>
          ) : null
        }
      />
    </Modal>
  )
}
