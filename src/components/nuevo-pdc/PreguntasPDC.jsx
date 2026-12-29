import { useState } from 'react'
import { useArribaAlCambiarPaso } from '../../hooks/useArribaAlCambiarPaso.js'
import SelectorFormatoPDC from '../SelectorFormatoPDC.jsx'
import { ordinalTrimestre } from '../../lib/asistentePDC.js'
import { DESTINO_OTRO } from '../../lib/pdcsDelCuaderno.js'

const ICONO_NIVEL = { Inicial: '🧸', Primaria: '✏️', Secundaria: '🎓' }
const opcion =
  'flex w-full items-center gap-3 rounded-2xl border-2 px-4 py-3.5 text-left text-base font-semibold transition-colors active:scale-[0.99]'
const elegida = 'border-primary bg-primary/10 text-primary'
const libre = 'border-border bg-card text-slate-800 hover:border-primary/50'

/**
 * «Nuevo PDC» con preguntas, una por pantalla (lib/asistentePDC.js). Tocar una
 * respuesta pasa sola a la siguiente; sólo las preguntas de varias respuestas
 * (las áreas de Primaria) o de escribir llevan «Siguiente». Lo que se responde
 * va a los mismos `datos` del formulario de siempre, así que el editor, los
 * créditos y el documento no cambian en nada.
 */
export default function PreguntasPDC({
  pasos,
  indice,
  setIndice,
  datos,
  setDatos,
  cambiarNivel,
  niveles,
  areas,
  grados,
  paraTodos,
  trimestres,
  numeros,
  alElegirNumero,
  sugeridoPorHistorial,
  formato,
  onArmar,
  armando,
  error,
  onFormulario,
  onOtrasModalidades,
}) {
  // Cada pregunta empieza arriba: en el celular la anterior dejaba la página abajo.
  useArribaAlCambiarPaso(indice)
  const [buscar, setBuscar] = useState('')
  const [cambiarPdc, setCambiarPdc] = useState(false)
  const paso = pasos[Math.min(indice, pasos.length - 1)]
  const ultimo = indice >= pasos.length - 1
  const seguir = () => (ultimo ? onArmar() : setIndice((i) => i + 1))
  const atras = () => setIndice((i) => Math.max(0, i - 1))
  const poner = (cambios) => setDatos((prev) => ({ ...prev, ...cambios }))

  const listaAreas = areas.todas.filter((a) =>
    a.toLowerCase().includes(buscar.trim().toLowerCase()),
  )
  const puedeSeguir =
    paso === 'areas'
      ? datos.areas_iniciales.length > 0
      : paso === 'destino'
        ? Boolean(datos.destino)
        : true

  let titulo = ''
  let cuerpo = null
  if (paso === 'destino') {
    titulo = '¿Para quién es este PDC?'
    cuerpo = (
      <div className="space-y-2.5">
        {[
          { valor: 'mios', texto: '🏫 Para mis cursos', detalle: 'Tu cuaderno lo usa.' },
          { valor: DESTINO_OTRO, texto: '👥 Para otra persona', detalle: 'No toca tu cuaderno.' },
        ].map((o) => (
          <button
            key={o.valor}
            type="button"
            aria-pressed={datos.destino === o.valor}
            onClick={() => {
              poner({ destino: o.valor })
              seguir()
            }}
            className={`${opcion} ${datos.destino === o.valor ? elegida : libre}`}
          >
            <span className="min-w-0">
              <span className="block">{o.texto}</span>
              <span className="block text-sm font-normal text-slate-500">{o.detalle}</span>
            </span>
          </button>
        ))}
      </div>
    )
  } else if (paso === 'nivel') {
    titulo = '¿En qué nivel das clases?'
    cuerpo = (
      <div className="space-y-2.5">
        {niveles.map((n) => (
          <button
            key={n}
            type="button"
            aria-pressed={datos.nivel === n}
            onClick={() => {
              if (datos.nivel !== n) cambiarNivel(n)
              setBuscar('')
              seguir()
            }}
            className={`${opcion} ${datos.nivel === n ? elegida : libre}`}
          >
            <span aria-hidden="true">{ICONO_NIVEL[n]}</span>
            {n}
          </button>
        ))}
        <button
          type="button"
          onClick={onOtrasModalidades}
          className="block w-full pt-1 text-center text-sm font-semibold text-primary"
        >
          Otras: BTH, CEA, multigrado, modular o especial
        </button>
      </div>
    )
  } else if (paso === 'areas') {
    titulo = areas.multiarea
      ? `¿Qué ${areas.nombre.toLowerCase()}s vas a planificar?`
      : `¿Qué ${areas.nombre.toLowerCase()} vas a planificar?`
    const tocar = (a) => {
      if (!areas.multiarea) {
        const posibles = areas.gradosDe(a)
        poner({
          areas_iniciales: [a],
          grado: posibles.includes(datos.grado) ? datos.grado : (posibles[0] ?? ''),
        })
        seguir()
        return
      }
      const ya = datos.areas_iniciales.includes(a)
      poner({
        areas_iniciales: ya
          ? datos.areas_iniciales.filter((x) => x !== a)
          : [...datos.areas_iniciales, a],
      })
    }
    cuerpo = (
      <div className="space-y-2.5">
        {areas.todas.length > 8 && (
          <input
            type="search"
            value={buscar}
            onChange={(e) => setBuscar(e.target.value)}
            placeholder={`🔍 Buscar ${areas.nombre.toLowerCase()}…`}
            className="w-full rounded-2xl border border-border bg-card px-4 py-3 text-base text-slate-800"
          />
        )}
        {areas.multiarea && (
          <p className="text-sm text-slate-500">
            Marca todas las que das: van juntas en un solo PDC.
          </p>
        )}
        {listaAreas.map((a) => {
          const sel = datos.areas_iniciales.includes(a)
          return (
            <button
              key={a}
              type="button"
              aria-pressed={sel}
              onClick={() => tocar(a)}
              className={`${opcion} ${sel ? elegida : libre}`}
            >
              {areas.multiarea && (
                <span
                  aria-hidden="true"
                  className={`flex h-6 w-6 shrink-0 items-center justify-center rounded-md border-2 text-sm ${
                    sel ? 'border-primary bg-primary text-white' : 'border-slate-300'
                  }`}
                >
                  {sel ? '✓' : ''}
                </span>
              )}
              <span className="min-w-0">{a}</span>
            </button>
          )
        })}
        {!listaAreas.length && <p className="text-sm text-slate-500">No encontré esa área.</p>}
      </div>
    )
  } else if (paso === 'grado') {
    titulo = '¿Para qué año?'
    cuerpo = (
      <div className="space-y-3">
        <div className="grid grid-cols-3 gap-2.5">
          {grados.map((g) => (
            <button
              key={g}
              type="button"
              aria-pressed={datos.grado === g}
              onClick={() => {
                poner({ grado: g })
                seguir()
              }}
              className={`rounded-2xl border-2 py-4 text-center text-xl font-bold transition-colors active:scale-95 ${
                datos.grado === g ? elegida : libre
              }`}
            >
              {g}
            </button>
          ))}
        </div>
        {paraTodos ? (
          <p className="text-sm text-slate-600">
            Un solo PDC para los paralelos <b>{paraTodos}</b>, como en tu cuaderno.
          </p>
        ) : (
          <label className="flex items-center gap-3 text-sm text-slate-600">
            Paralelo (si quieres)
            <input
              value={datos.paralelo}
              onChange={(e) => poner({ paralelo: e.target.value })}
              placeholder="A"
              className="w-24 rounded-xl border border-border bg-card px-3 py-2 text-center text-base font-semibold text-slate-800"
            />
          </label>
        )}
      </div>
    )
  } else if (paso === 'pdc') {
    titulo = '¿Qué PDC te toca?'
    cuerpo = (
      <div className="space-y-3">
        <div className="rounded-2xl border-2 border-primary bg-primary/5 p-4">
          <p className="text-sm text-slate-500">
            {sugeridoPorHistorial ? 'Según tus PDC guardados' : 'Te sugerimos'}
          </p>
          <p className="mt-0.5 text-2xl font-extrabold text-slate-900">
            PDC {datos.num_pdc} · {ordinalTrimestre(datos.trimestre)} trimestre
          </p>
          <p className="mt-1 text-sm text-slate-600">
            {[
              datos.areas_iniciales.join(', '),
              `${datos.grado}${datos.paralelo ? ` ${datos.paralelo}` : ''}`,
              datos.nivel,
            ]
              .filter(Boolean)
              .join(' · ')}
          </p>
        </div>
        {cambiarPdc ? (
          <div className="space-y-3 rounded-2xl border border-border p-3">
            <div>
              <p className="mb-1.5 text-sm font-semibold text-slate-700">Trimestre</p>
              <div className="flex gap-2">
                {trimestres.map((t) => (
                  <button
                    key={t}
                    type="button"
                    aria-pressed={Number(datos.trimestre) === Number(t)}
                    onClick={() => poner({ trimestre: t })}
                    className={`flex-1 rounded-xl border-2 py-2.5 font-bold ${
                      Number(datos.trimestre) === Number(t) ? elegida : libre
                    }`}
                  >
                    {ordinalTrimestre(t)}
                  </button>
                ))}
              </div>
            </div>
            <div>
              <p className="mb-1.5 text-sm font-semibold text-slate-700">Número de PDC</p>
              <div className="flex gap-2">
                {numeros.map((n) => (
                  <button
                    key={n}
                    type="button"
                    aria-pressed={Number(datos.num_pdc) === Number(n)}
                    onClick={() => alElegirNumero(n)}
                    className={`flex-1 rounded-xl border-2 py-2.5 font-bold ${
                      Number(datos.num_pdc) === Number(n) ? elegida : libre
                    }`}
                  >
                    PDC {n}
                  </button>
                ))}
              </div>
            </div>
          </div>
        ) : (
          <button
            type="button"
            onClick={() => setCambiarPdc(true)}
            className="block w-full text-center text-sm font-semibold text-primary"
          >
            Cambiar trimestre o número
          </button>
        )}
      </div>
    )
  } else if (paso === 'formato') {
    titulo = 'Último paso: tu formato'
    cuerpo = (
      <div className="space-y-2">
        <SelectorFormatoPDC
          nivel={datos.nivel}
          valor={formato.valor}
          onCambiar={formato.onCambiar}
        />
        <p className="text-sm text-slate-500">
          Lo preguntamos sólo esta vez. Después puedes cambiarlo.
        </p>
      </div>
    )
  } else if (paso === 'datos') {
    titulo = '¿Qué va en el encabezado?'
    const campo = (clave, etiqueta, ayuda) => (
      <label key={clave} className="block">
        <span className="mb-1 block text-sm font-semibold text-slate-700">{etiqueta}</span>
        <input
          value={datos[clave] ?? ''}
          onChange={(e) => poner({ [clave]: e.target.value })}
          placeholder={ayuda}
          className="w-full rounded-2xl border border-border bg-card px-4 py-3 text-base text-slate-800"
        />
      </label>
    )
    cuerpo = (
      <div className="space-y-3">
        {campo('unidad_educativa', 'Unidad educativa', 'U.E. …')}
        {campo('maestro', 'Tu nombre', 'Maestra/o')}
        {campo('director', 'Director/a (si quieres)', '')}
        <p className="text-sm text-slate-500">Lo preguntamos sólo esta vez.</p>
      </div>
    )
  }

  // Lo que pasa solo al tocar no necesita botón; el resto, sí.
  const conBoton =
    ultimo ||
    ['areas', 'pdc', 'formato', 'datos'].includes(paso) ||
    (paso === 'grado' && datos.grado)
  const multiplesEnAreas = paso === 'areas' && !areas.multiarea

  return (
    <div className="space-y-4">
      <section className="rounded-3xl border border-border bg-card p-5 shadow-sm">
        <div className="flex gap-1.5" aria-hidden="true">
          {pasos.map((p, i) => (
            <span
              key={p}
              className={`h-1.5 flex-1 rounded-full ${i <= indice ? 'bg-primary' : 'bg-slate-200'}`}
            />
          ))}
        </div>
        <p className="mt-2 text-sm font-semibold text-slate-500">
          Paso {indice + 1} de {pasos.length}
        </p>
        <h2 className="mt-1 text-2xl font-extrabold leading-tight text-slate-900">{titulo}</h2>
        <div className="mt-4">{cuerpo}</div>
      </section>

      {error && <p className="px-1 text-sm text-danger">{error}</p>}

      {/* Pegados abajo: con muchas áreas, «Siguiente» quedaba fuera de la pantalla. */}
      <div className="sticky bottom-20 z-10 flex gap-3 md:bottom-4">
        {indice > 0 && (
          <button
            type="button"
            onClick={atras}
            className="rounded-2xl border border-border bg-card px-5 py-3.5 text-base font-semibold text-slate-700"
          >
            ‹ Atrás
          </button>
        )}
        {conBoton && !multiplesEnAreas && (
          <button
            type="button"
            disabled={!puedeSeguir || armando}
            onClick={seguir}
            data-tour="continuar"
            className="flex-1 rounded-2xl bg-primary px-4 py-3.5 text-center text-base font-bold text-white transition-colors hover:bg-primary-dark active:scale-[0.98] disabled:opacity-50"
          >
            {armando ? 'Buscando tus temas…' : ultimo ? 'Ver mis temas ›' : 'Siguiente ›'}
          </button>
        )}
      </div>

      <button
        type="button"
        onClick={onFormulario}
        className="block w-full text-center text-sm text-slate-500 underline underline-offset-2"
      >
        Prefiero ver todo en una sola pantalla
      </button>
    </div>
  )
}
