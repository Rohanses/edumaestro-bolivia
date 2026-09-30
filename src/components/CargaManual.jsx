/**
 * «Pasar lo que anoté a mano»: todo lo que se carga sin la cámara, en un solo
 * lugar y con una pregunta simple: ¿qué tienes en el papel?
 *
 * POR QUÉ. El usuario lo pidió (30-09-2026): le gusta lo automático, pero
 * también toma asistencias, notas y presentaciones de trabajos a mano, y eso
 * tiene que entrar al cuaderno de forma sencilla. Las cinco maneras ya
 * existían o existen ahora, pero repartidas en pasos distintos: aquí se ven
 * juntas, cada una con lo que hace en una línea.
 */
const OPCIONES = [
  {
    id: 'asistencia',
    icono: '📋',
    titulo: 'Asistencia de un día',
    que: 'Eliges la fecha y marcas A · F · L · R. «Los demás asistieron» completa el resto.',
  },
  {
    id: 'notas',
    icono: '✍️',
    titulo: 'Notas de una clase',
    que: 'Lo que evaluaste ese día: «Todos cumplieron» y después sólo los que no.',
  },
  {
    id: 'trabajo',
    icono: '📁',
    titulo: 'Trabajo o presentación',
    que: 'Exposición, maqueta, trabajo práctico: con puntaje (16 sobre 20) o entregó sí/no.',
  },
  {
    id: 'papel',
    icono: '📄',
    titulo: 'Mi registro de papel',
    que: 'Asistencia de varias clases y notas por casilla, de golpe. Varias notas se promedian.',
  },
  {
    id: 'auto',
    icono: '🙋',
    titulo: 'Autoevaluación',
    que: 'Los 5 puntos de cada estudiante, un toque por estudiante.',
  },
]

export default function CargaManual({ onElegir, trabajos = 0 }) {
  return (
    <section
      className="rounded-2xl border border-border bg-card p-4"
      aria-labelledby="carga-manual"
    >
      <h2 id="carga-manual" className="text-base font-bold text-slate-800">
        ✍️ Pasar lo que anoté a mano
      </h2>
      <p className="text-xs text-slate-500">
        Todo lo que cargues aquí va al mismo registro que lo automático.
      </p>
      <div className="mt-3 grid gap-2 sm:grid-cols-2">
        {OPCIONES.map((o) => (
          <button
            key={o.id}
            type="button"
            onClick={() => onElegir(o.id)}
            className="flex items-start gap-3 rounded-xl border border-border bg-card p-3 text-left hover:border-primary hover:bg-primary/5"
          >
            <span className="text-2xl leading-none" aria-hidden="true">
              {o.icono}
            </span>
            <span className="min-w-0">
              <span className="block text-sm font-semibold text-slate-800">
                {o.titulo}
                {o.id === 'trabajo' && trabajos ? (
                  <span className="ml-1 rounded-full bg-primary/10 px-1.5 text-xs text-primary">
                    {trabajos}
                  </span>
                ) : null}
              </span>
              <span className="block text-xs text-slate-500">{o.que}</span>
            </span>
          </button>
        ))}
      </div>
    </section>
  )
}
