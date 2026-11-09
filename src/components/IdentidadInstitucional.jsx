import { useEffect, useMemo, useRef, useState } from 'react'
import Card from './ui/Card.jsx'
import Button from './ui/Button.jsx'
import Input from './ui/Input.jsx'
import EditorEscudo from './EditorEscudo.jsx'
import { useToast } from './ui/Toast.jsx'
import {
  ESCUDO_BOLIVIA_URL,
  IDENTIDAD_VACIA,
  POSICIONES_MEMBRETE,
  olvidarIdentidad,
  ladosMembrete,
  lineasMembrete,
  llevaMembrete,
  normalizarIdentidad,
} from '../lib/identidadInstitucional.js'
import { cargarIdentidad, guardarIdentidad } from '../lib/identidadQueries.js'
import { cargarImagen } from '../lib/escudoImagen.js'

/**
 * «Mi unidad educativa» del Perfil: los escudos y el membrete que salen solos
 * en el Word del PDC y en la carátula del Cuaderno.
 *
 * POR QUÉ en el Perfil: se configura una vez y no se toca más (pedido del
 * usuario, 14-10-2026). El nombre del colegio y el distrito NO se repiten aquí:
 * ya están en «Tus datos» y de ahí se leen.
 */

const ESCUDOS = [
  {
    lado: 'ue',
    titulo: 'Escudo de tu unidad educativa',
    vacio: 'Sube una foto o imagen del escudo de tu colegio.',
  },
  {
    lado: 'bolivia',
    titulo: 'Escudo de Bolivia',
    vacio: 'Ya viene incluido: no tienes que subirlo.',
  },
]

function Escudo({ src, className = '' }) {
  return src ? <img src={src} alt="" className={`object-contain ${className}`} /> : null
}

/** El membrete como saldrá arriba de la hoja, con los datos de verdad. */
function VistaMembrete({ identidad }) {
  const { izquierda, derecha, centro } = ladosMembrete(identidad)
  const l = lineasMembrete(identidad)
  const conDatos = identidad.membrete.conDatos
  const alinear = centro.length
    ? 'text-center'
    : izquierda && !derecha
      ? 'text-left'
      : derecha && !izquierda
        ? 'text-right'
        : 'text-center'
  const texto = (
    <div className={`min-w-0 flex-1 ${alinear}`}>
      <p className="truncate text-[13px] font-bold uppercase" style={{ color: identidad.color1 }}>
        {l.nombre || 'NOMBRE DE TU UNIDAD EDUCATIVA'}
      </p>
      {conDatos && l.datos && <p className="truncate text-[10px] text-neutral-600">{l.datos}</p>}
      {conDatos && l.lema && (
        <p className="truncate text-[10px] italic text-neutral-600">{l.lema}</p>
      )}
    </div>
  )
  return (
    <div className="rounded-lg bg-white p-3 text-neutral-900 shadow-sm ring-1 ring-black/10 [color-scheme:light]">
      <div className="pb-2" style={{ borderBottom: `3px double ${identidad.color1}` }}>
        {centro.length ? (
          <div className="space-y-1">
            <div className="flex justify-center gap-3">
              {centro.map((src, i) => (
                <Escudo key={i} src={src} className="h-12 w-12" />
              ))}
            </div>
            {texto}
          </div>
        ) : (
          <div className="flex items-center gap-3">
            {izquierda ? (
              <Escudo src={izquierda} className="h-12 w-12 shrink-0" />
            ) : (
              <span className="w-12 shrink-0" />
            )}
            {texto}
            {derecha ? (
              <Escudo src={derecha} className="h-12 w-12 shrink-0" />
            ) : (
              <span className="w-12 shrink-0" />
            )}
          </div>
        )}
      </div>
      <p className="mt-2 text-center text-[11px] font-bold">PLAN DE DESARROLLO CURRICULAR Nº 1</p>
      <div className="mt-1 h-10 rounded-sm border border-neutral-400 bg-[#d6e4ff]/40" />
      <p className="mt-1 text-[9px] text-neutral-500">
        La tabla oficial sigue igual; el membrete va en el encabezado de la hoja.
      </p>
    </div>
  )
}

export default function IdentidadInstitucional({ profile, abrir = false }) {
  const { toast } = useToast()
  const [identidad, setIdentidad] = useState(() => ({
    ...normalizarIdentidad(IDENTIDAD_VACIA),
    imagenes: { ue: null, bolivia: null },
  }))
  const [cargando, setCargando] = useState(true)
  const [abierto, setAbierto] = useState(abrir)
  const [guardando, setGuardando] = useState(false)
  // Escudos nuevos todavía sin subir: { ue?: Blob|null, bolivia?: Blob|null }.
  const [pendientes, setPendientes] = useState({})
  const [editando, setEditando] = useState(null) // { lado, imagen }
  const [cambios, setCambios] = useState(false)
  const archivos = { ue: useRef(null), bolivia: useRef(null) }

  // Llegó desde «Agrega el escudo de tu colegio»: se muestra la tarjeta abierta.
  useEffect(() => {
    if (abrir)
      document.getElementById('identidad')?.scrollIntoView({ behavior: 'smooth', block: 'start' })
  }, [abrir])

  useEffect(() => {
    let vivo = true
    cargarIdentidad(profile)
      .then((guardada) => {
        if (!vivo || !guardada) return
        setIdentidad(guardada)
      })
      .catch(() => {})
      .finally(() => vivo && setCargando(false))
    return () => {
      vivo = false
    }
    // Sólo al entrar: el nombre y el distrito se refrescan abajo sin recargar los escudos.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [])

  const conPerfil = useMemo(
    () => ({
      ...identidad,
      imagenes: {
        ...identidad.imagenes,
        bolivia: identidad.imagenes?.bolivia || ESCUDO_BOLIVIA_URL,
      },
      unidad_educativa: profile?.unidad_educativa || '',
      distrito: profile?.distrito || '',
    }),
    [identidad, profile?.unidad_educativa, profile?.distrito],
  )
  const textosSello = useMemo(
    () => ({
      arriba: profile?.unidad_educativa || '',
      abajo: [identidad.lugar.split(/[·,-]/).pop()?.trim(), identidad.fundacion]
        .filter(Boolean)
        .join(' · '),
    }),
    [profile?.unidad_educativa, identidad.lugar, identidad.fundacion],
  )
  const colores = useMemo(
    () => ({ color1: identidad.color1, color2: identidad.color2 }),
    [identidad.color1, identidad.color2],
  )

  const cambiar = (cambio) => {
    setIdentidad((prev) => ({ ...prev, ...cambio }))
    setCambios(true)
  }
  const cambiarMembrete = (cambio) => cambiar({ membrete: { ...identidad.membrete, ...cambio } })

  const elegirArchivo = async (lado, e) => {
    const archivo = e.target.files?.[0]
    e.target.value = ''
    if (!archivo) return
    try {
      setEditando({ lado, imagen: await cargarImagen(archivo) })
    } catch (err) {
      toast(err.message, 'error')
    }
  }

  const listo = ({ blob, dataUrl }) => {
    const { lado } = editando
    setPendientes((p) => ({ ...p, [lado]: blob }))
    cambiar({ imagenes: { ...identidad.imagenes, [lado]: dataUrl } })
    setEditando(null)
  }

  const quitar = (lado) => {
    setPendientes((p) => ({ ...p, [lado]: null }))
    cambiar({ imagenes: { ...identidad.imagenes, [lado]: null } })
  }

  const guardar = async () => {
    setGuardando(true)
    try {
      const datos = await guardarIdentidad(identidad, pendientes)
      const nueva = { ...identidad, ...datos }
      setIdentidad(nueva)
      setPendientes({})
      setCambios(false)
      // El próximo documento la vuelve a leer, con el escudo de Bolivia incluido
      // y la marca de agua armada con los escudos nuevos.
      olvidarIdentidad()
      toast('Listo: tus PDC y tu Cuaderno ya salen con tu membrete.', 'success')
    } catch (err) {
      toast(err.message || 'No se pudo guardar.', 'error')
    } finally {
      setGuardando(false)
    }
  }

  // El de Bolivia ya viene: lo que falta, si falta, es el del colegio.
  const hayEscudo = Boolean(identidad.imagenes?.ue)
  const activo = llevaMembrete(conPerfil)

  return (
    <Card className="p-5" id="identidad">
      <div className="flex flex-wrap items-start justify-between gap-3">
        <div className="min-w-0">
          <h2 className="text-base font-bold text-slate-900">🏫 Mi unidad educativa</h2>
          <p className="text-sm text-slate-500">
            Escudos y membrete para tus PDC y la carátula de tu Cuaderno. Se configura una vez.
          </p>
        </div>
        {!abierto && (
          <div className="flex items-center gap-3">
            <div className="flex gap-1">
              <Escudo src={conPerfil.imagenes.bolivia} className="h-10 w-10" />
              <Escudo src={identidad.imagenes.ue} className="h-10 w-10" />
            </div>
            <Button
              size="sm"
              variant={hayEscudo ? 'secondary' : 'primary'}
              onClick={() => setAbierto(true)}
              disabled={cargando}
            >
              {cargando ? 'Cargando…' : hayEscudo ? 'Cambiar' : 'Agregar el escudo de mi colegio'}
            </Button>
          </div>
        )}
      </div>
      {!abierto && (
        <p className={`mt-2 text-xs font-semibold ${activo ? 'text-success' : 'text-slate-500'}`}>
          {activo ? '✓ Tus PDC salen con membrete' : 'El membrete está apagado'}
        </p>
      )}

      {abierto && (
        <div className="mt-4 space-y-5">
          <div className="grid gap-3 sm:grid-cols-2">
            {ESCUDOS.map((e) => {
              const propio = identidad.imagenes?.[e.lado]
              // El de Bolivia viene incluido: se muestra aunque el maestro no suba otro.
              const src = propio || (e.lado === 'bolivia' ? ESCUDO_BOLIVIA_URL : null)
              return (
                <div
                  key={e.lado}
                  className="flex items-center gap-3 rounded-2xl border border-border bg-surface p-3"
                >
                  <div className="flex h-16 w-16 shrink-0 items-center justify-center rounded-xl bg-white ring-1 ring-border">
                    {src ? (
                      <Escudo src={src} className="h-14 w-14" />
                    ) : (
                      <span className="text-2xl text-slate-300" aria-hidden="true">
                        🛡️
                      </span>
                    )}
                  </div>
                  <div className="min-w-0 flex-1">
                    <p className="text-sm font-semibold text-slate-800">{e.titulo}</p>
                    {!propio && <p className="text-xs text-slate-500">{e.vacio}</p>}
                    <div className="mt-1.5 flex flex-wrap gap-2">
                      <Button
                        size="sm"
                        variant={src ? 'secondary' : 'primary'}
                        onClick={() => archivos[e.lado].current?.click()}
                      >
                        {propio ? 'Cambiar' : e.lado === 'bolivia' ? 'Usar otra imagen' : 'Subir'}
                      </Button>
                      {propio && (
                        <button
                          type="button"
                          onClick={() => quitar(e.lado)}
                          className="text-sm font-medium text-danger hover:underline"
                        >
                          Quitar
                        </button>
                      )}
                    </div>
                    <input
                      ref={archivos[e.lado]}
                      type="file"
                      accept="image/png,image/jpeg,image/webp"
                      className="hidden"
                      onChange={(ev) => elegirArchivo(e.lado, ev)}
                    />
                  </div>
                </div>
              )
            })}
          </div>

          {editando && (
            <EditorEscudo
              imagen={editando.imagen}
              titulo={
                editando.lado === 'ue'
                  ? 'Arregla el escudo de tu colegio'
                  : 'Arregla el escudo de Bolivia'
              }
              textosSello={textosSello}
              colores={colores}
              onListo={listo}
              onCancelar={() => setEditando(null)}
            />
          )}

          <div className="grid items-start gap-5 md:grid-cols-2">
            <div className="min-w-0 space-y-3">
              <p className="text-xs text-slate-500">
                Nombre:{' '}
                <b className="text-slate-700">{profile?.unidad_educativa || 'sin escribir'}</b> ·
                Distrito: <b className="text-slate-700">{profile?.distrito || 'sin escribir'}</b>.
                Se cambian en «Tus datos».
              </p>
              <Input
                label="Departamento y municipio (opcional)"
                name="lugar"
                placeholder="La Paz · El Alto"
                value={identidad.lugar}
                onChange={(e) => cambiar({ lugar: e.target.value })}
              />
              <Input
                label="Lema (opcional)"
                name="lema"
                value={identidad.lema}
                onChange={(e) => cambiar({ lema: e.target.value })}
              />
              <div className="grid grid-cols-2 gap-3">
                <Input
                  label="Año de fundación (opcional)"
                  name="fundacion"
                  inputMode="numeric"
                  maxLength={4}
                  value={identidad.fundacion}
                  onChange={(e) => cambiar({ fundacion: e.target.value.replace(/\D/g, '') })}
                />
                <div>
                  <span className="mb-1.5 block text-sm font-medium text-slate-700">
                    Colores del colegio
                  </span>
                  <div className="flex gap-2">
                    <input
                      type="color"
                      aria-label="Color principal"
                      value={identidad.color1}
                      onChange={(e) => cambiar({ color1: e.target.value })}
                      className="h-10 w-12 rounded-lg border border-border bg-card p-1"
                    />
                    <input
                      type="color"
                      aria-label="Color secundario"
                      value={identidad.color2}
                      onChange={(e) => cambiar({ color2: e.target.value })}
                      className="h-10 w-12 rounded-lg border border-border bg-card p-1"
                    />
                  </div>
                </div>
              </div>
            </div>

            <div className="min-w-0 space-y-3">
              <span className="block text-sm font-medium text-slate-700">
                ¿Dónde van los escudos?
              </span>
              <div className="grid grid-cols-2 gap-2">
                {POSICIONES_MEMBRETE.map((p) => (
                  <button
                    key={p.id}
                    type="button"
                    aria-pressed={identidad.membrete.posicion === p.id}
                    onClick={() => cambiarMembrete({ posicion: p.id })}
                    className={`rounded-xl border px-3 py-2 text-left text-xs font-semibold ${identidad.membrete.posicion === p.id ? 'border-primary bg-primary/10 text-primary' : 'border-border bg-card text-slate-600'}`}
                  >
                    {p.nombre}
                  </button>
                ))}
              </div>
              <VistaMembrete identidad={conPerfil} />
              <label className="flex cursor-pointer items-start gap-2.5">
                <input
                  type="checkbox"
                  checked={identidad.membrete.conDatos}
                  onChange={(e) => cambiarMembrete({ conDatos: e.target.checked })}
                  className="mt-0.5 h-5 w-5 shrink-0 accent-[var(--color-primary)]"
                />
                <span className="text-sm text-slate-700">
                  Distrito, lugar y lema debajo del nombre
                </span>
              </label>
              <label className="flex cursor-pointer items-start gap-2.5">
                <input
                  type="checkbox"
                  checked={identidad.membrete.activo}
                  onChange={(e) => cambiarMembrete({ activo: e.target.checked })}
                  className="mt-0.5 h-5 w-5 shrink-0 accent-[var(--color-primary)]"
                />
                <span className="text-sm text-slate-700">
                  <b>Poner el membrete en todos mis PDC</b>
                  <span className="block text-xs text-slate-500">
                    Al descargar un PDC puedes quitarlo sólo de ése.
                  </span>
                </span>
              </label>
              <label className="flex cursor-pointer items-start gap-2.5">
                <input
                  type="checkbox"
                  checked={identidad.membrete.marcaAgua}
                  onChange={(e) => cambiarMembrete({ marcaAgua: e.target.checked })}
                  className="mt-0.5 h-5 w-5 shrink-0 accent-[var(--color-primary)]"
                />
                <span className="text-sm text-slate-700">
                  <b>Marca de agua con el escudo</b>
                  <span className="block text-xs text-slate-500">
                    Al centro de cada hoja, en gris suave: el escudo de tu colegio o, si no lo
                    subiste, el de Bolivia.
                  </span>
                </span>
              </label>
              <div className="space-y-1.5">
                <span className="block text-sm font-medium text-slate-700">Color de mis documentos</span>
                <div className="grid grid-cols-2 gap-2">
                  {[
                    { id: 'bn', nombre: 'Blanco y negro', nota: 'Grises, para fotocopiar' },
                    { id: 'color', nombre: 'A color', nota: 'Con los colores del colegio' },
                  ].map((o) => (
                    <button
                      key={o.id}
                      type="button"
                      aria-pressed={identidad.documentos === o.id}
                      onClick={() => cambiar({ documentos: o.id })}
                      className={`rounded-xl border px-3 py-2 text-left text-xs ${identidad.documentos === o.id ? 'border-primary bg-primary/10 text-primary' : 'border-border bg-card text-slate-600'}`}
                    >
                      <span className="flex items-center gap-1.5 font-semibold">
                        {o.id === 'color' ? (
                          <>
                            <span aria-hidden="true" className="h-3 w-3 rounded-full border border-border" style={{ background: identidad.color1 }} />
                            <span aria-hidden="true" className="h-3 w-3 rounded-full border border-border" style={{ background: identidad.color2 }} />
                          </>
                        ) : (
                          <span aria-hidden="true" className="h-3 w-3 rounded-full border border-border bg-slate-400" />
                        )}
                        {o.nombre}
                      </span>
                      <span className="mt-0.5 block font-normal text-slate-500">{o.nota}</span>
                    </button>
                  ))}
                </div>
                <span className="block text-xs text-slate-500">
                  Vale para tus PDC, el Cuaderno, las evaluaciones y los demás documentos.
                </span>
              </div>
            </div>
          </div>

          <div className="flex flex-wrap items-center gap-3 border-t border-border pt-4">
            <Button
              onClick={guardar}
              loading={guardando}
              disabled={!cambios && !Object.keys(pendientes).length}
            >
              Guardar mi unidad educativa
            </Button>
            <Button variant="secondary" onClick={() => setAbierto(false)}>
              Cerrar
            </Button>
            {!hayEscudo && (
              <span className="text-xs text-slate-500">
                Sin el escudo de tu colegio, el membrete y la marca de agua llevan el de Bolivia.
              </span>
            )}
          </div>
        </div>
      )}
    </Card>
  )
}
