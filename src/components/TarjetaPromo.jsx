import {
  HIJOS_PROMO,
  ULTIMO_DIA_TEXTO,
  VENCE_TEXTO,
  diasParaComprar,
  esPromoFamilia,
} from '../lib/promoIlimitado.js'

/**
 * La promo, aparte de las tarjetas de créditos: no da créditos (su Bs./crédito
 * no tendría sentido) y tiene que verse como lo que es, una oferta con fecha.
 */
export default function TarjetaPromo({ promo, elegida, onElegir }) {
  const dias = diasParaComprar()
  return (
    <button
      type="button"
      onClick={onElegir}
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
        {esPromoFamilia(promo) ? 'Juegos ilimitados' : 'Todo ilimitado'}
      </span>
      <span className="block text-2xl font-black text-slate-900">Bs. {promo.precio}</span>
      <span className="mt-1 block text-sm text-slate-600">
        {esPromoFamilia(promo)
          ? `Todos los juegos abiertos para hasta ${HIJOS_PROMO} hijos hasta el ${VENCE_TEXTO}, sin pagar el Pase de cada uno. Tus créditos quedan guardados.`
          : `PDC, herramientas del Cuaderno y Packs didácticos sin gastar créditos hasta el ${VENCE_TEXTO}, y los juegos de hasta ${HIJOS_PROMO} hijos en el Espacio familia. Tus créditos quedan guardados para el próximo año.`}
      </span>
      <span className="mt-2 block text-xs font-semibold text-accent-strong">
        {dias <= 1
          ? 'Hoy es el último día para comprarla'
          : `Se compra hasta el ${ULTIMO_DIA_TEXTO} · quedan ${dias} días`}
      </span>
    </button>
  )
}
