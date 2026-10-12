import { useState } from 'react'
import { siEsVersionVieja } from '../lib/recargaPorVersion.js'
import { nombreDelNumero, rotuloPeriodo } from '../lib/ceaSemestral.js'
import Card from './ui/Card.jsx'
import Badge from './ui/Badge.jsx'
import Button from './ui/Button.jsx'
import { useToast } from './ui/Toast.jsx'
import { traducirError } from '../lib/traducirError.js'

const COLOR_NIVEL = {
  Inicial: 'amber',
  Primaria: 'green',
  Secundaria: 'blue',
  Modular: 'purple',
  Especial: 'teal',
}

export default function PDCCard({ pdc, onDownload }) {
  const [descargando, setDescargando] = useState(false)
  const { toast } = useToast()

  const onClickDescargar = async () => {
    if (descargando) return
    setDescargando(true)
    try {
      await onDownload?.(pdc)
    } catch (e) {
      // Sin esto el fallo se tragaba entero: el spinner se apagaba y no bajaba
      // nada, que es indistinguible de una descarga que sí ocurrió.
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, 'info') })) return
      toast(`No se pudo descargar: ${traducirError(e)}`, 'error')
    } finally {
      setDescargando(false)
    }
  }

  const fecha = pdc.created_at
    ? new Date(pdc.created_at).toLocaleDateString('es-BO', {
        day: '2-digit',
        month: 'short',
        year: 'numeric',
      })
    : ''

  return (
    <Card className="lift p-4 flex flex-col gap-3">
      <div className="flex items-start justify-between gap-2">
        <div className="min-w-0">
          <h3 className="font-semibold text-slate-900 truncate">{pdc.area}</h3>
          <p className="text-sm text-slate-500">
            {pdc.grado} · {rotuloPeriodo(pdc)} · {nombreDelNumero(pdc)}
          </p>
        </div>
        <Badge variant={COLOR_NIVEL[pdc.nivel] ?? 'gray'}>{pdc.nivel}</Badge>
      </div>
      <div className="flex items-center justify-between mt-auto">
        <span className="text-xs text-slate-400">{fecha}</span>
        <Button variant="secondary" size="sm" loading={descargando} onClick={onClickDescargar}>
          <svg
            className="h-4 w-4"
            fill="none"
            viewBox="0 0 24 24"
            stroke="currentColor"
            strokeWidth={2}
          >
            <path
              strokeLinecap="round"
              strokeLinejoin="round"
              d="M3 16.5v2.25A2.25 2.25 0 0 0 5.25 21h13.5A2.25 2.25 0 0 0 21 18.75V16.5M16.5 12 12 16.5m0 0L7.5 12m4.5 4.5V3"
            />
          </svg>
          .docx
        </Button>
      </div>
    </Card>
  )
}
