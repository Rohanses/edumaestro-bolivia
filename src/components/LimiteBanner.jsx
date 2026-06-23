import Card from './ui/Card.jsx'

export default function LimiteBanner({ usados = 0, limite = 3 }) {
  const pct = Math.min(100, (usados / limite) * 100)
  return (
    <Card className="p-4">
      <div className="flex items-center justify-between mb-2">
        <p className="text-sm font-medium text-slate-700">
          {usados} de {limite} PDCs gratuitos usados este mes
        </p>
        <span
          className={`text-xs font-semibold ${usados >= limite ? 'text-danger' : 'text-primary'}`}
        >
          {usados >= limite ? 'Límite alcanzado' : `${limite - usados} disponibles`}
        </span>
      </div>
      <div className="h-2 w-full rounded-full bg-slate-200">
        <div
          className={`h-2 rounded-full transition-all ${usados >= limite ? 'bg-danger' : 'bg-primary'}`}
          style={{ width: `${pct}%` }}
        />
      </div>
    </Card>
  )
}
