import { useState } from 'react'
import { autoCompletarAreaModular } from '../lib/modularAutocompletar.js'
import { OBJETIVO_HOLISTICO_MODULAR, trimestreModular } from '../constants/modular.js'
import TabsAreas from './TabsAreas.jsx'
import Logo from './Logo.jsx'
import AdaptacionesCurriculares from './AdaptacionesCurriculares.jsx'
import Icono from './ui/Icono.jsx'

// ── Estado vacío del área modular ────────────────────────────────────────────
export const anioVacio = (semanasCount) => ({
  objetivo: '',
  contenidos: Array(semanasCount).fill(''),
  saber: '',
  hacer: '',
})

export const semanaModularVacia = (anios) => ({
  inicio: '',
  porAnio: Object.fromEntries(anios.map((a) => [a, ''])),
  recursos: '',
  periodos: 2,
})

export const areaModularVacia = (area, anios, semanasCount) => ({
  area,
  porAnio: Object.fromEntries(anios.map((a) => [a, anioVacio(semanasCount)])),
  semanas: Array.from({ length: semanasCount }, () => semanaModularVacia(anios)),
  ser: '',
  perfilSalida: '', // precargado del catálogo (perfil de salida de nivel del área)
})

const Textarea = ({ value, onChange, rows = 2, placeholder = '' }) => (
  <textarea
    value={value ?? ''}
    onChange={(e) => onChange(e.target.value)}
    rows={rows}
    placeholder={placeholder}
    className="w-full resize-y rounded-lg border border-border bg-surface p-2 text-xs leading-relaxed text-slate-800 placeholder:text-slate-400 focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary"
  />
)

/**
 * Editor del PDC MODULAR MULTIGRADO: un maestro por campo, varios años de
 * escolaridad a la vez (formato del Diplomado 2017 / lineamientos 2026).
 *
 * pdc = { objetivoHolistico, areas: [{ area, porAnio, semanas, ser }], adaptaciones }
 */
export default function EditorPDCModular({ datos, pdc, onChange, areaActiva = 0, onAreaActiva }) {
  const setAreaActiva = onAreaActiva ?? (() => {})
  const [autocompletando, setAutocompletando] = useState(false)
  const [aviso, setAviso] = useState(null)
  const [semanaExpandida, setSemanaExpandida] = useState(1)

  const anios = datos.anios ?? []
  const semanasCount = Number(datos.semanas_count) || 5
  const areaActual = pdc.areas[areaActiva]
  const trimestre = trimestreModular(datos)

  // ¿El área activa ya tiene algo escrito? (decide si ofrecer «Rehacer todo»)
  const tieneContenido =
    !!areaActual &&
    (anios.some((a) => {
      const d = areaActual.porAnio?.[a]
      return d?.objetivo?.trim() || d?.contenidos?.some((c) => c?.trim())
    }) ||
      areaActual.semanas?.some((s) => s.inicio?.trim()))

  const actualizarArea = (parcial) => {
    const nuevas = pdc.areas.map((a, i) => (i === areaActiva ? { ...a, ...parcial } : a))
    onChange({ ...pdc, areas: nuevas })
  }
  const actualizarAnio = (anio, parcial) =>
    actualizarArea({
      porAnio: {
        ...areaActual.porAnio,
        [anio]: { ...(areaActual.porAnio?.[anio] ?? anioVacio(semanasCount)), ...parcial },
      },
    })
  const actualizarSemana = (i, parcial) =>
    actualizarArea({
      semanas: areaActual.semanas.map((s, idx) => (idx === i ? { ...s, ...parcial } : s)),
    })

  // `sobrescribir=false` respeta lo que el maestro ya escribió (solo llena lo
  // vacío); `sobrescribir=true` rehace TODO el área con el catálogo (útil para
  // renovar borradores viejos, p. ej. los que quedaron con solo títulos).
  const onAutocompletar = async (sobrescribir = false) => {
    if (!areaActual || autocompletando) return
    setAutocompletando(true)
    setAviso(null)
    try {
      const sugerido = await autoCompletarAreaModular({
        area: areaActual.area,
        anios,
        trimestre,
        semanasCount,
      })
      if (!sugerido) {
        setAviso({
          tipo: 'vacio',
          texto:
            'El catálogo no tiene temas para esta área en el trimestre del rote. Llena la parrilla a mano.',
        })
        return
      }
      const conservar = (previo, sug) => (!sobrescribir && previo?.trim() ? previo : (sug ?? ''))
      const porAnio = Object.fromEntries(
        anios.map((a) => {
          const previo = areaActual.porAnio?.[a] ?? anioVacio(semanasCount)
          const sug = sugerido.porAnio[a] ?? anioVacio(semanasCount)
          return [
            a,
            {
              objetivo: conservar(previo.objetivo, sug.objetivo),
              contenidos: previo.contenidos.map((c, i) => conservar(c, sug.contenidos[i])),
              saber: conservar(previo.saber, sug.saber),
              hacer: conservar(previo.hacer, sug.hacer),
            },
          ]
        }),
      )
      const semanas = areaActual.semanas.map((s, i) => {
        const sug = sugerido.semanas[i] ?? semanaModularVacia(anios)
        return {
          inicio: conservar(s.inicio, sug.inicio),
          porAnio: Object.fromEntries(
            anios.map((a) => [a, conservar(s.porAnio?.[a], sug.porAnio[a])]),
          ),
          recursos: conservar(s.recursos, sug.recursos),
          periodos: !sobrescribir && s.periodos != null ? s.periodos : sug.periodos,
        }
      })
      actualizarArea({ porAnio, semanas, ser: conservar(areaActual.ser, sugerido.ser) })
      setAviso({
        tipo: 'ok',
        texto: `Parrilla ${sobrescribir ? 'rehecha' : 'armada'} para ${areaActual.area} (${anios.length} años × ${semanasCount} semanas) con el catálogo del ${trimestre}° trimestre. Cada semana lleva sus enunciados Ser/Saber/Hacer en infinitivo; ajusta lo que quieras.`,
      })
    } catch (e) {
      console.error('Autocompletar modular falló:', e)
      setAviso({ tipo: 'error', texto: 'No pudimos cargar las sugerencias. Intenta de nuevo.' })
    } finally {
      setAutocompletando(false)
    }
  }

  // Progreso simple: % de celdas clave llenas del área activa.
  const progresoArea = (a) => {
    if (!a) return 0
    const celdas = []
    anios.forEach((anio) => {
      const d = a.porAnio?.[anio]
      celdas.push(d?.objetivo, ...(d?.contenidos ?? []), d?.saber, d?.hacer)
    })
    a.semanas?.forEach((s) => {
      celdas.push(s.inicio, ...anios.map((anio) => s.porAnio?.[anio]))
    })
    const llenas = celdas.filter((c) => String(c ?? '').trim()).length
    return celdas.length ? Math.round((llenas / celdas.length) * 100) : 0
  }
  const progresoGlobal = pdc.areas.length
    ? Math.round(pdc.areas.reduce((acc, a) => acc + progresoArea(a), 0) / pdc.areas.length)
    : 0

  const contenidosDelPlan = pdc.areas.flatMap((a) =>
    anios.flatMap((anio) =>
      (a.porAnio?.[anio]?.contenidos ?? [])
        .filter((c) => c?.trim())
        .map((c) => ({ area: a.area, titulo: `${anio}: ${c.split('\n')[0]}` })),
    ),
  )

  if (!areaActual) return null

  return (
    <div className="space-y-4">
      {/* Cabecera */}
      <div className="rounded-2xl bg-primary text-white p-4 shadow-sm">
        <div className="flex flex-wrap items-start justify-between gap-2 mb-3">
          <div className="min-w-0">
            <p className="text-xs uppercase tracking-wide font-semibold opacity-80">
              PDC Modular Multigrado · N° {datos.num_pdc}
            </p>
            <h2 className="text-lg font-semibold leading-tight">{datos.campo}</h2>
            <p className="text-sm opacity-90">
              Años {anios.join(', ')} · Rote {datos.rote} · {semanasCount} semanas
            </p>
          </div>
          <span className="shrink-0 rounded-full bg-card/90 px-2.5 py-0.5 text-xs font-semibold text-primary">
            {progresoGlobal}% completo
          </span>
        </div>
        <div className="h-1.5 w-full rounded-full bg-white/20 overflow-hidden">
          <div
            className="h-1.5 rounded-full bg-accent transition-all"
            style={{ width: `${progresoGlobal}%` }}
          />
        </div>
      </div>

      {/* Objetivo holístico de NIVEL (uno para todo el PDC modular) */}
      <div className="rounded-2xl border border-border bg-card p-4">
        <p className="mb-2 flex items-center gap-1.5 text-xs uppercase tracking-wide font-semibold text-slate-500">
          <Icono nombre="sol" className="h-4 w-4" /> Objetivo holístico de nivel
        </p>
        <textarea
          value={pdc.objetivoHolistico ?? ''}
          onChange={(e) => onChange({ ...pdc, objetivoHolistico: e.target.value })}
          rows={4}
          placeholder={OBJETIVO_HOLISTICO_MODULAR}
          className="w-full resize-y rounded-xl border border-border bg-surface p-3 text-sm leading-relaxed text-slate-800 placeholder:text-slate-400 focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary"
        />
        <p className="mt-1 text-[11px] text-slate-400">
          En la modalidad modular el objetivo holístico es de NIVEL (uno para el plan completo). Si
          lo dejas vacío, se usa el oficial.
        </p>
      </div>

      {/* Tabs de áreas del campo */}
      <TabsAreas
        areas={pdc.areas.map((a) => a.area)}
        activa={areaActiva}
        onCambiar={(i) => {
          setAreaActiva(i)
          setSemanaExpandida(1)
        }}
        nombreSingular="Área"
        completadas={pdc.areas
          .map((a, i) => (progresoArea(a) === 100 ? i : null))
          .filter((x) => x !== null)}
      />

      {/* Autocompletar el área activa. Con celdas ya llenas se ofrecen las dos
          vías: completar solo lo vacío o rehacer todo (renueva borradores viejos). */}
      <div className="flex flex-wrap items-center justify-between gap-3 rounded-2xl border border-border bg-card/70 p-3">
        <p className="min-w-0 flex-1 text-xs text-slate-500 leading-snug">
          Arma la parrilla de <strong>{areaActual.area}</strong> con el catálogo de Secundaria (
          {trimestre}° trimestre según el rote).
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
                <Logo size={17} girando />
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

      {/* Perfil de salida del área (precargado del catálogo, editable) */}
      <div className="rounded-2xl border border-border bg-card p-4 space-y-2">
        <p className="flex items-center gap-1.5 text-xs uppercase tracking-wide font-semibold text-slate-500">
          <Icono nombre="bandera" className="h-4 w-4" /> Perfil de salida · {areaActual.area}
        </p>
        <p className="text-[11px] text-slate-400 leading-relaxed">
          Capacidades que el estudiante demuestra al concluir el nivel en esta área (Planes y
          Programas 2023). Editable.
        </p>
        <Textarea
          value={areaActual.perfilSalida}
          onChange={(v) => actualizarArea({ perfilSalida: v })}
          rows={4}
          placeholder="Perfil de salida del área…"
        />
      </div>

      {/* 1. Desarrollo de contenidos: por año → objetivo + contenidos por semana */}
      <div className="rounded-2xl border border-border bg-card p-4 space-y-3">
        <p className="flex items-center gap-1.5 text-xs uppercase tracking-wide font-semibold text-slate-500">
          <Icono nombre="libro" className="h-4 w-4" /> 1 · Desarrollo de contenidos ·{' '}
          {areaActual.area}
        </p>
        <p className="text-[11px] text-slate-400 leading-relaxed">
          Estilo modular: cada semana se redacta como 2-3 enunciados en infinitivo que cubren las
          dimensiones — actitudinal (<em>Valorar…</em>), conceptual (<em>Reconocer…</em>) y
          procedimental (<em>Ejecutar…</em>). «Generar con sugerencias» los arma así desde el
          catálogo.
        </p>
        {anios.map((anio) => {
          const d = areaActual.porAnio?.[anio] ?? anioVacio(semanasCount)
          return (
            <div key={anio} className="rounded-xl border border-border bg-surface/60 p-3 space-y-2">
              <p className="text-sm font-semibold text-slate-700">{anio} de escolaridad</p>
              <div>
                <p className="mb-1 text-[11px] font-medium text-slate-500">
                  Objetivo de aprendizaje
                </p>
                <Textarea
                  value={d.objetivo}
                  onChange={(v) => actualizarAnio(anio, { objetivo: v })}
                  rows={2}
                  placeholder="Objetivo de aprendizaje del año…"
                />
              </div>
              <div className="grid gap-2 sm:grid-cols-2 lg:grid-cols-3">
                {Array.from({ length: semanasCount }, (_, i) => (
                  <div key={i}>
                    <p className="mb-1 text-[11px] font-medium text-slate-500">Semana {i + 1}</p>
                    <Textarea
                      value={d.contenidos[i]}
                      onChange={(v) =>
                        actualizarAnio(anio, {
                          contenidos: d.contenidos.map((c, idx) => (idx === i ? v : c)),
                        })
                      }
                      rows={4}
                      placeholder={'Valorar…\nReconocer…\nEjecutar…'}
                    />
                  </div>
                ))}
              </div>
            </div>
          )
        })}
      </div>

      {/* 2. Componentes curriculares por semana */}
      <div className="rounded-2xl border border-border bg-card p-4 space-y-2">
        <p className="flex items-center gap-1.5 text-xs uppercase tracking-wide font-semibold text-slate-500">
          <Icono nombre="calendario" className="h-4 w-4" /> 2 · Componentes curriculares ·{' '}
          {areaActual.area}
        </p>
        {Array.from({ length: semanasCount }, (_, i) => {
          const sem = areaActual.semanas?.[i] ?? semanaModularVacia(anios)
          const abierta = semanaExpandida === i + 1
          return (
            <div key={i} className="rounded-xl border border-border bg-surface/60">
              <button
                type="button"
                onClick={() => setSemanaExpandida(abierta ? 0 : i + 1)}
                className="flex w-full items-center justify-between px-3 py-2 text-sm font-medium text-slate-700"
              >
                <span>
                  Semana {i + 1}
                  {sem.inicio?.trim() && <span className="ml-2 text-success">●</span>}
                </span>
                <span className="text-xs text-slate-400">{abierta ? '▲' : '▼'}</span>
              </button>
              {abierta && (
                <div className="space-y-2 px-3 pb-3">
                  <div>
                    <p className="mb-1 text-[11px] font-medium text-slate-500">
                      Actividades de inicio (comunes a todos los años)
                    </p>
                    <Textarea
                      value={sem.inicio}
                      onChange={(v) => actualizarSemana(i, { inicio: v })}
                      rows={3}
                      placeholder="Dinámica o experiencia común con la que arranca la semana…"
                    />
                  </div>
                  <div className="grid gap-2 sm:grid-cols-2">
                    {anios.map((anio) => (
                      <div key={anio}>
                        <p className="mb-1 text-[11px] font-medium text-slate-500">
                          Actividad de aprendizaje · {anio}
                        </p>
                        <Textarea
                          value={sem.porAnio?.[anio]}
                          onChange={(v) =>
                            actualizarSemana(i, { porAnio: { ...sem.porAnio, [anio]: v } })
                          }
                          rows={2}
                          placeholder={`Actividad específica de ${anio}…`}
                        />
                      </div>
                    ))}
                  </div>
                  <div className="grid grid-cols-[1fr_auto] gap-2 items-start">
                    <div>
                      <p className="mb-1 text-[11px] font-medium text-slate-500">Recursos</p>
                      <Textarea
                        value={sem.recursos}
                        onChange={(v) => actualizarSemana(i, { recursos: v })}
                        rows={3}
                        placeholder="Materiales de la semana (uno por línea)…"
                      />
                    </div>
                    <div>
                      <p className="mb-1 text-[11px] font-medium text-slate-500">Periodos</p>
                      <input
                        type="number"
                        min={1}
                        max={12}
                        value={sem.periodos ?? ''}
                        onChange={(e) =>
                          actualizarSemana(i, {
                            periodos: e.target.value === '' ? null : Number(e.target.value),
                          })
                        }
                        className="w-20 rounded-lg border border-border bg-surface p-2 text-sm text-slate-800 focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary"
                      />
                    </div>
                  </div>
                </div>
              )}
            </div>
          )
        })}
      </div>

      {/* 3. Criterios de evaluación (2026: Ser común · Saber/Hacer por año) */}
      <div className="rounded-2xl border border-border bg-card p-4 space-y-2">
        <p className="flex items-center gap-1.5 text-xs uppercase tracking-wide font-semibold text-slate-500">
          <Icono nombre="portapapeles" className="h-4 w-4" /> 3 · Criterios de evaluación ·{' '}
          {areaActual.area}
        </p>
        <div>
          <p className="mb-1 text-[11px] font-medium text-slate-500">
            Ser (común a todos los años)
          </p>
          <Textarea
            value={areaActual.ser}
            onChange={(v) => actualizarArea({ ser: v })}
            rows={2}
            placeholder="Respeto y responsabilidad en las actividades…"
          />
        </div>
        <div className="grid gap-2 sm:grid-cols-2">
          {anios.map((anio) => {
            const d = areaActual.porAnio?.[anio] ?? anioVacio(semanasCount)
            return (
              <div
                key={anio}
                className="rounded-xl border border-border bg-surface/60 p-3 space-y-2"
              >
                <p className="text-sm font-semibold text-slate-700">{anio}</p>
                <div>
                  <p className="mb-1 text-[11px] font-medium text-slate-500">Saber</p>
                  <Textarea
                    value={d.saber}
                    onChange={(v) => actualizarAnio(anio, { saber: v })}
                    rows={3}
                    placeholder="Criterios conceptuales (uno por línea)…"
                  />
                </div>
                <div>
                  <p className="mb-1 text-[11px] font-medium text-slate-500">Hacer</p>
                  <Textarea
                    value={d.hacer}
                    onChange={(v) => actualizarAnio(anio, { hacer: v })}
                    rows={3}
                    placeholder="Criterios procedimentales (uno por línea)…"
                  />
                </div>
              </div>
            )
          })}
        </div>
        <p className="text-[11px] text-slate-400">
          Lineamientos 2026: dimensiones Ser · Saber · Hacer (la autoevaluación valora el Ser). Se
          planifica por campo, pero la calificación se registra por área.
        </p>
      </div>

      {/* 4. Adaptaciones curriculares */}
      <AdaptacionesCurriculares
        valor={pdc.adaptaciones}
        onChange={(adaptaciones) => onChange({ ...pdc, adaptaciones })}
        contenidosDelPlan={contenidosDelPlan}
      />
    </div>
  )
}
