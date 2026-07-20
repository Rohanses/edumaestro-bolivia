import { useState } from 'react'
import { autoCompletarAreaEspecial } from '../lib/especialAutocompletar.js'
import {
  GRADO_DIFICULTADES,
  OBJETIVO_DIFICULTADES,
  OBJETIVO_HOLISTICO_ESPECIAL,
  PROGRAMAS_ESPECIAL,
} from '../constants/especial.js'
import TabsAreas from './TabsAreas.jsx'
import AdaptacionesCurriculares from './AdaptacionesCurriculares.jsx'
import Icono from './ui/Icono.jsx'
import Badge from './ui/Badge.jsx'

// ── Estado vacío del área del PDC especial (Guía 2026, 1.1.2.3) ──────────────
export const areaEspecialVacia = (area) => ({
  area,
  contenidos: '', // contenidos del trimestre (uno por línea)
  estrategias: '', // estrategias metodológicas
  materiales: '', // materiales educativos
  criterios: '', // criterios de evaluación
  resultados: '', // resultados (se llenan durante/al cierre del trimestre)
})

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
 * Formato de la Guía Metodológica 2026: objetivo holístico ANUAL + objetivo del
 * trimestre + por área [contenidos · estrategias metodológicas · materiales ·
 * criterios de evaluación · resultados] + adaptaciones por estudiante.
 *
 * pdc = { objetivoHolistico, objetivoTrimestre, areas: [areaEspecialVacia],
 *         adaptaciones }
 */
export default function EditorPDCEspecial({ datos, pdc, onChange, areaActiva = 0, onAreaActiva }) {
  const setAreaActiva = onAreaActiva ?? (() => {})
  const [autocompletando, setAutocompletando] = useState(false)
  const [aviso, setAviso] = useState(null)

  const esDificultades = datos.area_atencion === 'Dificultades en el Aprendizaje'
  const programa = PROGRAMAS_ESPECIAL[datos.programa]
  const areaActual = pdc.areas[areaActiva]
  const periodoNum = Number(esDificultades ? datos.semestre : datos.trimestre)
  const periodoEtiqueta = esDificultades ? 'semestre' : 'trimestre'

  const actualizarArea = (parcial) => {
    const nuevas = pdc.areas.map((a, i) => (i === areaActiva ? { ...a, ...parcial } : a))
    onChange({ ...pdc, areas: nuevas })
  }

  // ¿El área activa ya tiene algo escrito? (decide si ofrecer «Rehacer todo»)
  const tieneContenido =
    !!areaActual &&
    ['contenidos', 'estrategias', 'materiales', 'criterios'].some((c) =>
      areaActual[c]?.trim(),
    )

  const onAutocompletar = async (sobrescribir = false) => {
    if (!areaActual || autocompletando) return
    setAutocompletando(true)
    setAviso(null)
    try {
      const sugerido = await autoCompletarAreaEspecial({
        area: areaActual.area,
        grado: esDificultades ? GRADO_DIFICULTADES : datos.grado,
        trimestre: periodoNum,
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
      actualizarArea({
        contenidos: conservar(areaActual.contenidos, sugerido.contenidos),
        estrategias: conservar(areaActual.estrategias, sugerido.estrategias),
        materiales: conservar(areaActual.materiales, sugerido.materiales),
        criterios: conservar(areaActual.criterios, sugerido.criterios),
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
    const celdas = [a.contenidos, a.estrategias, a.materiales, a.criterios]
    const llenas = celdas.filter((c) => c?.trim()).length
    return Math.round((llenas / celdas.length) * 100)
  }
  const progresoGlobal = pdc.areas.length
    ? Math.round(pdc.areas.reduce((acc, a) => acc + progresoArea(a), 0) / pdc.areas.length)
    : 0

  const contenidosDelPlan = pdc.areas.flatMap((a) =>
    String(a.contenidos ?? '')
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
              {esDificultades ? 'Plan Semestral Individual' : datos.programa}
            </h2>
            <p className="text-sm opacity-90">
              {esDificultades
                ? `${datos.estudiante || 'Estudiante'} · ${periodoNum}° semestre`
                : `${programa?.etiquetaGrado ?? 'Año'} ${datos.grado} · ${periodoNum}° trimestre`}{' '}
              · {pdc.areas.length} área{pdc.areas.length === 1 ? '' : 's'}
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

      {/* Objetivo holístico ANUAL + objetivo del trimestre (Guía 2026) */}
      <div className="rounded-2xl border border-border bg-card p-4 space-y-3">
        <div>
          <p className="mb-2 flex items-center gap-1.5 text-xs uppercase tracking-wide font-semibold text-slate-500">
            <Icono nombre="sol" className="h-4 w-4" /> Objetivo holístico anual
          </p>
          <textarea
            value={pdc.objetivoHolistico ?? ''}
            onChange={(e) => onChange({ ...pdc, objetivoHolistico: e.target.value })}
            rows={3}
            placeholder={OBJETIVO_HOLISTICO_ESPECIAL}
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
            placeholder={(esDificultades ? OBJETIVO_DIFICULTADES : programa?.objetivo) ?? 'Objetivo del periodo…'}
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
        nombreSingular="Área"
        completadas={pdc.areas
          .map((a, i) => (progresoArea(a) === 100 ? i : null))
          .filter((x) => x !== null)}
      />

      {/* Autocompletar */}
      <div className="flex flex-wrap items-center justify-between gap-3 rounded-2xl border border-border bg-card/70 p-3">
        <p className="min-w-0 flex-1 text-xs text-slate-500 leading-snug">
          Arma la parrilla de <strong>{areaActual.area}</strong> con el catálogo de{' '}
          {datos.area_atencion}.
          {tieneContenido && (
            <>
              {' '}
              <strong>«Rehacer todo» reemplaza también lo ya llenado.</strong>
            </>
          )}
        </p>
        <div className="flex shrink-0 gap-2">
          {tieneContenido && (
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

      {/* Parrilla del área (Guía 2026): contenidos · estrategias · materiales ·
          criterios · resultados */}
      <div className="rounded-2xl border border-border bg-card p-4 space-y-3">
        <p className="flex items-center gap-1.5 text-xs uppercase tracking-wide font-semibold text-slate-500">
          <Icono nombre="libro" className="h-4 w-4" /> Desarrollo del {periodoEtiqueta} ·{' '}
          {areaActual.area}
        </p>
        <Campo
          etiqueta="Contenidos"
          ayuda="uno por línea"
          value={areaActual.contenidos}
          onChange={(v) => actualizarArea({ contenidos: v })}
          rows={5}
          placeholder={'Higiene personal\nVestido\nAlimentación…'}
        />
        <Campo
          etiqueta="Estrategias metodológicas"
          ayuda="cómo se desarrollan los contenidos"
          value={areaActual.estrategias}
          onChange={(v) => actualizarArea({ estrategias: v })}
          rows={5}
          placeholder="Orientaciones metodológicas del currículo específico, adaptadas a tu grupo…"
        />
        <div className="grid gap-3 sm:grid-cols-2">
          <Campo
            etiqueta="Materiales educativos"
            value={areaActual.materiales}
            onChange={(v) => actualizarArea({ materiales: v })}
            rows={4}
            placeholder={'Material concreto\nLáminas y pictogramas…'}
          />
          <Campo
            etiqueta="Criterios de evaluación"
            ayuda="Ser · Saber · Hacer"
            value={areaActual.criterios}
            onChange={(v) => actualizarArea({ criterios: v })}
            rows={4}
            placeholder={'Participa con interés en…\nReconoce…\nRealiza de forma independiente…'}
          />
        </div>
        <Campo
          etiqueta="Resultados"
          ayuda="se registran durante o al cierre del trimestre; puede quedar vacío al planificar"
          value={areaActual.resultados}
          onChange={(v) => actualizarArea({ resultados: v })}
          rows={2}
        />
      </div>

      {/* Adaptaciones curriculares por estudiante (con diagnóstico) */}
      <AdaptacionesCurriculares
        valor={pdc.adaptaciones}
        onChange={(adaptaciones) => onChange({ ...pdc, adaptaciones })}
        contenidosDelPlan={contenidosDelPlan}
      />
      <p className="-mt-2 px-1 text-[11px] text-slate-400">
        En Educación Especial las adaptaciones son POR ESTUDIANTE (nombre, edad cronológica,
        diagnóstico y ajustes razonables) — Guía Metodológica 2026.
      </p>
    </div>
  )
}
