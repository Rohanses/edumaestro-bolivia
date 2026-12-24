import { useMemo, useState } from 'react'
import Button from '../components/ui/Button.jsx'
import Card from '../components/ui/Card.jsx'
import Input from '../components/ui/Input.jsx'
import { useToast } from '../components/ui/Toast.jsx'
import { useAuth } from '../hooks/useAuth.js'
import { useCarga } from '../hooks/useCarga.js'
import {
  adultosDe,
  autorizacionesDe,
  autorizar,
  crearAdulto,
  marcarLeidos,
  misAvisos,
  misHijosEnColegios,
  quitarAutorizacion,
  responderSolicitud,
  solicitudesPendientes,
  subirFotoAdulto,
  urlFoto,
} from '../lib/direccion/consultas.js'
import { nombreCompleto } from '../lib/direccion/reglas.js'
import { permisoDeUnDia, textoQRRecojo, ultimos4 } from '../lib/direccion/recojo.js'

/**
 * LO QUE VE EL PADRE O LA MADRE en el colegio de sus hijos (diseño de recojo,
 * pantallas 5 y 6): avisos de salida, aprobar a una persona nueva, quién puede
 * recoger a cada hijo y su propio QR de recojo.
 *
 * Sólo ve a SUS hijos: lo decide la base (direccion_es_responsable_de).
 * Por ahora sólo entra el administrador, para probarlo antes de abrirlo.
 */
export default function MiColegio() {
  const { user } = useAuth()
  const { toast } = useToast()
  const [version, setVersion] = useState(0)
  const [agregando, setAgregando] = useState(null)
  const { data, error } = useCarga(`mi-colegio:${user.id}|${version}`, async () => {
    const hijos = await misHijosEnColegios(user.id)
    const colegios = [...new Set(hijos.map((h) => h.ue_id))]
    const [avisos, solicitudes, adultos, autorizaciones] = await Promise.all([
      misAvisos(),
      hijos.length ? solicitudesPendientes(hijos.map((h) => h.id)) : [],
      Promise.all(colegios.map(adultosDe)).then((x) => x.flat()),
      Promise.all(colegios.map(autorizacionesDe)).then((x) => x.flat()),
    ])
    const fotos = Object.fromEntries(
      await Promise.all(
        solicitudes.filter((s) => s.foto_path).map(async (s) => [s.id, await urlFoto(s.foto_path)]),
      ),
    )
    return { hijos, avisos, solicitudes, adultos, autorizaciones, fotos }
  })
  const recargar = () => setVersion((v) => v + 1)
  const hijoPorId = useMemo(() => new Map((data?.hijos ?? []).map((h) => [h.id, h])), [data])

  const intentar = (f, ok) => async () => {
    try {
      await f()
      toast(ok)
      recargar()
    } catch (err) {
      toast(err.message, 'error')
    }
  }

  async function agregar(e) {
    e.preventDefault()
    const f = new FormData(e.currentTarget)
    const hijo = agregando
    try {
      const archivo = f.get('foto')
      if (archivo?.size && f.get('permiso') !== 'on')
        throw new Error('Para guardar la foto hace falta el permiso del adulto.')
      const foto_path = archivo?.size ? await subirFotoAdulto(hijo.ue_id, archivo) : null
      const a = await crearAdulto(hijo.ue_id, {
        nombre: String(f.get('nombre')).trim(),
        ci_ultimos4: ultimos4(f.get('ci')),
        foto_path,
      })
      await autorizar(hijo.ue_id, {
        adulto_id: a.id,
        estudiante_id: hijo.id,
        parentesco: String(f.get('parentesco')).trim(),
        ...(f.get('unDia') === 'on' ? permisoDeUnDia() : {}),
      })
      toast(
        f.get('unDia') === 'on' ? 'Listo: puede recogerlo sólo hoy' : 'Listo: ya puede recogerlo',
      )
      setAgregando(null)
      recargar()
    } catch (err) {
      toast(err.message, 'error')
    }
  }

  async function miQR() {
    try {
      const { default: QRCode } = await import('qrcode')
      const porColegio = new Map()
      for (const h of data.hijos) porColegio.set(h.ue_id, [...(porColegio.get(h.ue_id) ?? []), h])
      // Un QR por colegio para mamá o papá, que vale para todos sus hijos ahí.
      const [ueId, hijos] = [...porColegio.entries()][0]
      let yo = data.adultos.find(
        (a) => a.ue_id === ueId && a.creado_por === user.id && a.nombre === nombrePropio(user),
      )
      if (!yo) {
        yo = await crearAdulto(ueId, { nombre: nombrePropio(user), ci_ultimos4: null })
        for (const h of hijos)
          await autorizar(ueId, {
            adulto_id: yo.id,
            estudiante_id: h.id,
            parentesco: h.parentesco || 'familiar',
          })
      }
      const url = await QRCode.toDataURL(textoQRRecojo(yo.qr_token), { margin: 1, width: 480 })
      const w = window.open()
      if (w)
        w.document.write(
          `<title>Mi QR de recojo</title><img src="${url}" style="width:100%;max-width:480px" alt="Mi QR de recojo">`,
        )
      recargar()
    } catch (err) {
      toast(err.message, 'error')
    }
  }

  if (error) return <p className="p-6 text-center text-sm">{error.message}</p>
  if (!data) return <p className="p-6 text-center text-sm">Cargando…</p>
  if (!data.hijos.length)
    return (
      <p className="p-6 text-center text-sm text-slate-600">
        Tu colegio todavía no te registró como familiar. Pide a la secretaría que te agregue con tu
        cuenta.
      </p>
    )
  const sinLeer = data.avisos.filter((a) => !a.leido)
  return (
    <div className="max-w-xl mx-auto p-4 space-y-4">
      <h1 className="text-xl font-bold">Mi colegio</h1>

      {data.solicitudes.map((s) => (
        <Card key={s.id} className="p-4 space-y-2 border-2 border-amber-400">
          <p className="font-semibold">
            {s.nombre} ({s.parentesco}) quiere recoger a {hijoPorId.get(s.estudiante_id)?.nombres}
          </p>
          {data.fotos[s.id] && (
            <img
              src={data.fotos[s.id]}
              alt={`Foto de ${s.nombre}`}
              className="max-h-64 rounded-2xl"
            />
          )}
          {s.ci_ultimos4 && <p className="text-sm">CI termina en {s.ci_ultimos4}</p>}
          <div className="flex flex-wrap gap-2">
            <Button
              onClick={intentar(
                () => responderSolicitud(s.id, true),
                'Aprobado: el portero ya lo ve',
              )}
            >
              Aprobar
            </Button>
            <Button
              variant="secondary"
              onClick={intentar(
                () => responderSolicitud(s.id, true, true),
                'Aprobado y agregado a la lista',
              )}
            >
              Aprobar y agregar a la lista
            </Button>
            <Button
              variant="danger"
              onClick={intentar(
                () => responderSolicitud(s.id, false),
                'Rechazado: tu hijo se queda en el colegio',
              )}
            >
              Rechazar
            </Button>
          </div>
        </Card>
      ))}

      <Card className="p-4">
        <div className="flex items-center justify-between mb-2">
          <h2 className="font-semibold">
            Avisos {sinLeer.length > 0 && `(${sinLeer.length} nuevos)`}
          </h2>
          {sinLeer.length > 0 && (
            <Button
              size="sm"
              variant="ghost"
              onClick={intentar(
                () => marcarLeidos(sinLeer.map((a) => a.id)),
                'Marcados como leídos',
              )}
            >
              Marcar leídos
            </Button>
          )}
        </div>
        {!data.avisos.length && <p className="text-sm text-slate-500">Todavía no hay avisos.</p>}
        <ul className="text-sm divide-y divide-border">
          {data.avisos.map((a) => (
            <li key={a.id} className={`py-2 ${a.leido ? 'text-slate-500' : 'font-medium'}`}>
              {a.texto}
            </li>
          ))}
        </ul>
      </Card>

      {data.hijos.map((h) => {
        const auts = data.autorizaciones.filter((x) => x.estudiante_id === h.id && x.activo)
        return (
          <Card key={h.id} className="p-4 space-y-2">
            <h2 className="font-semibold">Quién puede recoger a {nombreCompleto(h)}</h2>
            <ul className="text-sm divide-y divide-border">
              {auts.map((x) => (
                <li key={x.id} className="py-2 flex items-center justify-between gap-2">
                  <span>
                    {data.adultos.find((a) => a.id === x.adulto_id)?.nombre ?? '—'} ({x.parentesco})
                    {x.valido_hasta && ` · sólo hasta ${x.valido_hasta}`}
                  </span>
                  <Button
                    size="sm"
                    variant="ghost"
                    onClick={intentar(() => quitarAutorizacion(x.id), 'Quitado de la lista')}
                  >
                    Quitar
                  </Button>
                </li>
              ))}
            </ul>
            {agregando?.id === h.id ? (
              <form className="space-y-2 border-t border-border pt-2" onSubmit={agregar}>
                <Input name="nombre" label="Nombre completo" required minLength={2} />
                <Input name="parentesco" label="Parentesco (tía, abuelo…)" required minLength={2} />
                <Input
                  name="ci"
                  label="Carnet de identidad (se guardan sólo los 4 últimos)"
                  inputMode="numeric"
                />
                <div>
                  <label htmlFor="padre-foto" className="block text-sm font-medium mb-1.5">
                    Foto de esa persona
                  </label>
                  <input id="padre-foto" name="foto" type="file" accept="image/*" />
                  <label className="flex items-center gap-2 text-sm mt-1">
                    <input type="checkbox" name="permiso" /> Esa persona acepta que su foto se use
                    sólo para el recojo
                  </label>
                </div>
                <label className="flex items-center gap-2 text-sm">
                  <input type="checkbox" name="unDia" /> Sólo por hoy
                </label>
                <div className="flex gap-2">
                  <Button type="submit">Guardar</Button>
                  <Button type="button" variant="secondary" onClick={() => setAgregando(null)}>
                    Cancelar
                  </Button>
                </div>
              </form>
            ) : (
              <Button size="sm" variant="secondary" onClick={() => setAgregando(h)}>
                ＋ Agregar a alguien
              </Button>
            )}
          </Card>
        )
      })}

      <Button className="w-full" onClick={miQR}>
        🪪 Mi QR de recojo
      </Button>
    </div>
  )
}

const nombrePropio = (user) =>
  user?.user_metadata?.full_name || user?.email?.split('@')[0] || 'Familiar'
