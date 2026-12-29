import { useState } from 'react'
import Logo from '../Logo.jsx'
import { BuhoDice } from '../buho/Buho.jsx'
import { gradoLegible, lineaDelBuho } from '../../lib/chatBuho.js'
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
  numero,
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
      <BuhoDice key={yaDescargado ? 'bajado' : 'listo'}>
        <h2 className="text-[19px] font-extrabold leading-tight">
          {yaDescargado ? '¡Listo! Ya tienes tu Word.' : lineaDelBuho('listo', { numero })}
        </h2>
        <p className="buho-suave mt-1 text-sm font-semibold">
          {yaDescargado ? 'Si lo pierdes, bájalo otra vez aquí.' : 'Así quedan tus semanas:'}
        </p>
      </BuhoDice>

      <section className="tarjeta-buho p-5">
        <p className="buho-tinta text-sm font-extrabold">
          {titulo} · {gradoLegible(datos.grado)}
          {datos.paralelo ? ` ${datos.paralelo}` : ''} de {datos.nivel}
        </p>

        <div className="mt-3 space-y-3">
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
          <p className="mt-3 rounded-2xl bg-[var(--buho-nota)] px-3 py-2 text-sm text-slate-700">
            <span className="font-semibold">Además:</span> {extras.join(' · ')}.
          </p>
        )}
      </section>

      {queSigue}

      <div className="tarjeta-buho sticky bottom-20 z-10 space-y-2 p-2.5 md:bottom-4">
        {lineaCosto && (
          <p className="text-center text-[11px] leading-snug text-slate-500">{lineaCosto}</p>
        )}
        <div className="flex gap-2">
          <button
            type="button"
            onClick={onAtras}
            disabled={descargando}
            aria-label="Atrás"
            className="arcilla px-4 text-base"
          >
            ‹
          </button>
          <button
            type="button"
            onClick={onDescargar}
            disabled={descargando}
            data-tour="descargar"
            // Ya descargado, lo principal pasa a «¿Qué sigue?»: este botón queda de apoyo.
            className={`flex flex-1 items-center justify-center gap-2 px-3 text-center text-base ${
              yaDescargado ? 'arcilla' : 'arcilla-principal'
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
            className="arcilla shrink-0 px-4 text-base"
          >
            👁 Ver
          </button>
        </div>
      </div>

      <div className="space-y-3 text-center">
        <button
          type="button"
          onClick={onTabla}
          className="buho-suave block w-full text-sm font-bold underline underline-offset-2"
        >
          Quiero revisar y cambiar la tabla
        </button>
        {opcionesWord && (
          <div>
            <button
              type="button"
              onClick={() => setVerOpciones(!verOpciones)}
              aria-expanded={verOpciones}
              className="buho-suave text-sm underline underline-offset-2"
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
