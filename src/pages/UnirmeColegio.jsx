import { useState } from 'react'
import { Link, useSearchParams } from 'react-router-dom'
import Button from '../components/ui/Button.jsx'
import Card from '../components/ui/Card.jsx'
import Input from '../components/ui/Input.jsx'
import { unirmeAlColegio } from '../lib/direccion/consultas.js'
import { codigoLegible, nombreRol, normalizarCodigo } from '../lib/direccion/personal.js'

/**
 * «Unirme a mi colegio» (datos por colegio, paso 3, 30-12-2026): el docente
 * o el personal escribe el código que le mandó la dirección (o llega con
 * /unirme?codigo=…) y queda como miembro de esa unidad educativa.
 */
export default function UnirmeColegio() {
  const [params] = useSearchParams()
  const [codigo, setCodigo] = useState(() => codigoLegible(params.get('codigo') ?? ''))
  const [estado, setEstado] = useState({ cargando: false, error: '', listo: null })

  async function unirme(e) {
    e.preventDefault()
    setEstado({ cargando: true, error: '', listo: null })
    try {
      const r = await unirmeAlColegio(normalizarCodigo(codigo))
      setEstado({ cargando: false, error: '', listo: r })
    } catch (err) {
      setEstado({ cargando: false, error: err.message, listo: null })
    }
  }

  return (
    <div className="max-w-md mx-auto p-4">
      <Card className="p-5 space-y-4">
        {estado.listo ? (
          <>
            <h1 className="text-lg font-bold">¡Listo! Ya eres parte de {estado.listo.nombre}</h1>
            <p className="text-sm text-slate-600">
              Entraste como {nombreRol(estado.listo.rol).toLowerCase()}. Lo que ves del colegio lo
              decide la dirección.
            </p>
            <Link to="/direccion" className="block">
              <Button className="w-full">Ir a mi colegio</Button>
            </Link>
          </>
        ) : (
          <>
            <h1 className="text-lg font-bold">Unirme a mi colegio</h1>
            <p className="text-sm text-slate-600">
              Escribe el código que te mandó la dirección de tu unidad educativa.
            </p>
            <form onSubmit={unirme} className="space-y-3">
              <Input
                name="codigo"
                label="Código"
                value={codigo}
                onChange={(e) => setCodigo(e.target.value)}
                autoComplete="off"
                autoCapitalize="characters"
                placeholder="ABCD-EFGH"
                error={estado.error || undefined}
                required
              />
              <Button
                type="submit"
                className="w-full"
                disabled={estado.cargando || normalizarCodigo(codigo).length !== 8}
              >
                {estado.cargando ? 'Uniéndome…' : 'Unirme'}
              </Button>
            </form>
          </>
        )}
      </Card>
    </div>
  )
}
