import { creditosDe, esIlimitado } from '../lib/planes.js'
import { useRecarga } from '../hooks/recargaContext.js'

/**
 * El saldo de créditos, con el color diciendo lo mismo que el número.
 *
 * POR QUÉ EXISTE. El saldo vivía sólo en la barra lateral, que es
 * `hidden md:flex`: en el móvil —donde está la mayoría de los maestros— NO SE
 * VEÍA EN NINGUNA PARTE. El maestro no sabía cuánto le quedaba hasta que se
 * topaba con el muro, y enterarse de que te quedaste sin nada justo cuando
 * ibas a guardar tu trabajo es la peor manera de enterarse.
 *
 * El color no es decoración: es el aviso. Ámbar cuando quedan pocos —el que
 * avisa antes de que sea tarde— y rojo cuando no queda ninguno.
 */
export default function SaldoCreditos({ profile, className = '' }) {
  const ilimitado = esIlimitado(profile)
  const creditos = creditosDe(profile)
  const { abrirRecarga } = useRecarga()

  // SIN PERFIL NO SE PINTA NINGÚN NÚMERO. `creditosDe(null)` devuelve 0, así
  // que mientras el perfil no llega —y sin señal no llega nunca— la cabecera le
  // decía «⚡0» en rojo a quien tiene veinte créditos, y lo empujaba a recargar
  // algo que ya tenía pagado. Un saldo que no sabemos no se muestra. (Va debajo
  // de los hooks: React exige que se llamen siempre en el mismo orden.)
  if (!profile) return null

  // «Pocos» son dos: alcanzan para un PDC de una o dos materias, pero no para
  // el siguiente. Es el momento de avisar, no cuando ya no queda nada.
  const nivel = ilimitado ? 'ok' : creditos === 0 ? 'cero' : creditos <= 2 ? 'poco' : 'ok'

  const estilos = {
    ok: 'border-primary/30 bg-primary/10 text-primary',
    poco: 'border-amber-300 bg-amber-50 text-amber-700',
    cero: 'border-danger/40 bg-danger/10 text-danger',
  }[nivel]

  return (
    // Abre la recarga ENCIMA de la pantalla en la que esté: tocar el saldo a
    // mitad de un PDC no debe llevarse por delante el trabajo a medias.
    <button
      type="button"
      onClick={() => abrirRecarga('saldo')}
      title={ilimitado ? 'Acceso ilimitado' : 'Mis créditos · toca para recargar'}
      className={`inline-flex items-center gap-1.5 rounded-full border px-3 py-1 text-xs font-semibold transition-opacity hover:opacity-80 ${estilos} ${className}`}
    >
      {ilimitado ? (
        <>⚡ Ilimitado</>
      ) : (
        <>
          <span aria-hidden="true">⚡</span>
          <span>
            {creditos} crédito{creditos === 1 ? '' : 's'}
          </span>
          {nivel !== 'ok' && <span className="font-medium">· Recargar</span>}
        </>
      )}
    </button>
  )
}
