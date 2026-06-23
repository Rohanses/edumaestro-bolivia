import { MATERIALES_LABEL, COSTOS_LABEL, MESES_NOMBRE } from '../constants/enfoques.js'

function Item({ icon, children }) {
  return (
    <div className="flex items-center gap-1.5 text-xs text-slate-600">
      <span className="text-sm leading-none">{icon}</span>
      <span>{children}</span>
    </div>
  )
}

/**
 * Tarjeta con los indicadores visuales de una secuencia:
 * duración, materiales, costo, si sale del aula, mes sugerido.
 */
export default function IndicadoresSecuencia({ secuencia, compacto = false }) {
  const items = [
    { icon: '⏱️', texto: `${secuencia.duracion_periodos} períodos` },
    {
      icon: '📦',
      texto: MATERIALES_LABEL[secuencia.materiales_nivel] ?? secuencia.materiales_nivel,
    },
    { icon: '💰', texto: COSTOS_LABEL[secuencia.costo_aprox] ?? secuencia.costo_aprox },
  ]
  if (secuencia.requiere_salir_aula) items.push({ icon: '🏞️', texto: 'Sale del aula' })
  if (secuencia.estacion_mes_sugerido)
    items.push({ icon: '📅', texto: `Ideal en ${MESES_NOMBRE[secuencia.estacion_mes_sugerido]}` })

  return (
    <div className={`grid gap-1.5 ${compacto ? 'grid-cols-2' : 'grid-cols-1 sm:grid-cols-2'}`}>
      {items.map((it, i) => (
        <Item key={i} icon={it.icon}>
          {it.texto}
        </Item>
      ))}
    </div>
  )
}
