import { useState } from 'react'
import CameraQR from './CameraQR.jsx'
import FichaNee from './FichaNee.jsx'
import { useToast } from './ui/Toast.jsx'
import { useCarga } from '../hooks/useCarga.js'
import { claveEstudiante, codigosDelCurso, leerQR } from '../lib/asistenciaCuaderno.js'
import { completarClase, noVinieron, ponerNota, puntajePorDimension } from '../lib/notasDeClase.js'
import { casillaPorId } from '../lib/guiasClase/evidencias.js'
import { comoSeMarca } from '../lib/productosEvaluables.js'

/**
 * Marcar lo que se evalúa en una clase, rápido.
 *
 * POR QUÉ ASÍ. Son tres cosas por 37 estudiantes en 80 minutos de cancha. Nadie
 * marca 111 casillas una por una, así que:
 *   · se marca POR EXCEPCIÓN: «todos cumplieron» y después los pocos que no;
 *   · el conteo va con un número y un «+», no con diez casillas;
 *   · se evalúa UNA cosa a la vez, para no buscar al estudiante tres veces;
 *   · y con la credencial: escaneas y marcas sólo a ése.
 *
 * Lo marcado vive en el cuaderno del maestro (y en su cuenta, si la tiene
 * encendida) y se imprime en la hoja de la clase.
 */
export default function EvaluarClase({
  curso,
  fecha,
  clase,
  plan = null,
  productoInicial,
  nee = {},
  onNee,
  notas,
  onNotas,
  onMeta,
  onPreparar,
  // La lista del día ({ clave: 'A' | 'R' | 'L' | 'F' }): «Todos…» se salta a
  // los que faltaron o tienen licencia.
  asistencia = {},
}) {
  const { toast } = useToast()
  const productos = (clase?.productos ?? []).filter(Boolean)
  const [cual, setCual] = useState(() =>
    Math.max(
      0,
      productos.findIndex((p) => p.id === productoInicial),
    ),
  )
  const [camara, setCamara] = useState(false)
  const [ultimo, setUltimo] = useState('')
  const [fichaAbierta, setFichaAbierta] = useState(null)
  const producto = productos[cual]

  const { data: codigos } = useCarga(
    curso && camara ? `codigos:${curso.id}:${curso.students?.length ?? 0}` : null,
    () => codigosDelCurso(curso),
  )

  if (!producto) {
    return (
      // Con un botón que lleva al paso, no sólo el aviso: en el celular el
      // maestro no sabía dónde estaba «el paso 3».
      <div className="space-y-3 rounded-xl border border-border bg-card p-4 text-sm text-slate-600">
        <p>Esta clase todavía no tiene qué evaluar: lo que se evalúa sale de tus PDC.</p>
        {onPreparar ? (
          <button
            type="button"
            onClick={() => onPreparar(3)}
            className="rounded-lg bg-primary px-3 py-2 text-sm font-semibold text-white hover:bg-primary/90"
          >
            Conectar mis PDC
          </button>
        ) : null}
      </div>
    )
  }

  const delDia = notas?.[curso.id]?.[fecha] ?? {}
  const marcados = curso.students.filter(
    (s) => delDia[claveEstudiante(s, curso)]?.[producto.id] !== undefined,
  ).length

  const marcar = (estudiante, valor) =>
    onNotas(
      ponerNota(notas, {
        cursoId: curso.id,
        fecha,
        clave: claveEstudiante(estudiante, curso),
        productoId: producto.id,
        valor,
      }),
    )

  const todos = () => {
    const claveDe = (e) => claveEstudiante(e, curso)
    onNotas(
      completarClase(notas, { cursoId: curso.id, fecha, curso, producto, claveDe, asistencia }),
    )
    const ausentes = noVinieron(curso, asistencia, claveDe).length
    const sinLista = !curso.students.some((s) => asistencia[claveDe(s)])
    toast(
      ausentes
        ? `Listo. A ${ausentes === 1 ? '1 estudiante que faltó o tiene licencia no se le puso nada' : `${ausentes} estudiantes que faltaron o tienen licencia no se les puso nada`}. Ahora marca sólo las excepciones.`
        : sinLista
          ? 'Listo: todos quedaron con lo esperado. Todavía no pasaste lista: si alguien faltó, bórrale la marca.'
          : 'Listo: los que faltaban quedaron con lo esperado. Ahora marca sólo las excepciones.',
      'info',
    )
  }

  const alEscanear = async (texto) => {
    const clave = leerQR(texto, codigos ?? {})
    const estudiante = curso.students.find((s) => claveEstudiante(s, curso) === clave)
    setUltimo(estudiante?.name ?? '')
    return `${estudiante?.name}: márcalo abajo, está resaltado.`
  }

  // Botones de marcar según cómo se mide el producto.
  const opciones =
    producto.medicion === 'cotejo'
      ? [
          { valor: 'S', etiqueta: 'Sí' },
          { valor: 'P', etiqueta: 'En proceso' },
          { valor: 'N', etiqueta: 'No' },
        ]
      : producto.medicion === 'niveles'
        ? [
            { valor: '1', etiqueta: '1' },
            { valor: '2', etiqueta: '2' },
            { valor: '3', etiqueta: '3' },
          ]
        : null

  return (
    <div className="space-y-3">
      {/* Qué se evalúa: una cosa a la vez */}
      <div className="flex flex-wrap gap-1.5">
        {productos.map((p, i) => (
          <button
            key={p.id}
            type="button"
            aria-pressed={i === cual}
            onClick={() => setCual(i)}
            className={`rounded-full px-3 py-1.5 text-xs font-semibold ${
              i === cual ? 'bg-primary text-white' : 'border border-border bg-card text-slate-600'
            }`}
          >
            {p.dimension.toUpperCase()} · {p.titulo}
          </button>
        ))}
      </div>

      <div className="rounded-xl border border-accent/40 bg-accent-soft/60 p-3">
        <p className="text-sm font-semibold text-slate-800">{producto.titulo}</p>
        <p className="text-xs text-slate-600">{producto.consigna}</p>
        <p className="mt-1 text-xs text-slate-500">
          Se marca:{' '}
          {producto.trabajo && producto.medicion === 'conteo'
            ? `puntaje sobre ${producto.meta}`
            : comoSeMarca(producto)}{' '}
          · {marcados} de {curso.students.length} marcados
        </p>
        {/* Con evidencias (07-10-2026) se ve QUÉ contar: los puntos del cotejo o
            la clave. Así el número que se escribe no sale de la impresión. */}
        {producto.items?.length ? (
          <div className="mt-2 rounded-lg bg-card/70 p-2 text-xs text-slate-700">
            <p className="font-semibold">
              {producto.casilla === 'lecciones' || producto.casilla === 'fichas'
                ? `Clave (${producto.items.length}): escribe cuántas acertó`
                : `Lista de cotejo (${producto.items.length}): escribe cuántos puntos cumple`}
            </p>
            <ol className="ml-4 mt-1 list-decimal space-y-0.5">
              {producto.items.map((t) => (
                <li key={t}>{t}</li>
              ))}
            </ol>
            {producto.casilla ? (
              <p className="mt-1 text-slate-500">
                Va a la casilla «{casillaPorId(producto.casilla)?.nombre}» del registro.
              </p>
            ) : null}
          </div>
        ) : null}
        {producto.cuadernillo ? (
          <p className="mt-1 text-xs text-slate-500">
            Es la página del cuadernillo: puedes calificarla aquí o todas juntas en el cierre del
            mes.
          </p>
        ) : null}
        {producto.medicion === 'conteo' && onMeta && !producto.trabajo && !producto.items ? (
          // La meta es de ESTE curso: 10 voleos es poco para un 6° y mucho para
          // un 4° que empieza (decisión del usuario, 24-09-2026).
          <label className="mt-2 flex items-center gap-2 text-xs text-slate-600">
            Meta de este curso:
            <input
              type="number"
              min="1"
              inputMode="numeric"
              value={producto.meta ?? ''}
              onChange={(event) => onMeta(producto.id, event.target.value.replace(/\D/g, ''))}
              className="h-8 w-16 rounded-lg border border-border bg-card px-2 text-center text-sm"
            />
            {producto.metaGuia && Number(producto.meta) !== Number(producto.metaGuia) ? (
              <span className="text-slate-400">(la guía propone {producto.metaGuia})</span>
            ) : null}
          </label>
        ) : null}
        <div className="mt-2 flex flex-wrap gap-2">
          <button
            type="button"
            onClick={todos}
            className="rounded-xl bg-primary px-3 py-2 text-sm font-semibold text-white hover:bg-primary-dark"
          >
            {producto.trabajo && producto.medicion === 'conteo'
              ? `Todos con ${producto.meta} de ${producto.meta}`
              : producto.medicion === 'conteo'
                ? producto.items
                  ? `Todos con ${producto.meta} de ${producto.meta}`
                  : `Todos lograron ${producto.meta}`
                : 'Todos cumplieron'}
          </button>
          <button
            type="button"
            onClick={() => setCamara((v) => !v)}
            className="rounded-xl border border-border bg-card px-3 py-2 text-sm font-medium text-slate-700 hover:border-primary hover:text-primary"
          >
            {camara ? 'Cerrar la cámara' : 'Buscar con la credencial'}
          </button>
        </div>
      </div>

      {camara ? (
        <div className="rounded-xl border border-border p-2">
          <CameraQR onScan={alEscanear} onClose={() => setCamara(false)} />
        </div>
      ) : null}

      <div className="max-h-96 overflow-y-auto rounded-xl border border-border">
        {curso.students.map((estudiante, i) => {
          const clave = claveEstudiante(estudiante, curso)
          const valor = delDia[clave]?.[producto.id]
          const resaltado = ultimo && estudiante.name === ultimo
          const total = puntajePorDimension({ notas, cursoId: curso.id, clave, clases: [clase] })
          return (
            <div
              key={clave}
              className={`flex flex-wrap items-center gap-2 border-b border-border px-2 py-2 text-sm last:border-0 ${
                resaltado ? 'bg-accent-soft' : valor !== undefined ? 'bg-slate-50' : ''
              }`}
            >
              <span className="w-6 shrink-0 text-xs text-slate-400">{i + 1}</span>
              {/* El nombre entero en su línea: en el celular se cortaba para dejar
                  lugar a los botones (el usuario, 28-09-2026). */}
              <span className="min-w-0 flex-1 basis-[calc(100%-4rem)] break-words leading-snug sm:basis-0">
                {estudiante.name}
                {asistencia[clave] === 'F' || asistencia[clave] === 'L' ? (
                  <span
                    className={`ml-1.5 rounded px-1.5 py-0.5 text-[11px] font-semibold ${
                      asistencia[clave] === 'F'
                        ? 'bg-danger/10 text-danger'
                        : 'bg-slate-100 text-slate-600'
                    }`}
                  >
                    {asistencia[clave] === 'F' ? 'Faltó' : 'Licencia'}
                  </span>
                ) : null}
              </span>
              <FichaNee.Boton
                necesidad={nee?.[curso.id]?.[clave]}
                nombre={estudiante.name}
                abierta={fichaAbierta === clave}
                onClick={() => setFichaAbierta((a) => (a === clave ? null : clave))}
              />

              {producto.medicion === 'conteo' ? (
                <div className="flex shrink-0 items-center gap-1 pl-8 sm:pl-0">
                  <button
                    type="button"
                    aria-label={`Quitar uno a ${estudiante.name}`}
                    onClick={() =>
                      marcar(estudiante, String(Math.max(0, (Number(valor) || 0) - 1)))
                    }
                    className="h-9 w-9 rounded-lg border border-border text-lg font-bold text-slate-500 hover:border-primary hover:text-primary"
                  >
                    −
                  </button>
                  <input
                    inputMode="numeric"
                    value={valor ?? ''}
                    onChange={(event) => marcar(estudiante, event.target.value.replace(/\D/g, ''))}
                    placeholder="—"
                    aria-label={`Cuántas logró ${estudiante.name}`}
                    className="h-9 w-12 rounded-lg border border-border bg-card text-center text-sm"
                  />
                  <button
                    type="button"
                    aria-label={`Sumar uno a ${estudiante.name}`}
                    onClick={() =>
                      marcar(estudiante, String(Math.min(producto.meta, (Number(valor) || 0) + 1)))
                    }
                    className="h-9 w-9 rounded-lg border border-border text-lg font-bold text-slate-500 hover:border-primary hover:text-primary"
                  >
                    +
                  </button>
                </div>
              ) : (
                <div className="flex shrink-0 flex-wrap gap-1 pl-8 sm:pl-0">
                  {opciones.map((o) => (
                    <button
                      key={o.valor}
                      type="button"
                      aria-pressed={valor === o.valor}
                      onClick={() => marcar(estudiante, valor === o.valor ? '' : o.valor)}
                      className={`h-9 rounded-lg border px-2.5 text-xs font-semibold ${
                        valor === o.valor
                          ? 'border-primary bg-primary text-white'
                          : 'border-border text-slate-500 hover:border-primary hover:text-primary'
                      }`}
                    >
                      {o.etiqueta}
                    </button>
                  ))}
                </div>
              )}

              {['ser', 'saber', 'hacer'].some((d) => total[d] !== null) ? (
                <span className="w-full pl-8 text-[11px] text-slate-400 sm:w-auto sm:pl-0">
                  {['ser', 'saber', 'hacer']
                    .filter((d) => total[d] !== null)
                    .map((d) => `${d} ${total[d]}`)
                    .join(' · ')}
                </span>
              ) : null}
              {fichaAbierta === clave ? (
                <div className="w-full pl-8">
                  <FichaNee.Panel
                    necesidad={nee?.[curso.id]?.[clave]}
                    plan={plan}
                    fecha={fecha}
                    nee={nee}
                    onNee={onNee}
                    cursoId={curso.id}
                    clave={clave}
                  />
                </div>
              ) : null}
            </div>
          )
        })}
      </div>
    </div>
  )
}
