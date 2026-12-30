import { useState } from 'react'
import { useCarga } from '../../hooks/useCarga.js'
import Button from '../ui/Button.jsx'
import Card from '../ui/Card.jsx'
import Select from '../ui/Select.jsx'
import { useToast } from '../ui/Toast.jsx'
import {
  anularInvitacion,
  asignacionesDe,
  asignarCurso,
  crearInvitacion,
  invitacionesDe,
  personalDe,
  quitarAsignacion,
} from '../../lib/direccion/consultas.js'
import { nombreCurso } from '../../lib/direccion/reglas.js'
import {
  ROLES_INVITABLES,
  codigoLegible,
  cursosDeDocente,
  mensajeInvitacion,
  nombreRol,
} from '../../lib/direccion/personal.js'

/**
 * Personal del colegio (datos por colegio, paso 3, 30-12-2026). El director
 * crea un código por rol y lo manda por WhatsApp; quien lo canjea en
 * «Unirme a mi colegio» queda con ese rol en ESTA unidad educativa. Nadie se
 * suma solo: así la base sabe de verdad quién es de cada colegio.
 */
export default function Personal({ ue, config }) {
  const { toast } = useToast()
  const [version, setVersion] = useState(0)
  const [rol, setRol] = useState('docente')
  const { data, error } = useCarga(`direccion-personal:${ue.id}|${version}`, async () => {
    const [personal, codigos, asignaciones] = await Promise.all([
      personalDe(ue.id),
      invitacionesDe(ue.id),
      asignacionesDe(ue.id),
    ])
    return { personal, codigos, asignaciones }
  })
  const recargar = () => setVersion((v) => v + 1)

  async function crear() {
    try {
      const usos = ROLES_INVITABLES.find((r) => r.id === rol)?.usos ?? 1
      await crearInvitacion(ue.id, rol, usos)
      recargar()
    } catch (e) {
      toast(e.message, 'error')
    }
  }
  async function anular(id) {
    try {
      await anularInvitacion(id)
      recargar()
    } catch (e) {
      toast(e.message, 'error')
    }
  }

  // Paso 4: la dirección asigna los cursos de cada docente; él ve sólo esos.
  const cambiar =
    (f) =>
    async (...a) => {
      try {
        await f(...a)
        recargar()
      } catch (e) {
        toast(e.message, 'error')
      }
    }

  if (error) return <p className="p-4 text-sm text-slate-600">{error.message}</p>
  if (!data) return <p className="p-4 text-sm text-slate-600">Cargando…</p>
  const origen = typeof window !== 'undefined' ? window.location.origin : undefined
  return (
    <div className="space-y-4">
      <Card className="p-4 space-y-3">
        <h3 className="font-semibold">Invitar al personal</h3>
        <p className="text-sm text-slate-600">
          Crea un código y mándalo por WhatsApp. Para docentes sirve a todo el plantel durante 7
          días; para secretaría, regencia y portería, a dos personas.
        </p>
        <div className="flex items-end gap-2">
          <Select
            name="rol"
            label="¿Para quién?"
            className="flex-1"
            value={rol}
            onChange={(e) => setRol(e.target.value)}
          >
            {ROLES_INVITABLES.map((r) => (
              <option key={r.id} value={r.id}>
                {r.nombre}
              </option>
            ))}
          </Select>
          <Button onClick={crear}>Crear código</Button>
        </div>
        {data.codigos.length ? (
          <ul className="space-y-2">
            {data.codigos.map((c) => (
              <li
                key={c.id}
                className="flex flex-wrap items-center gap-2 rounded-xl border border-border p-3"
              >
                <span className="font-mono text-lg font-bold tracking-wider">
                  {codigoLegible(c.codigo)}
                </span>
                <span className="text-sm text-slate-600">
                  {nombreRol(c.rol)} · {c.usos} de {c.usos_max} usados
                </span>
                <span className="ml-auto flex gap-2">
                  <a
                    className="rounded-xl bg-success px-3 py-1.5 text-sm font-semibold text-white"
                    target="_blank"
                    rel="noopener noreferrer"
                    href={`https://wa.me/?text=${encodeURIComponent(
                      mensajeInvitacion(
                        { colegio: ue.nombre, rol: c.rol, codigo: c.codigo, vence: c.vence },
                        origen,
                      ),
                    )}`}
                  >
                    WhatsApp
                  </a>
                  <Button size="sm" variant="secondary" onClick={() => anular(c.id)}>
                    Anular
                  </Button>
                </span>
              </li>
            ))}
          </ul>
        ) : null}
      </Card>
      <Card className="p-4 space-y-2">
        <h3 className="font-semibold">Personal de {ue.nombre}</h3>
        {data.personal.length ? (
          <ul className="divide-y divide-border">
            {data.personal.map((p) => (
              <li key={`${p.user_id}-${p.rol}`} className="py-2 text-sm">
                <div className="flex justify-between">
                  <span>{p.nombre}</span>
                  <span className="text-slate-500">{nombreRol(p.rol)}</span>
                </div>
                {p.rol === 'docente' ? (
                  <CursosDelDocente
                    docente={p}
                    cursos={config?.cursos ?? []}
                    asignados={cursosDeDocente(data.asignaciones, p.user_id)}
                    onAsignar={cambiar((cursoId, area) =>
                      asignarCurso(ue.id, cursoId, p.user_id, area),
                    )}
                    onQuitar={cambiar((a) => quitarAsignacion(ue.id, a))}
                  />
                ) : null}
              </li>
            ))}
          </ul>
        ) : (
          <p className="text-sm text-slate-600">Todavía nadie se unió con un código.</p>
        )}
      </Card>
    </div>
  )
}

/** Los cursos de un docente: los que tiene (con ✕) y cómo sumar otro. */
function CursosDelDocente({ docente, cursos, asignados, onAsignar, onQuitar }) {
  const [curso, setCurso] = useState('')
  const [area, setArea] = useState('')
  const elegido = cursos.find((c) => c.id === curso)
  return (
    <div className="mt-1.5 space-y-1.5">
      <div className="flex flex-wrap gap-1.5">
        {asignados.length ? (
          asignados.map((a) => (
            <span
              key={`${a.curso_id}-${a.area}`}
              className="inline-flex items-center gap-1 rounded-full bg-primary/10 px-2.5 py-1 text-xs font-semibold text-primary"
            >
              {nombreCurso(cursos.find((c) => c.id === a.curso_id))}
              {a.area ? ` · ${a.area}` : ''}
              <button
                type="button"
                aria-label={`Quitar el curso a ${docente.nombre}`}
                className="ml-0.5"
                onClick={() => onQuitar(a)}
              >
                ✕
              </button>
            </span>
          ))
        ) : (
          <span className="text-xs text-slate-500">Sin cursos: todavía no ve estudiantes.</span>
        )}
      </div>
      {cursos.length ? (
        <div className="flex flex-wrap items-center gap-1.5">
          <select
            aria-label={`Curso para ${docente.nombre}`}
            className="rounded-xl border border-border bg-card/70 px-2 py-1.5 text-xs"
            value={curso}
            onChange={(e) => setCurso(e.target.value)}
          >
            <option value="">Asignar un curso…</option>
            {cursos.map((c) => (
              <option key={c.id} value={c.id}>
                {nombreCurso(c)}
              </option>
            ))}
          </select>
          {elegido?.nivel === 'Secundaria' ? (
            <input
              aria-label="Área"
              placeholder="Área (Matemática…)"
              className="rounded-xl border border-border bg-card/70 px-2 py-1.5 text-xs"
              value={area}
              onChange={(e) => setArea(e.target.value)}
            />
          ) : null}
          <Button
            size="sm"
            variant="secondary"
            disabled={!curso}
            onClick={() => {
              onAsignar(curso, elegido?.nivel === 'Secundaria' ? area.trim() : '')
              setCurso('')
              setArea('')
            }}
          >
            Asignar
          </Button>
        </div>
      ) : null}
    </div>
  )
}
