import { useEffect, useId, useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { useRecarga } from '../hooks/recargaContext.js'
import { usePDC } from '../hooks/usePDC.js'
import { useCarga } from '../hooks/useCarga.js'
import { useToast } from '../components/ui/Toast.jsx'
import {
  AREAS_CEA_HUMANISTICA,
  AREAS_POR_NIVEL,
  ETAPAS_CEA_HUMANISTICA,
  ETAPAS_CEA_TECNICA,
} from '../constants/sep.js'
import {
  PARES_DE_AREAS,
  esPrimariaEpja,
  filasHumanistica,
  objetivoDeEtapa,
  planHumanistica,
} from '../lib/ceaHumanistica.js'
import { fetchContenidos } from '../lib/catalogoQueries.js'
import {
  NUM_PLAN_SEMESTRAL,
  SEMESTRES_GESTION,
  modulosDeEtapa,
  planDelSemestre,
  textoSemestre,
} from '../lib/ceaSemestral.js'
import { costoCreditosPDC, creditosDe, esIlimitado, puedeGenerar } from '../lib/planes.js'
import { borrarBorrador, guardarBorrador } from '../lib/pdcBorradoresQueries.js'
import { orientacionPreferida } from '../lib/formatoPreferido.js'
import { guardarOrientacionPreferida } from '../lib/preferenciasQueries.js'
import { siEsVersionVieja } from '../lib/recargaPorVersion.js'
import { leerBorradorLocal } from '../lib/borradorLocal.js'
import { track } from '../lib/analytics.js'
import Card from '../components/ui/Card.jsx'
import Button from '../components/ui/Button.jsx'
import Input from '../components/ui/Input.jsx'
import Select from '../components/ui/Select.jsx'
import Icono from '../components/ui/Icono.jsx'
import Logo from '../components/Logo.jsx'
import AvisoActivar from '../components/AvisoActivar.jsx'
import VistaPreviaDocx from '../components/VistaPreviaDocx.jsx'
import { traducirError } from '../lib/traducirError.js'
import { Buho } from '../components/buho/Buho.jsx'
import { NORMA } from '../lib/normaVigente.js'

export const BORRADOR_CEA_SEMESTRAL = 'edumaestro:borrador-cea-semestral'
const ahora = () => Date.now()

// «Matemática: Ángulos; Perímetros» por línea → [{ area, lista }]. Mientras se
// escribe, una línea a medias sigue siendo de su área: no se pierde nada.
const leerContenidos = (texto) =>
  texto.split('\n').map((l) => {
    const i = l.indexOf(':')
    return i < 0
      ? { area: l, lista: null }
      : {
          area: l.slice(0, i).trim(),
          lista: l
            .slice(i + 1)
            .split(';')
            .map((x) => x.trimStart()),
        }
  })

const CARRERAS = (AREAS_POR_NIVEL.CEA ?? []).filter((a) => !AREAS_CEA_HUMANISTICA.includes(a))

const DATOS_INICIALES = {
  nivel: 'CEA',
  // 'tecnica' o 'humanistica' (06-10-2026). Lo que no la trae es técnico: así
  // nacieron los planes semestrales.
  formacion: 'tecnica',
  par: PARES_DE_AREAS[0].id,
  semestreEtapa: 1,
  carrera: '',
  etapa: ETAPAS_CEA_TECNICA[0],
  semestre: 1,
  gestion: new Date().getFullYear(),
  distrito: '',
  unidad_educativa: '',
  director: '',
  maestro: '',
  objetivoPOA: '',
  temaGenerador: '',
}

/**
 * El PLAN SEMESTRAL del CEA técnico (06-10-2026; docs/CEA-PLAN-SEMESTRAL.md):
 * los cinco módulos del semestre, cada uno con sus unidades temáticas, objetivo,
 * producto, criterios en las cuatro dimensiones y tiempo. El plan de cada
 * módulo, semana por semana, se sigue haciendo en «Nuevo PDC».
 *
 * Como el multigrado: guardar es gratis (queda en la cuenta) y se cobra al
 * descargar. Cuesta como un PDC de 5 materias (cada módulo cuenta como una), con
 * el tope de 4: la base cobra lo mismo con `materias_de_pdc` sobre `areas`.
 */
export default function NuevoPlanSemestralCEA() {
  const { user, profile, refreshProfile } = useAuth()
  const { savePDC, updatePDC } = usePDC()
  const { toast } = useToast()
  const { abrirRecarga } = useRecarga()
  const navigate = useNavigate()
  const idBase = useId()

  const [inicial] = useState(() => {
    const b = leerBorradorLocal(BORRADOR_CEA_SEMESTRAL)
    return b?.datos ? b : null
  })
  const [paso, setPaso] = useState(inicial?.modulos?.length ? 2 : 1)
  const [datos, setDatos] = useState(() => ({ ...DATOS_INICIALES, ...(inicial?.datos ?? {}) }))
  const [modulos, setModulos] = useState(inicial?.modulos ?? [])
  const [borradorId, setBorradorId] = useState(inicial?.borradorId ?? null)
  const [pdcGuardadoId, setPdcGuardadoId] = useState(inicial?.pdcGuardadoId ?? null)
  const [orientacion, setOrientacion] = useState(
    () => orientacionPreferida() ?? inicial?.orientacion ?? 'horizontal',
  )
  const [previa, setPrevia] = useState(false)
  const [ocupado, setOcupado] = useState('')
  const [error, setError] = useState('')

  const set = (parcial) => setDatos((d) => ({ ...d, ...parcial }))
  const setModulo = (i, parcial) =>
    setModulos((lista) => lista.map((m, k) => (k === i ? { ...m, ...parcial } : m)))

  // Prellenar desde el perfil, sin pisar lo escrito.
  const [perfilPuesto, setPerfilPuesto] = useState(false)
  if (profile && !perfilPuesto) {
    setPerfilPuesto(true)
    setDatos((d) => ({
      ...d,
      distrito: d.distrito || profile.distrito || '',
      unidad_educativa: d.unidad_educativa || profile.unidad_educativa || '',
      maestro: d.maestro || profile.nombre_completo || '',
    }))
  }

  // Lo que se está trabajando queda en el equipo.
  useEffect(() => {
    const t = setTimeout(() => {
      try {
        localStorage.setItem(
          BORRADOR_CEA_SEMESTRAL,
          JSON.stringify({ datos, modulos, borradorId, pdcGuardadoId, orientacion, ts: ahora() }),
        )
      } catch {
        /* sin almacenamiento: sigue en pantalla */
      }
    }, 800)
    return () => clearTimeout(t)
  }, [datos, modulos, borradorId, pdcGuardadoId, orientacion])

  const esHum = datos.formacion === 'humanistica'
  const esPrimaria = esHum && esPrimariaEpja(datos.etapa)
  const par = PARES_DE_AREAS.find((p) => p.id === datos.par) ?? PARES_DE_AREAS[0]
  const areasDelPlan = esPrimaria ? 'Las cuatro áreas, integradas' : par.areas.join(' y ')
  // La humanística no se pide a la base: sus módulos son los de los Planes y
  // Programas (lib/ceaHumanisticaDatos.js).
  const filasHum = esHum ? filasHumanistica(datos) : []
  const cambiarFormacion = (f) =>
    set({
      formacion: f,
      etapa: f === 'humanistica' ? ETAPAS_CEA_HUMANISTICA[2] : ETAPAS_CEA_TECNICA[0],
    })

  // Los módulos de la carrera en la etapa: todos los «trimestres» del catálogo.
  const clave =
    paso === 1 && !esHum && datos.carrera ? `cea-sem:${datos.carrera}|${datos.etapa}` : null
  const { data: delCatalogo, loading: cargando } = useCarga(clave, async () =>
    modulosDeEtapa(
      await fetchContenidos({
        nivel: 'CEA',
        area: datos.carrera,
        grado: datos.etapa,
        trimestre: [1, 2, 3],
      }),
    ),
  )

  // Qué plan es: si el facilitador vuelve al paso 1 y arma OTRO (otra etapa,
  // otro semestre, otras áreas), lo ya guardado no es éste. Antes la segunda
  // descarga pisaba la primera en «Mis PDC».
  const identidad = JSON.stringify([
    datos.formacion,
    datos.carrera,
    datos.etapa,
    Number(datos.semestre),
    datos.par,
    Number(datos.semestreEtapa),
  ])
  const [guardadoDe, setGuardadoDe] = useState(inicial?.guardadoDe ?? identidad)

  const armar = () => {
    if (identidad !== guardadoDe) {
      setPdcGuardadoId(null)
      setBorradorId(null)
      setGuardadoDe(identidad)
    }
    if (esHum) {
      setError('')
      setModulos(planHumanistica(datos))
      setPaso(2)
      track('cea_semestral_armado', { formacion: 'humanistica', etapa: datos.etapa })
      return
    }
    if (!datos.carrera) return setError('Elige la carrera.')
    if (!delCatalogo?.length)
      return setError('El catálogo todavía no tiene los módulos de esta carrera y nivel.')
    setError('')
    setModulos(
      planDelSemestre({ etapa: datos.etapa, semestre: datos.semestre, modulos: delCatalogo }),
    )
    setPaso(2)
    track('cea_semestral_armado', { carrera: datos.carrera, etapa: datos.etapa })
  }

  const costo = costoCreditosPDC(Math.max(modulos.length, 1))
  const ilimitado = esIlimitado(profile)
  const documento = () => ({
    ...datos,
    orientacion,
    semestreTexto: textoSemestre(datos.semestre, datos.gestion),
    areaTexto: areasDelPlan,
    objetivoEtapa: esHum ? objetivoDeEtapa(datos.etapa) : '',
    modulos,
  })
  const payload = () => ({
    user_id: user.id,
    nivel: 'CEA',
    area: esHum ? areasDelPlan : datos.carrera,
    grado: datos.etapa,
    trimestre: Number(datos.semestre),
    num_pdc: NUM_PLAN_SEMESTRAL,
    // Art. 31: cinco períodos diarios en técnica y cuatro en humanística.
    periodos_semana: esHum ? 20 : 25,
    distrito: datos.distrito,
    unidad_educativa: datos.unidad_educativa,
    director: datos.director,
    maestro: datos.maestro,
    objetivo_aprendizaje: modulos[0]?.objetivo ?? '',
    semanas: null,
    criterios: null,
    adaptaciones: null,
    texto_generado: '',
    origen: 'catalogo',
    // Objeto con `areas`: materias_de_pdc() cuenta los módulos para el cobro.
    pdc_areas: { cea_semestral: { ...documento(), areas: modulos } },
    formato_salida: { id: 'cea_semestral', orientacion },
  })

  const cambiarOrientacion = (o) => {
    setOrientacion(o)
    guardarOrientacionPreferida(user?.id, o)
      .then(() => refreshProfile?.())
      .catch(() => {})
  }

  const guardar = async () => {
    if (!profile?.id) return
    setOcupado('guardar')
    try {
      if (pdcGuardadoId) {
        await updatePDC(pdcGuardadoId, payload())
        toast('Se guardaron tus correcciones en «Mis PDC».', 'exito')
      } else {
        const id = await guardarBorrador({
          id: borradorId,
          userId: profile.id,
          payload: {
            tipo: 'cea-semestral',
            datos: {
              ...datos,
              nivel: 'CEA',
              grado: datos.etapa,
              trimestre: datos.semestre,
              num_pdc: NUM_PLAN_SEMESTRAL,
            },
            pdc: { areas: modulos.map(() => ({ area: esHum ? areasDelPlan : datos.carrera })) },
            modulos,
            orientacion,
          },
        })
        setBorradorId(id)
        toast('Guardado en tu cuenta, sin gastar créditos. Lo sigues desde «Mis PDC».', 'exito')
      }
      navigate('/historial')
    } catch (e) {
      setError(`No se pudo guardar: ${traducirError(e)}`)
    } finally {
      setOcupado('')
    }
  }

  const descargar = async () => {
    if (profile && !puedeGenerar(profile, costo) && !pdcGuardadoId) {
      abrirRecarga('sin-creditos')
      return
    }
    setOcupado('descargar')
    try {
      if (pdcGuardadoId) await updatePDC(pdcGuardadoId, payload())
      else {
        const saved = await savePDC(payload())
        setPdcGuardadoId(saved.id)
        if (borradorId) {
          borrarBorrador(borradorId).catch(() => {})
          setBorradorId(null)
        }
        await refreshProfile()
      }
      const { generarYDescargarDocxCEASemestral } = await import('../lib/docxCEASemestral.js')
      await generarYDescargarDocxCEASemestral(documento())
      track('cea_semestral_descargado', { modulos: modulos.length })
      toast('⬇️ Descargando tu plan semestral (también quedó en «Mis PDC»)', 'info')
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, 'info') })) return
      const msg = String(e?.message)
      if (/sin_creditos|limite_free|cuenta_no_activada/.test(msg)) {
        await refreshProfile()
        abrirRecarga('sin-creditos')
      } else setError(`No se pudo descargar: ${msg}`)
    } finally {
      setOcupado('')
    }
  }

  const areaTexto =
    'w-full resize-y rounded-xl border border-border bg-surface p-2.5 text-sm text-slate-800 focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary'

  return (
    <div className="chat-buho -mx-4 -mt-6 min-h-[calc(100vh-3rem)] px-4 pt-4 md:mx-0 md:mt-0 md:rounded-3xl md:px-6 max-w-5xl space-y-4 pb-24">
      <div className="flex items-end justify-between gap-3">
        <Buho tamano={48} />
        <div className="burbuja-del-buho min-w-0 flex-1 px-4 py-2.5">
          <h1 className="buho-tinta text-lg font-extrabold leading-tight">
            Plan semestral · CEA {esHum ? 'humanístico' : 'técnico'}
          </h1>
          <p className="text-xs text-slate-500">
            Los módulos del semestre en un documento. El plan de cada módulo, semana por semana, se
            hace en{' '}
            <Link to="/nuevo-pdc" className="inline-block py-1 text-primary underline">
              Nuevo PDC
            </Link>
            .
          </p>
        </div>
        <Link to="/dashboard" className="shrink-0 px-2 py-2.5 text-sm text-primary hover:underline">
          Salir
        </Link>
      </div>
      {profile && !puedeGenerar(profile, costo) && !pdcGuardadoId && (
        <AvisoActivar variant="banner" />
      )}
      {error && (
        <p className="rounded-xl border border-error bg-error/10 p-3 text-sm text-error">{error}</p>
      )}

      {paso === 1 ? (
        <Card className="space-y-4 p-5">
          <div>
            <p className="mb-1.5 text-sm font-medium text-slate-700">Formación</p>
            <div className="flex flex-wrap gap-2">
              {[
                ['tecnica', 'Técnica tecnológica productiva'],
                ['humanistica', 'Humanística (primaria y secundaria)'],
              ].map(([f, texto]) => (
                <button
                  key={f}
                  type="button"
                  aria-pressed={datos.formacion === f}
                  onClick={() => cambiarFormacion(f)}
                  className={`rounded-full border px-3 py-2 text-sm font-medium ${datos.formacion === f ? 'border-primary bg-primary text-white' : 'border-border bg-card text-slate-700'}`}
                >
                  {texto}
                </button>
              ))}
            </div>
          </div>
          {esHum ? (
            <div className="space-y-3">
              <div>
                <p className="mb-1.5 text-sm font-medium text-slate-700">Etapa</p>
                <div className="flex flex-wrap gap-2">
                  {ETAPAS_CEA_HUMANISTICA.map((e) => (
                    <button
                      key={e}
                      type="button"
                      aria-pressed={datos.etapa === e}
                      onClick={() => set({ etapa: e })}
                      className={`rounded-full border px-3 py-2 text-sm font-medium ${datos.etapa === e ? 'border-primary bg-primary text-white' : 'border-border bg-card text-slate-700'}`}
                    >
                      {e}
                    </button>
                  ))}
                </div>
              </div>
              {esPrimaria ? (
                <div>
                  <p className="mb-1.5 text-sm font-medium text-slate-700">Semestre de la etapa</p>
                  <div className="flex flex-wrap gap-2">
                    {[1, 2].map((s) => (
                      <button
                        key={s}
                        type="button"
                        aria-pressed={Number(datos.semestreEtapa) === s}
                        onClick={() => set({ semestreEtapa: s })}
                        className={`rounded-full border px-3 py-2 text-sm font-medium ${Number(datos.semestreEtapa) === s ? 'border-primary bg-primary text-white' : 'border-border bg-card text-slate-700'}`}
                      >
                        {s === 1 ? '1.er semestre' : '2.º semestre'}
                      </button>
                    ))}
                  </div>
                </div>
              ) : (
                <div>
                  <p className="mb-1.5 text-sm font-medium text-slate-700">Áreas del semestre</p>
                  <div className="flex flex-wrap gap-2">
                    {PARES_DE_AREAS.map((p) => (
                      <button
                        key={p.id}
                        type="button"
                        aria-pressed={datos.par === p.id}
                        onClick={() => set({ par: p.id })}
                        className={`rounded-full border px-3 py-2 text-sm font-medium ${datos.par === p.id ? 'border-primary bg-primary text-white' : 'border-border bg-card text-slate-700'}`}
                      >
                        {p.areas.join(' y ')}
                      </button>
                    ))}
                  </div>
                  <p className="mt-1 text-[11px] text-slate-500">
                    Las áreas van de a pares: cada par ocupa un semestre entero, con el Módulo I y
                    el II de cada área. Cuál va primero lo decide el centro ({NORMA.rm}
                    Alternativa, art. 45).
                  </p>
                </div>
              )}
            </div>
          ) : (
            <Select
              id={`${idBase}-carrera`}
              label="Carrera"
              value={datos.carrera}
              onChange={(e) => set({ carrera: e.target.value })}
            >
              <option value="">Elige tu carrera…</option>
              {CARRERAS.map((c) => (
                <option key={c} value={c}>
                  {c}
                </option>
              ))}
            </Select>
          )}
          <div className={esHum ? 'hidden' : ''}>
            <p className="mb-1.5 text-sm font-medium text-slate-700">
              Nivel (semestre de la formación)
            </p>
            <div className="flex flex-wrap gap-2">
              {ETAPAS_CEA_TECNICA.map((e, i) => (
                <button
                  key={e}
                  type="button"
                  aria-pressed={datos.etapa === e}
                  onClick={() => set({ etapa: e })}
                  className={`rounded-full border px-3 py-2 text-sm font-medium ${datos.etapa === e ? 'border-primary bg-primary text-white' : 'border-border bg-card text-slate-700'}`}
                >
                  {e} <span className="opacity-75">· {i + 1}.º sem.</span>
                </button>
              ))}
            </div>
          </div>
          <div className="grid gap-3 sm:grid-cols-[1fr_140px]">
            <div>
              <p className="mb-1.5 text-sm font-medium text-slate-700">Semestre de la gestión</p>
              <div className="flex flex-wrap gap-2">
                {SEMESTRES_GESTION.map((s) => (
                  <button
                    key={s.n}
                    type="button"
                    aria-pressed={Number(datos.semestre) === s.n}
                    onClick={() => set({ semestre: s.n })}
                    className={`rounded-full border px-3 py-2 text-sm font-medium ${Number(datos.semestre) === s.n ? 'border-primary bg-primary text-white' : 'border-border bg-card text-slate-700'}`}
                  >
                    {s.corto} <span className="opacity-75">({s.meses})</span>
                  </button>
                ))}
              </div>
            </div>
            <Input
              id={`${idBase}-gestion`}
              label="Gestión"
              type="number"
              value={datos.gestion}
              onChange={(e) => set({ gestion: e.target.value })}
            />
          </div>
          {esHum && (
            <div className="rounded-xl border border-border bg-surface p-3 text-xs text-slate-600">
              <p className="mb-1 font-semibold text-slate-700">Módulos de este semestre:</p>
              <ol className="list-inside list-decimal space-y-0.5">
                {filasHum.map((f) => (
                  <li key={`${f.area ?? ''}${f.pos}`}>
                    {f.rotulo}
                    {f.titulo ? ` · ${f.titulo}` : ' · lo define el centro'}
                    {f.horas ? ` (${f.horas} h)` : ''}
                  </li>
                ))}
              </ol>
            </div>
          )}
          {!esHum && datos.carrera && (
            <div className="rounded-xl border border-border bg-surface p-3 text-xs text-slate-600">
              {cargando ? (
                <span className="flex items-center gap-2">
                  <Logo size={15} girando /> Trayendo los módulos del catálogo…
                </span>
              ) : delCatalogo?.length ? (
                <>
                  <p className="mb-1 font-semibold text-slate-700">Módulos de este semestre:</p>
                  <ol className="list-inside list-decimal space-y-0.5">
                    {delCatalogo.map((m) => (
                      <li key={m.contenido.id ?? m.pos}>{m.contenido.titulo}</li>
                    ))}
                  </ol>
                </>
              ) : (
                <p>El catálogo todavía no tiene los módulos de esta carrera en este nivel.</p>
              )}
            </div>
          )}
          <div className="grid gap-3 sm:grid-cols-2">
            <Input
              id={`${idBase}-dis`}
              label="Dirección Distrital"
              value={datos.distrito}
              onChange={(e) => set({ distrito: e.target.value })}
            />
            <Input
              id={`${idBase}-cea`}
              label="C.E.A."
              value={datos.unidad_educativa}
              onChange={(e) => set({ unidad_educativa: e.target.value })}
            />
            <Input
              id={`${idBase}-fac`}
              label="Facilitador/a"
              value={datos.maestro}
              onChange={(e) => set({ maestro: e.target.value })}
            />
            <Input
              id={`${idBase}-dir`}
              label="Director/a"
              value={datos.director}
              onChange={(e) => set({ director: e.target.value })}
            />
          </div>
          <div>
            <label
              htmlFor={`${idBase}-poa`}
              className="mb-1 block text-sm font-medium text-slate-700"
            >
              Objetivo del POA del centro
            </label>
            <textarea
              id={`${idBase}-poa`}
              rows={2}
              value={datos.objetivoPOA}
              onChange={(e) => set({ objetivoPOA: e.target.value })}
              className={areaTexto}
            />
            <p className="mt-1 text-[11px] text-slate-500">
              En 2026 la planificación se centraliza en el POA del CEA ({NORMA.rm}, art. 28).
            </p>
          </div>
          <div className="flex justify-end">
            <Button onClick={armar} disabled={esHum ? !filasHum.length : !delCatalogo?.length}>
              <Icono nombre="rayo" /> Armar el plan del semestre
            </Button>
          </div>
        </Card>
      ) : (
        <>
          <Card className="space-y-2 p-4">
            <p className="text-sm font-semibold text-slate-900">
              {esHum ? areasDelPlan : datos.carrera} · {datos.etapa} ·{' '}
              {textoSemestre(datos.semestre, datos.gestion)}
            </p>
            <label htmlFor={`${idBase}-tg`} className="block text-xs font-medium text-slate-600">
              Tema generador del semestre
            </label>
            <input
              id={`${idBase}-tg`}
              value={datos.temaGenerador}
              onChange={(e) => set({ temaGenerador: e.target.value })}
              placeholder="La problemática o potencialidad del contexto que articula los módulos"
              className={areaTexto}
            />
            {esHum && (
              <p className="text-xs text-slate-600">
                <strong>Objetivo holístico de la etapa</strong> (Planes y Programas EPJA, va en el
                documento): {objetivoDeEtapa(datos.etapa)}
              </p>
            )}
          </Card>
          {modulos.map((m, i) => (
            <Card key={`${m.area ?? ''}${m.pos}`} className="space-y-2 p-4">
              <p className="text-sm font-semibold text-slate-900">
                {m.rotulo ?? `Módulo ${m.romano}`} · {m.titulo || 'Emergente'}
                {m.horas && m.rotulo ? ` (${m.horas} h)` : ''}
                {['emergente', 'emprendimiento', 'graduacion'].includes(m.tipo) && (
                  <span className="ml-2 rounded-full bg-primary/10 px-2 py-0.5 text-[11px] font-semibold text-primary">
                    {m.tipo === 'emergente'
                      ? 'emergente'
                      : m.tipo === 'emprendimiento'
                        ? 'emprendimiento productivo'
                        : 'modalidades de graduación'}
                  </span>
                )}
              </p>
              {m.aviso && <p className="text-xs text-amber-700">{m.aviso}</p>}
              <div className="grid gap-2 sm:grid-cols-[1fr_200px]">
                <div>
                  <label className="text-xs font-medium text-slate-600" htmlFor={`${idBase}-u${i}`}>
                    Unidades temáticas (una por línea)
                  </label>
                  <textarea
                    id={`${idBase}-u${i}`}
                    rows={3}
                    value={(m.unidades ?? []).join('\n')}
                    onChange={(e) => setModulo(i, { unidades: e.target.value.split('\n') })}
                    className={areaTexto}
                  />
                </div>
                <Input
                  id={`${idBase}-t${i}`}
                  label="Tiempo"
                  value={m.tiempo}
                  onChange={(e) => setModulo(i, { tiempo: e.target.value })}
                />
              </div>
              {m.contenidos?.length > 0 && (
                <div>
                  <label className="text-xs font-medium text-slate-600" htmlFor={`${idBase}-c${i}`}>
                    Contenidos por área (una línea por área: «Área: contenido; contenido»)
                  </label>
                  <textarea
                    id={`${idBase}-c${i}`}
                    rows={4}
                    value={m.contenidos
                      .map((c) => (c.lista ? `${c.area}: ${c.lista.join('; ')}` : c.area))
                      .join('\n')}
                    onChange={(e) => setModulo(i, { contenidos: leerContenidos(e.target.value) })}
                    className={areaTexto}
                  />
                </div>
              )}
              <label className="text-xs font-medium text-slate-600" htmlFor={`${idBase}-o${i}`}>
                Objetivo holístico del módulo
              </label>
              <textarea
                id={`${idBase}-o${i}`}
                rows={3}
                value={m.objetivo}
                onChange={(e) => setModulo(i, { objetivo: e.target.value })}
                className={areaTexto}
              />
              <Input
                id={`${idBase}-p${i}`}
                label="Producto"
                value={m.producto}
                onChange={(e) => setModulo(i, { producto: e.target.value })}
              />
              <div className="grid gap-2 sm:grid-cols-2">
                {['ser', 'saber', 'hacer', 'decidir'].map((dim) => (
                  <div key={dim}>
                    <label
                      className="text-xs font-medium uppercase text-slate-600"
                      htmlFor={`${idBase}-${dim}${i}`}
                    >
                      {dim}
                    </label>
                    <textarea
                      id={`${idBase}-${dim}${i}`}
                      rows={2}
                      value={m.criterios?.[dim] ?? ''}
                      onChange={(e) =>
                        setModulo(i, {
                          criterios: { ...(m.criterios ?? {}), [dim]: e.target.value },
                        })
                      }
                      className={areaTexto}
                    />
                  </div>
                ))}
              </div>
            </Card>
          ))}
          {!ilimitado && (
            <p className="text-center text-[11px] text-slate-500">
              {pdcGuardadoId
                ? 'Ya está en «Mis PDC»: volver a descargarlo no gasta créditos.'
                : `Guardar es gratis. Descargar este plan usa ⚡${costo} ${costo === 1 ? 'crédito' : 'créditos'} · tienes ${creditosDe(profile)}`}
            </p>
          )}
          <div className="flex flex-wrap items-center justify-between gap-2">
            <button
              type="button"
              onClick={() => setPaso(1)}
              className="py-2 text-sm text-primary hover:underline"
            >
              ← Datos del plan
            </button>
            <div className="flex flex-wrap gap-2">
              <Button variant="secondary" onClick={() => setPrevia(true)}>
                <Icono nombre="ojo" /> Vista previa
              </Button>
              <Button variant="secondary" onClick={guardar} disabled={Boolean(ocupado)}>
                Guardar
              </Button>
              <Button onClick={descargar} disabled={Boolean(ocupado)}>
                {ocupado === 'descargar' ? 'Preparando…' : 'Descargar Word'}
              </Button>
            </div>
          </div>
        </>
      )}

      <VistaPreviaDocx
        open={previa}
        onClose={() => setPrevia(false)}
        datos={previa ? documento() : null}
        generarBlob={async (d) => {
          const { generarDocxCEASemestralBlob } = await import('../lib/docxCEASemestral.js')
          return generarDocxCEASemestralBlob(d)
        }}
        onConfirmar={() => {
          setPrevia(false)
          descargar()
        }}
        orientacion={orientacion}
        onCambiarOrientacion={cambiarOrientacion}
        titulo="Vista previa del plan semestral"
      />
    </div>
  )
}
