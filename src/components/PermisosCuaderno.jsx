import { useEffect, useMemo, useState } from 'react'
import Modal from './ui/Modal.jsx'
import { useToast } from './ui/Toast.jsx'
import { claveEstudiante } from '../lib/asistenciaCuaderno.js'
import {
  borrarFoto,
  borrarTodasLasFotos,
  fotosDelTipo,
  guardarFoto,
  idFotoPermiso,
} from '../lib/fotosCuaderno.js'
import {
  AVISO_RECHAZADA,
  TOPE_PERMISOS,
  borrarPermisoDeLaNube,
  borrarTodosLosPermisosDeLaNube,
  cabeEnLaCuenta,
  subirPermisosPendientes,
  traerPermisosDeLaNube,
} from '../lib/permisosNube.js'
import { AvisoCopiaFotos, BotonCamara, VisorFoto } from './FotosCuaderno.jsx'
import { useUrlsDeFotos } from '../hooks/useUrlsDeFotos.js'

const MESES = ['Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio', 'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre']
const DIAS = ['dom', 'lun', 'mar', 'mié', 'jue', 'vie', 'sáb']
const conDia = (iso) => `${DIAS[new Date(`${iso}T12:00:00`).getDay()]} ${iso.slice(8, 10)}/${iso.slice(5, 7)}`

/**
 * Los permisos de las licencias, con su foto (29-10-2026). Lista también las
 * licencias que todavía no tienen foto, para completarlas.
 *
 * Las fotos de permisos suben a la cuenta (lib/permisosNube.js); aquí se ve
 * cuáles esperan señal, se traen a un celular nuevo y se borra todo al cerrar
 * la gestión: son datos de menores y no deben quedarse para siempre.
 */
export default function PermisosCuaderno({ abierto, onCerrar, userId, cursos = [], marcas = {}, trabajos = {}, onCambio }) {
  const { toast, confirmar } = useToast()
  const [fotos, setFotos] = useState([])
  const [cursoId, setCursoId] = useState('todos')
  const [viendo, setViendo] = useState(null)
  const [ocupado, setOcupado] = useState(false)
  const [hayFotosDeTareas, setHayFotosDeTareas] = useState(false)
  const urls = useUrlsDeFotos(fotos)

  const [version, setVersion] = useState(0)
  useEffect(() => {
    let vivo = true
    Promise.all([fotosDelTipo(userId, 'permiso'), fotosDelTipo(userId, 'trabajo')]).then(([p, t]) => {
      if (!vivo) return
      setFotos(p)
      setHayFotosDeTareas(t.length > 0)
    })
    return () => {
      vivo = false
    }
  }, [userId, version])

  const nombreDe = useMemo(() => {
    const m = new Map()
    for (const c of cursos) for (const s of c.students ?? []) m.set(`${c.id}|${claveEstudiante(s, c)}`, s.name)
    return m
  }, [cursos])
  const etiquetaDe = (id) => cursos.find((c) => c.id === id)?.label ?? ''

  // Las fotos y las licencias sin foto, juntas, de la más reciente a la más vieja.
  const filas = useMemo(() => {
    const conFoto = new Map(fotos.map((f) => [`${f.cursoId}|${f.fecha}|${f.clave}`, f]))
    const salida = fotos.map((f) => ({ cursoId: f.cursoId, fecha: f.fecha, clave: f.clave, foto: f }))
    for (const c of cursos) {
      for (const [fecha, porClave] of Object.entries(marcas?.[c.id] ?? {})) {
        for (const [clave, m] of Object.entries(porClave ?? {})) {
          if (m === 'L' && !conFoto.has(`${c.id}|${fecha}|${clave}`)) salida.push({ cursoId: c.id, fecha, clave, foto: null })
        }
      }
    }
    return salida
      .filter((x) => cursoId === 'todos' || x.cursoId === cursoId)
      .sort((a, b) => b.fecha.localeCompare(a.fecha))
  }, [fotos, cursos, marcas, cursoId])

  const porMes = []
  for (const f of filas) {
    const mes = f.fecha.slice(0, 7)
    if (porMes.at(-1)?.mes !== mes) porMes.push({ mes, filas: [] })
    porMes.at(-1).filas.push(f)
  }

  const subidas = fotos.filter((f) => f.subida).length
  const rechazadas = fotos.filter((f) => !f.subida && f.rechazada).length
  const pendientes = fotos.length - subidas - rechazadas

  const cambio = async () => {
    setVersion((v) => v + 1)
    onCambio?.()
  }
  const guardar = async (fila, archivo) => {
    try {
      const foto = await guardarFoto(
        userId,
        { id: idFotoPermiso(fila.cursoId, fila.fecha, fila.clave), tipo: 'permiso', cursoId: fila.cursoId, fecha: fila.fecha, clave: fila.clave },
        archivo,
      )
      await subirPermisosPendientes(userId).catch(() => {})
      await cambio()
      if (!cabeEnLaCuenta(foto.blob)) toast(AVISO_RECHAZADA, 'error')
    } catch (e) {
      toast(`No se pudo guardar la foto: ${e.message}`, 'error')
    }
  }
  const subir = async () => {
    setOcupado(true)
    const { subidas: n, pendientes: quedan, rechazadas: malas = 0 } = await subirPermisosPendientes(userId).catch(() => ({ subidas: 0, pendientes: pendientes }))
    setOcupado(false)
    await cambio()
    if (malas) toast(AVISO_RECHAZADA, 'error')
    toast(
      quedan ? `Subieron ${n}. Quedan ${quedan}: revisa tu señal (o el tope de ${TOPE_PERMISOS} fotos).` : n || !malas ? 'Todos tus permisos están en tu cuenta.' : 'No había permisos para subir.',
      quedan ? 'info' : 'exito',
    )
  }
  const traer = async () => {
    setOcupado(true)
    try {
      const yaEstan = new Set(fotos.map((f) => `${f.cursoId}|${f.fecha}|${f.clave}`))
      const n = await traerPermisosDeLaNube({
        userId,
        cursos,
        claveDe: claveEstudiante,
        yaEstan,
        guardar: (datos, blob) =>
          guardarFoto(userId, { ...datos, id: idFotoPermiso(datos.cursoId, datos.fecha, datos.clave) }, blob),
      })
      await cambio()
      toast(n ? `Se trajeron ${n} permisos de tu cuenta.` : 'No había permisos nuevos en tu cuenta.', n ? 'exito' : 'info')
    } catch (e) {
      toast(e.message, 'error')
    } finally {
      setOcupado(false)
    }
  }
  const quitar = async (foto) => {
    setViendo(null)
    await borrarFoto(userId, foto.id)
    await borrarPermisoDeLaNube(userId, foto).catch(() => {})
    await cambio()
  }
  const borrarTodo = async () => {
    const ok = await confirmar({
      titulo: 'Borrar todas las fotos',
      mensaje:
        'Se borran de este celular las fotos de permisos y de tareas, y los permisos guardados en tu cuenta. Guarda antes una copia si las necesitas. No se puede deshacer.',
      textoConfirmar: 'Borrar todo',
      peligro: true,
    })
    if (!ok) return
    setOcupado(true)
    try {
      await borrarTodosLosPermisosDeLaNube(userId)
      await borrarTodasLasFotos(userId)
      await cambio()
      toast('Se borraron todas las fotos.', 'exito')
    } catch (e) {
      toast(`No se pudo borrar todo: ${e.message}`, 'error')
    } finally {
      setOcupado(false)
    }
  }

  return (
    <Modal open={abierto} onClose={onCerrar} title="📎 Permisos (licencias)" size="lg">
      <div className="space-y-3">
        <p className="rounded-lg bg-accent-soft px-3 py-2 text-xs text-slate-700">
          ¿Buscas las fotos de las tareas? Están en «📷 Tarea y fotos» de cada clase en «Hoy en
          clase», o en la tarjeta «Tareas y fotos».
        </p>
        <div className="flex flex-wrap gap-1.5">
          {[{ id: 'todos', label: 'Todos los cursos' }, ...cursos].map((c) => (
            <button
              key={c.id}
              type="button"
              aria-pressed={cursoId === c.id}
              onClick={() => setCursoId(c.id)}
              className={`rounded-full px-3 py-1.5 text-sm ${
                cursoId === c.id ? 'bg-primary font-semibold text-white' : 'border border-border bg-card text-slate-700'
              }`}
            >
              {c.label}
            </button>
          ))}
        </div>

        <div className="rounded-xl border border-border bg-surface p-3 text-sm">
          <div className="flex items-baseline justify-between">
            <span className="font-semibold text-slate-800">Permisos en tu cuenta</span>
            <span className="text-slate-600">
              {subidas} de {TOPE_PERMISOS}
            </span>
          </div>
          <div className="mt-2 h-2 rounded-full bg-slate-200">
            <div className="h-2 rounded-full bg-primary" style={{ width: `${Math.min(100, (subidas / TOPE_PERMISOS) * 100)}%` }} />
          </div>
          <p className="mt-2 text-xs text-slate-600">
            🔒 Sólo tú puedes verlos: no tienen enlace público ni se comparten con las familias.
          </p>
          <div className="mt-2 flex flex-wrap gap-2">
            {pendientes ? (
              <button
                type="button"
                disabled={ocupado}
                onClick={subir}
                className="rounded-lg border border-primary/40 px-3 py-1.5 text-xs font-semibold text-primary"
              >
                Subir {pendientes} que esperan señal
              </button>
            ) : null}
            <button
              type="button"
              disabled={ocupado}
              onClick={traer}
              className="rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-slate-700"
            >
              ¿Celular nuevo? Traer mis permisos
            </button>
          </div>
        </div>

        {porMes.length ? (
          porMes.map(({ mes, filas: delMes }) => (
            <div key={mes}>
              <p className="mb-1 text-xs font-bold uppercase tracking-wide text-slate-500">
                {MESES[Number(mes.slice(5, 7)) - 1]} · {delMes.length} {delMes.length === 1 ? 'licencia' : 'licencias'}
              </p>
              <ul className="divide-y divide-border rounded-xl border border-border">
                {delMes.map((fila) => {
                  const nombre = nombreDe.get(`${fila.cursoId}|${fila.clave}`) ?? 'Estudiante'
                  return (
                    <li key={`${fila.cursoId}|${fila.fecha}|${fila.clave}`} className="flex items-center gap-3 px-3 py-2">
                      {fila.foto ? (
                        <button
                          type="button"
                          aria-label={`Ver el permiso de ${nombre}`}
                          onClick={() => setViendo({ foto: fila.foto, nombre })}
                          className="h-14 w-11 shrink-0 overflow-hidden rounded-md border border-border"
                        >
                          <img src={urls[fila.foto.id]} alt="" className="h-full w-full object-cover" />
                        </button>
                      ) : (
                        <BotonCamara
                          onFoto={(a) => guardar(fila, a)}
                          etiqueta={`Foto del permiso de ${nombre}`}
                          className="flex h-14 w-11 shrink-0 items-center justify-center rounded-md border border-dashed border-slate-400 bg-slate-50 text-lg"
                        >
                          📷
                        </BotonCamara>
                      )}
                      <div className="min-w-0 flex-1">
                        <p className="text-sm font-medium text-slate-800">{nombre}</p>
                        <p className="text-xs text-slate-500">
                          {etiquetaDe(fila.cursoId)} · {conDia(fila.fecha)}
                        </p>
                        <p
                          className={`text-xs font-semibold ${
                            !fila.foto
                              ? 'text-primary'
                              : fila.foto.subida
                                ? 'text-success'
                                : fila.foto.rechazada
                                  ? 'text-danger'
                                  : 'text-amber-700'
                          }`}
                        >
                          {!fila.foto
                            ? 'Sin foto: toca 📷 para añadirla'
                            : fila.foto.subida
                              ? 'Guardado en tu cuenta'
                              : fila.foto.rechazada
                                ? 'Sólo en este celular: no se pudo subir, tómala de nuevo'
                                : 'En este celular, esperando señal'}
                        </p>
                      </div>
                    </li>
                  )
                })}
              </ul>
            </div>
          ))
        ) : (
          <p className="rounded-xl border border-dashed border-border p-4 text-center text-sm text-slate-500">
            Todavía no hay licencias. Al marcar L en Pasar lista aparece «📷 Foto del permiso».
          </p>
        )}

        <AvisoCopiaFotos userId={userId} cursos={cursos} trabajos={trabajos} hayFotos={fotos.length > 0 || hayFotosDeTareas} />

        <button
          type="button"
          disabled={ocupado}
          onClick={borrarTodo}
          className="w-full rounded-lg border border-danger px-3 py-2 text-sm font-semibold text-danger"
        >
          Borrar todas las fotos (permisos y tareas)
        </button>
      </div>

      <VisorFoto
        url={viendo ? urls[viendo.foto.id] : null}
        titulo={viendo ? `Permiso de ${viendo.nombre} · ${conDia(viendo.foto.fecha)}` : ''}
        onCerrar={() => setViendo(null)}
        acciones={
          viendo ? (
            <button
              type="button"
              onClick={() => quitar(viendo.foto)}
              className="rounded-lg border border-white/50 px-3 py-2 text-sm font-semibold text-white"
            >
              Quitar la foto
            </button>
          ) : null
        }
      />
    </Modal>
  )
}

