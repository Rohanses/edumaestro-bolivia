import { useCallback, useEffect, useRef, useState } from 'react'
import Button from '../ui/Button.jsx'
import Card from '../ui/Card.jsx'
import CameraQR from '../CameraQR.jsx'
import { bajarPadron, enviarMarcas } from '../../lib/direccion/consultas.js'
import {
  buscarEnPadron,
  cuantasPorSubir,
  encolarMarca,
  guardarPadron,
  marcasLocales,
  padronCompleto,
  subirPendientes,
} from '../../lib/direccion/cola.js'
import { esRepetida, estadoDeEntrada, tokenDeQR } from '../../lib/direccion/reglas.js'

const COLORES = {
  presente: 'bg-green-600',
  atraso: 'bg-amber-500',
  error: 'bg-red-600',
  repetida: 'bg-slate-500',
}

// Un sonido distinto por resultado: el portero mira al estudiante, no la pantalla.
function sonar(tipo) {
  try {
    const ctx = new (window.AudioContext || window.webkitAudioContext)()
    const nota = { presente: [880], atraso: [660, 520], error: [220, 180, 220], repetida: [440] }[
      tipo
    ] ?? [440]
    nota.forEach((f, i) => {
      const o = ctx.createOscillator()
      const g = ctx.createGain()
      o.frequency.value = f
      o.connect(g)
      g.connect(ctx.destination)
      g.gain.setValueAtTime(0.2, ctx.currentTime + i * 0.15)
      o.start(ctx.currentTime + i * 0.15)
      o.stop(ctx.currentTime + i * 0.15 + 0.12)
    })
    setTimeout(() => ctx.close(), 1000)
  } catch {
    // Sin audio no pasa nada: el color basta.
  }
}

/**
 * La pantalla de la puerta: QR o búsqueda por nombre, sin esperar a la señal.
 * Cada marca se guarda primero en el celular (cola.js) y sube cuando hay
 * internet. El portero ve sólo el nombre y curso de quien acaba de marcar.
 */
export default function Puerta({ ue, userId, turnos }) {
  const [padron, setPadron] = useState({ filas: [], bajado: null })
  const [porSubir, setPorSubir] = useState(0)
  const [resultado, setResultado] = useState(null)
  const [camara, setCamara] = useState(false)
  const [buscar, setBuscar] = useState('')
  const [aviso, setAviso] = useState('')
  const subiendo = useRef(false)

  // El padrón ya trae la hora de entrada del turno de cada estudiante: así el
  // portero, que no lee la configuración, también ve los atrasos.
  const turnoDe = useCallback((fila) => (fila?.hora_entrada ? fila : turnos[0]), [turnos])

  const subir = useCallback(async () => {
    if (subiendo.current || !navigator.onLine) return
    subiendo.current = true
    const r = await subirPendientes(ue.id, userId, (lote) => enviarMarcas(ue.id, lote))
    subiendo.current = false
    setPorSubir(await cuantasPorSubir(ue.id, userId))
    if (r.error) setAviso(`No se pudo subir: ${r.error}. Se reintenta solo.`)
    else setAviso('')
  }, [ue.id, userId])

  useEffect(() => {
    let vivo = true
    ;(async () => {
      try {
        if (navigator.onLine) await guardarPadron(ue.id, userId, await bajarPadron(ue.id))
      } catch (e) {
        setAviso(`No se pudo actualizar la lista (${e.message}). Se usa la guardada.`)
      }
      const p = await padronCompleto(ue.id, userId)
      if (vivo) setPadron(p)
      if (vivo) setPorSubir(await cuantasPorSubir(ue.id, userId))
      subir()
    })()
    const cada = setInterval(subir, 30000)
    window.addEventListener('online', subir)
    return () => {
      vivo = false
      clearInterval(cada)
      window.removeEventListener('online', subir)
    }
  }, [ue.id, userId, subir])

  const marcar = useCallback(
    async (fila, metodo) => {
      const ahora = new Date().toISOString()
      if (esRepetida(await marcasLocales(ue.id, userId), fila.estudiante_id, ahora)) {
        sonar('repetida')
        setResultado({ tipo: 'repetida', titulo: fila.nombre, detalle: 'Ya marcó hace un momento' })
        return `${fila.nombre}: ya marcó`
      }
      await encolarMarca(ue.id, userId, {
        id: crypto.randomUUID(),
        estudiante_id: fila.estudiante_id,
        tipo: 'entrada',
        metodo,
        hora_celular: ahora,
      })
      const { estado, minutos } = estadoDeEntrada(ahora, turnoDe(fila))
      sonar(estado)
      setResultado({
        tipo: estado,
        titulo: fila.nombre,
        detalle:
          estado === 'atraso'
            ? `Atraso de ${minutos} min · ${fila.curso}`
            : `Presente · ${fila.curso}`,
      })
      setPorSubir((n) => n + 1)
      subir()
      return `${fila.nombre}: ${estado}`
    },
    [ue.id, userId, turnoDe, subir],
  )

  const alLeer = useCallback(
    async (texto) => {
      const token = tokenDeQR(texto)
      const fila = token ? await buscarEnPadron(ue.id, userId, token) : null
      if (!fila) {
        sonar('error')
        setResultado({
          tipo: 'error',
          titulo: 'Tarjeta desactivada o no registrada',
          detalle: 'Que pase por secretaría',
        })
        throw new Error('Tarjeta desactivada o no registrada')
      }
      return marcar(fila, 'qr')
    },
    [ue.id, userId, marcar],
  )

  const q = buscar.trim().toLowerCase()
  const coincidencias =
    q.length >= 2 ? padron.filas.filter((f) => f.nombre.toLowerCase().includes(q)).slice(0, 8) : []

  return (
    <div className="space-y-4">
      {resultado && (
        <div
          role="status"
          className={`rounded-3xl p-6 text-white text-center ${COLORES[resultado.tipo]}`}
        >
          <p className="text-2xl font-bold">{resultado.titulo}</p>
          <p className="text-lg mt-1">{resultado.detalle}</p>
        </div>
      )}
      <Card className="p-4 space-y-3">
        <Button size="lg" className="w-full" onClick={() => setCamara(true)}>
          📷 Pasar el QR
        </Button>
        <label className="block text-sm font-medium text-slate-700" htmlFor="buscar-puerta">
          ¿No trae su carnet? Búscalo por nombre
        </label>
        <input
          id="buscar-puerta"
          value={buscar}
          onChange={(e) => setBuscar(e.target.value)}
          placeholder="Escribe al menos 2 letras"
          className="w-full rounded-xl border border-border bg-card/70 px-3.5 py-2.5 text-sm"
        />
        {coincidencias.map((f) => (
          <Button
            key={f.token}
            variant="secondary"
            className="w-full justify-between"
            onClick={() => {
              marcar(f, 'manual')
              setBuscar('')
            }}
          >
            <span>{f.nombre}</span>
            <span className="text-xs text-slate-500">{f.curso}</span>
          </Button>
        ))}
      </Card>
      <p className="text-sm text-slate-600 text-center">
        {porSubir > 0 ? `⏳ ${porSubir} marcas por subir` : '✓ Todo subido'} · {padron.filas.length}{' '}
        tarjetas en este celular
        {padron.bajado && ` · lista del ${new Date(padron.bajado).toLocaleString('es-BO')}`}
      </p>
      {aviso && <p className="text-sm text-amber-700 text-center">{aviso}</p>}
      {camara && (
        <CameraQR
          titulo="Puerta: pasar el QR"
          onScan={alLeer}
          onClose={() => setCamara(false)}
          repetirTras={REPETIR}
        />
      )}
    </div>
  )
}

const REPETIR = 2 * 60 * 1000
