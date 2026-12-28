import { Link } from 'react-router-dom'
import Card from '../components/ui/Card.jsx'
import { EJEMPLOS } from '../lib/peru/sesionPeru.js'
import { situacionesPara } from '../lib/peru/contextoAndino.js'
import {
  COBRO_ACTIVO,
  FECHAS_2027,
  PLANES,
  PRECIOS_CONFIRMADOS,
  SESIONES_GRATIS,
  enlaceDePago,
  soles,
} from '../lib/peru/oferta.js'

/**
 * Página de inicio para docentes del Perú (pieza 7 del plan, 27-12-2026), en
 * soles y con ejemplos peruanos. Por ahora es una VISTA PREVIA para el
 * administrador: va detrás de RutaPeru y no está en el menú ni en Google.
 * Cuando se abra la prueba, esta misma página pasa a ser pública.
 */

const VENTAJAS = [
  [
    '📝',
    'Sesión completa en Word',
    'Datos informativos, propósitos, enfoque transversal, momentos y reflexión, lista para editar e imprimir.',
  ],
  [
    '🎯',
    'Alineada al CNEB',
    'Competencias, capacidades y desempeños de Primaria en Comunicación y Matemática.',
  ],
  [
    '✅',
    'Criterios y lista de cotejo',
    'Propone los criterios y la evidencia desde el desempeño, y arma la lista de cotejo por ti.',
  ],
  [
    '🏔️',
    'Con el contexto del sur andino',
    'Situaciones de Puno y Cusco: la feria, los tejidos, la Candelaria, el Inti Raymi.',
  ],
  [
    '🗣️',
    'Apoyo en quechua y aymara',
    'Saludos, consignas y palabras clave para tu sesión de Educación Intercultural Bilingüe.',
  ],
]

export default function PeruInicio() {
  const nSituaciones = situacionesPara().length
  return (
    <div className="mx-auto max-w-3xl space-y-5">
      {(!COBRO_ACTIVO || !PRECIOS_CONFIRMADOS) && (
        <p className="rounded-xl bg-amber-50 px-3 py-2 text-sm text-amber-800">
          Vista previa sólo para el administrador. Los precios son la sugerencia del plan y el cobro
          no está activo.
        </p>
      )}

      <Card className="space-y-3 p-5 text-center">
        <p className="text-sm font-semibold text-primary">🇵🇪 Para docentes de Primaria del Perú</p>
        <h1 className="text-2xl font-bold text-slate-800">
          Tu sesión de aprendizaje lista en minutos, con el CNEB
        </h1>
        <p className="text-slate-600">
          Comunicación y Matemática de 1.º a 6.º grado de Primaria. Con situaciones de tu región y
          apoyo en quechua y aymara.
        </p>
        <p className="text-sm text-slate-500">
          Lista para el año escolar 2027: semana de gestión del {FECHAS_2027.gestion}, clases desde
          el {FECHAS_2027.inicioClases}.
        </p>
        <Link
          to="/peru/sesion"
          className="inline-block rounded-2xl bg-primary px-6 py-3 font-semibold text-white"
        >
          Crear mi primera sesión gratis
        </Link>
        <p className="text-xs text-slate-500">{SESIONES_GRATIS} sesiones gratis, sin tarjeta.</p>
      </Card>

      <div className="grid gap-3 sm:grid-cols-2">
        {VENTAJAS.map(([icono, titulo, texto]) => (
          <Card key={titulo} className="space-y-1 p-4">
            <p className="font-semibold text-slate-800">
              <span aria-hidden="true">{icono}</span> {titulo}
            </p>
            <p className="text-sm text-slate-600">{texto}</p>
          </Card>
        ))}
      </div>

      <Card className="space-y-2 p-4">
        <h2 className="text-base font-bold text-slate-800">Sesiones de ejemplo</h2>
        <ul className="space-y-1 text-sm text-slate-700">
          {EJEMPLOS.map((e) => (
            <li key={e.id}>
              <strong>«{e.sesion.titulo}»</strong> · {e.etiqueta}
            </li>
          ))}
        </ul>
        <p className="text-xs text-slate-500">
          Y {nSituaciones} situaciones de Puno y Cusco para empezar la tuya.
        </p>
      </Card>

      <div className="grid gap-3 sm:grid-cols-2">
        {PLANES.map((p) => (
          <Card
            key={p.id}
            className={`space-y-1 p-5 text-center ${p.destacado ? 'ring-2 ring-primary' : ''}`}
          >
            <p className="text-sm font-semibold text-slate-600">{p.nombre}</p>
            <p className="text-3xl font-bold text-slate-800">{soles(p.precio)}</p>
            <p className="text-sm text-slate-500">por {p.periodo}</p>
            <p className="text-sm text-slate-700">{p.nota}</p>
            {enlaceDePago(p.id) ? (
              <a
                href={enlaceDePago(p.id)}
                target="_blank"
                rel="noopener noreferrer"
                className="mt-2 block w-full rounded-xl bg-primary px-4 py-2 text-sm font-semibold text-white"
              >
                Elegir
              </a>
            ) : (
              <button
                type="button"
                disabled
                className="mt-2 w-full rounded-xl bg-primary px-4 py-2 text-sm font-semibold text-white disabled:opacity-50"
              >
                Pronto
              </button>
            )}
          </Card>
        ))}
      </div>
      <p className="text-center text-xs text-slate-500">
        {COBRO_ACTIVO
          ? 'Pagas con Yape, PagoEfectivo o tarjeta. Precios en soles, IGV incluido.'
          : 'Por confirmar: medios de pago (Hotmart: Yape, PagoEfectivo, tarjeta) e IGV.'}
      </p>
    </div>
  )
}
