import { useMemo, useState } from 'react'
import Button from '../ui/Button.jsx'
import Card from '../ui/Card.jsx'
import Input from '../ui/Input.jsx'
import { useToast } from '../ui/Toast.jsx'
import { useCarga } from '../../hooks/useCarga.js'
import ElegirEstudiante from './ElegirEstudiante.jsx'
import {
  licenciasDe,
  registrarLicencia,
  revisarLicencia,
  subirCertificado,
  verCertificados,
} from '../../lib/direccion/consultas.js'
import {
  diasDeLicencia,
  enBolivia,
  licenciasQueSeCruzan,
  nombreCompleto,
} from '../../lib/direccion/reglas.js'

const TIPOS = { salud: 'Salud', familiar: 'Familiar', otro: 'Otro' }
const ESTADOS = { pendiente: 'Pendientes', aprobada: 'Aprobadas', rechazada: 'Rechazadas' }
const select = 'w-full rounded-xl border border-border bg-card/70 px-3.5 py-2.5 text-sm'

/**
 * La bandeja de licencias. La secretaría registra, la dirección aprueba (la
 * base frena a cualquier otro rol). Al aprobar, el panel del día y el reporte
 * muestran «licencia» en vez de falta. El tipo «salud» no lleva diagnóstico:
 * el certificado, si lo hay, sólo lo abre la dirección.
 */
export default function Licencias({ ue, datos }) {
  const { toast } = useToast()
  const esDirector = ue.roles.includes('director')
  const registra = esDirector || ue.roles.includes('secretaria')
  const [version, setVersion] = useState(0)
  const [ver, setVer] = useState('pendiente')
  const [nueva, setNueva] = useState(false)
  const [estudiante, setEstudiante] = useState(null)
  const { data, error } = useCarga(`direccion-licencias:${ue.id}|${version}`, () =>
    licenciasDe(ue.id),
  )
  const licencias = useMemo(() => data ?? [], [data])
  const porId = useMemo(() => new Map(datos.estudiantes.map((e) => [e.id, e])), [datos.estudiantes])
  const recargar = () => setVersion((v) => v + 1)

  async function guardar(e) {
    e.preventDefault()
    const f = new FormData(e.currentTarget)
    const desde = f.get('desde')
    const hasta = f.get('hasta') || desde
    if (licenciasQueSeCruzan(licencias, estudiante.id, desde, hasta).length) {
      toast('Ya hay una licencia en esas fechas para este estudiante.', 'error')
      return
    }
    try {
      const l = await registrarLicencia(ue.id, {
        estudiante_id: estudiante.id,
        tipo: f.get('tipo'),
        desde,
        hasta,
        motivo: String(f.get('motivo') ?? '').trim(),
      })
      const archivo = f.get('certificado')
      if (esDirector && archivo?.size) await subirCertificado(ue.id, l.id, archivo)
      toast(esDirector ? 'Licencia registrada' : 'Licencia registrada. La dirección la aprueba.')
      setNueva(false)
      setEstudiante(null)
      recargar()
    } catch (err) {
      toast(err.message, 'error')
    }
  }

  async function revisar(id, estado) {
    try {
      await revisarLicencia(id, estado)
      toast(estado === 'aprobada' ? 'Aprobada: esos días cuentan como licencia' : 'Rechazada')
      recargar()
    } catch (err) {
      toast(err.message, 'error')
    }
  }

  async function abrirCertificados(id) {
    try {
      const urls = await verCertificados(id)
      if (!urls.length) toast('Esta licencia no tiene certificado.', 'info')
      for (const u of urls) window.open(u, '_blank', 'noopener')
    } catch (err) {
      toast(err.message, 'error')
    }
  }

  if (error) return <p className="text-danger text-sm">{error.message}</p>
  const lista = licencias.filter((l) => l.estado === ver)
  const hoy = enBolivia(new Date()).fecha
  return (
    <div className="space-y-4">
      <div className="flex flex-wrap gap-2">
        {Object.entries(ESTADOS).map(([k, t]) => (
          <Button
            key={k}
            size="sm"
            variant={k === ver ? 'primary' : 'secondary'}
            onClick={() => setVer(k)}
          >
            {t} ({licencias.filter((l) => l.estado === k).length})
          </Button>
        ))}
        {registra && !nueva && (
          <Button size="sm" variant="ghost" onClick={() => setNueva(true)}>
            ＋ Nueva licencia
          </Button>
        )}
      </div>
      {nueva && (
        <Card className="p-4">
          <form onSubmit={guardar} className="space-y-3">
            <ElegirEstudiante
              estudiantes={datos.estudiantes}
              cursoDe={datos.cursoDe}
              valor={estudiante}
              onElegir={setEstudiante}
              id="licencia-estudiante"
            />
            <label htmlFor="licencia-tipo" className="block text-sm font-medium">
              Tipo
            </label>
            <select id="licencia-tipo" name="tipo" className={select}>
              {Object.entries(TIPOS).map(([k, t]) => (
                <option key={k} value={k}>
                  {t}
                </option>
              ))}
            </select>
            <div className="grid grid-cols-2 gap-2">
              <Input name="desde" type="date" label="Desde" defaultValue={hoy} required />
              <Input name="hasta" type="date" label="Hasta" defaultValue={hoy} />
            </div>
            <Input name="motivo" label="Motivo corto (sin diagnóstico)" maxLength={120} />
            {esDirector && (
              <div>
                <label htmlFor="licencia-cert" className="block text-sm font-medium mb-1.5">
                  Certificado (opcional, sólo lo ve la dirección)
                </label>
                <input
                  id="licencia-cert"
                  name="certificado"
                  type="file"
                  accept="image/*,application/pdf"
                />
              </div>
            )}
            <div className="flex gap-2">
              <Button type="submit" disabled={!estudiante}>
                Registrar
              </Button>
              <Button type="button" variant="secondary" onClick={() => setNueva(false)}>
                Cancelar
              </Button>
            </div>
          </form>
        </Card>
      )}
      <Card className="p-4">
        {!lista.length && (
          <p className="text-sm text-slate-500">No hay licencias {ESTADOS[ver].toLowerCase()}.</p>
        )}
        <ul className="divide-y divide-border">
          {lista.map((l) => {
            const e = porId.get(l.estudiante_id)
            return (
              <li key={l.id} className="py-3 text-sm space-y-1">
                <p className="font-medium">
                  {e ? nombreCompleto(e) : 'Estudiante retirado'}{' '}
                  <span className="text-xs text-slate-500">· {e ? datos.cursoDe(e) : ''}</span>
                </p>
                <p className="text-slate-600">
                  {TIPOS[l.tipo]} · {l.desde === l.hasta ? l.desde : `${l.desde} al ${l.hasta}`} (
                  {diasDeLicencia(l)} {diasDeLicencia(l) === 1 ? 'día' : 'días'})
                  {l.motivo && ` · ${l.motivo}`}
                </p>
                <div className="flex gap-2 pt-1">
                  {esDirector && l.estado === 'pendiente' && (
                    <>
                      <Button size="sm" onClick={() => revisar(l.id, 'aprobada')}>
                        Aprobar
                      </Button>
                      <Button
                        size="sm"
                        variant="secondary"
                        onClick={() => revisar(l.id, 'rechazada')}
                      >
                        Rechazar
                      </Button>
                    </>
                  )}
                  {esDirector && (
                    <Button size="sm" variant="ghost" onClick={() => abrirCertificados(l.id)}>
                      Ver certificado
                    </Button>
                  )}
                </div>
              </li>
            )
          })}
        </ul>
      </Card>
    </div>
  )
}
