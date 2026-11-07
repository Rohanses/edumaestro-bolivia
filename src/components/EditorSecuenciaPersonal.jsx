import { useEffect, useId, useState } from 'react'
import { useAuth } from '../hooks/useAuth.js'
import { guardarSecuenciaPersonal } from '../lib/guardarSecuenciaPersonal.js'
import { fetchRecursosDeArea } from '../lib/catalogoQueries.js'
import { ENFOQUES, MATERIALES_LABEL, COSTOS_LABEL, MESES_NOMBRE } from '../constants/enfoques.js'
import Modal from './ui/Modal.jsx'
import Button from './ui/Button.jsx'
import { traducirError } from '../lib/traducirError.js'

// Claves de los 4 momentos y su inicial compacta para los chips de asignación.
const MOMENTOS_META = [
  { key: 'practica', etiqueta: 'Práctica', inicial: 'P' },
  { key: 'teoria', etiqueta: 'Teoría', inicial: 'T' },
  { key: 'produccion', etiqueta: 'Producción', inicial: 'Pr' },
  { key: 'valoracion', etiqueta: 'Valoración', inicial: 'V' },
]

const PLACEHOLDERS = {
  practica:
    'Ej: Nos organizamos en ronda y jugamos a... Observamos... Conversamos sobre... (Práctica)',
  teoria: 'Ej: Conocemos qué es... Aprendemos... Identificamos... (Teoría)',
  produccion: 'Ej: Elaboramos en grupos... Construimos... Diseñamos... (Producción)',
  valoracion: 'Ej: Reflexionamos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve? (Valoración)',
}

const COLOR_MOMENTO = {
  practica: 'border-success/40',
  teoria: 'border-primary/40',
  produccion: 'border-orange-400/60',
  valoracion: 'border-purple-400/60',
}

function CampoMomento({ etiqueta, valor, onChange, color, placeholder, icono }) {
  const minCaracteres = 80
  const longitud = valor.trim().length
  const ok = longitud >= minCaracteres
  return (
    <div className={`rounded-xl border-l-4 ${color} bg-card border border-border p-3`}>
      <div className="flex items-baseline justify-between mb-1.5">
        <label className="text-sm font-semibold text-slate-800">
          {icono} {etiqueta}
        </label>
        <span className={`text-[10px] ${ok ? 'text-success' : 'text-slate-400'}`}>
          {longitud} / mín {minCaracteres}
        </span>
      </div>
      <textarea
        value={valor}
        onChange={(e) => onChange(e.target.value)}
        rows={4}
        placeholder={placeholder}
        className="w-full rounded-lg border border-border bg-card px-3 py-2 text-sm text-slate-800 focus:outline-none focus:ring-2 focus:ring-primary/40"
      />
    </div>
  )
}

/**
 * Modal grande para crear una nueva secuencia didáctica.
 * Al guardar la persiste en cat_secuencias_didacticas (origen 'comunidad' o 'personal').
 *
 * Props:
 *  - open
 *  - onClose
 *  - contenido: { id, titulo } el contenido al que pertenecerá la secuencia
 *  - contexto: { nivel, area }
 *  - onGuardada(secuencia): callback con la secuencia recién creada
 */
export default function EditorSecuenciaPersonal({
  open,
  onClose,
  contenido,
  contexto,
  onGuardada,
}) {
  const { user } = useAuth()
  // Prefijo único por instancia: permite asociar cada <label> con su control
  // (htmlFor/id) sin colisionar si el editor se monta más de una vez.
  const idBase = useId()
  const [form, setForm] = useState({
    titulo: '',
    descripcion_corta: '',
    enfoque: 'ludica',
    duracion_periodos: 4,
    materiales_nivel: 'basicos',
    costo_aprox: 'bs_0_10',
    requiere_salir_aula: false,
    fuera_aula_descripcion: '',
    estacion_mes_sugerido: '',
    practica: '',
    teoria: '',
    produccion: '',
    valoracion: '',
    compartir: true,
  })
  const [error, setError] = useState('')
  const [guardando, setGuardando] = useState(false)
  // Recursos del catálogo del área + asignación recurso→momento(s).
  const [recursosArea, setRecursosArea] = useState([])
  const [asignaciones, setAsignaciones] = useState({}) // { [recursoId]: ['practica', ...] }

  useEffect(() => {
    if (!open || !contexto?.area) return
    let activo = true
    fetchRecursosDeArea({ nivel: contexto.nivel, area: contexto.area })
      .then((rs) => activo && setRecursosArea(rs))
      .catch(() => activo && setRecursosArea([]))
    return () => {
      activo = false
    }
  }, [open, contexto?.nivel, contexto?.area])

  if (!open || !contenido) return null

  const set = (k, v) => setForm({ ...form, [k]: v })

  const toggleRecurso = (recursoId, momentoKey) =>
    setAsignaciones((prev) => {
      const actual = new Set(prev[recursoId] ?? [])
      actual.has(momentoKey) ? actual.delete(momentoKey) : actual.add(momentoKey)
      return { ...prev, [recursoId]: [...actual] }
    })

  // { practica: [ids], teoria: [...], ... } a partir de las asignaciones.
  const recursosPorMomento = () => {
    const out = { practica: [], teoria: [], produccion: [], valoracion: [] }
    for (const [rid, claves] of Object.entries(asignaciones))
      for (const k of claves) if (out[k]) out[k].push(rid)
    return out
  }

  const validar = () => {
    if (!form.titulo.trim()) return 'Ponle un título a tu secuencia.'
    if (form.titulo.trim().length < 5) return 'El título es muy corto (mínimo 5 caracteres).'
    const minMom = 80
    if (form.practica.trim().length < minMom)
      return 'La Práctica es muy corta (mínimo 80 caracteres).'
    if (form.teoria.trim().length < minMom) return 'La Teoría es muy corta (mínimo 80 caracteres).'
    if (form.produccion.trim().length < minMom)
      return 'La Producción es muy corta (mínimo 80 caracteres).'
    if (form.valoracion.trim().length < minMom)
      return 'La Valoración es muy corta (mínimo 80 caracteres).'
    // Recordatorio amistoso de formato
    if (!/Valoraci[oó]n\)?/i.test(form.valoracion) && !/¿/.test(form.valoracion)) {
      return 'La Valoración debe ser metacognitiva: incluye preguntas como ¿qué aprendí? ¿cómo lo aprendí?'
    }
    return null
  }

  const onSubmit = async () => {
    const err = validar()
    if (err) {
      setError(err)
      return
    }
    setError('')
    setGuardando(true)
    try {
      const secuencia = await guardarSecuenciaPersonal({
        contenido_id: contenido.id,
        nivel: contexto.nivel,
        area: contexto.area,
        titulo: form.titulo,
        descripcion_corta: form.descripcion_corta,
        enfoque: form.enfoque,
        duracion_periodos: Number(form.duracion_periodos),
        materiales_nivel: form.materiales_nivel,
        costo_aprox: form.costo_aprox,
        requiere_salir_aula: form.requiere_salir_aula,
        fuera_aula_descripcion: form.requiere_salir_aula ? form.fuera_aula_descripcion : '',
        estacion_mes_sugerido: form.estacion_mes_sugerido
          ? Number(form.estacion_mes_sugerido)
          : null,
        momentos: {
          practica: form.practica,
          teoria: form.teoria,
          produccion: form.produccion,
          valoracion: form.valoracion,
        },
        recursosPorMomento: recursosPorMomento(),
        compartir: form.compartir,
        user_id: user.id,
      })
      onGuardada?.(secuencia)
      onClose?.()
    } catch (e) {
      setError(traducirError(e))
    } finally {
      setGuardando(false)
    }
  }

  return (
    <Modal open={open} onClose={onClose} title="✍️ Crea tu propia secuencia">
      <div className="max-h-[75vh] overflow-y-auto -mx-1 px-1 space-y-4">
        <div className="rounded-xl bg-primary/5 border border-primary/20 p-3 text-xs text-primary">
          📚 Para el contenido: <strong>{contenido.titulo}</strong>
        </div>

        {/* Datos básicos */}
        <div className="space-y-3">
          <div>
            <label
              htmlFor={`${idBase}-titulo`}
              className="block text-sm font-medium text-slate-700 mb-1"
            >
              Título *
            </label>
            <input
              id={`${idBase}-titulo`}
              type="text"
              value={form.titulo}
              onChange={(e) => set('titulo', e.target.value)}
              placeholder="Ej: El tren de la amistad"
              className="w-full rounded-xl border border-border bg-card px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-primary/40"
            />
          </div>

          <div>
            {/* Grupo de botones, no un control único: se titula con aria-labelledby
                (un <label> exige un control asociado; aquí no aplica). */}
            <span
              id={`${idBase}-enfoque`}
              className="block text-sm font-medium text-slate-700 mb-1"
            >
              Enfoque *
            </span>
            <div
              role="group"
              aria-labelledby={`${idBase}-enfoque`}
              className="grid grid-cols-2 sm:grid-cols-3 gap-1.5"
            >
              {Object.entries(ENFOQUES).map(([key, meta]) => (
                <button
                  key={key}
                  type="button"
                  aria-pressed={form.enfoque === key}
                  onClick={() => set('enfoque', key)}
                  className={`rounded-lg border-2 px-2 py-1.5 text-xs font-medium transition-colors flex items-center gap-1.5
                    ${
                      form.enfoque === key
                        ? 'border-primary bg-primary/5'
                        : 'border-border bg-card hover:border-primary/50'
                    }`}
                  title={meta.descripcion}
                >
                  <span>{meta.emoji}</span>
                  <span>{meta.nombre}</span>
                </button>
              ))}
            </div>
          </div>

          <div>
            <label
              htmlFor={`${idBase}-descripcion`}
              className="block text-sm font-medium text-slate-700 mb-1"
            >
              Descripción breve (opcional)
            </label>
            <input
              id={`${idBase}-descripcion`}
              type="text"
              value={form.descripcion_corta}
              onChange={(e) => set('descripcion_corta', e.target.value)}
              placeholder="Una frase resumen de qué hace tu secuencia"
              className="w-full rounded-xl border border-border bg-card px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-primary/40"
            />
          </div>
        </div>

        {/* Indicadores */}
        <div className="rounded-xl border border-border bg-surface p-3 space-y-3">
          <p className="text-xs uppercase tracking-wide font-semibold text-slate-500">
            Indicadores
          </p>
          <div className="grid grid-cols-2 gap-3">
            <div>
              <label
                htmlFor={`${idBase}-periodos`}
                className="block text-xs font-medium text-slate-600 mb-1"
              >
                ⏱️ Períodos
              </label>
              <select
                id={`${idBase}-periodos`}
                value={form.duracion_periodos}
                onChange={(e) => set('duracion_periodos', e.target.value)}
                className="w-full rounded-lg border border-border bg-card px-2 py-1.5 text-sm"
              >
                {[2, 4, 6, 8].map((p) => (
                  <option key={p} value={p}>
                    {p} períodos
                  </option>
                ))}
              </select>
            </div>
            <div>
              <label
                htmlFor={`${idBase}-materiales`}
                className="block text-xs font-medium text-slate-600 mb-1"
              >
                📦 Materiales
              </label>
              <select
                id={`${idBase}-materiales`}
                value={form.materiales_nivel}
                onChange={(e) => set('materiales_nivel', e.target.value)}
                className="w-full rounded-lg border border-border bg-card px-2 py-1.5 text-sm"
              >
                {Object.entries(MATERIALES_LABEL).map(([k, v]) => (
                  <option key={k} value={k}>
                    {v}
                  </option>
                ))}
              </select>
            </div>
            <div>
              <label
                htmlFor={`${idBase}-costo`}
                className="block text-xs font-medium text-slate-600 mb-1"
              >
                💰 Costo
              </label>
              <select
                id={`${idBase}-costo`}
                value={form.costo_aprox}
                onChange={(e) => set('costo_aprox', e.target.value)}
                className="w-full rounded-lg border border-border bg-card px-2 py-1.5 text-sm"
              >
                {Object.entries(COSTOS_LABEL).map(([k, v]) => (
                  <option key={k} value={k}>
                    {v}
                  </option>
                ))}
              </select>
            </div>
            <div>
              <label
                htmlFor={`${idBase}-mes`}
                className="block text-xs font-medium text-slate-600 mb-1"
              >
                📅 Mes sugerido (opcional)
              </label>
              <select
                id={`${idBase}-mes`}
                value={form.estacion_mes_sugerido}
                onChange={(e) => set('estacion_mes_sugerido', e.target.value)}
                className="w-full rounded-lg border border-border bg-card px-2 py-1.5 text-sm"
              >
                <option value="">Cualquier mes</option>
                {MESES_NOMBRE.slice(1).map((m, i) => (
                  <option key={i + 1} value={i + 1}>
                    {m}
                  </option>
                ))}
              </select>
            </div>
          </div>

          <div>
            <label className="flex items-center gap-2 text-xs font-medium text-slate-600">
              <input
                type="checkbox"
                checked={form.requiere_salir_aula}
                onChange={(e) => set('requiere_salir_aula', e.target.checked)}
                className="rounded"
              />
              🏞️ Requiere salir del aula
            </label>
            {form.requiere_salir_aula && (
              <input
                type="text"
                value={form.fuera_aula_descripcion}
                onChange={(e) => set('fuera_aula_descripcion', e.target.value)}
                placeholder="¿A dónde van? Ej: Patio o jardín de la unidad educativa."
                className="mt-2 w-full rounded-lg border border-border bg-card px-3 py-1.5 text-sm"
              />
            )}
          </div>
        </div>

        {/* Los 4 momentos */}
        <div className="space-y-3">
          <p className="text-xs uppercase tracking-wide font-semibold text-slate-500">
            Momentos del proceso formativo
          </p>
          <p className="text-xs text-slate-500 italic">
            Redacta en 1ª persona plural inclusiva ("aprendemos", "elaboramos", "reflexionamos") y
            termina cada uno con (Práctica), (Teoría), (Producción), (Valoración).
          </p>

          <CampoMomento
            etiqueta="Práctica"
            icono="🟢"
            color={COLOR_MOMENTO.practica}
            valor={form.practica}
            onChange={(v) => set('practica', v)}
            placeholder={PLACEHOLDERS.practica}
          />
          <CampoMomento
            etiqueta="Teoría"
            icono="🔵"
            color={COLOR_MOMENTO.teoria}
            valor={form.teoria}
            onChange={(v) => set('teoria', v)}
            placeholder={PLACEHOLDERS.teoria}
          />
          <CampoMomento
            etiqueta="Producción"
            icono="🟡"
            color={COLOR_MOMENTO.produccion}
            valor={form.produccion}
            onChange={(v) => set('produccion', v)}
            placeholder={PLACEHOLDERS.produccion}
          />
          <CampoMomento
            etiqueta="Valoración (metacognitiva)"
            icono="🟣"
            color={COLOR_MOMENTO.valoracion}
            valor={form.valoracion}
            onChange={(v) => set('valoracion', v)}
            placeholder={PLACEHOLDERS.valoracion}
          />
        </div>

        {/* Recursos por momento (coherencia recurso↔momento) */}
        <div className="space-y-2">
          <p className="text-xs uppercase tracking-wide font-semibold text-slate-500">
            Recursos por momento
          </p>
          {recursosArea.length === 0 ? (
            <p className="text-xs text-slate-500 italic">
              No hay recursos del área en el catálogo. Pídele al administrador que los cargue para
              poder asignarlos a cada momento.
            </p>
          ) : (
            <>
              <p className="text-xs text-slate-500 italic">
                Marca, en cada recurso, a qué momento(s) pertenece. Solo aparecerán en el PDC los
                recursos que asignes a algún momento.
              </p>
              <div className="rounded-xl border border-border divide-y divide-border/60 max-h-56 overflow-y-auto">
                {recursosArea.map((r) => {
                  const asignado = asignaciones[r.id] ?? []
                  return (
                    <div key={r.id} className="flex items-center justify-between gap-2 px-3 py-1.5">
                      <span className="text-xs text-slate-700 truncate" title={r.titulo}>
                        {r.titulo}
                        {r.autor ? <span className="text-slate-400"> — {r.autor}</span> : null}
                      </span>
                      <div className="flex gap-1 shrink-0">
                        {MOMENTOS_META.map((m) => {
                          const activo = asignado.includes(m.key)
                          return (
                            <button
                              key={m.key}
                              type="button"
                              onClick={() => toggleRecurso(r.id, m.key)}
                              title={`Asignar a ${m.etiqueta}`}
                              aria-pressed={activo}
                              className={`rounded-md px-1.5 py-0.5 text-[10px] font-semibold transition-colors ${
                                activo
                                  ? 'btn-grad text-white'
                                  : 'border border-border text-slate-500 hover:border-primary/50'
                              }`}
                            >
                              {m.inicial}
                            </button>
                          )
                        })}
                      </div>
                    </div>
                  )
                })}
              </div>
            </>
          )}
        </div>

        {/* Decisión privada vs comunidad */}
        <div className="rounded-xl border-2 border-accent bg-accent/5 p-3">
          <p className="text-sm font-semibold text-slate-800 mb-2">¿Cómo quieres guardarla?</p>
          <label className="flex items-start gap-2 text-sm mb-2 cursor-pointer">
            <input
              type="radio"
              name="visibilidad"
              checked={!form.compartir}
              onChange={() => set('compartir', false)}
              className="mt-1"
            />
            <div>
              <span className="font-medium text-slate-800">Solo para mí</span>
              <p className="text-xs text-slate-600">
                Queda guardada privadamente. Solo tú la verás.
              </p>
            </div>
          </label>
          <label className="flex items-start gap-2 text-sm cursor-pointer">
            <input
              type="radio"
              name="visibilidad"
              checked={form.compartir}
              onChange={() => set('compartir', true)}
              className="mt-1"
            />
            <div>
              <span className="font-medium text-slate-800">✨ Compartir con la comunidad</span>
              <p className="text-xs text-slate-600">
                Otros docentes podrán usarla y valorarla. Si recibe 5+ votos con ⭐ promedio 4+, se
                vuelve "Recomendada".
              </p>
            </div>
          </label>
        </div>

        {error && <p className="text-sm text-danger">{error}</p>}
      </div>

      <div className="flex gap-2 mt-4 pt-3 border-t border-border">
        <Button variant="secondary" className="flex-1" onClick={onClose}>
          Cancelar
        </Button>
        <Button className="flex-1" loading={guardando} onClick={onSubmit}>
          {form.compartir ? 'Publicar y usar' : 'Guardar y usar'}
        </Button>
      </div>
    </Modal>
  )
}
