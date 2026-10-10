import { useState } from 'react'
import Card from '../components/ui/Card.jsx'
import Badge from '../components/ui/Badge.jsx'
import Input from '../components/ui/Input.jsx'
import { useToast } from '../components/ui/Toast.jsx'
import { formatoTamano } from '../constants/biblioteca.js'
import { fetchDocumentos, urlDocumento, registrarDescarga } from '../lib/bibliotecaQueries.js'
import { useCarga } from '../hooks/useCarga.js'
import { useCategoriasBiblioteca } from '../hooks/useCategoriasBiblioteca.js'
import FichasGeneradas from '../components/FichasGeneradas.jsx'
import { traducirError } from '../lib/traducirError.js'

/**
 * Biblioteca del maestro: formatos y documentos listos para descargar y
 * rellenar (evaluaciones, cuadernos pedagógicos, certificados…). La descarga
 * es libre para toda cuenta registrada; los créditos sólo aplican a los PDC.
 */
export default function Biblioteca() {
  const { toast } = useToast()
  const { categorias, etiqueta: etiquetaCategoria, emoji: emojiCategoria } =
    useCategoriasBiblioteca()
  const [categoria, setCategoria] = useState('')
  const [buscar, setBuscar] = useState('')
  // La consulta activa (lo que realmente se pide a la BD) vive aparte del input:
  // el texto se busca al enviar el formulario, no en cada tecla. `v` fuerza la
  // recarga cuando se repite la misma búsqueda.
  const [consulta, setConsulta] = useState({ cat: '', q: '', v: 0 })
  const { data: filas, error } = useCarga(`bib:${consulta.cat}|${consulta.q}|${consulta.v}`, () =>
    fetchDocumentos({ categoria: consulta.cat, buscar: consulta.q }),
  )

  const elegirCategoria = (id) => {
    const nueva = id === categoria ? '' : id
    setCategoria(nueva)
    setConsulta((c) => ({ ...c, cat: nueva, v: c.v + 1 }))
  }

  const enviarBusqueda = (e) => {
    e.preventDefault()
    setConsulta((c) => ({ ...c, q: buscar, v: c.v + 1 }))
  }

  const descargar = (doc) => {
    try {
      const a = document.createElement('a')
      a.href = urlDocumento(doc.archivo_path)
      a.download = doc.archivo_nombre
      a.target = '_blank'
      a.rel = 'noopener'
      document.body.appendChild(a)
      a.click()
      a.remove()
      registrarDescarga(doc.id)
    } catch (err) {
      toast(traducirError(err), 'error')
    }
  }

  return (
    <div className="space-y-4">
      <div>
        <h1 className="text-xl font-bold text-slate-800">Biblioteca del maestro</h1>
        <p className="text-sm text-slate-500">
          Formatos y documentos listos para descargar y rellenar. Descarga libre para tu cuenta.
        </p>
      </div>

      {/* Fichas que se arman al vuelo con los datos del maestro. Van arriba
          porque son las únicas que están siempre disponibles: el resto de la
          biblioteca depende de que alguien haya subido el archivo. */}
      <FichasGeneradas />

      {/* Categorías */}
      <div className="flex gap-1.5 overflow-x-auto pb-1">
        {categorias.map((c) => (
          <button
            key={c.id}
            type="button"
            onClick={() => elegirCategoria(c.id)}
            className={`shrink-0 rounded-full px-3 py-1.5 text-xs font-medium transition-colors ${
              categoria === c.id
                ? 'bg-primary text-white shadow-sm'
                : 'bg-surface text-slate-600 hover:text-slate-800'
            }`}
          >
            {c.emoji} {c.etiqueta}
          </button>
        ))}
      </div>

      {/* Buscador */}
      <form onSubmit={enviarBusqueda} className="flex gap-2">
        <Input
          name="buscar"
          value={buscar}
          onChange={(e) => setBuscar(e.target.value)}
          placeholder="Buscar un formato…"
          className="flex-1"
        />
        <button
          type="submit"
          className="rounded-xl bg-primary px-4 text-sm font-medium text-white hover:bg-primary-dark"
        >
          Buscar
        </button>
      </form>

      {/* Lista */}
      {error ? (
        <Card className="p-4 text-sm text-danger">
          No se pudo cargar la biblioteca: {error.message}
        </Card>
      ) : !filas ? (
        <Card className="p-4 text-sm text-slate-500">Cargando documentos…</Card>
      ) : filas.length === 0 ? (
        <Card className="p-8 text-center space-y-1">
          <p className="text-2xl">📚</p>
          <p className="text-sm font-medium text-slate-600">Aún no hay documentos aquí.</p>
          <p className="text-xs text-slate-400">
            {categoria || buscar
              ? 'Prueba con otra categoría o búsqueda.'
              : 'Pronto encontrarás formatos listos para usar.'}
          </p>
        </Card>
      ) : (
        <>
          <p className="text-xs text-slate-500">
            {filas.length} documento{filas.length === 1 ? '' : 's'}
          </p>
          {filas.map((d) => (
            <Card key={d.id} className="p-4 flex items-start justify-between gap-3">
              <div className="min-w-0">
                <div className="flex flex-wrap items-center gap-1.5">
                  <Badge variant="blue">
                    {emojiCategoria(d.categoria)} {etiquetaCategoria(d.categoria)}
                  </Badge>
                  <span className="text-[10px] font-semibold uppercase text-slate-400">
                    {d.tipo} · {formatoTamano(d.tamano_bytes)}
                  </span>
                </div>
                <p className="mt-1 text-sm font-semibold text-slate-800">{d.titulo}</p>
                {d.descripcion && (
                  <p className="text-xs text-slate-500 line-clamp-2">{d.descripcion}</p>
                )}
                <p className="mt-0.5 text-[11px] text-slate-400">
                  ⬇ {d.descargas} descarga{d.descargas === 1 ? '' : 's'}
                </p>
              </div>
              <button
                type="button"
                onClick={() => descargar(d)}
                className="shrink-0 rounded-xl bg-primary px-3.5 py-2 text-sm font-medium text-white hover:bg-primary-dark"
              >
                Descargar
              </button>
            </Card>
          ))}
        </>
      )}
    </div>
  )
}
