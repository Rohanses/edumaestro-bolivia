import { useState } from 'react'
import { siEsVersionVieja } from '../lib/recargaPorVersion.js'
import Card from './ui/Card.jsx'
import Badge from './ui/Badge.jsx'
import Button from './ui/Button.jsx'
import Select from './ui/Select.jsx'
import { useAuth } from '../hooks/useAuth.js'
import { useToast } from './ui/Toast.jsx'
import { track } from '../lib/analytics.js'
import { traducirError } from '../lib/traducirError.js'

/**
 * Fichas que la app ARMA con los datos del maestro, dentro de la Biblioteca.
 *
 * POR QUÉ AQUÍ Y NO EN «Materiales del PDC». La ficha de diagnóstico es de
 * inicio de gestión y no sale de ningún plan: se organiza por ámbitos de
 * desarrollo, no por los campos del currículo. Pedirle al maestro que primero
 * arme un PDC para poder imprimirla sería ponerle un peaje absurdo.
 *
 * Y POR QUÉ NO ES UN ARCHIVO SUBIDO. El resto de la Biblioteca son documentos
 * que alguien subió a Storage; estos se generan en el momento y salen con el
 * nombre de la maestra y su unidad educativa ya impresos. Un PDF fijo obligaría
 * a rellenar eso a mano en cada copia.
 */
const FICHAS = [
  {
    clave: 'diagnostico-inicial',
    emoji: '🧸',
    titulo: 'Ficha de evaluación diagnóstica · Inicial',
    descripcion:
      'Una página para el inicio de clases, con los ocho ámbitos del desarrollo y la valoración ' +
      'cualitativa (Logrado · En proceso · Requiere apoyo). Lista para imprimir y llenar observando.',
    nota: 'Evaluación cualitativa, sin calificar ni comparar (RM N° 0190/2024).',
    opciones: { etiqueta: 'Año de escolaridad', valores: ['1.er', '2.do'] },
    async descargar({ opcion, profile }) {
      const { descargarFichaDiagnostico } = await import('../lib/fichaDiagnosticoInicial.js')
      await descargarFichaDiagnostico({
        grado: opcion,
        maestro: profile?.nombre_completo ?? '',
        unidad_educativa: profile?.unidad_educativa ?? '',
      })
    },
  },
]

export default function FichasGeneradas() {
  const { profile } = useAuth()
  const { toast } = useToast()
  const [opciones, setOpciones] = useState({})
  const [generando, setGenerando] = useState(null)

  const descargar = async (ficha) => {
    if (generando) return
    setGenerando(ficha.clave)
    try {
      await ficha.descargar({
        opcion: opciones[ficha.clave] ?? ficha.opciones?.valores?.[0],
        profile,
      })
      track('ficha_descargada', { ficha: ficha.clave })
      toast('⬇️ Descargando tu ficha en PDF', 'info')
    } catch (e) {
      // El mismo error silencioso que tuvo la descarga de CEA: aquí se ve.
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, 'info') })) return
      toast(`No se pudo generar la ficha: ${traducirError(e)}`, 'error')
      track('ficha_error', { ficha: ficha.clave, mensaje: String(e?.message ?? e).slice(0, 120) })
    } finally {
      setGenerando(null)
    }
  }

  return (
    <section className="space-y-2">
      <div>
        <h2 className="text-sm font-semibold text-slate-700">✨ Fichas listas, con tus datos</h2>
        <p className="text-xs text-slate-500">
          Se arman en el momento con tu nombre y tu unidad educativa. No cuestan créditos.
        </p>
      </div>

      {FICHAS.map((f) => (
        <Card key={f.clave} className="p-4">
          <div className="flex items-start gap-3">
            <span className="text-3xl" aria-hidden="true">
              {f.emoji}
            </span>
            <div className="min-w-0 flex-1">
              <div className="flex flex-wrap items-center gap-2">
                <h3 className="text-sm font-semibold text-slate-800">{f.titulo}</h3>
                <Badge variant="green">PDF</Badge>
              </div>
              <p className="mt-1 text-sm text-slate-600">{f.descripcion}</p>
              {f.nota && <p className="mt-1 text-[11px] text-slate-500">{f.nota}</p>}

              <div className="mt-3 flex flex-wrap items-end gap-2">
                {f.opciones && (
                  <Select
                    label={f.opciones.etiqueta}
                    name={`op-${f.clave}`}
                    value={opciones[f.clave] ?? f.opciones.valores[0]}
                    onChange={(e) => setOpciones((o) => ({ ...o, [f.clave]: e.target.value }))}
                    className="w-40"
                  >
                    {f.opciones.valores.map((v) => (
                      <option key={v} value={v}>
                        {v} año
                      </option>
                    ))}
                  </Select>
                )}
                <Button onClick={() => descargar(f)} loading={generando === f.clave}>
                  Descargar ficha
                </Button>
              </div>
            </div>
          </div>
        </Card>
      ))}
    </section>
  )
}
