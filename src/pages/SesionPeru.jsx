import { useEffect, useState } from 'react'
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
  desempenosDe,
  estandarDe,
} from '../lib/peru/cneb.js'
import {
  EJEMPLOS,
  cargarEjemplo,
  faltantes,
  minutosTotales,
  sesionVacia,
} from '../lib/peru/sesionPeru.js'
import { descargarArchivo } from '../lib/descargarArchivo.js'
import {
  borrarSesion,
  completar as completarSesion,
  copiaDe,
  guardarBorrador,
  guardarSesion,
  leerBorrador,
  listarSesiones,
  nuevoId,
  recordarDocente,
  sesionNueva,
} from '../lib/peru/misSesiones.js'
import { track } from '../lib/analytics.js'
import { EVENTO_SESION } from '../lib/peru/metricas.js'
import { COBRO_ACTIVO } from '../lib/peru/oferta.js'
import { useNavigate } from 'react-router-dom'
import { proponerParaProposito } from '../lib/peru/proponerCriterios.js'
import { proponerMomentos } from '../lib/peru/proponerMomentos.js'
import {
  GRUPOS,
  LENGUAS,
  REGIONES,
  gruposSugeridos,
  palabrasDe,
  situacionesPara,
} from '../lib/peru/contextoAndino.js'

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

function Proposito({ area, grado, valor, onChange, onQuitar, indice }) {
  const comp = competencia(area, valor.competencia)
  const desempenos = comp ? desempenosDe(comp.id, grado) : []
  const estandar = comp ? estandarDe(comp.id, grado) : null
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
      {comp && (
        <div className="space-y-1.5 rounded-xl bg-surface p-3">
          <p className="text-sm font-medium text-slate-700">
            Desempeños de {grado} grado de Primaria (CNEB)
          </p>
          {desempenos.length > 0 ? (
            <>
              {desempenos.map((d) => (
                <button
                  key={d.texto}
                  type="button"
                  onClick={() => set('desempeno', d.texto)}
                  className={`block w-full rounded-lg border px-3 py-2 text-left text-sm ${
                    valor.desempeno === d.texto
                      ? 'border-primary bg-card text-primary'
                      : 'border-border bg-card text-slate-700 hover:border-primary'
                  }`}
                >
                  {d.texto}
                </button>
              ))}
              {desempenos.every((d) => d.estado === 'literal') ? (
                <p className="text-xs text-slate-500">
                  Texto oficial del Programa curricular de Educación Primaria (Minedu), pág.{' '}
                  {[...new Set(desempenos.map((d) => d.pagina))].join(', ')}: tócalo para usarlo y
                  precísalo a tu contexto.
                </p>
              ) : (
                <p className="text-xs text-amber-800">
                  Algunos son resúmenes del desempeño oficial: verifícalos en el Programa curricular
                  antes de entregar la sesión.
                </p>
              )}
            </>
          ) : (
            <p className="text-xs text-slate-500">
              Los desempeños de esta competencia para este grado aún no están cargados. Escríbelo
              desde el Programa curricular.
            </p>
          )}
          {estandar && (
            <details className="text-xs text-slate-600">
              <summary className="cursor-pointer">
                Estándar del ciclo (lo que se espera al terminarlo)
              </summary>
              <p className="mt-1">{estandar.texto}</p>
              {estandar.estado === 'literal' && (
                <p className="mt-1 text-slate-400">
                  Programa curricular de Educación Primaria, pág. {estandar.pagina}
                </p>
              )}
            </details>
          )}
        </div>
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

function MisSesiones({ guardadas, idActual, onGuardar, onAbrir, onCopiar, onBorrar }) {
  return (
    <Card className="space-y-2 p-4">
      <div className="flex items-center justify-between gap-2">
        <p className="text-sm font-medium text-slate-700">Mis sesiones</p>
        <Button variant="secondary" size="sm" onClick={onGuardar}>
          Guardar esta sesión
        </Button>
      </div>
      {guardadas.length === 0 ? (
        <p className="text-xs text-slate-500">
          Lo que escribes se guarda solo en este equipo mientras trabajas. Al descargar el Word, la
          sesión queda aquí para abrirla o copiarla otro día.
        </p>
      ) : (
        <ul className="divide-y divide-border">
          {guardadas.map((e) => (
            <li key={e.id} className="flex flex-wrap items-center gap-2 py-2 text-sm">
              <span className="min-w-0 flex-1">
                <span className="block truncate font-medium text-slate-700">
                  {e.id === idActual ? '✏️ ' : ''}
                  {e.titulo}
                </span>
                <span className="text-xs text-slate-500">
                  {e.area} · {e.grado} grado de Primaria ·{' '}
                  {new Date(e.guardada).toLocaleDateString('es-PE')}
                </span>
              </span>
              <Button variant="ghost" size="sm" onClick={() => onAbrir(e)}>
                Abrir
              </Button>
              <Button variant="ghost" size="sm" onClick={() => onCopiar(e)}>
                Copiar
              </Button>
              <Button variant="ghost" size="sm" onClick={() => onBorrar(e)}>
                Borrar
              </Button>
            </li>
          ))}
        </ul>
      )}
      <p className="text-xs text-slate-400">
        Se guardan en este celular o computadora, no en tu cuenta.
      </p>
    </Card>
  )
}

export default function SesionPeru() {
  const { toast } = useToast()
  const navigar = useNavigate()
  // Al entrar se recupera lo que quedó escrito (o una sesión nueva con los datos del docente).
  const [inicial] = useState(() => leerBorrador() ?? { id: nuevoId(), sesion: sesionNueva() })
  const [idActual, setIdActual] = useState(inicial.id)
  const [s, setS] = useState(inicial.sesion)
  const [guardadas, setGuardadas] = useState(listarSesiones)
  useEffect(() => {
    const t = setTimeout(() => guardarBorrador(idActual, s), 500)
    return () => clearTimeout(t)
  }, [idActual, s])
  const empezar = (sesion) => {
    setIdActual(nuevoId())
    setS(sesion)
    window.scrollTo?.({ top: 0, behavior: 'smooth' })
  }
  const guardarAhora = () => {
    setGuardadas(guardarSesion(idActual, s))
    recordarDocente(s)
  }
  const abrir = (e) => {
    setIdActual(e.id)
    setS(completarSesion(e.sesion))
  }
  const [bajando, setBajando] = useState(false)
  const [region, setRegion] = useState('Puno')
  const situaciones = situacionesPara({ region, area: s.datos.area, grado: s.datos.grado })
  const usarSituacion = (sit) =>
    setS((x) => ({
      ...x,
      titulo: x.titulo || sit.titulo,
      contexto: { situacionId: sit.id, situacion: sit.situacion },
      // La lengua de la zona, si el docente aún no eligió una.
      eib: x.eib.lengua ? x.eib : { lengua: sit.lengua, grupos: gruposSugeridos(x.datos.area) },
    }))
  const setEib = (eib) => setS((x) => ({ ...x, eib: { ...x.eib, ...eib } }))
  const palabras = palabrasDe(s.eib.lengua, s.eib.grupos)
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
    if (e) empezar(sesionNueva(undefined, e))
  }

  const descargar = async () => {
    setBajando(true)
    try {
      // Con el cobro activo: 3 sesiones gratis y después, pago por Hotmart.
      if (COBRO_ACTIVO) {
        const { usarSesionPeru } = await import('../lib/peru/accesoQueries.js')
        const permiso = await usarSesionPeru()
        if (!permiso?.permitido) {
          toast('Ya usaste tus sesiones gratis. Elige un plan para seguir.', 'info')
          navigar('/peru')
          return
        }
        if (permiso.gratis_restantes != null)
          toast(`Te quedan ${permiso.gratis_restantes} sesiones gratis.`, 'info')
      }
      const { generarDocxSesionPeruBlob } = await import('../lib/peru/docxSesionPeru.js')
      const { blob, nombre } = await generarDocxSesionPeruBlob(s)
      descargarArchivo(blob, nombre)
      guardarAhora() // lo que se descarga queda en «Mis sesiones»
      // Meta 1 y 2 de la prueba: quién crea una sesión y quién vuelve (lib/peru/metricas.js).
      track(EVENTO_SESION, {
        area: s.datos.area,
        grado: s.datos.grado,
        lengua: s.eib.lengua || null,
        situacion: s.contexto.situacionId || null,
      })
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
          CNEB. Se guarda en este equipo, no en la cuenta, y no gasta créditos.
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
          <Button variant="ghost" size="sm" onClick={() => empezar(sesionNueva())}>
            En blanco
          </Button>
        </div>
      </Card>

      <MisSesiones
        guardadas={guardadas}
        idActual={idActual}
        onGuardar={() => {
          guardarAhora()
          toast('Sesión guardada en Mis sesiones.', 'success')
        }}
        onAbrir={abrir}
        onCopiar={(e) => {
          empezar(copiaDe(e.sesion))
          toast('Copia lista: cambia la fecha y lo que necesites.', 'info')
        }}
        onBorrar={(e) => setGuardadas(borrarSesion(e.id))}
      />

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

      <Seccion numero="II" titulo="Situación significativa (opcional)">
        <p className="text-sm text-slate-600">
          El reto del contexto que da sentido a la sesión. Elige una de la zona o escribe la tuya.
        </p>
        <Select label="Región" value={region} onChange={(e) => setRegion(e.target.value)}>
          {REGIONES.map((r) => (
            <option key={r}>{r}</option>
          ))}
        </Select>
        {situaciones.length > 0 ? (
          <div className="flex flex-wrap gap-2">
            {situaciones.map((sit) => (
              <Button
                key={sit.id}
                size="sm"
                variant={s.contexto.situacionId === sit.id ? 'primary' : 'secondary'}
                onClick={() => usarSituacion(sit)}
              >
                {sit.titulo}
              </Button>
            ))}
          </div>
        ) : (
          <p className="text-xs text-slate-500">
            No hay situaciones de {region} para {s.datos.area} en {s.datos.grado} grado de Primaria.
          </p>
        )}
        <Texto
          label="Situación significativa"
          filas={3}
          value={s.contexto.situacion}
          onChange={(v) => setS((x) => ({ ...x, contexto: { ...x.contexto, situacion: v } }))}
        />
      </Seccion>

      <Seccion numero="III" titulo="Título y propósitos de aprendizaje">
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
            grado={s.datos.grado}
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

      <Seccion numero="IV" titulo="Enfoque transversal">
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

      <Seccion numero="V" titulo="Preparación">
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

      <Seccion numero="VI" titulo="Momentos de la sesión">
        <Button
          variant="secondary"
          size="sm"
          onClick={() => {
            const { momentos, propuestos } = proponerMomentos(s)
            if (!propuestos.length) {
              toast(
                'Los tres momentos ya tienen actividades. Borra uno para que lo proponga.',
                'info',
              )
              return
            }
            setS((x) => ({ ...x, momentos }))
            toast('Listo: revísalo y ajústalo a tu aula.', 'success')
          }}
        >
          ✨ Proponer actividades para los momentos vacíos
        </Button>
        <p className="text-xs text-slate-500">
          Parte de la situación, el propósito, los criterios y la lengua que elegiste. No borra lo
          que ya escribiste.
        </p>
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

      <Seccion numero="VII" titulo="Apoyo en lengua originaria (EIB)">
        <Select
          label="Lengua"
          value={s.eib.lengua}
          onChange={(e) =>
            setEib({
              lengua: e.target.value,
              grupos: s.eib.grupos.length ? s.eib.grupos : gruposSugeridos(s.datos.area),
            })
          }
        >
          <option value="">Sin apoyo en lengua originaria</option>
          {Object.entries(LENGUAS).map(([id, l]) => (
            <option key={id} value={id}>
              {l.nombre}
            </option>
          ))}
        </Select>
        {LENGUAS[s.eib.lengua] && (
          <>
            <fieldset className="flex flex-wrap gap-x-4 gap-y-1.5">
              <legend className="mb-1 text-sm font-medium text-slate-700">
                Palabras que van en el Word
              </legend>
              {GRUPOS.map(([id, nombre]) => (
                <label key={id} className="flex items-center gap-2 text-sm text-slate-700">
                  <input
                    type="checkbox"
                    checked={s.eib.grupos.includes(id)}
                    onChange={() =>
                      setEib({
                        grupos: s.eib.grupos.includes(id)
                          ? s.eib.grupos.filter((g) => g !== id)
                          : [...s.eib.grupos, id],
                      })
                    }
                  />
                  {nombre}
                </label>
              ))}
            </fieldset>
            <p className="text-sm text-slate-700">
              <span className="font-medium">Saludo para el inicio:</span>{' '}
              <em>{LENGUAS[s.eib.lengua].saludo}</em>
            </p>
            {palabras.length > 0 && (
              <ul className="grid grid-cols-2 gap-x-4 text-sm text-slate-700">
                {palabras.map((w) => (
                  <li key={w.es}>
                    {w.es}: <strong>{w.lo}</strong>
                  </li>
                ))}
              </ul>
            )}
            <p className="rounded-xl bg-amber-50 px-3 py-2 text-xs text-amber-800">
              Palabras de apoyo por revisar con un hablante nativo. La escritura cambia según la
              zona.
            </p>
          </>
        )}
      </Seccion>

      <Seccion numero="VIII" titulo="Reflexión del docente">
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
