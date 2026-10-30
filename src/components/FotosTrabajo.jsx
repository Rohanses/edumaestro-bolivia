import { useEffect, useState } from 'react'
import Modal from './ui/Modal.jsx'
import { useToast } from './ui/Toast.jsx'
import { claveEstudiante } from '../lib/asistenciaCuaderno.js'
import { borrarFoto, fotosDelGrupo, grupoTrabajo, guardarFoto, idFotoTrabajo } from '../lib/fotosCuaderno.js'
import { AvisoCopiaFotos, BotonCamara, VisorFoto } from './FotosCuaderno.jsx'
import { useUrlsDeFotos } from '../hooks/useUrlsDeFotos.js'

const ddmm = (iso) => (iso ? `${iso.slice(8, 10)}/${iso.slice(5, 7)}` : '')
const ENTREGA = {
  S: { texto: 'Sí', clase: 'bg-success text-white' },
  P: { texto: 'En proceso', clase: 'bg-amber-600 text-white' },
  N: { texto: 'No', clase: 'bg-danger text-white' },
}

/**
 * La foto del trabajo de cada estudiante en una tarea (pedido del dueño,
 * 29 y 30-10-2026). Se quedan en este celular, no en la cuenta: ver
 * lib/fotosCuaderno.js. Al lado va lo que ya se marcó en la tarea.
 */
export default function FotosTrabajo({ abierto, onCerrar, userId, curso, trabajo, notas, cursos, trabajos, onCambio }) {
  const { toast } = useToast()
  const [fotos, setFotos] = useState([])
  const [viendo, setViendo] = useState(null)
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

  const marcaDe = (clave) => notas?.[curso.id]?.[trabajo.fecha]?.[clave]?.[`trabajo:${trabajo.id}`]
  const total = curso.students.length

  return (
    <Modal open={abierto} onClose={onCerrar} title={`📷 Fotos · ${trabajo.titulo}`} size="lg">
      <div className="space-y-3">
        <div className="rounded-xl border border-border bg-surface p-3">
          <div className="flex items-baseline justify-between text-sm">
            <span className="font-semibold text-slate-800">
              {curso.label} · {ddmm(trabajo.fecha)}
            </span>
            <span className="text-slate-600">
              {fotos.length} de {total} con foto
            </span>
          </div>
          <div className="mt-2 h-2 rounded-full bg-slate-200">
            <div
              className="h-2 rounded-full bg-primary"
              style={{ width: `${total ? Math.round((fotos.length / total) * 100) : 0}%` }}
            />
          </div>
          <p className="mt-2 text-xs text-slate-600">
            📱 Se guardan en este celular, achicadas (unos 100 KB cada una). No ocupan espacio en
            pdcfaster.
          </p>
        </div>

        <ul className="divide-y divide-border rounded-xl border border-border">
          {curso.students.map((s) => {
            const clave = claveEstudiante(s, curso)
            const foto = porClave.get(clave)
            const marca = marcaDe(clave)
            const entrega = ENTREGA[String(marca ?? '').toUpperCase()]
            return (
              <li key={clave} className="flex items-center gap-3 px-3 py-2">
                {foto ? (
                  <button
                    type="button"
                    aria-label={`Ver el trabajo de ${s.name}`}
                    onClick={() => setViendo({ foto, nombre: s.name })}
                    className="h-14 w-11 shrink-0 overflow-hidden rounded-md border border-border"
                  >
                    <img src={urls[foto.id]} alt="" className="h-full w-full object-cover" />
                  </button>
                ) : (
                  <BotonCamara
                    onFoto={(a) => guardar(clave, a)}
                    etiqueta={`Tomar foto del trabajo de ${s.name}`}
                    className="flex h-14 w-11 shrink-0 items-center justify-center rounded-md border border-dashed border-slate-400 bg-slate-50 text-lg"
                  >
                    📷
                  </BotonCamara>
                )}
                <span className="min-w-0 flex-1 text-sm text-slate-800">{s.name}</span>
                {entrega ? (
                  <span className={`shrink-0 rounded-md px-2 py-1 text-xs font-semibold ${entrega.clase}`}>
                    {entrega.texto}
                  </span>
                ) : marca !== undefined && marca !== '' ? (
                  <span className="shrink-0 rounded-md bg-slate-200 px-2 py-1 text-xs font-semibold text-slate-700">
                    {marca}/{trabajo.sobre}
                  </span>
                ) : null}
              </li>
            )
          })}
        </ul>

        <AvisoCopiaFotos userId={userId} cursos={cursos} trabajos={trabajos} hayFotos={fotos.length > 0} />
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
