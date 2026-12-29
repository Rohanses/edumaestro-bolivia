import { useState } from 'react'
import Logo from '../Logo.jsx'
import { extrasDelPDC, resumenDelPlan } from '../../lib/terminarPDC.js'

/**
 * «Tu PDC está listo»: la última pantalla del PDC con preguntas
 * (lib/terminarPDC.js). Un solo botón principal, descargar el Word; la vista
 * previa al lado y la tabla completa a un enlace, para quien quiera cambiar algo.
 *
 * Las opciones del Word (hoja, membrete, color) no se pierden: van plegadas en
 * «Opciones del Word», porque casi nadie las cambia y en el celular empujaban
 * el botón de descargar fuera de la pantalla.
 */
export default function PDCListo({
  datos,
  pdc,
  titulo,
  lineaCosto,
  descargando,
  yaDescargado,
  onDescargar,
  onVistaPrevia,
  onTabla,
  onAtras,
  opcionesWord,
  queSigue,
}) {
  const [verOpciones, setVerOpciones] = useState(false)
  const plan = resumenDelPlan(pdc)
  const extras = extrasDelPDC(pdc)
  const variasAreas = plan.length > 1

  return (
    <div className="space-y-4">
      <section className="rounded-3xl border border-border bg-card p-5 shadow-sm">
        <p className="text-sm font-semibold text-success">✓ Armamos tu plan</p>
        <h2 className="mt-1 text-2xl font-extrabold leading-tight text-slate-900">
          {yaDescargado ? 'Tu PDC ya está descargado' : 'Tu PDC está listo'}
        </h2>
        <p className="mt-1 text-sm text-slate-600">
          {titulo} · {datos.grado}
          {datos.paralelo ? ` ${datos.paralelo}` : ''} de {datos.nivel}
        </p>

        <div className="mt-4 space-y-3">
          {plan.map((a) => (
            <div key={a.area}>
              {variasAreas && <p className="text-sm font-bold text-slate-800">{a.area}</p>}
              <ul className="mt-1 space-y-1">
                {a.semanas.map((s) => (
                  <li key={s.n} className="flex gap-2 text-[15px] leading-snug">
                    <span className="w-[4.5rem] shrink-0 text-slate-500">Semana {s.n}</span>
                    <span className={s.tema ? 'min-w-0 text-slate-800' : 'italic text-amber-700'}>
                      {s.tema || 'sin tema: saldrá en blanco'}
                    </span>
                  </li>
                ))}
              </ul>
              {!a.completa && (
                <p className="mt-1 text-xs text-amber-700">
                  A {a.area} le falta algo: revísalo en la tabla antes de descargar.
                </p>
              )}
            </div>
          ))}
        </div>

        {extras.length > 0 && (
          <p className="mt-3 rounded-xl bg-primary/5 px-3 py-2 text-sm text-slate-700">
            <span className="font-semibold">Además:</span> {extras.join(' · ')}.
          </p>
        )}
      </section>

      {queSigue}

      <div className="sticky bottom-20 z-10 space-y-2 rounded-2xl border border-border bg-card p-2.5 shadow-lg md:bottom-4">
        {lineaCosto && (
          <p className="text-center text-[11px] leading-snug text-slate-500">{lineaCosto}</p>
        )}
        <div className="flex gap-2">
          <button
            type="button"
            onClick={onAtras}
            disabled={descargando}
            aria-label="Atrás"
            className="rounded-2xl border border-border bg-card px-4 py-3.5 text-base font-semibold text-slate-700 disabled:opacity-50"
          >
            ‹
          </button>
          <button
            type="button"
            onClick={onDescargar}
            disabled={descargando}
            data-tour="descargar"
            // Ya descargado, lo principal pasa a «¿Qué sigue?»: este botón queda de apoyo.
            className={`flex flex-1 items-center justify-center gap-2 rounded-2xl px-3 py-3.5 text-center text-base font-bold transition-colors active:scale-[0.98] disabled:opacity-60 ${
              yaDescargado
                ? 'border-2 border-primary bg-card text-primary'
                : 'bg-primary text-white hover:bg-primary-dark'
            }`}
          >
            {descargando ? (
              <>
                <Logo size={17} girando />
                Preparando tu Word…
              </>
            ) : yaDescargado ? (
              '⬇️ Bajar otra vez'
            ) : (
              '⬇️ Descargar mi PDC'
            )}
          </button>
          <button
            type="button"
            onClick={onVistaPrevia}
            aria-label="Ver cómo queda"
            data-tour="vista-previa"
            className="shrink-0 rounded-2xl border border-border bg-card px-3.5 py-3.5 text-base font-semibold text-slate-700"
          >
            👁 Ver
          </button>
        </div>
      </div>

      <div className="space-y-3 text-center">
        <button
          type="button"
          onClick={onTabla}
          className="block w-full text-sm font-semibold text-primary underline-offset-2 hover:underline"
        >
          Quiero revisar y cambiar la tabla
        </button>
        {opcionesWord && (
          <div>
            <button
              type="button"
              onClick={() => setVerOpciones(!verOpciones)}
              aria-expanded={verOpciones}
              className="text-sm text-slate-500 underline underline-offset-2"
            >
              {verOpciones
                ? 'Ocultar opciones del Word'
                : 'Opciones del Word (hoja, membrete, color)'}
            </button>
            {verOpciones && <div className="mt-2 space-y-2">{opcionesWord}</div>}
          </div>
        )}
      </div>
    </div>
  )
}
