import { useState } from 'react'
import Button from '../components/ui/Button.jsx'
import Card from '../components/ui/Card.jsx'
import Input from '../components/ui/Input.jsx'
import Select from '../components/ui/Select.jsx'
import { useToast } from '../components/ui/Toast.jsx'
import ElegirPais from '../components/peru/ElegirPais.jsx'
import {
  ENFOQUES,
  GRADOS_PRIMARIA,
  INSTRUMENTOS,
  competencia,
  competenciasDe,
} from '../lib/peru/cneb.js'
import {
  EJEMPLOS,
  cargarEjemplo,
  faltantes,
  minutosTotales,
  sesionVacia,
} from '../lib/peru/sesionPeru.js'
import { descargarArchivo } from '../lib/descargarArchivo.js'
import { proponerParaProposito } from '../lib/peru/proponerCriterios.js'

/**
 * Sesión de aprendizaje para Perú (prueba piloto, Primaria, CNEB). Todo vive en
 * la pantalla: no se guarda en la cuenta ni cobra créditos. Sólo la ve el
 * administrador mientras `PERU_ABIERTO` siga en false (lib/peru/pais.js).
 */

const AREA_TEXTO =
  'w-full rounded-xl border border-border bg-card/70 px-3.5 py-2.5 text-sm text-slate-800 ' +
  'placeholder:text-slate-400 resize-y focus:outline-none focus:ring-4 focus:ring-primary/20 focus:border-primary'

function Texto({ label, value, onChange, filas = 3, placeholder, helper }) {
  return (
    <label className="block">
      <span className="mb-1.5 block text-sm font-medium text-slate-700">{label}</span>
      <textarea
        className={AREA_TEXTO}
        rows={filas}
        value={value}
        placeholder={placeholder}
        onChange={(e) => onChange(e.target.value)}
      />
      {helper && <span className="mt-1 block text-xs text-slate-500">{helper}</span>}
    </label>
  )
}

function Seccion({ numero, titulo, children }) {
  return (
    <Card className="space-y-3 p-4">
      <h2 className="text-base font-bold text-slate-800">
        {numero}. {titulo}
      </h2>
      {children}
    </Card>
  )
}

function Proposito({ area, valor, onChange, onQuitar, indice }) {
  const comp = competencia(area, valor.competencia)
  const set = (k, v) => onChange({ ...valor, [k]: v })
  const alternarCapacidad = (c) =>
    set(
      'capacidades',
      valor.capacidades.includes(c)
        ? valor.capacidades.filter((x) => x !== c)
        : [...valor.capacidades, c],
    )
  const criterios = valor.criterios.length ? valor.criterios : ['']
  return (
    <div className="space-y-3 rounded-xl border border-border p-3">
      <div className="flex items-center justify-between">
        <p className="text-sm font-semibold text-slate-700">Propósito {indice + 1}</p>
        {onQuitar && (
          <button type="button" className="text-xs text-danger" onClick={onQuitar}>
            Quitar
          </button>
        )}
      </div>
      <Select
        label="Competencia"
        value={valor.competencia}
        onChange={(e) => onChange({ ...valor, competencia: e.target.value, capacidades: [] })}
      >
        <option value="">Elige una competencia</option>
        {competenciasDe(area).map((c) => (
          <option key={c.id} value={c.id}>
            {c.nombre}
          </option>
        ))}
      </Select>
      {comp && (
        <fieldset className="space-y-1.5">
          <legend className="mb-1 text-sm font-medium text-slate-700">
            Capacidades que trabajas
          </legend>
          {comp.capacidades.map((c) => (
            <label key={c} className="flex items-start gap-2 text-sm text-slate-700">
              <input
                type="checkbox"
                className="mt-1"
                checked={valor.capacidades.includes(c)}
                onChange={() => alternarCapacidad(c)}
              />
              <span>{c}</span>
            </label>
          ))}
        </fieldset>
      )}
      <Texto
        label="Desempeño precisado"
        value={valor.desempeno}
        onChange={(v) => set('desempeno', v)}
        helper="Parte del desempeño del grado y precísalo a tu contexto."
      />
      <Button
        variant="secondary"
        size="sm"
        disabled={!valor.desempeno.trim()}
        onClick={() => onChange(proponerParaProposito(valor))}
      >
        ✨ Proponer criterios y evidencia desde el desempeño
      </Button>
      <p className="-mt-1 text-xs text-slate-500">
        Toma cada acción del desempeño como criterio y completa con las capacidades. No borra lo que
        ya escribiste: revísalo y ajústalo.
      </p>
      <div className="space-y-2">
        <p className="text-sm font-medium text-slate-700">Criterios de evaluación</p>
        {criterios.map((c, i) => (
          <div key={i} className="flex gap-2">
            <Input
              className="flex-1"
              aria-label={`Criterio ${i + 1}`}
              value={c}
              onChange={(e) =>
                set(
                  'criterios',
                  criterios.map((x, j) => (j === i ? e.target.value : x)),
                )
              }
            />
            {criterios.length > 1 && (
              <button
                type="button"
                aria-label={`Quitar criterio ${i + 1}`}
                className="px-2 text-slate-400 hover:text-danger"
                onClick={() =>
                  set(
                    'criterios',
                    criterios.filter((_, j) => j !== i),
                  )
                }
              >
                ✕
              </button>
            )}
          </div>
        ))}
        <Button variant="ghost" size="sm" onClick={() => set('criterios', [...criterios, ''])}>
          + Agregar criterio
        </Button>
      </div>
      <Input
        label="Evidencia de aprendizaje"
        value={valor.evidencia}
        onChange={(e) => set('evidencia', e.target.value)}
      />
      <Select
        label="Instrumento"
        value={valor.instrumento}
        onChange={(e) => set('instrumento', e.target.value)}
      >
        {INSTRUMENTOS.map((x) => (
          <option key={x}>{x}</option>
        ))}
      </Select>
    </div>
  )
}

export default function SesionPeru() {
  const { toast } = useToast()
  const [s, setS] = useState(sesionVacia)
  const [bajando, setBajando] = useState(false)
  const setDatos = (k, v) => setS((x) => ({ ...x, datos: { ...x.datos, [k]: v } }))
  const setParte = (parte, k, v) => setS((x) => ({ ...x, [parte]: { ...x[parte], [k]: v } }))
  const setMomento = (m, k, v) =>
    setS((x) => ({ ...x, momentos: { ...x.momentos, [m]: { ...x.momentos[m], [k]: v } } }))
  const enfoque = ENFOQUES.find((e) => e.nombre === s.enfoque.enfoque)
  const falta = faltantes(s)

  const cambiarArea = (area) =>
    setS((x) => ({
      ...x,
      datos: { ...x.datos, area },
      // Las competencias son de cada área: al cambiarla, las elegidas ya no valen.
      propositos: x.propositos.map((p) => ({ ...p, competencia: '', capacidades: [] })),
    }))

  const usarEjemplo = (id) => {
    const e = cargarEjemplo(id)
    if (e) setS(e)
  }

  const descargar = async () => {
    setBajando(true)
    try {
      const { generarDocxSesionPeruBlob } = await import('../lib/peru/docxSesionPeru.js')
      const { blob, nombre } = await generarDocxSesionPeruBlob(s)
      descargarArchivo(blob, nombre)
    } catch (e) {
      toast(e.message || 'No se pudo armar el Word.', 'error')
    } finally {
      setBajando(false)
    }
  }

  return (
    <div className="mx-auto max-w-3xl space-y-4">
      <div className="space-y-2">
        <h1 className="text-xl font-bold text-slate-800">🇵🇪 Sesión de aprendizaje (Perú)</h1>
        <p className="rounded-xl bg-amber-50 px-3 py-2 text-sm text-amber-800">
          Prueba piloto: sólo la ve el administrador. Primaria, Comunicación y Matemática, con el
          CNEB. No se guarda en la cuenta ni gasta créditos.
        </p>
        <ElegirPais actual="peru" />
      </div>

      <Card className="space-y-2 p-4">
        <p className="text-sm font-medium text-slate-700">Empezar desde un ejemplo</p>
        <div className="flex flex-wrap gap-2">
          {EJEMPLOS.map((e) => (
            <Button key={e.id} variant="secondary" size="sm" onClick={() => usarEjemplo(e.id)}>
              {e.etiqueta}
            </Button>
          ))}
          <Button variant="ghost" size="sm" onClick={() => setS(sesionVacia())}>
            En blanco
          </Button>
        </div>
      </Card>

      <Seccion numero="I" titulo="Datos informativos">
        <div className="grid gap-3 sm:grid-cols-2">
          <Input
            label="Institución educativa"
            value={s.datos.institucion}
            onChange={(e) => setDatos('institucion', e.target.value)}
          />
          <Input
            label="UGEL"
            value={s.datos.ugel}
            onChange={(e) => setDatos('ugel', e.target.value)}
          />
          <Select
            label="Grado (Primaria)"
            value={s.datos.grado}
            onChange={(e) => setDatos('grado', e.target.value)}
          >
            {GRADOS_PRIMARIA.map((g) => (
              <option key={g} value={g}>
                {g} grado de Primaria
              </option>
            ))}
          </Select>
          <Input
            label="Sección"
            value={s.datos.seccion}
            onChange={(e) => setDatos('seccion', e.target.value)}
          />
          <Select label="Área" value={s.datos.area} onChange={(e) => cambiarArea(e.target.value)}>
            <option>Matemática</option>
            <option>Comunicación</option>
          </Select>
          <Input
            label="Docente"
            value={s.datos.docente}
            onChange={(e) => setDatos('docente', e.target.value)}
          />
          <Input
            label="Fecha"
            type="date"
            value={s.datos.fecha}
            onChange={(e) => setDatos('fecha', e.target.value)}
          />
          <Input
            label="Duración"
            value={s.datos.duracion}
            onChange={(e) => setDatos('duracion', e.target.value)}
          />
        </div>
      </Seccion>

      <Seccion numero="II" titulo="Título y propósitos de aprendizaje">
        <Input
          label="Título de la sesión"
          placeholder="Una frase ligada a la situación del contexto"
          value={s.titulo}
          onChange={(e) => setS((x) => ({ ...x, titulo: e.target.value }))}
        />
        {s.propositos.map((p, i) => (
          <Proposito
            key={i}
            indice={i}
            area={s.datos.area}
            valor={p}
            onChange={(v) =>
              setS((x) => ({ ...x, propositos: x.propositos.map((y, j) => (j === i ? v : y)) }))
            }
            onQuitar={
              s.propositos.length > 1
                ? () => setS((x) => ({ ...x, propositos: x.propositos.filter((_, j) => j !== i) }))
                : null
            }
          />
        ))}
        <Button
          variant="ghost"
          size="sm"
          onClick={() =>
            setS((x) => ({ ...x, propositos: [...x.propositos, sesionVacia().propositos[0]] }))
          }
        >
          + Agregar otra competencia
        </Button>
      </Seccion>

      <Seccion numero="III" titulo="Enfoque transversal">
        <div className="grid gap-3 sm:grid-cols-2">
          <Select
            label="Enfoque"
            value={s.enfoque.enfoque}
            onChange={(e) => {
              const nuevo = ENFOQUES.find((x) => x.nombre === e.target.value)
              setS((x) => ({
                ...x,
                enfoque: { ...x.enfoque, enfoque: e.target.value, valor: nuevo?.valores[0] ?? '' },
              }))
            }}
          >
            {ENFOQUES.map((e) => (
              <option key={e.nombre}>{e.nombre}</option>
            ))}
          </Select>
          <Select
            label="Valor"
            value={s.enfoque.valor}
            onChange={(e) => setParte('enfoque', 'valor', e.target.value)}
          >
            {(enfoque?.valores ?? []).map((v) => (
              <option key={v}>{v}</option>
            ))}
          </Select>
        </div>
        <Texto
          label="Actitud observable"
          filas={2}
          value={s.enfoque.actitud}
          onChange={(v) => setParte('enfoque', 'actitud', v)}
        />
      </Seccion>

      <Seccion numero="IV" titulo="Preparación">
        <Texto
          label="¿Qué hacer antes de la sesión?"
          filas={2}
          value={s.preparacion.antes}
          onChange={(v) => setParte('preparacion', 'antes', v)}
        />
        <Texto
          label="Recursos y materiales"
          filas={2}
          value={s.preparacion.materiales}
          onChange={(v) => setParte('preparacion', 'materiales', v)}
        />
      </Seccion>

      <Seccion numero="V" titulo="Momentos de la sesión">
        {[
          ['inicio', 'Inicio', 'Saberes previos, problematización, propósito y criterios.'],
          ['desarrollo', 'Desarrollo', 'Actividades, acompañamiento y retroalimentación.'],
          ['cierre', 'Cierre', 'Reflexión sobre lo aprendido (metacognición).'],
        ].map(([k, nombre, ayuda]) => (
          <div key={k} className="space-y-2">
            <div className="flex items-end gap-3">
              <p className="flex-1 text-sm font-semibold text-slate-700">{nombre}</p>
              <Input
                className="w-24"
                type="number"
                min={0}
                aria-label={`Minutos del ${nombre.toLowerCase()}`}
                value={s.momentos[k].minutos}
                onChange={(e) => setMomento(k, 'minutos', Number(e.target.value))}
              />
              <span className="pb-3 text-sm text-slate-500">min</span>
            </div>
            <Texto
              label={`Actividades del ${nombre.toLowerCase()}`}
              filas={4}
              value={s.momentos[k].actividades}
              onChange={(v) => setMomento(k, 'actividades', v)}
              helper={`${ayuda} Una actividad por línea.`}
            />
          </div>
        ))}
        <p className="text-sm text-slate-500">Total: {minutosTotales(s)} minutos</p>
      </Seccion>

      <Seccion numero="VI" titulo="Reflexión del docente">
        {s.reflexion.map((q, i) => (
          <Input
            key={i}
            aria-label={`Pregunta de reflexión ${i + 1}`}
            value={q}
            onChange={(e) =>
              setS((x) => ({
                ...x,
                reflexion: x.reflexion.map((y, j) => (j === i ? e.target.value : y)),
              }))
            }
          />
        ))}
        <p className="text-xs text-slate-500">
          El Word deja espacio para responderlas a mano. Al final va la lista de cotejo con tus
          criterios.
        </p>
      </Seccion>

      <Card className="space-y-3 p-4">
        {falta.length > 0 && (
          <ul className="list-disc space-y-0.5 pl-5 text-sm text-amber-800">
            {falta.map((f) => (
              <li key={f}>{f}</li>
            ))}
          </ul>
        )}
        <Button
          className="w-full"
          size="lg"
          loading={bajando}
          disabled={falta.length > 0}
          onClick={descargar}
        >
          Descargar en Word
        </Button>
      </Card>
    </div>
  )
}
