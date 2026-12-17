import {
  HIJOS_PROMO,
  PROMO_ILIMITADO,
  ULTIMO_DIA_FAMILIA_TEXTO,
  ULTIMO_DIA_TEXTO,
  VENCE_TEXTO,
  VENCE_FAMILIA_TEXTO,
  diasParaComprar,
  esHermanosDespues,
  esPromoFamilia,
  hijosDePromo,
  textoHijos,
} from '../lib/promoIlimitado.js'

/**
 * La promo, aparte de las tarjetas de créditos: no da créditos (su Bs./crédito
 * no tendría sentido) y tiene que verse como lo que es, una oferta con fecha.
 */
export default function TarjetaPromo({ promo, opciones = [], elegida, onElegir }) {
  const familia = esPromoFamilia(promo)
  const dias = diasParaComprar(undefined, { familia })
  const hijos = hijosDePromo(promo?.clave)
  // Ya pagó la promo y suma hermanos: Bs 20 cada uno (15-11-2026).
  const despues = esHermanosDespues(promo?.clave)
  const mas = despues ? ' más' : ''
  return (
    <div className="space-y-2">
      <button
        type="button"
        onClick={() => onElegir(promo)}
        aria-pressed={elegida}
        className={`relative w-full rounded-2xl border-2 p-4 text-left transition-all
        hover:-translate-y-0.5 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-primary/40
        ${
          elegida
            ? 'border-accent bg-accent/10 shadow-[0_10px_30px_-12px_rgba(245,158,11,0.55)]'
            : 'border-accent/50 bg-accent/5 hover:border-accent'
        }`}
      >
        <span className="absolute -top-2.5 left-4 rounded-full bg-accent px-2.5 py-0.5 text-[11px] font-bold text-white">
          Última promoción del año
        </span>
        <img
          src={esPromoFamilia(promo) ? '/promo/promo-familia.webp' : '/promo/promo-ilimitado.webp'}
          alt=""
          className="float-right -mr-1 ml-2 h-20 w-auto sm:h-24"
        />
        <span className="mt-1 block text-base font-bold text-slate-900">
          {despues
            ? 'Sumar hermanos'
            : esPromoFamilia(promo)
              ? 'Juegos ilimitados'
              : 'Todo ilimitado'}
        </span>
        <span className="block text-2xl font-black text-slate-900">
          Bs. {promo.precio}
          {familia && (
            <span className="ml-1.5 text-sm font-semibold text-slate-600">
              · {textoHijos(hijos)}
              {mas}
            </span>
          )}
        </span>
        <span className="mt-1 block text-sm text-slate-600">
          {despues
            ? `Ya pagaste la promo. Cada hermano que agregas después cuesta Bs. ${PROMO_ILIMITADO.precioHermano}, con todos los juegos abiertos hasta el ${VENCE_FAMILIA_TEXTO}.`
            : familia
              ? `Bs. ${PROMO_ILIMITADO.precioFamilia} por estudiante y Bs. ${PROMO_ILIMITADO.precioHermano} desde el segundo hijo. Todos los juegos abiertos hasta el ${VENCE_FAMILIA_TEXTO}. Se paga una sola vez con QR, sin créditos.`
              : `PDC, herramientas del Cuaderno y Packs didácticos sin gastar créditos hasta el ${VENCE_TEXTO}, y los juegos de hasta ${HIJOS_PROMO} hijos en el Espacio familia. Tus créditos quedan guardados para el próximo año.`}
        </span>
        <span className="mt-2 block text-xs font-semibold text-accent-strong">
          {dias <= 1
            ? 'Hoy es el último día para comprarla'
            : `Se compra hasta el ${familia ? ULTIMO_DIA_FAMILIA_TEXTO : ULTIMO_DIA_TEXTO} · quedan ${dias} días`}
        </span>
      </button>
      {/* Por estudiante (15-11-2026): la familia elige cuántos hijos paga. */}
      {familia && opciones.length > 1 && (
        <div className="rounded-xl bg-surface p-3">
          <p className="text-xs font-semibold text-slate-700">
            {despues ? '¿Cuántos hermanos sumas?' : '¿Para cuántos hijos?'}
          </p>
          <div
            className="mt-2 flex flex-wrap gap-2"
            role="radiogroup"
            aria-label="Cantidad de hijos"
          >
            {opciones.map((op) => {
              const n = hijosDePromo(op.clave)
              const activa = op.clave === promo.clave
              return (
                <button
                  key={op.clave}
                  type="button"
                  role="radio"
                  aria-checked={activa}
                  onClick={() => onElegir(op)}
                  className={`min-w-[4.5rem] rounded-xl border-2 px-3 py-1.5 text-center text-sm transition-colors ${
                    activa
                      ? 'border-accent bg-accent/10 font-bold text-slate-900'
                      : 'border-border bg-card text-slate-700 hover:border-accent/60'
                  }`}
                >
                  <span className="block">
                    {textoHijos(n)}
                    {mas}
                  </span>
                  <span className="block text-xs font-semibold text-accent-strong">
                    Bs. {op.precio}
                  </span>
                </button>
              )
            })}
          </div>
        </div>
      )}
    </div>
  )
}
