import { useState } from 'react'
import { useCarga } from '../../hooks/useCarga.js'
import Button from '../ui/Button.jsx'
import Card from '../ui/Card.jsx'
import Select from '../ui/Select.jsx'
import { useToast } from '../ui/Toast.jsx'
import {
  anularInvitacion,
  crearInvitacion,
  invitacionesDe,
  personalDe,
} from '../../lib/direccion/consultas.js'
import {
  ROLES_INVITABLES,
  codigoLegible,
  mensajeInvitacion,
  nombreRol,
} from '../../lib/direccion/personal.js'

/**
 * Personal del colegio (datos por colegio, paso 3, 30-12-2026). El director
 * crea un código por rol y lo manda por WhatsApp; quien lo canjea en
 * «Unirme a mi colegio» queda con ese rol en ESTA unidad educativa. Nadie se
 * suma solo: así la base sabe de verdad quién es de cada colegio.
 */
export default function Personal({ ue }) {
  const { toast } = useToast()
  const [version, setVersion] = useState(0)
  const [rol, setRol] = useState('docente')
  const { data, error } = useCarga(`direccion-personal:${ue.id}|${version}`, async () => {
    const [personal, codigos] = await Promise.all([personalDe(ue.id), invitacionesDe(ue.id)])
    return { personal, codigos }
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
              <li key={`${p.user_id}-${p.rol}`} className="flex justify-between py-2 text-sm">
                <span>{p.nombre}</span>
                <span className="text-slate-500">{nombreRol(p.rol)}</span>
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
