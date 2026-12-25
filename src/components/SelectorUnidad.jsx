import { useRef, useState } from 'react'

/**
 * Con qué unidad educativa se trabaja el cuaderno, arriba de todo.
 *
 * POR QUÉ. Muchos maestros dan clases en más de una unidad educativa (pedido
 * del usuario, 24-09-2026). Cada una tiene su propio cuaderno —lista, horario,
 * PDC, notas y la tarjeta «Hoy»— y aquí se cambia de una a otra. Quien trabaja
 * en una sola apenas lo nota: ve el nombre de su unidad y un enlace discreto.
 */
export default function SelectorUnidad({
  nombre,
  otras = [],
  onCambiar,
  onAgregar,
  onQuitar,
  onRenombrar,
  gestion = '',
  onAbrirCopia,
}) {
  const archivo = useRef(null)
  // Con una copia de otra gestión abierta (lib/nuevaGestion.js), el nombre
  // solo no alcanza: «U.E. Simón Bolívar» eran dos, la de 2026 y la de 2027.
  const conGestion = otras.some((u) => u.gestion && u.gestion !== gestion)
  const etiqueta = (n, g) => (conGestion && g ? `${n} · ${g}` : n)
  const [modo, setModo] = useState(null) // null | 'agregar' | 'renombrar'
  const [texto, setTexto] = useState('')
  // En el celular, las acciones van plegadas: eran dos líneas de botones antes
  // de llegar a lo de hoy, para algo que se toca una vez al año.
  const [opciones, setOpciones] = useState(false)

  const abrir = (m) => {
    setModo(m)
    setTexto(m === 'renombrar' ? nombre : '')
  }
  const enviar = (event) => {
    event.preventDefault()
    if (!texto.trim()) return
    if (modo === 'agregar') onAgregar(texto.trim())
    else onRenombrar(texto.trim())
    setModo(null)
  }

  return (
    <section
      className="rounded-xl border border-border bg-card p-3"
      aria-label="Unidad educativa del cuaderno"
    >
      <div className="flex flex-wrap items-center gap-2">
        <span className="text-sm text-slate-600">
          <span aria-hidden="true">🏫</span>
          <span className="hidden sm:inline"> Unidad educativa:</span>
        </span>
        {otras.length ? (
          <select
            aria-label="Cambiar de unidad educativa"
            value="__activa"
            onChange={(event) => onCambiar(event.target.value)}
            className="rounded-lg border border-slate-300 bg-card px-3 py-1.5 text-sm font-semibold text-slate-800"
          >
            <option value="__activa">{etiqueta(nombre, gestion)}</option>
            {otras.map((u) => (
              <option key={u.id} value={u.id}>
                {etiqueta(u.nombre, u.gestion)}
              </option>
            ))}
          </select>
        ) : (
          <strong className="text-sm text-slate-800">{nombre}</strong>
        )}
        <span className="flex-1" />
        <button
          type="button"
          aria-expanded={opciones}
          onClick={() => setOpciones((v) => !v)}
          className="rounded-lg border border-border px-2.5 py-1 text-xs font-medium text-slate-500 sm:hidden"
        >
          {opciones ? 'Cerrar' : 'Cambiar'}
        </button>
        <div
          className={`${opciones ? 'flex' : 'hidden'} w-full flex-wrap items-center gap-2 sm:flex sm:w-auto`}
        >
          <button
            type="button"
            onClick={() => abrir('renombrar')}
            className="py-2 text-xs font-medium text-slate-500 underline hover:text-primary"
          >
            Cambiar nombre
          </button>
          <button
            type="button"
            onClick={() => abrir('agregar')}
            className="rounded-lg border border-primary/40 px-3 py-1.5 text-xs font-semibold text-primary hover:bg-primary/10"
          >
            + Otra unidad educativa
          </button>
          {onAbrirCopia ? (
            <>
              <button
                type="button"
                onClick={() => archivo.current?.click()}
                title="El archivo .json que guardaste al empezar una gestión nueva"
                className="rounded-lg border border-border px-3 py-1.5 text-xs font-medium text-slate-600 hover:border-primary hover:text-primary"
              >
                📂 Abrir una copia
              </button>
              <input
                ref={archivo}
                type="file"
                accept=".json,application/json"
                aria-label="Elegir la copia del cuaderno"
                className="hidden"
                onChange={(event) => {
                  onAbrirCopia(event.target.files?.[0])
                  event.target.value = ''
                }}
              />
            </>
          ) : null}
          {otras.length ? (
            <button
              type="button"
              onClick={onQuitar}
              className="rounded-lg border border-border px-3 py-1.5 text-xs text-slate-500 hover:border-danger hover:text-danger"
            >
              Quitar esta
            </button>
          ) : null}
        </div>
      </div>

      {!otras.length && !modo ? (
        <p className="mt-1 hidden text-xs text-slate-500 sm:block">
          ¿Trabajas también en otra unidad educativa? Cada una tiene su propio cuaderno: su lista,
          su horario, sus notas y lo de «Hoy».
        </p>
      ) : null}

      {modo ? (
        <form onSubmit={enviar} className="mt-2 flex flex-wrap items-center gap-2">
          <input
            aria-label={
              modo === 'agregar'
                ? 'Nombre de la otra unidad educativa'
                : 'Nombre de esta unidad educativa'
            }
            placeholder="Ej. U.E. Simón Bolívar"
            value={texto}
            onChange={(event) => setTexto(event.target.value)}
            className="min-w-0 flex-1 rounded-lg border border-slate-300 bg-card px-3 py-1.5 text-sm"
          />
          <button
            type="submit"
            disabled={!texto.trim()}
            className="rounded-lg bg-primary px-3 py-1.5 text-sm font-semibold text-white hover:bg-primary/90 disabled:opacity-50"
          >
            {modo === 'agregar' ? 'Crear su cuaderno' : 'Guardar'}
          </button>
          <button
            type="button"
            onClick={() => setModo(null)}
            className="rounded-lg border border-border px-3 py-1.5 text-sm text-slate-600"
          >
            Cancelar
          </button>
          {modo === 'agregar' ? (
            <p className="w-full text-xs text-slate-500">
              Empieza vacío: carga su lista y sus días de clase. El cuaderno de {nombre} queda
              guardado tal cual, y vuelves a él desde aquí.
            </p>
          ) : null}
        </form>
      ) : null}
    </section>
  )
}
