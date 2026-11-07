import { useEffect, useRef, useState } from 'react'
import {
  claveEstudiante,
  hayLecturasDelDia,
  marcaDeLaTanda,
  marcarDesdeFoto,
  ponerMarca,
  TOLERANCIA_RETRASO,
} from '../lib/asistenciaCuaderno.js'
import { leerQRsDeFoto } from '../lib/leerVariosQR.js'
import { track } from '../lib/analytics.js'
import { traducirError } from '../lib/traducirError.js'

/**
 * Pasar lista con UNA foto: cada estudiante deja su credencial en la mesa del
 * maestro y se leen todas juntas (idea del usuario, 28-09-2026).
 *
 * Se usa la cámara del propio celular (el `input` con `capture`), no la de la
 * página: saca la foto a resolución completa y con su enfoque, que es lo que
 * hace legibles los QR de 3 cm. Qué marca cada foto lo decide
 * `marcaDeLaTanda` con el horario: la primera del día, asistió; las siguientes,
 * retraso si ya pasaron los 5 minutos del inicio de la clase. El maestro lo ve
 * antes de sacarla y puede cambiarlo.
 */
export default function FotoDeLaMesa({
  curso,
  fecha,
  codigos,
  marcas,
  onMarcas,
  horas,
  pisarLicencia,
}) {
  const entrada = useRef(null)
  const [leyendo, setLeyendo] = useState(false)
  const [resultado, setResultado] = useState(null)
  const [error, setError] = useState('')
  // Lo que el maestro eligió a mano para la próxima foto (null = automático).
  const [forzada, setForzada] = useState(null)
  // El reloj avanza: lo que dice «esta foto marcará» tiene que cambiar solo al
  // pasar los 5 minutos, sin que el maestro toque nada.
  const [ahora, setAhora] = useState(() => new Date())
  useEffect(() => {
    const t = setInterval(() => setAhora(new Date()), 20000)
    return () => clearInterval(t)
  }, [])
  // Con todos marcados no hay nada más que leer: la asistencia se llena una vez.
  const delDia = marcas?.[curso.id]?.[fecha] ?? {}
  const completa = (curso.students ?? []).every((s) => delDia[claveEstudiante(s, curso)])
  const automatica = (momento) =>
    marcaDeLaTanda({ yaHayMarcas: hayLecturasDelDia(delDia), horas, fecha, ahora: momento })
  const marcaSiguiente = forzada ?? automatica(ahora)
  const inicio = horas?.[new Date(`${fecha}T12:00:00`).getDay()]?.inicio

  const alElegirFoto = async (event) => {
    const archivo = event.target.files?.[0]
    event.target.value = ''
    if (!archivo || !codigos) return
    setLeyendo(true)
    setError('')
    // Se decide al sacar la foto, con la hora de ese momento.
    const marca = forzada ?? automatica(new Date())
    try {
      const { textos, metodo } = await leerQRsDeFoto(archivo)
      const r = marcarDesdeFoto({
        marcas,
        cursoId: curso.id,
        fecha,
        curso,
        textos,
        codigos,
        marca,
        pisarLicencia,
      })
      onMarcas(r.marcas)
      setResultado({ ...r, marca, leidos: textos.length })
      track('asistencia_foto', {
        leidos: textos.length,
        marcados: r.marcados.length,
        metodo,
        marca,
      })
      if (!textos.length) {
        setError(
          'No encontré ninguna credencial en la foto. Acércate un poco, que las tarjetas no se tapen entre sí y que haya buena luz.',
        )
      }
    } catch (e) {
      setError(`No se pudo leer la foto: ${traducirError(e)}`)
    } finally {
      setLeyendo(false)
    }
  }

  const marcarFaltas = () => {
    let salida = marcas
    for (const s of resultado?.faltan ?? []) {
      salida = ponerMarca(salida, {
        cursoId: curso.id,
        fecha,
        clave: claveEstudiante(s, curso),
        marca: 'F',
      })
    }
    onMarcas(salida)
    setResultado((r) => (r ? { ...r, faltan: [], faltasPuestas: r.faltan.length } : r))
  }

  return (
    <div className="rounded-lg border border-primary/30 bg-primary/5 p-3">
      <input
        ref={entrada}
        type="file"
        accept="image/*"
        capture="environment"
        onChange={alElegirFoto}
        className="hidden"
        aria-hidden="true"
        tabIndex={-1}
      />
      <div className="flex flex-wrap items-center justify-between gap-2">
        <div className="min-w-0">
          <p className="text-sm font-semibold text-slate-800">
            📸 Foto de las credenciales en tu mesa
          </p>
          <p className="text-xs text-slate-600">
            {Object.keys(delDia).length
              ? 'Los que dejen su tarjeta ahora:'
              : 'Que cada uno deje su credencial en tu mesa, sin taparse. Una foto de cerca y quedan todos.'}
          </p>
          {!completa ? (
            <p className="mt-1 flex flex-wrap items-center gap-1.5 text-xs text-slate-700">
              <span>
                Esta foto marca{' '}
                <strong className={marcaSiguiente === 'R' ? 'text-amber-600' : 'text-success'}>
                  {marcaSiguiente === 'R' ? 'retraso (R)' : 'asistió (A)'}
                </strong>
                {forzada
                  ? ' (elegido por ti)'
                  : !Object.keys(delDia).length
                    ? ' · es la primera del día'
                    : inicio
                      ? ` · clase de las ${inicio}, retraso pasados ${TOLERANCIA_RETRASO} min`
                      : ' · este curso no tiene hora en tu horario'}
              </span>
              <button
                type="button"
                onClick={() => setForzada(marcaSiguiente === 'R' ? 'A' : 'R')}
                className="rounded border border-border px-1.5 py-0.5 text-[11px] text-slate-600 hover:border-primary hover:text-primary"
              >
                Cambiar a {marcaSiguiente === 'R' ? 'A' : 'R'}
              </button>
            </p>
          ) : null}
        </div>
        <button
          type="button"
          disabled={leyendo || !codigos || completa}
          onClick={() => entrada.current?.click()}
          className="shrink-0 rounded-lg bg-primary px-3 py-2 text-sm font-semibold text-white hover:bg-primary/90 disabled:opacity-60"
        >
          {leyendo
            ? 'Leyendo la foto…'
            : completa
              ? '✓ Lista completa'
              : resultado
                ? 'Otra foto'
                : 'Sacar la foto'}
        </button>
      </div>

      {error ? (
        <p role="alert" className="mt-2 text-xs text-danger">
          {error}
        </p>
      ) : null}

      {resultado && resultado.leidos ? (
        <div role="status" className="mt-2 space-y-1 text-xs text-slate-700">
          <p>
            <strong>
              {resultado.marcados.length} {resultado.marca === 'R' ? 'con retraso' : 'asistieron'}
            </strong>
            {resultado.yaEstaban.length
              ? ` · ${resultado.yaEstaban.length} ya estaban marcados`
              : ''}
            {resultado.ajenos
              ? ` · ${resultado.ajenos} tarjeta(s) de otro curso, no se contaron`
              : ''}
          </p>
          {resultado.faltan.length ? (
            <div className="rounded-md bg-card p-2">
              <p className="font-medium text-slate-800">
                Sin tarjeta ({resultado.faltan.length}):{' '}
                {resultado.faltan.map((s) => s.name).join(' · ')}
              </p>
              <p className="mt-1 text-slate-500">
                Si alguno está pero olvidó su tarjeta, márcalo abajo en la lista.
              </p>
              <button
                type="button"
                onClick={marcarFaltas}
                className="mt-1.5 rounded-md border border-danger/40 px-2 py-1 font-semibold text-danger hover:bg-danger/10"
              >
                Marcar falta a los {resultado.faltan.length}
              </button>
            </div>
          ) : resultado.faltasPuestas ? (
            <p className="text-slate-500">Se marcó falta a {resultado.faltasPuestas}.</p>
          ) : (
            <p className="font-medium text-success">¡Están todos!</p>
          )}
        </div>
      ) : null}
    </div>
  )
}
