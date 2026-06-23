import { useEffect, useState } from 'react'
import { useContenidos, useObjetivos } from '../hooks/useCatalogoSEP.js'
import { AREAS_POR_NIVEL, GRADOS_POR_NIVEL, NIVELES, TRIMESTRES } from '../constants/sep.js'
import SelectorSecuencia from '../components/SelectorSecuencia.jsx'
import { useToast } from '../components/ui/Toast.jsx'
import Card from '../components/ui/Card.jsx'
import Select from '../components/ui/Select.jsx'
import Input from '../components/ui/Input.jsx'
import Badge from '../components/ui/Badge.jsx'

function Pills({ opciones, valor, onChange, render = (o) => o }) {
  return (
    <div className="flex flex-wrap gap-2">
      {opciones.map((o) => (
        <button
          key={o}
          type="button"
          onClick={() => onChange(o)}
          className={`rounded-full px-3 py-1.5 text-sm font-medium border transition-colors
            ${valor === o ? 'bg-primary text-white border-primary' : 'bg-card text-slate-600 border-border hover:border-primary/50'}`}
        >
          {render(o)}
        </button>
      ))}
    </div>
  )
}

/**
 * Página de demostración del nuevo selector de secuencias didácticas.
 * Sirve para validar la mecánica antes de integrarla en el flujo de NuevoPDC.
 * Datos: 39 secuencias del Trimestre 1 del 1° Año Inicial ya cargadas.
 */
export default function DemoCatalogo() {
  const { toast } = useToast()
  // Contexto de búsqueda
  const [nivel, setNivel] = useState('Inicial')
  const [area, setArea] = useState('Cosmos y Pensamiento')
  const [grado, setGrado] = useState('1°')
  const [trimestre, setTrimestre] = useState(1)

  // Reset área al cambiar nivel
  useEffect(() => {
    const areas = AREAS_POR_NIVEL[nivel] ?? []
    if (!areas.includes(area)) setArea(areas[0] ?? '')
  }, [nivel, area])

  // Reset grado si no es válido para el nivel (Inicial solo tiene 1° y 2°)
  useEffect(() => {
    const grados = GRADOS_POR_NIVEL[nivel] ?? []
    if (!grados.includes(grado)) setGrado(grados[0] ?? '1°')
  }, [nivel, grado])

  const contexto = { nivel, area, grado, trimestre }
  const { contenidos, loading } = useContenidos(contexto)
  const objetivos = useObjetivos(contexto)

  const [contenidoElegido, setContenidoElegido] = useState(null)
  const [secuenciaElegida, setSecuenciaElegida] = useState(null)

  // Reset selecciones al cambiar contexto
  useEffect(() => {
    setContenidoElegido(null)
    setSecuenciaElegida(null)
  }, [nivel, area, grado, trimestre])

  return (
    <div className="space-y-5">
      <header>
        <h1 className="text-xl font-semibold text-slate-900 mb-1">Demo del catálogo SEP</h1>
        <p className="text-sm text-slate-500">
          Prueba el selector de secuencias didácticas con datos reales en producción.
        </p>
      </header>

      {/* Paso 1: contexto */}
      <Card className="p-4 space-y-4">
        <h2 className="text-sm font-semibold text-slate-700">1. Contexto educativo</h2>

        <div>
          <p className="text-xs font-medium text-slate-600 mb-1.5">Nivel</p>
          <Pills opciones={NIVELES} valor={nivel} onChange={setNivel} />
        </div>

        <Select label="Área" value={area} onChange={(e) => setArea(e.target.value)}>
          {(AREAS_POR_NIVEL[nivel] ?? []).map((a) => (
            <option key={a} value={a}>
              {a}
            </option>
          ))}
        </Select>

        <div className="grid grid-cols-2 gap-3">
          <div>
            <p className="text-xs font-medium text-slate-600 mb-1.5">Grado</p>
            <Pills opciones={GRADOS_POR_NIVEL[nivel] ?? []} valor={grado} onChange={setGrado} />
          </div>
          <div>
            <p className="text-xs font-medium text-slate-600 mb-1.5">Trimestre</p>
            <Pills
              opciones={TRIMESTRES}
              valor={trimestre}
              onChange={setTrimestre}
              render={(t) => `${t}°`}
            />
          </div>
        </div>
      </Card>

      {/* Paso 2: objetivos sugeridos */}
      {objetivos.length > 0 && (
        <Card className="p-4">
          <h2 className="text-sm font-semibold text-slate-700 mb-2">
            2. Objetivos sugeridos del catálogo SEP
          </h2>
          <div className="space-y-2">
            {objetivos.map((o) => (
              <div key={o.id} className="rounded-xl bg-surface p-3 border border-border">
                <div className="flex items-center gap-2 mb-1">
                  <Badge variant="blue">Variante {o.variante}</Badge>
                  {o.ejes?.map((e) => (
                    <Badge key={e} variant="gray" className="text-[10px]">
                      {e}
                    </Badge>
                  ))}
                </div>
                <p className="text-sm text-slate-700">{o.texto}</p>
              </div>
            ))}
          </div>
        </Card>
      )}

      {/* Paso 3: contenidos disponibles */}
      <Card className="p-4">
        <h2 className="text-sm font-semibold text-slate-700 mb-3">
          3. Elige un contenido para este trimestre
        </h2>

        {loading ? (
          <div className="grid sm:grid-cols-2 gap-2">
            {[1, 2, 3].map((i) => (
              <div key={i} className="h-20 rounded-xl bg-slate-100 animate-pulse" />
            ))}
          </div>
        ) : contenidos.length === 0 ? (
          <p className="text-sm text-slate-500 italic">
            Todavía no hay contenidos en el catálogo para este contexto. Por ahora hay material
            para:
            <br />• Inicial · 1° · Trimestre 1 (los 4 campos)
          </p>
        ) : (
          <div className="grid sm:grid-cols-2 gap-2">
            {contenidos.map((c) => (
              <button
                key={c.id}
                type="button"
                onClick={() => {
                  setContenidoElegido(c)
                  setSecuenciaElegida(null)
                }}
                className={`text-left rounded-xl border-2 p-3 transition-colors hover:bg-surface
                  ${
                    contenidoElegido?.id === c.id
                      ? 'border-primary bg-primary/5'
                      : 'border-border bg-card'
                  }`}
              >
                {c.semana_sugerida && (
                  <span className="text-[10px] uppercase tracking-wide text-primary font-semibold">
                    Semana {c.semana_sugerida}
                  </span>
                )}
                <h3 className="font-semibold text-sm text-slate-900 mt-0.5">{c.titulo}</h3>
                {c.descripcion && (
                  <p className="text-xs text-slate-500 mt-1 line-clamp-2">{c.descripcion}</p>
                )}
              </button>
            ))}
          </div>
        )}
      </Card>

      {/* Paso 4: selector de secuencias */}
      {contenidoElegido && (
        <Card className="p-4">
          <h2 className="text-sm font-semibold text-slate-700 mb-3">
            4. Secuencias didácticas para este contenido
          </h2>
          <SelectorSecuencia
            contenido={contenidoElegido}
            seleccionadaId={secuenciaElegida?.id}
            onElegir={setSecuenciaElegida}
            onCrearPersonal={() =>
              toast(
                'Próximamente: editor para crear tu propia secuencia y compartirla con la comunidad.',
                'info',
              )
            }
          />
        </Card>
      )}

      {/* Resultado */}
      {secuenciaElegida && (
        <Card className="p-4 border-2 border-success bg-success/5">
          <div className="flex items-center gap-2 mb-2">
            <span className="text-2xl">✅</span>
            <h2 className="font-semibold text-slate-900">¡Secuencia elegida!</h2>
          </div>
          <p className="text-sm text-slate-700">
            Has elegido <strong>{secuenciaElegida.titulo}</strong> para el contenido{' '}
            <strong>{contenidoElegido.titulo}</strong>.
          </p>
          <p className="text-xs text-slate-500 mt-2">
            En el flujo de PDC real, ahora esta secuencia rellenaría automáticamente los 4 momentos
            (Práctica, Teoría, Producción, Valoración) de la semana correspondiente.
          </p>
        </Card>
      )}
    </div>
  )
}
