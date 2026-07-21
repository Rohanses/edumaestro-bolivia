import { useState } from 'react'
import {
  autoCompletarAreaAuditiva,
  autoCompletarAreaEspecial,
  autoCompletarEtapasVisual,
} from '../lib/especialAutocompletar.js'
import {
  campoDeArea,
  camposParrilla,
  configAtencion,
  etiquetaColumna,
  moduloPorNombre,
  resolverModalidad,
} from '../constants/especial.js'
import TabsAreas from './TabsAreas.jsx'
import AdaptacionesCurriculares from './AdaptacionesCurriculares.jsx'
import Icono from './ui/Icono.jsx'
import Badge from './ui/Badge.jsx'

// ── Estado vacío de una etapa del Plan Pedagógico Individual (Guía 2026,
// 1.3.1.2): cada etapa dura de 30 a 60 días calendario ────────────────────────
export const etapaVacia = () => ({
  objetivoProducto: '', // objetivo por producto (verbo infinitivo, operativo)
  contenido: '',
  tiempo: '', // fecha de inicio y fin de la etapa (máx. 60 días)
  actividades: '',
  resultados: '',
})

// ── Estado vacío del área según el instrumento de la atención ────────────────
export const areaEspecialVacia = (area, instrumento) =>
  instrumento === 'plan-pedagogico-etapas'
    ? { area, etapas: [etapaVacia()] }
    : instrumento === 'plan-anual-trimestralizado'
      ? {
          area,
          contenidos: '', // contenidos y ejes articuladores (uno por línea)
          objetivoHolistico: '', // objetivo holístico del área en el trimestre
          actividades: '',
        }
      : instrumento === 'plan-modular-semestral'
      ? {
          area, // nombre del MÓDULO
          objetivoHolistico: '', // objetivo holístico del módulo
          contenidos: '', // contenidos del módulo
          estrategias: '', // orientaciones metodológicas
          materiales: '', // recursos
          criterios: '', // criterios de evaluación
          producto: '', // producto del módulo
        }
      : {
          area,
          contenidos: '', // contenidos del trimestre (uno por línea)
          estrategias: '', // estrategias metodológicas
          materiales: '', // materiales educativos
          criterios: '', // criterios de evaluación
          resultados: '', // resultados (se llenan durante/al cierre del trimestre)
        }

// Ayudas y ejemplos de cada columna de la parrilla (la etiqueta la pone el
// instrumento, ver COLUMNAS_PARRILLA en constants/especial.js).
const AYUDA_CAMPO = {
  contenidos: 'uno por línea',
  estrategias: 'cómo se desarrollan los contenidos',
  materiales: null,
  criterios: 'Ser · Saber · Hacer',
  resultados: 'se registran durante o al cierre del periodo; puede quedar vacío al planificar',
}
const PLACEHOLDER_CAMPO = {
  contenidos: 'Higiene personal\nVestido\nAlimentación…',
  estrategias: 'Orientaciones metodológicas del currículo específico, adaptadas a tu grupo…',
  materiales: 'Material concreto\nLáminas y pictogramas…',
  criterios: 'Participa con interés en…\nReconoce…\nRealiza de forma independiente…',
}

const Campo = ({ etiqueta, ayuda, value, onChange, rows = 3, placeholder = '' }) => (
  <div>
    <p className="mb-1 text-[11px] font-medium text-slate-500">
      {etiqueta}
      {ayuda && <span className="ml-1 font-normal text-slate-400">· {ayuda}</span>}
    </p>
    <textarea
      value={value ?? ''}
      onChange={(e) => onChange(e.target.value)}
      rows={rows}
      placeholder={placeholder}
      className="w-full resize-y rounded-lg border border-border bg-surface p-2 text-xs leading-relaxed text-slate-800 placeholder:text-slate-400 focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary"
    />
  </div>
)

/**
 * Editor del PDC del ÁMBITO DE EDUCACIÓN ESPECIAL (modalidad directa en CEE).
 * El instrumento lo decide CONFIG_ATENCION (constants/especial.js):
 *  - 'pdc-trimestral' y 'plan-semestral-individual': parrilla por área
 *    [contenidos · estrategias metodológicas · materiales · criterios ·
 *    resultados] (Guía 2026, 1.1.2.3 y secc. 2).
 *  - 'plan-pedagogico-etapas' (Discapacidad Visual, Guía 2026, 1.3): etapas de
 *    30-60 días [objetivo por producto · contenido · tiempo · actividades ·
 *    resultados].
 *
 * pdc = { objetivoHolistico, objetivoTrimestre, areas: [areaEspecialVacia],
 *         adaptaciones }
 */
export default function EditorPDCEspecial({ datos, pdc, onChange, areaActiva = 0, onAreaActiva }) {
  const setAreaActiva = onAreaActiva ?? (() => {})
  const [autocompletando, setAutocompletando] = useState(false)
  const [aviso, setAviso] = useState(null)

  const cfg = configAtencion(datos.area_atencion, datos.instrumento)
  const esEtapas = cfg.instrumento === 'plan-pedagogico-etapas'
  const esPAT = cfg.instrumento === 'plan-anual-trimestralizado'
  const esModular = cfg.instrumento === 'plan-modular-semestral'
  const campos = camposParrilla(cfg)
  const { individual, conAdaptaciones } = resolverModalidad(cfg, datos.modalidad)
  const programa = cfg.programas?.[datos.programa]
  const objetivoPeriodoOficial = cfg.objetivoPeriodo ?? programa?.objetivo ?? ''
  const areaActual = pdc.areas[areaActiva]
  const periodoNum = Number(cfg.periodo === 'semestre' ? datos.semestre : datos.trimestre)
  const periodoEtiqueta = cfg.periodo

  const actualizarArea = (parcial) => {
    const nuevas = pdc.areas.map((a, i) => (i === areaActiva ? { ...a, ...parcial } : a))
    onChange({ ...pdc, areas: nuevas })
  }

  const actualizarEtapa = (idx, parcial) => {
    const etapas = (areaActual.etapas ?? []).map((e, i) =>
      i === idx ? { ...e, ...parcial } : e,
    )
    actualizarArea({ etapas })
  }

  const agregarEtapa = () => actualizarArea({ etapas: [...(areaActual.etapas ?? []), etapaVacia()] })

  const eliminarEtapa = (idx) =>
    actualizarArea({ etapas: (areaActual.etapas ?? []).filter((_, i) => i !== idx) })

  // ¿El área activa ya tiene algo escrito? (decide si ofrecer «Rehacer todo»)
  const tieneContenido =
    !!areaActual &&
    (esEtapas
      ? (areaActual.etapas ?? []).some((e) =>
          ['objetivoProducto', 'contenido', 'actividades'].some((c) => e[c]?.trim()),
        )
      : esPAT
        ? ['contenidos', 'objetivoHolistico', 'actividades'].some((c) => areaActual[c]?.trim())
        : campos.some((c) => c !== 'resultados' && areaActual[c]?.trim()) ||
          (esModular && ['objetivoHolistico', 'producto'].some((c) => areaActual[c]?.trim())))

  const onAutocompletar = async (sobrescribir = false) => {
    if (!areaActual || autocompletando) return
    setAutocompletando(true)
    setAviso(null)
    try {
      if (esEtapas) {
        const sugerido = await autoCompletarEtapasVisual({
          area: areaActual.area,
          programa: datos.programa,
          semestre: periodoNum,
        })
        if (!sugerido) {
          setAviso({
            tipo: 'vacio',
            texto:
              'El catálogo del currículo específico aún no tiene contenidos para esta área y programa. Llena las etapas a mano (o avísanos para priorizar su carga).',
          })
          return
        }
        actualizarArea({ etapas: sugerido.etapas })
        setAviso({
          tipo: 'ok',
          texto: `${sugerido.etapas.length} etapas sugeridas para ${areaActual.area} (${periodoNum}° semestre). Elimina las que no correspondan y anota las fechas de cada etapa (máx. 60 días).`,
        })
        return
      }
      if (esPAT) {
        const sugerido = await autoCompletarAreaAuditiva({
          area: areaActual.area,
          etapa: datos.programa,
          nivelCatalogo: programa?.nivelCatalogo ?? 'Primaria',
          grado: datos.grado,
          trimestre: periodoNum,
        })
        if (!sugerido) {
          setAviso({
            tipo: 'vacio',
            texto:
              'El catálogo aún no tiene contenidos para esta área, año y trimestre. Llena la fila a mano (o avísanos para priorizar su carga).',
          })
          return
        }
        const conservar = (previo, sug) =>
          !sobrescribir && previo?.trim() ? previo : (sug ?? '')
        actualizarArea({
          contenidos: conservar(areaActual.contenidos, sugerido.contenidos),
          objetivoHolistico: conservar(areaActual.objetivoHolistico, sugerido.objetivoHolistico),
          actividades: conservar(areaActual.actividades, sugerido.actividades),
        })
        setAviso({
          tipo: 'ok',
          texto: `Fila ${sobrescribir ? 'rehecha' : 'armada'} para ${areaActual.area} (${periodoNum}° trimestre) con ${areaActual.area === cfg.areaEspecifica ? 'el currículo específico de personas sordas (LSB y castellano escrito)' : 'el Currículo Base regular'}. Ajusta lo que quieras.`,
        })
        return
      }
      const sugerido = await autoCompletarAreaEspecial({
        area: areaActual.area,
        grado: cfg.grado ?? datos.grado,
        trimestre: periodoNum,
        // Física Motora: banco por programa (eje) y semestral (semana 1-2 / 3-4).
        // Técnica: el módulo ya define el semestre, no se filtra por semana.
        eje: cfg.ejePorPrograma ? datos.programa : '',
        semestre:
          cfg.periodo === 'semestre' && cfg.ejePorPrograma && !cfg.modulosPorSemestre
            ? periodoNum
            : null,
      })
      if (!sugerido) {
        setAviso({
          tipo: 'vacio',
          texto:
            'El catálogo del currículo específico aún no tiene contenidos para esta área y grado. Llena la parrilla a mano (o avísanos para priorizar su carga).',
        })
        return
      }
      const conservar = (previo, sug) => (!sobrescribir && previo?.trim() ? previo : (sug ?? ''))
      // En la planificación modular el objetivo holístico y el producto del
      // módulo vienen del programa oficial (constants), no del catálogo.
      const mod = esModular ? moduloPorNombre(datos.programa, areaActual.area) : null
      actualizarArea({
        contenidos: conservar(areaActual.contenidos, sugerido.contenidos),
        estrategias: conservar(areaActual.estrategias, sugerido.estrategias),
        materiales: conservar(areaActual.materiales, sugerido.materiales),
        criterios: conservar(areaActual.criterios, sugerido.criterios),
        ...(mod
          ? {
              objetivoHolistico: conservar(areaActual.objetivoHolistico, mod.objetivo),
              producto: conservar(areaActual.producto, mod.producto),
            }
          : {}),
      })
      setAviso({
        tipo: 'ok',
        texto: `Parrilla ${sobrescribir ? 'rehecha' : 'armada'} para ${areaActual.area} con el catálogo del programa (${periodoNum}° ${periodoEtiqueta}). Ajusta lo que quieras.`,
      })
    } catch (e) {
      console.error('Autocompletar especial falló:', e)
      setAviso({ tipo: 'error', texto: 'No pudimos cargar las sugerencias. Intenta de nuevo.' })
    } finally {
      setAutocompletando(false)
    }
  }

  const progresoArea = (a) => {
    if (!a) return 0
    if (esEtapas) {
      const etapas = a.etapas ?? []
      const llenas = etapas.filter((e) => e.contenido?.trim() && e.actividades?.trim()).length
      return etapas.length ? Math.round((llenas / etapas.length) * 100) : 0
    }
    const celdas = esPAT
      ? [a.contenidos, a.objetivoHolistico, a.actividades]
      : esModular
        ? [a.objetivoHolistico, a.contenidos, a.estrategias, a.materiales, a.criterios, a.producto]
        : // el progreso no cuenta «resultados»: se llena al cierre del periodo
          campos.filter((c) => c !== 'resultados').map((c) => a[c])
    const llenas = celdas.filter((c) => c?.trim()).length
    return Math.round((llenas / celdas.length) * 100)
  }
  const progresoGlobal = pdc.areas.length
    ? Math.round(pdc.areas.reduce((acc, a) => acc + progresoArea(a), 0) / pdc.areas.length)
    : 0

  const contenidosDelPlan = pdc.areas.flatMap((a) =>
    esEtapas
      ? (a.etapas ?? [])
          .map((e) => e.contenido?.trim())
          .filter(Boolean)
          .map((c) => ({ area: a.area, titulo: c }))
      : String(a.contenidos ?? '')
          .split('\n')
          .map((c) => c.trim())
          .filter(Boolean)
          .map((c) => ({ area: a.area, titulo: c })),
  )

  if (!areaActual) return null

  return (
    <div className="space-y-4">
      {/* Cabecera */}
      <div className="rounded-2xl bg-primary text-white p-4 shadow-sm">
        <div className="flex flex-wrap items-start justify-between gap-2 mb-3">
          <div className="min-w-0">
            <p className="text-xs uppercase tracking-wide font-semibold opacity-80">
              PDC Educación Especial · {datos.area_atencion}
            </p>
            <h2 className="text-lg font-semibold leading-tight">
              {cfg.titulo ?? datos.programa}
            </h2>
            <p className="text-sm opacity-90">
              {individual
                ? `${datos.estudiante || 'Estudiante'} · ${periodoNum}° ${periodoEtiqueta}`
                : `${programa?.etiquetaGrado ? `${programa.etiquetaGrado} ${datos.grado} · ` : ''}${periodoNum}° ${periodoEtiqueta}`}{' '}
              · {pdc.areas.length} {esModular ? 'módulo' : 'área'}
              {pdc.areas.length === 1 ? '' : 's'}
              {esModular && datos.especialidad ? ` · ${datos.especialidad}` : ''}
            </p>
          </div>
          <Badge variant="amber" className="shrink-0">
            {progresoGlobal}% completo
          </Badge>
        </div>
        <div className="h-1.5 w-full rounded-full bg-white/20 overflow-hidden">
          <div
            className="h-1.5 rounded-full bg-accent transition-all"
            style={{ width: `${progresoGlobal}%` }}
          />
        </div>
      </div>

      {/* Objetivo holístico ANUAL + objetivo del periodo (Guía 2026) */}
      <div className="rounded-2xl border border-border bg-card p-4 space-y-3">
        <div>
          <p className="mb-2 flex items-center gap-1.5 text-xs uppercase tracking-wide font-semibold text-slate-500">
            <Icono nombre="sol" className="h-4 w-4" /> Objetivo holístico anual
          </p>
          <textarea
            value={pdc.objetivoHolistico ?? ''}
            onChange={(e) => onChange({ ...pdc, objetivoHolistico: e.target.value })}
            rows={3}
            placeholder={cfg.objetivoAnual}
            className="w-full resize-y rounded-xl border border-border bg-surface p-3 text-sm leading-relaxed text-slate-800 placeholder:text-slate-400 focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary"
          />
        </div>
        <div>
          <p className="mb-2 flex items-center gap-1.5 text-xs uppercase tracking-wide font-semibold text-slate-500">
            <Icono nombre="bandera" className="h-4 w-4" /> Objetivo del {periodoNum}°{' '}
            {periodoEtiqueta}
          </p>
          <textarea
            value={pdc.objetivoTrimestre ?? ''}
            onChange={(e) => onChange({ ...pdc, objetivoTrimestre: e.target.value })}
            rows={2}
            placeholder={objetivoPeriodoOficial || 'Objetivo del periodo…'}
            className="w-full resize-y rounded-xl border border-border bg-surface p-3 text-sm leading-relaxed text-slate-800 placeholder:text-slate-400 focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary"
          />
          <p className="mt-1 text-[11px] text-slate-400">
            Si lo dejas vacío se usa el objetivo oficial del programa.
          </p>
        </div>
      </div>

      {/* Tabs de áreas */}
      <TabsAreas
        areas={pdc.areas.map((a) => a.area)}
        activa={areaActiva}
        onCambiar={setAreaActiva}
        nombreSingular={cfg.nombreSingularArea ?? (esModular ? 'Módulo' : 'Área')}
        completadas={pdc.areas
          .map((a, i) => (progresoArea(a) === 100 ? i : null))
          .filter((x) => x !== null)}
      />

      {/* Autocompletar */}
      <div className="flex flex-wrap items-center justify-between gap-3 rounded-2xl border border-border bg-card/70 p-3">
        <p className="min-w-0 flex-1 text-xs text-slate-500 leading-snug">
          {esEtapas
            ? 'Arma las etapas de '
            : esPAT
              ? 'Arma la fila de '
              : esModular
                ? 'Arma el módulo '
                : 'Arma la parrilla de '}
          <strong>{areaActual.area}</strong>{' '}
          {esPAT
            ? areaActual.area === cfg.areaEspecifica
              ? 'con el currículo específico de personas sordas (LSB · castellano escrito).'
              : 'con el catálogo del Currículo Base regular.'
            : `con el catálogo de ${datos.area_atencion}.`}
          {tieneContenido && (
            <>
              {' '}
              <strong>«Rehacer todo» reemplaza también lo ya llenado.</strong>
            </>
          )}
        </p>
        <div className="flex shrink-0 gap-2">
          {tieneContenido && !esEtapas && (
            <button
              type="button"
              onClick={() => onAutocompletar(false)}
              disabled={autocompletando}
              className="inline-flex items-center gap-1.5 rounded-xl border border-primary/40 px-3 py-2.5 text-sm font-medium text-primary transition-colors hover:bg-primary/10 disabled:opacity-60 disabled:cursor-wait"
            >
              Completar vacíos
            </button>
          )}
          <button
            type="button"
            onClick={() => onAutocompletar(tieneContenido)}
            disabled={autocompletando}
            className="btn-grad inline-flex items-center gap-1.5 rounded-xl px-4 py-2.5 text-sm font-medium text-white disabled:opacity-60 disabled:cursor-wait"
          >
            {autocompletando ? (
              <>
                <span className="h-4 w-4 rounded-full border-2 border-current border-t-transparent animate-spin" />
                Generando…
              </>
            ) : (
              <>
                <Icono nombre="rayo" />{' '}
                {tieneContenido ? 'Rehacer todo' : 'Generar con sugerencias'}
              </>
            )}
          </button>
        </div>
      </div>
      {aviso && (
        <div
          className={
            aviso.tipo === 'ok'
              ? 'rounded-xl border border-success bg-success/10 p-3 text-sm text-success'
              : aviso.tipo === 'vacio'
                ? 'rounded-xl border border-amber-300 bg-amber-50 p-3 text-sm text-amber-900'
                : 'rounded-xl border border-error bg-error/10 p-3 text-sm text-error'
          }
        >
          {aviso.texto}
        </div>
      )}

      {esEtapas ? (
        /* Etapas del Plan Pedagógico Individual (Guía 2026, 1.3.1.2): cada
           etapa dura de 30 a 60 días calendario */
        <div className="rounded-2xl border border-border bg-card p-4 space-y-3">
          <p className="flex items-center gap-1.5 text-xs uppercase tracking-wide font-semibold text-slate-500">
            <Icono nombre="libro" className="h-4 w-4" /> Estrategias metodológicas por etapa ·{' '}
            {areaActual.area}
          </p>
          {(areaActual.etapas ?? []).map((etapa, i) => (
            <div key={i} className="rounded-xl border border-border bg-surface/50 p-3 space-y-2">
              <div className="flex items-center justify-between">
                <p className="text-xs font-semibold text-slate-600">Etapa {i + 1}</p>
                {(areaActual.etapas ?? []).length > 1 && (
                  <button
                    type="button"
                    onClick={() => eliminarEtapa(i)}
                    className="text-[11px] text-slate-400 hover:text-danger underline"
                  >
                    Eliminar etapa
                  </button>
                )}
              </div>
              <Campo
                etiqueta="Objetivo por producto"
                ayuda="verbo infinitivo, operativo e individual"
                value={etapa.objetivoProducto}
                onChange={(v) => actualizarEtapa(i, { objetivoProducto: v })}
                rows={2}
                placeholder="Consolidar… / Desarrollar… / Lograr que el estudiante…"
              />
              <Campo
                etiqueta="Contenido"
                ayuda="del currículo específico o del itinerario aprobado"
                value={etapa.contenido}
                onChange={(v) => actualizarEtapa(i, { contenido: v })}
                rows={2}
              />
              <Campo
                etiqueta="Tiempo"
                ayuda="fecha de inicio y fin · la etapa no excede 60 días"
                value={etapa.tiempo}
                onChange={(v) => actualizarEtapa(i, { tiempo: v })}
                rows={1}
                placeholder="03/02 al 31/03"
              />
              <Campo
                etiqueta="Actividades"
                ayuda="acciones secuenciales y sistemáticas"
                value={etapa.actividades}
                onChange={(v) => actualizarEtapa(i, { actividades: v })}
                rows={4}
              />
              <Campo
                etiqueta="Resultados"
                ayuda="logros medibles, aplicados en la vida cotidiana; puede quedar vacío al planificar"
                value={etapa.resultados}
                onChange={(v) => actualizarEtapa(i, { resultados: v })}
                rows={2}
              />
            </div>
          ))}
          <button
            type="button"
            onClick={agregarEtapa}
            className="w-full rounded-xl border-2 border-dashed border-border p-2.5 text-sm font-medium text-slate-500 hover:border-primary hover:text-primary transition-colors"
          >
            + Añadir etapa
          </button>
        </div>
      ) : esModular ? (
        /* Plan Modular (Guía 2026, 1.6.3.5.2): objetivo holístico del módulo +
           [contenidos · orientaciones metodológicas · recursos · criterios de
           evaluación · producto] */
        <div className="rounded-2xl border border-border bg-card p-4 space-y-3">
          <p className="flex items-center gap-1.5 text-xs uppercase tracking-wide font-semibold text-slate-500">
            <Icono nombre="libro" className="h-4 w-4" /> Módulo · {areaActual.area}
            <span className="normal-case font-normal text-slate-400">· 250 horas</span>
          </p>
          <Campo
            etiqueta="Objetivo holístico del módulo"
            ayuda="en primera persona del plural"
            value={areaActual.objetivoHolistico}
            onChange={(v) => actualizarArea({ objetivoHolistico: v })}
            rows={3}
            placeholder="Desarrollamos…"
          />
          <Campo
            etiqueta="Contenidos del módulo"
            ayuda="uno por línea"
            value={areaActual.contenidos}
            onChange={(v) => actualizarArea({ contenidos: v })}
            rows={5}
          />
          <Campo
            etiqueta="Orientaciones metodológicas"
            ayuda="cómo se desarrolla el módulo"
            value={areaActual.estrategias}
            onChange={(v) => actualizarArea({ estrategias: v })}
            rows={5}
          />
          <div className="grid gap-3 sm:grid-cols-2">
            <Campo
              etiqueta="Recursos"
              ayuda="materiales, herramientas e insumos"
              value={areaActual.materiales}
              onChange={(v) => actualizarArea({ materiales: v })}
              rows={4}
            />
            <Campo
              etiqueta="Criterios de evaluación"
              ayuda="Ser · Saber · Hacer"
              value={areaActual.criterios}
              onChange={(v) => actualizarArea({ criterios: v })}
              rows={4}
            />
          </div>
          <Campo
            etiqueta="Producto del módulo"
            ayuda="lo que las y los estudiantes elaboran o logran al concluir"
            value={areaActual.producto}
            onChange={(v) => actualizarArea({ producto: v })}
            rows={2}
          />
        </div>
      ) : esPAT ? (
        /* Fila del área en el Plan Anual Trimestralizado (Guía 2026, 1.4.1.2):
           contenidos y ejes articuladores · objetivo holístico · actividades */
        <div className="rounded-2xl border border-border bg-card p-4 space-y-3">
          <p className="flex items-center gap-1.5 text-xs uppercase tracking-wide font-semibold text-slate-500">
            <Icono nombre="libro" className="h-4 w-4" /> Desarrollo del trimestre ·{' '}
            {areaActual.area}
            {areaActual.area === cfg.areaEspecifica && (
              <span className="normal-case font-normal text-slate-400">
                · currículo específico de personas sordas (LSB · L2)
              </span>
            )}
          </p>
          <Campo
            etiqueta="Contenidos y ejes articuladores"
            ayuda="uno por línea"
            value={areaActual.contenidos}
            onChange={(v) => actualizarArea({ contenidos: v })}
            rows={6}
            placeholder={'LSB: Saludos y presentaciones\nCastellano escrito (L2): Sustantivos del entorno…'}
          />
          <Campo
            etiqueta="Objetivo holístico del área"
            ayuda="del trimestre, en primera persona del plural"
            value={areaActual.objetivoHolistico}
            onChange={(v) => actualizarArea({ objetivoHolistico: v })}
            rows={3}
            placeholder="Desarrollamos…"
          />
          <Campo
            etiqueta="Actividades"
            ayuda="con apoyos visuales, LSB y textuado del aula"
            value={areaActual.actividades}
            onChange={(v) => actualizarArea({ actividades: v })}
            rows={5}
          />
        </div>
      ) : (
        /* Parrilla del área (Guía 2026): contenidos · estrategias · materiales ·
           criterios · resultados */
        <div className="rounded-2xl border border-border bg-card p-4 space-y-3">
          <p className="flex flex-wrap items-center gap-1.5 text-xs uppercase tracking-wide font-semibold text-slate-500">
            <Icono nombre="libro" className="h-4 w-4" /> Desarrollo del {periodoEtiqueta} ·{' '}
            {areaActual.area}
            {/* Los formatos con columna CAMPOS (IEP anual) muestran a qué campo
                de saberes pertenece el área, tal como saldrá en el documento. */}
            {cfg.conCampos && campoDeArea(areaActual.area) && (
              <span className="normal-case font-normal text-slate-400">
                · campo: {campoDeArea(areaActual.area)}
              </span>
            )}
          </p>
          {/* Las columnas dependen del instrumento (cfg.columnas): el PDC lleva
              las cinco, el Plan Anual omite materiales y resultados, la Atención
              Temprana llama «Actividades» a las estrategias, etc. */}
          {campos.map((campo) => (
            <Campo
              key={campo}
              etiqueta={etiquetaColumna(cfg, campo)}
              ayuda={AYUDA_CAMPO[campo]}
              value={areaActual[campo]}
              onChange={(v) => actualizarArea({ [campo]: v })}
              rows={campo === 'resultados' ? 2 : campo === 'contenidos' ? 5 : 4}
              placeholder={PLACEHOLDER_CAMPO[campo] ?? ''}
            />
          ))}
        </div>
      )}

      {/* Adaptaciones curriculares por estudiante (con diagnóstico) — solo en
          los instrumentos cuyo formato oficial las contempla */}
      {conAdaptaciones && (
        <>
          <AdaptacionesCurriculares
            valor={pdc.adaptaciones}
            onChange={(adaptaciones) => onChange({ ...pdc, adaptaciones })}
            contenidosDelPlan={contenidosDelPlan}
          />
          <p className="-mt-2 px-1 text-[11px] text-slate-400">
            En Educación Especial las adaptaciones son POR ESTUDIANTE (nombre, edad cronológica,
            diagnóstico y ajustes razonables) — Guía Metodológica 2026.
          </p>
        </>
      )}
    </div>
  )
}
