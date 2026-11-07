import { Link } from 'react-router-dom'

/**
 * Maestros y familias tienen entradas distintas (/login y /familia/entrar).
 * Quien llega a la equivocada ve aquí el camino a la suya, en vez de crear una
 * cuenta del tipo que no es.
 */
export default function OtraEntrada({ hacia }) {
  const familia = hacia === 'familia'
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
