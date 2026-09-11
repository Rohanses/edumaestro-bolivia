import { useState } from 'react'
import Button from '../ui/Button.jsx'
import Field from './Field.jsx'
import { areasDelPlan } from '../../lib/seguimiento/concrecion.js'
import { secuenciarPlanes, validarCalendario } from '../../lib/seguimiento/planTrimestre.js'

export default function PlanTrimestre({ group, period, date, client, lessons, onSave }) {
  const [plans, setPlans] = useState([]),
    [selected, setSelected] = useState([
      { id: '', areaIndex: 0 },
      { id: '', areaIndex: 0 },
      { id: '', areaIndex: 0 },
    ]),
    [start, setStart] = useState(date),
    [preview, setPreview] = useState([]),
    [error, setError] = useState(''),
    [message, setMessage] = useState(''),
    [busy, setBusy] = useState(false)
  async function load() {
    setBusy(true)
    setError('')
    try {
      const { data, error } = await client
        .from('pdcs')
        .select(
          'id,grado,area,objetivo_aprendizaje,pdc_areas,semanas,criterios,formato_salida,created_at',
        )
        .order('created_at', { ascending: false })
        .limit(100)
      if (error) throw error
      setPlans((p) => [...p.filter((v) => v.localImport), ...(data || [])])
      if (!data?.length)
        setMessage(
          'No hay PDC disponibles en esta cuenta. La demostración local no accede a los planes de producción. Puedes importar un PDC estructurado en JSON.',
        )
    } catch {
      setError('No se pudieron consultar los planes. Comprueba tu sesión y conexión.')
    } finally {
      setBusy(false)
    }
  }
  return (
    <section className="aula-panel space-y-4">
      <p className="aula-eyebrow">PLANIFICAR UNA VEZ · ENSEÑAR CADA SEMANA</p>
      <h2 className="text-2xl font-semibold">Los tres planes de {group}</h2>
      <p>
        Elige tres PDC en orden. Se propondrá una clase por semana, conservando todas las semanas de
        cada plan. Revisa las fechas por feriados o suspensiones antes de guardar.
      </p>
      <div className="flex flex-wrap gap-3">
        <Button variant="secondary" disabled={busy} onClick={load}>
          Cargar mis PDC de la plataforma
        </Button>
        <label className="text-sm">
          Importar PDC estructurado (.json)
          <input
            type="file"
            accept=".json"
            disabled={busy}
            className="block"
            onChange={async (e) => {
              const file = e.target.files[0]
              e.target.value = ''
              if (!file) return
              setError('')
              try {
                if (file.size > 5 * 1024 * 1024) throw new Error('El archivo supera 5 MB.')
                const raw = JSON.parse(await file.text())
                const pdc = raw.pdc || raw
                if (!areasDelPlan(pdc).some((a) => Array.isArray(a.semanas) && a.semanas.length))
                  throw new Error('El archivo no contiene un PDC con semanas estructuradas.')
                setPlans((p) => [
                  ...p,
                  { ...pdc, id: crypto.randomUUID(), localImport: true, importName: file.name },
                ])
                setPreview([])
              } catch (err) {
                setError(err.message)
              }
            }}
          />
        </label>
      </div>
      <p className="text-xs">
        Word y PDF requieren extraer y revisar sus semanas antes de programarlas; este importador de
        planes admite JSON. Los archivos de estudiantes mantienen sus formatos habituales.
      </p>
      {selected.map((selection, i) => {
        const plan = plans.find((p) => p.id === selection.id)
        return (
          <div key={i} className="grid sm:grid-cols-2 gap-3">
            <Field
              label={`Plan ${i + 1} del trimestre`}
              options={[
                { value: '', label: 'Elegir PDC' },
                ...plans.map((p) => ({
                  value: p.id,
                  label:
                    p.importName ||
                    `${p.grado || ''} · ${p.area || 'PDC'} · ${p.created_at?.slice(0, 10) || p.id}`,
                })),
              ]}
              value={selection.id}
              onChange={(e) => {
                setPreview([])
                setSelected((s) =>
                  s.map((v, index) => (index === i ? { id: e.target.value, areaIndex: 0 } : v)),
                )
              }}
            />
            <Field
              label={`Área del plan ${i + 1}`}
              value={selection.areaIndex}
              options={areasDelPlan(plan).map((a, index) => ({
                value: index,
                label: a.area || `Área ${index + 1}`,
              }))}
              onChange={(e) => {
                setPreview([])
                setSelected((s) =>
                  s.map((v, index) =>
                    index === i ? { ...v, areaIndex: Number(e.target.value) } : v,
                  ),
                )
              }}
            />
          </div>
        )
      })}
      <Field
        label="Fecha de la primera clase del trimestre"
        type="date"
        value={start}
        onChange={(e) => {
          setStart(e.target.value)
          setPreview([])
        }}
      />
      <Button
        disabled={busy}
        onClick={() => {
          setError('')
          try {
            setPreview(
              secuenciarPlanes(
                selected.map((s) => ({
                  pdc: plans.find((p) => p.id === s.id),
                  areaIndex: s.areaIndex,
                })),
                group,
                period,
                start,
              ),
            )
          } catch (e) {
            setError(e.message)
          }
        }}
      >
        Proponer calendario semanal
      </Button>
      {preview.length > 0 && (
        <div className="space-y-3">
          <h3 className="font-semibold">Revisar {preview.length} sesiones antes de guardar</h3>
          {preview.map((l, i) => (
            <article key={i} className="grid sm:grid-cols-2 gap-3 border-t pt-3">
              <div>
                <strong>
                  Sesión {i + 1} · Plan {l.planIndex + 1}, semana {l.weekIndex + 1}
                </strong>
                <p className="text-sm">{l.content || 'Contenido sin título'}</p>
                <details>
                  <summary>Ver actividad de origen</summary>
                  <p className="whitespace-pre-wrap text-sm">
                    {l.sourceMoments ||
                      [l.practica, l.teoria, l.valoracion, l.produccion]
                        .filter(Boolean)
                        .join('\n') ||
                      'Sin momentos registrados en el PDC'}
                  </p>
                </details>
              </div>
              <Field
                label={`Fecha de sesión ${i + 1}`}
                type="date"
                value={l.date}
                onChange={(e) =>
                  setPreview((p) => p.map((v, j) => (j === i ? { ...v, date: e.target.value } : v)))
                }
              />
            </article>
          ))}
          <Button
            disabled={busy}
            onClick={async () => {
              setBusy(true)
              setError('')
              try {
                validarCalendario(preview, lessons)
                await onSave(preview)
                setMessage(
                  'Calendario guardado. Al elegir la fecha de clase aparecerá la semana correspondiente.',
                )
                setPreview([])
              } catch (e) {
                setError(e.message)
              } finally {
                setBusy(false)
              }
            }}
          >
            Guardar calendario revisado
          </Button>
        </div>
      )}
      {error && (
        <p role="alert" className="text-danger">
          {error}
        </p>
      )}
      {message && <p role="status">{message}</p>}
      <p className="text-xs">
        Se guarda una copia de cada semana con referencia al PDC. Cambiar el PDC después no modifica
        silenciosamente una clase guardada. No se sobrescriben actividades existentes.
      </p>
    </section>
  )
}
