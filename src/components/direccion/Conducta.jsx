import { useMemo, useState } from 'react'
import Button from '../ui/Button.jsx'
import Card from '../ui/Card.jsx'
import Input from '../ui/Input.jsx'
import { useToast } from '../ui/Toast.jsx'
import { useCarga } from '../../hooks/useCarga.js'
import ElegirEstudiante from './ElegirEstudiante.jsx'
import {
  cambiarEstadoConducta,
  categoriasConducta,
  citacionesDe,
  citar,
  crearCategorias,
  registrarConducta,
  registrosConducta,
} from '../../lib/direccion/consultas.js'
import {
  CATEGORIAS_SUGERIDAS,
  enBolivia,
  nombreCompleto,
  resumenConducta,
} from '../../lib/direccion/reglas.js'

const GRAVEDAD = { leve: 'Leve', grave: 'Grave', muy_grave: 'Muy grave' }
const ESTADO = { abierto: 'Abierto', seguimiento: 'En seguimiento', cerrado: 'Cerrado' }
const select = 'w-full rounded-xl border border-border bg-card/70 px-3.5 py-2.5 text-sm'

/**
 * Conducta: incidentes y méritos. La ven dirección y regente; el tutor, su
 * curso; el docente, lo que él registró (lo decide la base). El padre verá
 * sólo méritos y lo marcado «visible» cuando llegue su portal.
 */
export default function Conducta({ ue, datos }) {
  const { toast } = useToast()
  const esDirector = ue.roles.includes('director')
  const cita = esDirector || ue.roles.includes('regente')
  const [version, setVersion] = useState(0)
  const [nuevo, setNuevo] = useState(false)
  const [estudiante, setEstudiante] = useState(null)
  const [filtro, setFiltro] = useState(null)
  const [citando, setCitando] = useState(null)
  const { data, error } = useCarga(`direccion-conducta:${ue.id}|${version}`, async () => {
    const [categorias, registros, citaciones] = await Promise.all([
      categoriasConducta(ue.id),
      registrosConducta(ue.id),
      cita ? citacionesDe(ue.id) : [],
    ])
    return { categorias, registros, citaciones }
  })
  const recargar = () => setVersion((v) => v + 1)
  const porId = useMemo(() => new Map(datos.estudiantes.map((e) => [e.id, e])), [datos.estudiantes])

  const intentar = (f, ok) => async (e) => {
    e?.preventDefault?.()
    try {
      await f(e?.currentTarget ? new FormData(e.currentTarget) : null)
      toast(ok)
      recargar()
    } catch (err) {
      toast(err.message, 'error')
    }
  }

  if (error) return <p className="text-danger text-sm">{error.message}</p>
  if (!data) return <p className="text-sm text-slate-500">Cargando…</p>
  const cat = new Map(data.categorias.map((c) => [c.id, c]))

  if (!data.categorias.length) {
    return (
      <Card className="p-4 space-y-2">
        <p className="text-sm">Todavía no hay categorías de conducta.</p>
        {esDirector ? (
          <Button
            onClick={intentar(
              () => crearCategorias(ue.id, CATEGORIAS_SUGERIDAS),
              'Categorías creadas',
            )}
          >
            Usar las {CATEGORIAS_SUGERIDAS.length} categorías sugeridas
          </Button>
        ) : (
          <p className="text-xs text-slate-500">La dirección las define.</p>
        )}
      </Card>
    )
  }

  const registros = filtro
    ? data.registros.filter((r) => r.estudiante_id === filtro.id)
    : data.registros
  const resumen = filtro ? resumenConducta(registros, data.categorias) : null

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap gap-2 items-start">
        {!nuevo && <Button onClick={() => setNuevo(true)}>＋ Registrar</Button>}
      </div>
      {nuevo && (
        <Card className="p-4">
          <form
            className="space-y-3"
            onSubmit={intentar(async (f) => {
              await registrarConducta(ue.id, {
                estudiante_id: estudiante.id,
                categoria_id: f.get('categoria'),
                fecha: f.get('fecha'),
                que_paso: String(f.get('que_paso') ?? '').trim() || null,
                que_se_hizo: String(f.get('que_se_hizo') ?? '').trim() || null,
                visible_padre: f.get('visible') === 'on',
              })
              setNuevo(false)
              setEstudiante(null)
            }, 'Registrado')}
          >
            <ElegirEstudiante
              estudiantes={datos.estudiantes}
              cursoDe={datos.cursoDe}
              valor={estudiante}
              onElegir={setEstudiante}
              id="conducta-estudiante"
            />
            <label htmlFor="conducta-cat" className="block text-sm font-medium">
              Qué fue
            </label>
            <select id="conducta-cat" name="categoria" className={select}>
              {data.categorias.map((c) => (
                <option key={c.id} value={c.id}>
                  {c.tipo === 'merito' ? '⭐ ' : '⚠️ '}
                  {c.nombre}
                  {c.gravedad ? ` (${GRAVEDAD[c.gravedad]})` : ''}
                </option>
              ))}
            </select>
            <Input
              name="fecha"
              type="date"
              label="Fecha"
              defaultValue={enBolivia(new Date()).fecha}
              required
            />
            <Input name="que_paso" label="Qué pasó (breve)" maxLength={600} />
            <Input name="que_se_hizo" label="Qué se hizo" maxLength={600} />
            <label className="flex items-center gap-2 text-sm">
              <input type="checkbox" name="visible" /> La familia puede verlo
            </label>
            <div className="flex gap-2">
              <Button type="submit" disabled={!estudiante}>
                Guardar
              </Button>
              <Button type="button" variant="secondary" onClick={() => setNuevo(false)}>
                Cancelar
              </Button>
            </div>
          </form>
        </Card>
      )}
      <Card className="p-4 space-y-3">
        <ElegirEstudiante
          estudiantes={datos.estudiantes}
          cursoDe={datos.cursoDe}
          valor={filtro}
          onElegir={setFiltro}
          id="conducta-filtro"
        />
        {resumen && (
          <p className="text-sm">
            ⭐ {resumen.meritos} méritos · ⚠️ {resumen.incidentes} incidentes · {resumen.abiertos}{' '}
            sin cerrar
          </p>
        )}
        <ul className="divide-y divide-border">
          {registros.map((r) => {
            const e = porId.get(r.estudiante_id)
            const c = cat.get(r.categoria_id)
            return (
              <li key={r.id} className="py-3 text-sm space-y-1">
                <p className="font-medium">
                  {c?.tipo === 'merito' ? '⭐' : '⚠️'} {c?.nombre}
                  {c?.gravedad ? ` · ${GRAVEDAD[c.gravedad]}` : ''}
                </p>
                <p className="text-slate-600">
                  {e ? nombreCompleto(e) : 'Estudiante retirado'} · {r.fecha} · {ESTADO[r.estado]}
                  {r.visible_padre && ' · visible para la familia'}
                </p>
                {r.que_paso && <p>Qué pasó: {r.que_paso}</p>}
                {r.que_se_hizo && <p>Qué se hizo: {r.que_se_hizo}</p>}
                <div className="flex flex-wrap gap-2 pt-1">
                  {Object.keys(ESTADO)
                    .filter((k) => k !== r.estado)
                    .map((k) => (
                      <Button
                        key={k}
                        size="sm"
                        variant="ghost"
                        onClick={intentar(
                          () => cambiarEstadoConducta(r.id, k),
                          `Ahora: ${ESTADO[k]}`,
                        )}
                      >
                        {ESTADO[k]}
                      </Button>
                    ))}
                  {cita && c?.tipo === 'incidente' && (
                    <Button size="sm" variant="secondary" onClick={() => setCitando(r)}>
                      Citar a la familia
                    </Button>
                  )}
                </div>
                {citando?.id === r.id && (
                  <form
                    className="grid grid-cols-1 sm:grid-cols-3 gap-2 items-end pt-2"
                    onSubmit={intentar(async (f) => {
                      // La hora se escribe en hora de Bolivia (UTC−4).
                      await citar(ue.id, {
                        estudiante_id: r.estudiante_id,
                        registro_id: r.id,
                        fecha_hora: `${f.get('fecha')}T${f.get('hora')}:00-04:00`,
                        motivo: String(f.get('motivo')).trim(),
                      })
                      setCitando(null)
                    }, 'Citación guardada')}
                  >
                    <Input name="fecha" type="date" label="Día" required />
                    <Input name="hora" type="time" label="Hora" required />
                    <Input
                      name="motivo"
                      label="Motivo"
                      defaultValue={c?.nombre}
                      required
                      minLength={3}
                    />
                    <Button type="submit" size="sm">
                      Guardar citación
                    </Button>
                  </form>
                )}
              </li>
            )
          })}
        </ul>
      </Card>
      {cita && data.citaciones.length > 0 && (
        <Card className="p-4">
          <h3 className="font-semibold mb-2">Citaciones</h3>
          <ul className="text-sm divide-y divide-border">
            {data.citaciones.map((ci) => (
              <li key={ci.id} className="py-2">
                {new Date(ci.fecha_hora).toLocaleString('es-BO', { timeZone: 'America/La_Paz' })} ·{' '}
                {porId.get(ci.estudiante_id) ? nombreCompleto(porId.get(ci.estudiante_id)) : '—'} ·{' '}
                {ci.motivo}
              </li>
            ))}
          </ul>
        </Card>
      )}
    </div>
  )
}
