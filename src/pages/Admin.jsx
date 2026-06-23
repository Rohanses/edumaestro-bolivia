import { useEffect, useState } from 'react'
import Card from '../components/ui/Card.jsx'
import Badge from '../components/ui/Badge.jsx'
import Input from '../components/ui/Input.jsx'
import Select from '../components/ui/Select.jsx'
import Modal from '../components/ui/Modal.jsx'
import { useToast } from '../components/ui/Toast.jsx'
import { TIPOS_NEE } from '../components/AdaptacionesCurriculares.jsx'
import {
  fetchMetricas,
  fetchSecuenciasReportadas,
  moderarSecuencia,
  ESTADOS_COMUNIDAD,
  fetchAdaptacionesAdmin,
  crearAdaptacion,
  actualizarAdaptacion,
  eliminarAdaptacion,
} from '../lib/adminQueries.js'

const TABS = [
  { id: 'metricas', label: '📊 Métricas' },
  { id: 'moderacion', label: '🛡️ Moderación' },
  { id: 'adaptaciones', label: '♿ Adaptaciones' },
]

const CATEGORIAS = ['acceso', 'metodologia', 'contenido', 'evaluacion']
const AMBITOS = ['significativa', 'general']
const NIVELES = ['Inicial', 'Primaria', 'Secundaria']

const TEXTAREA_CLS =
  'w-full rounded-xl border border-border bg-card px-3.5 py-2.5 text-sm text-slate-800 ' +
  'placeholder:text-slate-400 resize-y focus:outline-none focus:ring-2 focus:ring-primary/40 focus:border-primary'

export default function Admin() {
  const [tab, setTab] = useState('metricas')
  return (
    <div className="space-y-4">
      <div>
        <h1 className="text-xl font-bold text-slate-800">Panel de administración</h1>
        <p className="text-sm text-slate-500">
          Métricas, moderación de contenido y banco de adaptaciones.
        </p>
      </div>

      <div className="flex gap-1 rounded-xl bg-surface p-1">
        {TABS.map((t) => (
          <button
            key={t.id}
            type="button"
            onClick={() => setTab(t.id)}
            className={`flex-1 rounded-lg py-2 text-sm font-medium transition-colors ${
              tab === t.id
                ? 'bg-card text-primary shadow-sm'
                : 'text-slate-500 hover:text-slate-700'
            }`}
          >
            {t.label}
          </button>
        ))}
      </div>

      {tab === 'metricas' && <Metricas />}
      {tab === 'moderacion' && <Moderacion />}
      {tab === 'adaptaciones' && <BancoAdaptaciones />}
    </div>
  )
}

// ── Métricas ──────────────────────────────────────────────────────────
function Metricas() {
  const [data, setData] = useState(null)
  const [error, setError] = useState('')

  useEffect(() => {
    fetchMetricas()
      .then(setData)
      .catch((e) => setError(e.message))
  }, [])

  if (error)
    return (
      <Card className="p-4 text-sm text-danger">No se pudieron cargar las métricas: {error}</Card>
    )
  if (!data) return <Card className="p-4 text-sm text-slate-500">Cargando métricas…</Card>

  const tarjetas = [
    { label: 'Usuarios', valor: data.users_total, sub: `+${data.users_nuevos_mes ?? 0} este mes` },
    { label: 'PDCs totales', valor: data.pdcs_total, sub: `${data.pdcs_mes_actual ?? 0} este mes` },
    {
      label: 'Secuencias',
      valor: data.secuencias_total,
      sub: `${data.secuencias_comunidad ?? 0} de comunidad`,
    },
    {
      label: 'Reportes pendientes',
      valor: data.secuencias_reportadas,
      sub: 'secuencias reportadas',
    },
    { label: 'Banco adaptaciones', valor: data.adaptaciones_total, sub: 'piezas precargadas' },
  ]

  return (
    <div className="space-y-4">
      <div className="grid grid-cols-2 sm:grid-cols-3 gap-3">
        {tarjetas.map((t) => (
          <Card key={t.label} className="p-4">
            <p className="text-xs font-medium text-slate-500">{t.label}</p>
            <p className="mt-1 text-2xl font-bold text-slate-800">{t.valor ?? 0}</p>
            <p className="text-xs text-slate-400">{t.sub}</p>
          </Card>
        ))}
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
        <Desglose titulo="Usuarios por plan" datos={data.users_por_plan} />
        <Desglose titulo="Usuarios por rol" datos={data.users_por_rol} />
        <Desglose titulo="PDCs por nivel" datos={data.pdcs_por_nivel} />
      </div>
    </div>
  )
}

function Desglose({ titulo, datos }) {
  const entradas = Object.entries(datos ?? {})
  return (
    <Card className="p-4">
      <p className="text-xs font-semibold uppercase tracking-wide text-slate-500 mb-2">{titulo}</p>
      {entradas.length === 0 ? (
        <p className="text-sm text-slate-400 italic">Sin datos</p>
      ) : (
        <ul className="space-y-1">
          {entradas.map(([k, v]) => (
            <li key={k} className="flex justify-between text-sm">
              <span className="text-slate-600 capitalize">{k}</span>
              <span className="font-semibold text-slate-800">{v}</span>
            </li>
          ))}
        </ul>
      )}
    </Card>
  )
}

// ── Moderación ────────────────────────────────────────────────────────
function Moderacion() {
  const [filas, setFilas] = useState(null)
  const [error, setError] = useState('')

  const cargar = () => {
    fetchSecuenciasReportadas()
      .then(setFilas)
      .catch((e) => setError(e.message))
  }
  useEffect(cargar, [])

  const cambiar = async (id, estado) => {
    await moderarSecuencia(id, estado)
    cargar()
  }

  if (error) return <Card className="p-4 text-sm text-danger">Error: {error}</Card>
  if (!filas) return <Card className="p-4 text-sm text-slate-500">Cargando reportes…</Card>
  if (filas.length === 0)
    return (
      <Card className="p-6 text-center text-sm text-slate-500">
        ✅ No hay secuencias reportadas. Todo en orden.
      </Card>
    )

  return (
    <div className="space-y-3">
      {filas.map((s) => (
        <Card key={s.id} className="p-4 space-y-2">
          <div className="flex items-start justify-between gap-3">
            <div className="min-w-0">
              <p className="text-sm font-semibold text-slate-800">{s.titulo}</p>
              <p className="text-xs text-slate-500 line-clamp-2">{s.descripcion_corta}</p>
            </div>
            <Badge variant="amber" className="shrink-0">
              ⚠️ {s.total_reportes}
            </Badge>
          </div>
          <div className="flex items-center gap-2 text-xs text-slate-400">
            <span>origen: {s.origen}</span>
            <span>·</span>
            <span>
              ★ {s.estrellas_promedio ?? 0} ({s.total_votos ?? 0})
            </span>
          </div>
          <Select
            label="Estado"
            name={`estado-${s.id}`}
            value={s.estado_comunidad}
            onChange={(e) => cambiar(s.id, e.target.value)}
          >
            {ESTADOS_COMUNIDAD.map((e) => (
              <option key={e} value={e}>
                {e}
              </option>
            ))}
          </Select>
        </Card>
      ))}
    </div>
  )
}

// ── Banco de adaptaciones (CRUD) ──────────────────────────────────────
const filaVacia = () => ({
  tipo_nee: 'Otro',
  subtipo: '',
  ambito: 'significativa',
  categoria: 'metodologia',
  nivel: '',
  area: '',
  etiqueta: '',
  adaptacion: '',
  criterio: '',
  orden: 0,
})

function BancoAdaptaciones() {
  const { confirmar } = useToast()
  const [filas, setFilas] = useState(null)
  const [error, setError] = useState('')
  const [editando, setEditando] = useState(null) // fila o null
  const [guardando, setGuardando] = useState(false)

  const cargar = () => {
    fetchAdaptacionesAdmin()
      .then(setFilas)
      .catch((e) => setError(e.message))
  }
  useEffect(cargar, [])

  const guardar = async () => {
    setGuardando(true)
    try {
      const payload = {
        ...editando,
        nivel: editando.nivel || null,
        orden: Number(editando.orden) || 0,
      }
      if (payload.id) {
        const { id, ...resto } = payload
        await actualizarAdaptacion(id, resto)
      } else {
        await crearAdaptacion(payload)
      }
      setEditando(null)
      cargar()
    } catch (e) {
      setError(e.message)
    } finally {
      setGuardando(false)
    }
  }

  const borrar = async (id) => {
    const ok = await confirmar({
      titulo: 'Eliminar adaptación',
      mensaje: '¿Eliminar esta adaptación del banco? Esta acción no se puede deshacer.',
      textoConfirmar: 'Eliminar',
      peligro: true,
    })
    if (!ok) return
    await eliminarAdaptacion(id)
    cargar()
  }

  if (error) return <Card className="p-4 text-sm text-danger">Error: {error}</Card>
  if (!filas) return <Card className="p-4 text-sm text-slate-500">Cargando banco…</Card>

  return (
    <div className="space-y-3">
      <button
        type="button"
        onClick={() => setEditando(filaVacia())}
        className="w-full rounded-xl bg-primary text-white py-2.5 text-sm font-medium hover:bg-primary-dark"
      >
        + Nueva adaptación
      </button>

      <p className="text-xs text-slate-500">{filas.length} piezas en el banco</p>

      {filas.map((f) => (
        <Card key={f.id} className="p-3 flex items-start justify-between gap-3">
          <div className="min-w-0">
            <div className="flex items-center gap-2 flex-wrap">
              <Badge variant="blue">{f.tipo_nee}</Badge>
              <span className="text-[10px] uppercase font-semibold text-slate-400">
                {f.categoria} · {f.ambito}
              </span>
            </div>
            <p className="mt-1 text-sm font-semibold text-slate-800">{f.etiqueta}</p>
            <p className="text-xs text-slate-500 line-clamp-2">{f.adaptacion}</p>
          </div>
          <div className="flex flex-col gap-1 shrink-0">
            <button
              type="button"
              onClick={() => setEditando(f)}
              className="text-xs font-medium text-primary hover:underline"
            >
              Editar
            </button>
            <button
              type="button"
              onClick={() => borrar(f.id)}
              className="text-xs font-medium text-danger hover:underline"
            >
              Eliminar
            </button>
          </div>
        </Card>
      ))}

      <Modal
        open={!!editando}
        onClose={() => setEditando(null)}
        title={editando?.id ? 'Editar adaptación' : 'Nueva adaptación'}
      >
        {editando && (
          <div className="space-y-3 max-h-[70vh] overflow-y-auto -mx-1 px-1">
            <div className="grid grid-cols-2 gap-3">
              <Select
                label="Tipo de NEE"
                name="tipo_nee"
                value={editando.tipo_nee}
                onChange={(e) => setEditando({ ...editando, tipo_nee: e.target.value })}
              >
                {TIPOS_NEE.map((t) => (
                  <option key={t} value={t}>
                    {t}
                  </option>
                ))}
              </Select>
              <Input
                label="Subtipo"
                name="subtipo"
                value={editando.subtipo}
                onChange={(e) => setEditando({ ...editando, subtipo: e.target.value })}
                placeholder="visual, dislexia…"
              />
              <Select
                label="Ámbito"
                name="ambito"
                value={editando.ambito}
                onChange={(e) => setEditando({ ...editando, ambito: e.target.value })}
              >
                {AMBITOS.map((a) => (
                  <option key={a} value={a}>
                    {a}
                  </option>
                ))}
              </Select>
              <Select
                label="Categoría"
                name="categoria"
                value={editando.categoria}
                onChange={(e) => setEditando({ ...editando, categoria: e.target.value })}
              >
                {CATEGORIAS.map((c) => (
                  <option key={c} value={c}>
                    {c}
                  </option>
                ))}
              </Select>
              <Select
                label="Nivel (opcional)"
                name="nivel"
                value={editando.nivel ?? ''}
                onChange={(e) => setEditando({ ...editando, nivel: e.target.value })}
              >
                <option value="">Todos</option>
                {NIVELES.map((n) => (
                  <option key={n} value={n}>
                    {n}
                  </option>
                ))}
              </Select>
              <Input
                label="Área (opcional)"
                name="area"
                value={editando.area}
                onChange={(e) => setEditando({ ...editando, area: e.target.value })}
              />
            </div>
            <Input
              label="Etiqueta"
              name="etiqueta"
              value={editando.etiqueta}
              onChange={(e) => setEditando({ ...editando, etiqueta: e.target.value })}
              placeholder="Título corto para el selector"
            />
            <div>
              <label className="block text-sm font-medium text-slate-700 mb-1.5">Adaptación</label>
              <textarea
                className={TEXTAREA_CLS}
                rows={3}
                value={editando.adaptacion}
                onChange={(e) => setEditando({ ...editando, adaptacion: e.target.value })}
              />
            </div>
            <div>
              <label className="block text-sm font-medium text-slate-700 mb-1.5">
                Criterio de evaluación
              </label>
              <textarea
                className={TEXTAREA_CLS}
                rows={2}
                value={editando.criterio}
                onChange={(e) => setEditando({ ...editando, criterio: e.target.value })}
              />
            </div>
            <Input
              label="Orden"
              name="orden"
              type="number"
              value={editando.orden}
              onChange={(e) => setEditando({ ...editando, orden: e.target.value })}
            />
            <div className="flex gap-2 pt-1">
              <button
                type="button"
                onClick={() => setEditando(null)}
                className="flex-1 rounded-xl border border-border py-2.5 text-sm font-medium text-slate-600"
              >
                Cancelar
              </button>
              <button
                type="button"
                onClick={guardar}
                disabled={guardando || !editando.etiqueta || !editando.adaptacion}
                className="flex-1 rounded-xl bg-primary text-white py-2.5 text-sm font-medium hover:bg-primary-dark disabled:opacity-60"
              >
                {guardando ? 'Guardando…' : 'Guardar'}
              </button>
            </div>
          </div>
        )}
      </Modal>
    </div>
  )
}
