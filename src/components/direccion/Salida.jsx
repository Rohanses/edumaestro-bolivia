import { useCallback, useEffect, useRef, useState } from 'react'
import Button from '../ui/Button.jsx'
import Card from '../ui/Card.jsx'
import Input from '../ui/Input.jsx'
import { useToast } from '../ui/Toast.jsx'
import CameraQR from '../CameraQR.jsx'
import {
  padronRecojo,
  pedirAprobacion,
  recojoPorToken,
  registrarRecojo,
  solicitudesDeHoy,
  subirFotoAdulto,
  urlFoto,
} from '../../lib/direccion/consultas.js'
import {
  buscarEnPadron,
  cuantasPorSubir,
  encolarMarca,
  guardarPadron,
  padronCompleto,
  subirPendientes,
} from '../../lib/direccion/cola.js'
import { enBolivia } from '../../lib/direccion/reglas.js'
import {
  esRechazoDefinitivo,
  esperaDe,
  ninosDeHoy,
  tokenRecojoDeQR,
  ultimos4,
} from '../../lib/direccion/recojo.js'

/**
 * El modo Salida de la puerta (diseño de recojo): se pasa el QR del ADULTO,
 * se ve su foto grande y los niños que puede llevar hoy, y se toca a cuál
 * se entrega. Si alguien no está en la lista, «Persona nueva» pide la
 * aprobación del padre o la madre; nunca se entrega sin ella.
 *
 * Sin señal sigue el recojo normal con la lista guardada (sin foto: se pide
 * el carnet). La base vuelve a validar cada entrega al subirla.
 */
export default function Salida({ ue, userId }) {
  const { toast } = useToast()
  const [camara, setCamara] = useState(false)
  const [adulto, setAdulto] = useState(null)
  const [foto, setFoto] = useState(null)
  const [nueva, setNueva] = useState(false)
  const [esperando, setEsperando] = useState([])
  const [porSubir, setPorSubir] = useState(0)
  const [apartadas, setApartadas] = useState([])
  const [estudiantes, setEstudiantes] = useState([])
  const subiendo = useRef(false)

  const subir = useCallback(async () => {
    if (subiendo.current || !navigator.onLine) return
    subiendo.current = true
    await subirPendientes(
      ue.id,
      userId,
      async (lote) => {
        for (const r of lote) {
          try {
            await registrarRecojo(ue.id, r)
          } catch (e) {
            // Una entrega que la base no acepta no se reintenta para siempre:
            // se aparta y se avisa, para que la dirección la mire.
            if (esRechazoDefinitivo(e.message))
              setApartadas((a) => [...a, { ...r, motivo: e.message }])
            else throw e
          }
        }
      },
      new Date(),
      'recojos',
    )
    subiendo.current = false
    setPorSubir(await cuantasPorSubir(ue.id, userId, 'recojos'))
  }, [ue.id, userId])

  const verSolicitudes = useCallback(async () => {
    if (!navigator.onLine) return
    try {
      const desde = new Date(Date.now() - 6 * 3600 * 1000).toISOString()
      setEsperando(await solicitudesDeHoy(ue.id, desde))
    } catch {
      // Sin permiso o sin señal: la lista se queda como estaba.
    }
  }, [ue.id])

  useEffect(() => {
    let vivo = true
    ;(async () => {
      try {
        if (navigator.onLine)
          await guardarPadron(ue.id, userId, await padronRecojo(ue.id), 'padron_recojo')
      } catch {
        // Se usa la lista guardada.
      }
      // La lista de estudiantes de la asistencia sirve para elegir al niño
      // cuando llega una persona nueva.
      const p = await padronCompleto(ue.id, userId)
      if (vivo) setEstudiantes(p.filas)
      if (vivo) setPorSubir(await cuantasPorSubir(ue.id, userId, 'recojos'))
      subir()
      verSolicitudes()
    })()
    const cada = setInterval(() => {
      subir()
      verSolicitudes()
    }, 10000)
    window.addEventListener('online', subir)
    return () => {
      vivo = false
      clearInterval(cada)
      window.removeEventListener('online', subir)
    }
  }, [ue.id, userId, subir, verSolicitudes])

  const alLeer = useCallback(
    async (texto) => {
      const token = tokenRecojoDeQR(texto)
      if (!token) throw new Error('No es un QR de recojo')
      let a = null
      if (navigator.onLine) {
        try {
          a = await recojoPorToken(ue.id, token)
          if (a) setFoto(await urlFoto(a.foto_path))
        } catch {
          a = null
        }
      }
      if (!a) {
        const fila = await buscarEnPadron(ue.id, userId, token, 'padron_recojo')
        if (fila)
          a = {
            adulto_id: fila.adulto_id,
            nombre: fila.nombre,
            ninos: ninosDeHoy(fila),
            sinSenal: true,
          }
        setFoto(null)
      }
      if (!a) {
        setAdulto({ noRegistrado: true })
        throw new Error('QR anulado o no registrado')
      }
      setAdulto(a)
      setCamara(false)
      return a.nombre
    },
    [ue.id, userId],
  )

  async function entregar(nino, { solicitudId = null } = {}) {
    await encolarMarca(
      ue.id,
      userId,
      {
        id: crypto.randomUUID(),
        estudiante_id: nino.estudiante_id,
        adulto_id: solicitudId ? null : adulto?.adulto_id,
        solicitud_id: solicitudId,
        hora_celular: new Date().toISOString(),
        tipo: 'normal',
        resultado: 'entregado',
      },
      'recojos',
    )
    toast(`Entregado: ${nino.nombre}`)
    setPorSubir((n) => n + 1)
    subir()
  }

  async function noCoincide() {
    // Se deja constancia por cada niño que esa persona venía a llevar.
    for (const n of adulto?.ninos ?? []) {
      await encolarMarca(
        ue.id,
        userId,
        {
          id: crypto.randomUUID(),
          estudiante_id: n.estudiante_id,
          adulto_id: adulto.adulto_id,
          hora_celular: new Date().toISOString(),
          tipo: 'normal',
          resultado: 'rechazado',
        },
        'recojos',
      )
    }
    toast('El niño se queda. Avisa a la dirección.', 'error')
    setAdulto(null)
    subir()
  }

  async function enviarSolicitud(e) {
    e.preventDefault()
    const f = new FormData(e.currentTarget)
    try {
      const archivo = f.get('foto')
      const foto_path = archivo?.size ? await subirFotoAdulto(ue.id, archivo) : null
      await pedirAprobacion(ue.id, {
        id: crypto.randomUUID(),
        estudiante_id: f.get('estudiante'),
        nombre: String(f.get('nombre')).trim(),
        parentesco: String(f.get('parentesco')).trim(),
        ci_ultimos4: ultimos4(f.get('ci')),
        foto_path,
      })
      toast('Se pidió la aprobación a la familia')
      setNueva(false)
      verSolicitudes()
    } catch (err) {
      toast(
        navigator.onLine
          ? err.message
          : 'Sin señal: la secretaría llama a la familia y anota la llamada.',
        'error',
      )
    }
  }

  const nombreDe = (id) => estudiantes.find((x) => x.estudiante_id === id)?.nombre ?? 'Estudiante'
  const ahora = new Date()
  return (
    <div className="space-y-4">
      <Card className="p-4 space-y-2">
        <Button size="lg" className="w-full" onClick={() => setCamara(true)}>
          📷 Pasar el QR del adulto
        </Button>
        <Button variant="secondary" className="w-full" onClick={() => setNueva(true)}>
          🙋 Persona nueva
        </Button>
      </Card>

      {adulto?.noRegistrado && (
        <div role="status" className="rounded-3xl p-5 text-white text-center bg-red-600">
          <p className="text-xl font-bold">QR anulado o no registrado</p>
          <p>No entregues. Usa «Persona nueva».</p>
        </div>
      )}
      {adulto && !adulto.noRegistrado && (
        <Card className="p-4 space-y-3">
          {adulto.alerta && (
            <div
              role="alert"
              className="rounded-2xl bg-red-600 text-white p-4 font-bold text-center"
            >
              ⛔ Esta persona tiene una restricción. No entregues y avisa a la dirección.
            </div>
          )}
          {foto ? (
            <img
              src={foto}
              alt={`Foto de ${adulto.nombre}`}
              className="w-full max-h-80 object-contain rounded-2xl"
            />
          ) : (
            <p className="text-sm text-amber-700">
              {adulto.sinSenal ? 'Sin señal: no hay foto. ' : 'Sin foto registrada. '}Pide el carnet
              de identidad.
            </p>
          )}
          <p className="text-2xl font-bold">{adulto.nombre}</p>
          {adulto.ci_ultimos4 && <p className="text-sm">CI termina en {adulto.ci_ultimos4}</p>}
          <p className="text-sm text-slate-600">Puede llevar hoy:</p>
          {!adulto.ninos?.length && (
            <p className="text-sm text-danger">A nadie hoy. No entregues.</p>
          )}
          {adulto.ninos?.map((n) => (
            <Button
              key={n.estudiante_id}
              size="lg"
              className="w-full justify-between"
              disabled={adulto.alerta || n.restringido}
              onClick={() => entregar(n)}
            >
              <span>{n.nombre}</span>
              <span className="text-sm">{n.parentesco} · Entregar</span>
            </Button>
          ))}
          <div className="flex gap-2">
            <Button variant="danger" onClick={noCoincide}>
              No coincide
            </Button>
            <Button variant="secondary" onClick={() => setAdulto(null)}>
              Listo
            </Button>
          </div>
        </Card>
      )}

      {nueva && (
        <Card className="p-4">
          <form className="space-y-3" onSubmit={enviarSolicitud}>
            <p className="font-semibold">
              Persona nueva: se pide la aprobación del padre o la madre
            </p>
            <label htmlFor="nueva-est" className="block text-sm font-medium">
              ¿A quién viene a recoger?
            </label>
            <select
              id="nueva-est"
              name="estudiante"
              required
              className="w-full rounded-xl border border-border px-3.5 py-2.5 text-sm"
            >
              {[...estudiantes]
                .sort((a, b) => a.nombre.localeCompare(b.nombre, 'es'))
                .map((e) => (
                  <option key={e.estudiante_id} value={e.estudiante_id}>
                    {e.nombre} · {e.curso}
                  </option>
                ))}
            </select>
            <Input name="nombre" label="Nombre del adulto" required minLength={2} />
            <Input name="parentesco" label="Parentesco (tío, vecina…)" required minLength={2} />
            <Input
              name="ci"
              label="Carnet de identidad (se guardan sólo los 4 últimos)"
              inputMode="numeric"
            />
            <div>
              <label htmlFor="nueva-foto" className="block text-sm font-medium mb-1.5">
                Foto del adulto (con su permiso)
              </label>
              <input id="nueva-foto" name="foto" type="file" accept="image/*" capture="user" />
            </div>
            <div className="flex gap-2">
              <Button type="submit">Pedir aprobación</Button>
              <Button type="button" variant="secondary" onClick={() => setNueva(false)}>
                Cancelar
              </Button>
            </div>
          </form>
        </Card>
      )}

      {esperando.length > 0 && (
        <Card className="p-4">
          <h3 className="font-semibold mb-2">Esperando aprobación</h3>
          <ul className="divide-y divide-border text-sm">
            {esperando.map((s) => {
              const espera = esperaDe(s, ahora)
              return (
                <li key={s.id} className="py-2 space-y-1">
                  <p>
                    {nombreDe(s.estudiante_id)} · lo busca {s.nombre} ({s.parentesco}) ·{' '}
                    {espera.minutos} min
                  </p>
                  {s.respuesta === 'pendiente' && espera.llamar && (
                    <p className="text-amber-700">
                      Pasaron 15 minutos: que la secretaría llame a la familia.
                    </p>
                  )}
                  {s.respuesta === 'aprobada' && (
                    <Button
                      size="sm"
                      onClick={() =>
                        entregar(
                          { estudiante_id: s.estudiante_id, nombre: nombreDe(s.estudiante_id) },
                          { solicitudId: s.id },
                        )
                      }
                    >
                      ✓ Aprobado · Entregar
                    </Button>
                  )}
                  {s.respuesta === 'rechazada' && (
                    <p className="text-danger">Rechazado: el niño se queda con el regente.</p>
                  )}
                </li>
              )
            })}
          </ul>
        </Card>
      )}

      <p className="text-sm text-slate-600 text-center">
        {porSubir > 0 ? `⏳ ${porSubir} entregas por subir` : '✓ Todo subido'} ·{' '}
        {enBolivia(ahora).fecha}
      </p>
      {apartadas.length > 0 && (
        <p className="text-sm text-danger text-center">
          {apartadas.length} entregas no fueron aceptadas por el sistema. Avisa a la dirección.
        </p>
      )}
      {camara && (
        <CameraQR titulo="Salida: QR del adulto" onScan={alLeer} onClose={() => setCamara(false)} />
      )}
    </div>
  )
}
