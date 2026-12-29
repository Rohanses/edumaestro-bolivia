import { Link } from 'react-router-dom'
import { CHISPA_ACTIVA, URL_CHISPA, URL_MAESTROS, esChispa } from '../lib/sitio.js'

/**
 * Maestros y familias tienen entradas distintas (/login y /familia/entrar).
 * Quien llega a la equivocada ve aquí el camino a la suya, en vez de crear una
 * cuenta del tipo que no es.
 */
export default function OtraEntrada({ hacia }) {
  const familia = hacia === 'familia'
  // En CHISPA, la entrada del maestro está en otra dirección: enlace común.
  if (!familia && esChispa()) {
    return (
      <p className="mt-4 rounded-xl border border-border bg-card/70 px-3 py-2.5 text-center text-sm text-slate-600">
        ¿Eres maestra o maestro?{' '}
        <a href={`${URL_MAESTROS}/login`} className="font-semibold text-primary hover:underline">
          Tu entrada está en pdcfaster.com
        </a>
      </p>
    )
  }
  // En pdcfaster.com las familias tienen otra página (CHISPAS): enlace común,
  // para que quede claro que no es esta entrada.
  if (familia && CHISPA_ACTIVA && !esChispa()) {
    return (
      <p className="mt-4 rounded-xl border border-border bg-card/70 px-3 py-2.5 text-center text-sm text-slate-600">
        ¿Eres mamá o papá?{' '}
        <a href={URL_CHISPA} className="font-semibold text-success hover:underline">
          Tu página es CHISPAS
        </a>
      </p>
    )
  }
  return (
    <p className="mt-4 rounded-xl border border-border bg-card/70 px-3 py-2.5 text-center text-sm text-slate-600">
      {familia ? '¿Eres mamá o papá? ' : '¿Eres maestra o maestro? '}
      <Link
        to={familia ? '/familia/entrar' : '/login'}
        className={`font-semibold hover:underline ${familia ? 'text-success' : 'text-primary'}`}
      >
        {familia ? 'Entra al Espacio familia' : 'Entra aquí'}
      </Link>
    </p>
  )
}
