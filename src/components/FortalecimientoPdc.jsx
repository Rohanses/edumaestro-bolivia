import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import {
  ESTACIONES,
  MAX_POR_MATERIA,
  agregarFortalecimiento,
  cargarBanco,
  cuantosDe,
  estacionesDe,
  fortalecimientoParaPdc,
  materiasDelPdc,
  objetivosDe,
  objetivoPorId,
  quitarFortalecimiento,
  relacionadosConAvance,
  rotuloFortalecimiento,
} from '../lib/bancoFortalecimiento.js'
import { useDiagnosticoDelPdc } from '../hooks/useDiagnosticoDelPdc.js'
import {
  GESTION_DIAG,
  etiquetaNivel,
  nivelacionSugerida,
  nombreParte,
  objetivosDeNivelacion,
  textoDiagnostico,
} from '../lib/diagnosticoInicio.js'
import { track } from '../lib/analytics.js'
import { NORMA } from '../lib/normaVigente.js'

/**
 * «Añadir actividades de fortalecimiento», debajo de «Armar mi plan» (pedido
 * del usuario, 15-10-2026): materia → objetivo concreto → actividades listas
 * por estaciones, del banco (lib/bancoFortalecimiento.js). Va en su propio
 * apartado del PDC; no toca las semanas ni las adaptaciones curriculares.
 */
export default function FortalecimientoPdc({ datos, areas = [], valor = [], onChange }) {
  const materias = materiasDelPdc({ nivel: datos?.nivel, areas })
  const conBanco = materias.filter((m) => m.clave)
  const [abierto, setAbierto] = useState(false)
  const [clave, setClave] = useState(null)
  const [id, setId] = useState(null)
  // El banco llega al abrir la ventana (lib/bancoFortalecimiento.js).
  const [listo, setListo] = useState(false)
  // El diagnóstico de inicio del curso, si el maestro lo registró en el
  // cuaderno (lib/diagnosticoInicio.js): la nivelación de febrero y marzo.
  const diagnostico = useDiagnosticoDelPdc(datos)
  const sugeridas = diagnostico?.escolar === 'primaria' ? nivelacionSugerida(diagnostico) : []
  const [anadiendo, setAnadiendo] = useState(false)

  // Sin banco para ninguna materia del PDC (Secundaria, por ahora), el botón
  // no promete nada que no pueda dar.
  if (!conBanco.length) return null

  const abrir = () => {
    setClave(conBanco.length === 1 ? conBanco[0].clave : null)
    setId(null)
    setAbierto(true)
    cargarBanco().then(() => setListo(true))
  }
  // Los temas que el PDC avanza en esa materia (en Inicial, todos los campos).
  const temas = areas
    .filter((a) => clave === 'ini' || materias.find((m) => m.area === a?.area)?.clave === clave)
    .flatMap((a) => (a?.semanas ?? []).map((s) => s?.contenido?.titulo))
  const relacionados = clave
    ? relacionadosConAvance({ clave, grado: datos?.grado, trimestre: datos?.trimestre, temas })
    : new Set()
  // Los relacionados con el avance van arriba, en su propio grupo: en Matemática
  // de 3.° el de «La adición» es de 2.° y, abajo de la lista, nadie lo vería.
  const porGrado = clave ? objetivosDe({ clave, grado: datos?.grado }) : []
  const delAvance = porGrado.flatMap((g) => g.items).filter((o) => relacionados.has(o.id))
  const grupos = [
    ...(delAvance.length ? [{ clave: 'avance', titulo: '★ Con lo que avanzas en este PDC', items: delAvance }] : []),
    ...porGrado.map((g, gi) => ({
      clave: g.grado,
      titulo:
        clave === 'ini' && !delAvance.length
          ? null
          : clave === 'ini'
            ? 'Los demás'
            : gi === 0
              ? `De ${g.grado}.° (este grado)`
              : `De ${g.grado}.° (si arrastran rezago)`,
      items: g.items.filter((o) => !relacionados.has(o.id)),
    })),
  ].filter((g) => g.items.length)
  const elegido = clave && id ? objetivoPorId(clave, id) : null
  const yaEsta = (oid) => valor.some((x) => x.id === oid)
  const lleno = clave && cuantosDe(valor, clave) >= MAX_POR_MATERIA

  return (
    <div id="sec-fortalecimiento" className="rounded-2xl border border-border bg-card p-3">
      <button
        type="button"
        onClick={abrir}
        className="w-full rounded-xl border border-primary/40 bg-card px-4 py-2.5 text-sm font-semibold text-primary hover:bg-primary/5"
      >
        🧭 Añadir actividades de fortalecimiento
      </button>
      <p className="mt-1.5 text-center text-xs text-slate-500">
        Para los estudiantes que aún no logran un contenido básico del grado. Van en un apartado
        propio del PDC ({NORMA.rm}, Art. 50).
      </p>

      {sugeridas.length ? (
        <div className="mt-2 rounded-xl border border-accent/40 bg-accent/10 px-3 py-2.5 text-xs text-slate-700">
          <p className="font-semibold text-slate-800">🧪 Tu diagnóstico de inicio {GESTION_DIAG} pide nivelar:</p>
          <ul className="mt-1 list-disc space-y-0.5 pl-4">
            {sugeridas.map((s) => (
              <li key={s.parte}>
                {nombreParte(s.parte)}: {s.n} de {s.de} en {etiquetaNivel('primaria', 'N')} o{' '}
                {etiquetaNivel('primaria', 'P')}
              </li>
            ))}
          </ul>
          <button
            type="button"
            disabled={anadiendo}
            onClick={async () => {
              setAnadiendo(true)
              try {
                const banco = await cargarBanco()
                let lista = valor
                for (const s of objetivosDeNivelacion(banco, sugeridas)) {
                  if (cuantosDe(lista, s.clave) >= MAX_POR_MATERIA) continue
                  const item = fortalecimientoParaPdc({ clave: s.clave, id: s.objetivo.id })
                  if (item) lista = agregarFortalecimiento(lista, { ...item, diagnostico: textoDiagnostico(diagnostico, s.parte) })
                }
                onChange?.(lista)
                track('diagnostico_inicio_al_pdc', { grado: diagnostico.grado, partes: sugeridas.length })
              } finally {
                setAnadiendo(false)
              }
            }}
            className="mt-2 w-full rounded-lg bg-primary px-3 py-2 text-xs font-semibold text-white disabled:opacity-60"
          >
            {anadiendo ? 'Añadiendo…' : 'Añadir la nivelación a este PDC'}
          </button>
          <p className="mt-1 text-[11px] text-slate-500">
            Para los PDC de febrero y marzo. Sale del grado anterior, que es lo que midió la prueba. Sin nombres.
          </p>
        </div>
      ) : null}

      {valor.length ? (
        <ul className="mt-2 space-y-1.5">
          {valor.map((f) => (
            <li
              key={f.id}
              className="flex items-start justify-between gap-2 rounded-lg bg-primary/5 px-3 py-2 text-xs text-slate-700"
            >
              <span>
                <span className="font-semibold">{rotuloFortalecimiento(f)}:</span> {f.objetivo}
              </span>
              <button
                type="button"
                onClick={() => onChange?.(quitarFortalecimiento(valor, f.id))}
                className="shrink-0 underline text-slate-500"
              >
                Quitar
              </button>
            </li>
          ))}
        </ul>
      ) : null}

      <Modal
        open={abierto}
        onClose={() => setAbierto(false)}
        title="🧭 Actividades de fortalecimiento"
        size="lg"
        footer={
          elegido ? (
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setId(null)}
                className="rounded-lg border border-border px-4 py-2 text-sm text-slate-600"
              >
                Elegir otro
              </button>
              <button
                type="button"
                disabled={yaEsta(elegido.id) || lleno}
                onClick={() => {
                  onChange?.(agregarFortalecimiento(valor, fortalecimientoParaPdc({ clave, id })))
                  setAbierto(false)
                }}
                className="rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white disabled:opacity-50"
              >
                {yaEsta(elegido.id)
                  ? 'Ya está en tu PDC'
                  : lleno
                    ? `Ya tienes ${MAX_POR_MATERIA} de esta materia`
                    : 'Añadir a mi PDC'}
              </button>
            </div>
          ) : null
        }
      >
        <p className="text-xs font-semibold text-slate-600">1. Materia</p>
        <div className="mt-1.5 flex flex-wrap gap-1.5">
          {materias.map((m) => (
            <button
              key={m.area}
              type="button"
              disabled={!m.clave}
              aria-pressed={clave === m.clave && !!m.clave}
              onClick={() => {
                setClave(m.clave)
                setId(null)
              }}
              className={`rounded-full border px-3 py-1.5 text-xs ${
                clave === m.clave && m.clave
                  ? 'border-primary bg-primary text-white'
                  : 'border-border bg-card text-slate-700'
              } disabled:opacity-50`}
            >
              {m.area}
              {m.clave ? '' : ' · pronto'}
            </button>
          ))}
        </div>

        {clave && !listo ? <p className="mt-4 text-xs text-slate-500">Cargando los objetivos…</p> : null}

        {clave && listo && !elegido ? (
          <>
            <p className="mt-4 text-xs font-semibold text-slate-600">2. Objetivo de fortalecimiento</p>
            <p className="mt-0.5 text-[11px] text-slate-500">
              {relacionados.size
                ? '★ = se relaciona con lo que avanzas en este PDC. Puedes elegir cualquiera.'
                : 'Elige el que tu evaluación mostró que el curso aún no logra.'}{' '}
              Lo recomendable es 1 por materia en cada PDC, 2 si hay mucho rezago.
            </p>
            {grupos.map((g) => (
              <div key={g.clave} className="mt-2">
                {g.titulo ? (
                  <p className="text-[11px] font-medium uppercase tracking-wide text-slate-500">{g.titulo}</p>
                ) : null}
                <ul className="mt-1 space-y-1">
                  {g.items.map((o) => (
                    <li key={o.id}>
                      <button
                        type="button"
                        onClick={() => setId(o.id)}
                        className="w-full rounded-lg border border-border bg-card px-3 py-2 text-left text-sm text-slate-800 hover:border-primary/50"
                      >
                        <span className="block text-[11px] text-slate-500">
                          {g.clave === 'avance' && clave !== 'ini' ? `${o.grado}.° · ` : ''}
                          {o.dominio}
                          {o.trimestre ? ` · ${['1.er', '2.º', '3.er'][o.trimestre - 1]} trimestre` : ''}
                        </span>
                        {o.objetivo}
                        {yaEsta(o.id) ? <span className="ml-1 text-xs text-success">✓ en tu PDC</span> : null}
                      </button>
                    </li>
                  ))}
                </ul>
              </div>
            ))}
          </>
        ) : null}

        {elegido ? (
          <div className="mt-4 space-y-2">
            <p className="text-xs font-semibold text-slate-600">3. Así sale en tu PDC</p>
            <div className="rounded-lg bg-primary/5 px-3 py-2 text-sm text-slate-800">
              <p className="text-[11px] text-slate-500">{elegido.dominio}</p>
              <p className="font-semibold">{elegido.objetivo}</p>
              <p className="mt-1 text-xs">Propósito: {elegido.proposito}</p>
            </div>
            {estacionesDe(clave).map((k) => (
              <div key={k} className="rounded-lg border border-border px-3 py-2 text-sm text-slate-700">
                <p className="text-[11px] font-semibold uppercase tracking-wide text-slate-500">
                  {ESTACIONES[k]}
                </p>
                <p className="font-medium text-slate-800">{elegido.estaciones[k].titulo}</p>
                <p className="text-xs">{elegido.estaciones[k].actividad}</p>
              </div>
            ))}
            <p className="text-xs text-slate-600">
              <span className="font-semibold">Cómo verificas al cierre:</span> {elegido.verificacion}
            </p>
          </div>
        ) : null}
      </Modal>
    </div>
  )
}
