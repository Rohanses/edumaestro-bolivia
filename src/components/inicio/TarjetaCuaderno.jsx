import { Link, useNavigate } from 'react-router-dom'
import TarjetaProducto, { AccionesChicas } from './TarjetaProducto.jsx'
import { horarioDe } from '../../lib/hoyEnClase.js'
import { claseQueToca } from '../../lib/ordenInicio.js'

const enlace = 'font-semibold text-slate-600 underline underline-offset-2 hover:text-primary'
const principal =
  'block w-full rounded-2xl px-4 py-3.5 text-center text-base font-bold transition-colors active:scale-[0.98]'

/**
 * El Cuaderno en Inicio. Reemplaza a «Hoy» (HoyEnInicio) y a la tarjeta de
 * seis herramientas (MiCuadernoInicio): el botón ya dice qué curso toca, así
 * que el maestro no elige entre seis íconos para pasar lista.
 */
export default function TarjetaCuaderno({ resumen, hoy }) {
  const navigate = useNavigate()
  const cursos = resumen?.cursos ?? []
  const clase = claseQueToca(hoy)
  const comun = {
    imagen: '/familia/tiendita/cuaderno.webp',
    eyebrow: 'Dar clase',
    tono: 'text-success',
    titulo: 'Mi Cuaderno',
  }

  if (!cursos.length) {
    return (
      <TarjetaProducto {...comun} detalle="Lista, asistencia y notas del trimestre con tus mismos PDC.">
        <Link to="/cuaderno" className={`${principal} border-2 border-success text-success hover:bg-success/5`}>
          Armar mi cuaderno ›
        </Link>
      </TarjetaProducto>
    )
  }

  if (clase) {
    const hora = horarioDe(clase.bloque)
    return (
      <TarjetaProducto
        {...comun}
        detalle={
          <>
            {clase.estado === 'en-curso' ? 'Ahora' : 'Hoy'}: <b>{clase.curso.label}</b>
            {hora ? ` · ${hora}` : ''}
          </>
        }
      >
        <button
          type="button"
          onClick={() => navigate('/cuaderno', { state: { pasarLista: clase.curso.id } })}
          className={`${principal} bg-success text-white hover:bg-success/90`}
        >
          ✓ Pasar lista de {clase.curso.label}
        </button>
        <AccionesChicas>
          o{' '}
          <Link to="/cuaderno" state={{ herramienta: 'evaluar' }} className={enlace}>
            evaluar la clase
          </Link>
          ·
          <Link to="/cuaderno" className={enlace}>
            abrir el cuaderno
          </Link>
        </AccionesChicas>
      </TarjetaProducto>
    )
  }

  const estudiantes = cursos.reduce((t, c) => t + (c.total ?? 0), 0)
  const detalle =
    hoy?.items?.length > 0
      ? 'Hoy ya pasaste todas tus listas.'
      : `${cursos.length} ${cursos.length === 1 ? 'curso' : 'cursos'} · ${estudiantes} estudiantes`
  return (
    <TarjetaProducto {...comun} detalle={detalle}>
      <Link to="/cuaderno" className={`${principal} border-2 border-success text-success hover:bg-success/5`}>
        Abrir mi cuaderno ›
      </Link>
      <AccionesChicas>
        o ver{' '}
        <Link to="/cuaderno" state={{ herramienta: 'notas' }} className={enlace}>
          las notas
        </Link>
        ·
        <Link to="/cuaderno" state={{ herramienta: 'lista' }} className={enlace}>
          pasar lista
        </Link>
      </AccionesChicas>
    </TarjetaProducto>
  )
}
