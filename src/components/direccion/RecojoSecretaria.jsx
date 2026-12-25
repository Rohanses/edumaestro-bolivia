import { useMemo, useState } from 'react'
import Button from '../ui/Button.jsx'
import Card from '../ui/Card.jsx'
import Input from '../ui/Input.jsx'
import { useToast } from '../ui/Toast.jsx'
import { useCarga } from '../../hooks/useCarga.js'
import ElegirEstudiante from './ElegirEstudiante.jsx'
import {
  adultosDe,
  autorizacionesDe,
  autorizar,
  crearAdulto,
  crearRestriccion,
  quitarAutorizacion,
  recojosEntre,
  reponerQRAdulto,
  restriccionesDe,
  subirFotoAdulto,
} from '../../lib/direccion/consultas.js'
import { enBolivia, nombreCompleto } from '../../lib/direccion/reglas.js'
import { textoQRRecojo, ultimos4 } from '../../lib/direccion/recojo.js'
import { descargarPdf } from '../../lib/descargarArchivo.js'

/**
 * Recojo para dirección y secretaría: adultos autorizados con su QR, el
 * historial del día y (sólo director) las restricciones. Las familias
 * también agregan autorizados desde su pantalla.
 */
export default function RecojoSecretaria({ ue, datos }) {
  const { toast } = useToast()
  const esDirector = ue.roles.includes('director')
  const [version, setVersion] = useState(0)
  const [fecha, setFecha] = useState(enBolivia(new Date()).fecha)
  const [nuevo, setNuevo] = useState(false)
  const [ninos, setNinos] = useState([])
  const [restringir, setRestringir] = useState(null)
  const { data, error } = useCarga(`direccion-recojo:${ue.id}|${fecha}|${version}`, async () => {
    const [adultos, autorizaciones, recojos, restricciones] = await Promise.all([
      adultosDe(ue.id),
      autorizacionesDe(ue.id),
      recojosEntre(ue.id, fecha, fecha),
      esDirector ? restriccionesDe(ue.id) : [],
    ])
    return { adultos, autorizaciones, recojos, restricciones }
  })
  const recargar = () => setVersion((v) => v + 1)
  const est = useMemo(() => new Map(datos.estudiantes.map((e) => [e.id, e])), [datos.estudiantes])

  async function guardarAdulto(e) {
    e.preventDefault()
    const f = new FormData(e.currentTarget)
    try {
      const archivo = f.get('foto')
      if (archivo?.size && f.get('permiso') !== 'on')
        throw new Error('Para guardar la foto hace falta el permiso del adulto.')
      const foto_path = archivo?.size ? await subirFotoAdulto(ue.id, archivo) : null
      const a = await crearAdulto(ue.id, {
        nombre: String(f.get('nombre')).trim(),
        ci_ultimos4: ultimos4(f.get('ci')),
        foto_path,
        tipo: f.get('tipo'),
      })
      for (const n of ninos)
        await autorizar(ue.id, { adulto_id: a.id, estudiante_id: n.id, parentesco: n.parentesco })
      toast('Adulto autorizado. Imprime su carnet de recojo.')
      setNuevo(false)
      setNinos([])
      recargar()
    } catch (err) {
      toast(err.message, 'error')
    }
  }

  async function carnets(adultos) {
    try {
      const { carnetsPdf } = await import('../../lib/direccion/carnetsPdf.js')
      const doc = await carnetsPdf({
        unidad: ue.nombre,
        titulo: 'CARNET DE RECOJO',
        tituloHoja: 'CARNETS DE RECOJO',
        grupos: [{ curso: 'Adultos autorizados', estudiantes: adultos }],
        qrDe: (a) => a.qr_estado === 'activo' && textoQRRecojo(a.qr_token),
        nombreDe: (a) => a.nombre,
      })
      descargarPdf(doc, 'carnets-de-recojo.pdf')
    } catch (err) {
      toast(err.message, 'error')
    }
  }

  if (error) return <p className="text-danger text-sm">{error.message}</p>
  if (!data) return <p className="text-sm text-slate-500">Cargando…</p>
  const adultoPorId = new Map(data.adultos.map((a) => [a.id, a]))
  const autDe = (id) => data.autorizaciones.filter((x) => x.adulto_id === id && x.activo)

  return (
    <div className="space-y-4">
      <Card className="p-4 space-y-2">
        <Input
          label="Recojos del día"
          type="date"
          value={fecha}
          onChange={(e) => setFecha(e.target.value)}
        />
        {!data.recojos.length && (
          <p className="text-sm text-slate-500">No hay recojos registrados ese día.</p>
        )}
        <ul className="divide-y divide-border text-sm">
          {data.recojos.map((r) => (
            <li key={r.id} className="py-2">
              {new Date(r.hora_celular).toLocaleTimeString('es-BO', {
                timeZone: 'America/La_Paz',
                hour: '2-digit',
                minute: '2-digit',
              })}{' '}
              · {est.get(r.estudiante_id) ? nombreCompleto(est.get(r.estudiante_id)) : 'Estudiante'}{' '}
              ·{' '}
              {r.resultado === 'entregado'
                ? `con ${adultoPorId.get(r.adulto_id)?.nombre ?? (r.solicitud_id ? 'persona aprobada por la familia' : r.tipo === 'solo' ? 'salió sin acompañante' : '—')}`
                : '⛔ no se entregó'}
              {r.tipo === 'anticipada' && ' · salida anticipada'}
            </li>
          ))}
        </ul>
      </Card>

      <Card className="p-4 space-y-3">
        <div className="flex items-center justify-between gap-2 flex-wrap">
          <h3 className="font-semibold">Adultos autorizados ({data.adultos.length})</h3>
          <div className="flex gap-2">
            <Button
              size="sm"
              variant="secondary"
              disabled={!data.adultos.length}
              onClick={() => carnets(data.adultos)}
            >
              🪪 Carnets de recojo
            </Button>
            {!nuevo && (
              <Button size="sm" onClick={() => setNuevo(true)}>
                ＋ Agregar
              </Button>
            )}
          </div>
        </div>
        {nuevo && (
          <form className="space-y-3 border-t border-border pt-3" onSubmit={guardarAdulto}>
            <Input name="nombre" label="Nombre completo" required minLength={2} />
            <Input
              name="ci"
              label="Carnet de identidad (se guardan sólo los 4 últimos)"
              inputMode="numeric"
            />
            <label htmlFor="adulto-tipo" className="block text-sm font-medium">
              Tipo
            </label>
            <select
              id="adulto-tipo"
              name="tipo"
              className="w-full rounded-xl border border-border px-3.5 py-2.5 text-sm"
            >
              <option value="familiar">Familiar</option>
              <option value="transportista">Furgón o transporte escolar</option>
            </select>
            <div>
              <label htmlFor="adulto-foto" className="block text-sm font-medium mb-1.5">
                Foto del adulto
              </label>
              <input id="adulto-foto" name="foto" type="file" accept="image/*" capture="user" />
              <label className="flex items-center gap-2 text-sm mt-1">
                <input type="checkbox" name="permiso" /> El adulto acepta que su foto se use sólo
                para el recojo
              </label>
            </div>
            <ElegirEstudiante
              estudiantes={datos.estudiantes}
              cursoDe={datos.cursoDe}
              valor={null}
              onElegir={(e) =>
                e &&
                !ninos.some((n) => n.id === e.id) &&
                setNinos([...ninos, { ...e, parentesco: '' }])
              }
              id="adulto-nino"
            />
            {ninos.map((n, i) => (
              <div key={n.id} className="flex gap-2 items-end">
                <span className="text-sm flex-1">{nombreCompleto(n)}</span>
                <Input
                  label="Parentesco"
                  value={n.parentesco}
                  required
                  minLength={2}
                  onChange={(e) =>
                    setNinos(
                      ninos.map((x, j) => (j === i ? { ...x, parentesco: e.target.value } : x)),
                    )
                  }
                />
              </div>
            ))}
            <div className="flex gap-2">
              <Button type="submit" disabled={!ninos.length}>
                Guardar
              </Button>
              <Button type="button" variant="secondary" onClick={() => setNuevo(false)}>
                Cancelar
              </Button>
            </div>
          </form>
        )}
        <ul className="divide-y divide-border text-sm">
          {data.adultos.map((a) => (
            <li key={a.id} className="py-2 space-y-1">
              <p className="font-medium">
                {a.nombre} {a.tipo === 'transportista' && '🚐'}{' '}
                {a.ci_ultimos4 && (
                  <span className="text-xs text-slate-500">· CI …{a.ci_ultimos4}</span>
                )}
                {!a.foto_path && <span className="text-xs text-amber-700"> · sin foto</span>}
              </p>
              <p className="text-slate-600">
                Puede llevar:{' '}
                {autDe(a.id)
                  .map(
                    (x) =>
                      `${est.get(x.estudiante_id) ? nombreCompleto(est.get(x.estudiante_id)) : '—'} (${x.parentesco}${x.valido_hasta ? `, hasta ${x.valido_hasta}` : ''})`,
                  )
                  .join(' · ') || 'nadie'}
              </p>
              <div className="flex flex-wrap gap-2">
                <Button
                  size="sm"
                  variant="ghost"
                  onClick={async () => {
                    await reponerQRAdulto(a.id)
                    toast('QR anterior anulado. Imprime el nuevo carnet.')
                    recargar()
                  }}
                >
                  Perdió su QR
                </Button>
                {autDe(a.id).map((x) => (
                  <Button
                    key={x.id}
                    size="sm"
                    variant="ghost"
                    onClick={async () => {
                      await quitarAutorizacion(x.id)
                      recargar()
                    }}
                  >
                    Quitar a {est.get(x.estudiante_id)?.nombres ?? '—'}
                  </Button>
                ))}
                {esDirector && (
                  <Button size="sm" variant="ghost" onClick={() => setRestringir({ adulto: a })}>
                    ⛔ Restringir
                  </Button>
                )}
              </div>
            </li>
          ))}
        </ul>
      </Card>

      {esDirector && (
        <Card className="p-4 space-y-2">
          <h3 className="font-semibold">
            Restricciones ({data.restricciones.length}) · sólo las ve la dirección
          </h3>
          <ul className="text-sm divide-y divide-border">
            {data.restricciones.map((r) => (
              <li key={r.id} className="py-2">
                {r.nombre} no puede recoger a{' '}
                {est.get(r.estudiante_id) ? nombreCompleto(est.get(r.estudiante_id)) : '—'}
                {r.motivo && ` · ${r.motivo}`}
              </li>
            ))}
          </ul>
          {restringir && (
            <form
              className="space-y-2 border-t border-border pt-2"
              onSubmit={async (e) => {
                e.preventDefault()
                const f = new FormData(e.currentTarget)
                try {
                  for (const x of autDe(restringir.adulto.id)) {
                    await crearRestriccion(ue.id, {
                      estudiante_id: x.estudiante_id,
                      nombre: restringir.adulto.nombre,
                      ci_ultimos4: restringir.adulto.ci_ultimos4,
                      adulto_id: restringir.adulto.id,
                      motivo: String(f.get('motivo') ?? '').trim() || null,
                    })
                  }
                  toast('Restricción guardada: la puerta mostrará una alerta roja')
                  setRestringir(null)
                  recargar()
                } catch (err) {
                  toast(err.message, 'error')
                }
              }}
            >
              <p className="text-sm">
                {restringir.adulto.nombre} ya no podrá recoger a ningún niño. Guarda el documento en
                la carpeta del estudiante.
              </p>
              <Input name="motivo" label="Motivo (sólo lo ve la dirección)" maxLength={300} />
              <div className="flex gap-2">
                <Button type="submit" variant="danger">
                  Restringir
                </Button>
                <Button type="button" variant="secondary" onClick={() => setRestringir(null)}>
                  Cancelar
                </Button>
              </div>
            </form>
          )}
        </Card>
      )}
    </div>
  )
}
