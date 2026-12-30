import { useState } from 'react'
import Card from '../components/ui/Card.jsx'
import Input from '../components/ui/Input.jsx'
import { useToast } from '../components/ui/Toast.jsx'
import { formatoTamano } from '../constants/biblioteca.js'
import { fetchDocumentos, urlDocumento, registrarDescarga } from '../lib/bibliotecaQueries.js'
import { useCarga } from '../hooks/useCarga.js'
import { useCategoriasBiblioteca } from '../hooks/useCategoriasBiblioteca.js'
import FichasGeneradas from '../components/FichasGeneradas.jsx'
import { CabeceraAzul, Icono } from '../components/DisenoH.jsx'
import { ICONOS } from '../components/iconosH.jsx'
import { traducirError } from '../lib/traducirError.js'

/**
 * Biblioteca del maestro: formatos y documentos listos para descargar y
 * rellenar (evaluaciones, cuadernos pedagógicos, certificados…). La descarga
 * es libre para toda cuenta registrada; los créditos sólo aplican a los PDC.
 */
export default function Biblioteca() {
  const { toast } = useToast()
  const {
    categorias,
    etiqueta: etiquetaCategoria,
    emoji: emojiCategoria,
  } = useCategoriasBiblioteca()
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
    <div className="chat-buho -mx-4 -mt-6 min-h-[calc(100vh-3rem)] space-y-5 px-4 pb-8 pt-4 md:mx-0 md:mt-0 md:rounded-3xl md:px-6">
      <CabeceraAzul
        buho
        titulo="Biblioteca del maestro"
        subtitulo="Formatos y documentos listos para descargar y rellenar, gratis para tu cuenta."
      />

      {/* Categorías y buscador, flotando sobre la cabecera como en el Inicio. */}
      <Card className="relative space-y-3 p-4">
        <div className="flex gap-1.5 overflow-x-auto pb-1">
          {categorias.map((c) => (
            <button
              key={c.id}
              type="button"
              onClick={() => elegirCategoria(c.id)}
              className={`shrink-0 rounded-full px-3.5 py-1.5 text-xs font-semibold transition-colors ${
                categoria === c.id
                  ? 'bg-primary text-white shadow-sm'
                  : 'bg-surface text-slate-600 hover:text-slate-800'
              }`}
            >
              {c.emoji} {c.etiqueta}
            </button>
          ))}
        </div>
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
      </Card>

      {/* Fichas que se arman al vuelo con los datos del maestro. Van arriba
          porque son las únicas que están siempre disponibles: el resto de la
          biblioteca depende de que alguien haya subido el archivo. */}
      <FichasGeneradas />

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
          <div className="grid gap-4 md:grid-cols-2">
            {filas.map((d) => (
              <Card key={d.id} className="flex flex-col gap-3 p-5">
                <div className="flex items-start gap-3">
                  <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-xl bg-primary/10 text-primary">
                    <Icono d={ICONOS.docs} />
                  </span>
                  <div className="min-w-0">
                    <p className="text-sm font-bold text-slate-900">{d.titulo}</p>
                    <p className="text-xs text-slate-500">
                      {emojiCategoria(d.categoria)} {etiquetaCategoria(d.categoria)} ·{' '}
                      <span className="uppercase">{d.tipo}</span> · {formatoTamano(d.tamano_bytes)}
                    </p>
                  </div>
                </div>
                {d.descripcion && (
                  <p className="text-xs text-slate-500 line-clamp-2">{d.descripcion}</p>
                )}
                <div className="mt-auto flex items-center justify-between gap-3">
                  <span className="text-[11px] text-slate-400">
                    ⬇ {d.descargas} descarga{d.descargas === 1 ? '' : 's'}
                  </span>
                  <button
                    type="button"
                    onClick={() => descargar(d)}
                    className="shrink-0 rounded-xl bg-primary px-3.5 py-2 text-sm font-medium text-white hover:bg-primary-dark"
                  >
                    Descargar
                  </button>
                </div>
              </Card>
            ))}
          </div>
        </>
      )}
    </div>
  )
}
