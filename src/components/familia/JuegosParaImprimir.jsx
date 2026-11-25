/**
 * «Juegos para imprimir» (dueño, 25-11-2026): la versión casa de los Packs
 * didácticos, sólo los del curso de este hijo. Una lista y, al tocar uno, su
 * página: para qué sirve, qué necesitan, las hojas que trae y el botón para
 * bajarlo en blanco y negro (para colorear) o a color. Datos y cobro en
 * lib/packsFamilia.js: incluidos en el pase, uno gratis por curso.
 */
import { useEffect, useState } from 'react'
import { descargarEnlace } from '../../lib/descargarArchivo.js'
import {
  cursoDelHijo,
  gratisPara,
  miniaturaCasa,
  nombreArchivoCasa,
  packsParaHijo,
  pdfCasa,
  portadaCasa,
  puedeBajar,
} from '../../lib/packsFamilia.js'

const TONO = {
  gratis: 'bg-amber-200 text-amber-900',
  incluido: 'bg-success/10 text-success',
  pase: 'bg-primary/10 text-primary',
}

function etiquetaDe(p, hijo, estado) {
  if (p.id === gratisPara(hijo)) return { texto: 'Gratis', tono: 'gratis' }
  if (estado === 'cerrado') return { texto: 'Con pase', tono: 'pase' }
  return { texto: estado === 'prueba' ? 'Prueba gratis' : 'Incluido', tono: 'incluido' }
}

function Etiqueta({ e }) {
  return (
    <span
      className={`inline-block shrink-0 self-start rounded-md px-1.5 py-0.5 text-[11px] font-extrabold leading-tight ${TONO[e.tono]}`}
    >
      {e.texto}
    </span>
  )
}

function Lista({ hijo, estado, onAbrir }) {
  // El gratis primero: es el que puede probar ya, tenga o no el pase.
  const gratis = gratisPara(hijo)
  const packs = [...packsParaHijo(hijo)].sort((a, b) => (b.id === gratis) - (a.id === gratis))
  return (
    <div className="flex flex-col gap-3">
      <p className="rounded-xl bg-success/10 px-3 py-2 text-sm font-bold text-success">
        Para {hijo.apodo} · {cursoDelHijo(hijo)}
      </p>
      <p className="px-1 text-sm text-slate-600">
        Para jugar en la mesa con papel y lápiz, sin celular. Cada uno trae una guía de una hoja
        para usted.
      </p>
      <div className="grid gap-2 md:grid-cols-2">
        {packs.map((p) => (
          <button
            key={p.id}
            type="button"
            onClick={() => onAbrir(p.id)}
            className="flex w-full items-center gap-3 rounded-2xl bg-card p-2.5 text-left shadow-sm"
          >
            <img
              src={portadaCasa(p)}
              alt=""
              loading="lazy"
              className="h-14 w-20 shrink-0 rounded-xl object-cover"
            />
            <span className="min-w-0 flex-1">
              <span className="block font-display text-[15px] font-extrabold leading-tight text-slate-800">
                {p.titulo}
              </span>
              <span className="block text-xs leading-snug text-slate-500">
                {p.detalle} · {p.minutos} min
              </span>
            </span>
            <Etiqueta e={etiquetaDe(p, hijo, estado)} />
          </button>
        ))}
      </div>
    </div>
  )
}

function Detalle({ p, hijo, estado, onPase, onVolver }) {
  const [color, setColor] = useState(false)
  // Se abre desde abajo de la lista: que empiece arriba, en la portada.
  useEffect(() => {
    window.scrollTo?.(0, 0)
  }, [])
  const libre = puedeBajar(p, hijo, estado)
  const gratis = gratisPara(hijo)
  const elGratis = packsParaHijo(hijo).find((x) => x.id === gratis)
  const paginas = [{ titulo: 'Guía para usted' }, ...p.hojas.map((titulo) => ({ titulo }))]
  return (
    <div className="flex flex-col gap-3">
      <button
        type="button"
        onClick={onVolver}
        className="self-start text-sm font-bold text-primary"
      >
        ‹ Todos los juegos
      </button>
      <div className="overflow-hidden rounded-2xl bg-card shadow-sm">
        <img src={portadaCasa(p)} alt="" className="aspect-[3/2] w-full object-cover" />
        <div className="flex flex-col gap-2 p-3">
          <div className="flex items-start justify-between gap-2">
            <h2 className="font-display text-xl font-black leading-tight text-slate-800">
              {p.titulo}
            </h2>
            <Etiqueta e={etiquetaDe(p, hijo, estado)} />
          </div>
          <p className="text-sm text-slate-600">{p.detalle}.</p>
          <div className="flex flex-wrap gap-1.5 text-xs font-bold text-slate-700">
            <span className="rounded-full border border-border px-2.5 py-1">
              {p.minutos} minutos
            </span>
            <span className="rounded-full border border-border px-2.5 py-1">{p.cursosTexto}</span>
            <span className="rounded-full border border-border px-2.5 py-1">{p.necesitan}</span>
          </div>
        </div>
      </div>

      <div className="rounded-2xl bg-card p-3 shadow-sm">
        <h3 className="font-display text-base font-black text-slate-800">
          {p.hojas.length} hojas y una guía para usted
        </h3>
        <div className="mt-2 grid grid-cols-3 gap-2 sm:grid-cols-4">
          {paginas.map((h, i) => (
            <figure key={h.titulo} className="flex flex-col gap-1">
              <img
                src={miniaturaCasa(p.id, i + 1, color)}
                alt={h.titulo}
                loading="lazy"
                className="w-full rounded-md border border-border bg-white"
              />
              <figcaption className="text-[11px] leading-tight text-slate-500">
                {h.titulo}
              </figcaption>
            </figure>
          ))}
        </div>
      </div>

      <div
        className="flex rounded-full border border-border bg-card p-1 text-sm font-bold"
        role="group"
      >
        {[
          [false, 'Para colorear'],
          [true, 'A color'],
        ].map(([v, t]) => (
          <button
            key={t}
            type="button"
            aria-pressed={color === v}
            onClick={() => setColor(v)}
            className={`flex-1 rounded-full py-1.5 ${color === v ? 'bg-success/10 text-success' : 'text-slate-500'}`}
          >
            {t}
          </button>
        ))}
      </div>

      {libre ? (
        <button
          type="button"
          onClick={() => descargarEnlace(pdfCasa(p.id, color), nombreArchivoCasa(p, color))}
          className="rounded-2xl bg-success py-3.5 font-display text-base font-black text-white shadow-sm"
        >
          Descargar para imprimir
        </button>
      ) : (
        <div className="flex flex-col gap-2 rounded-2xl border-2 border-primary/20 bg-card p-3.5">
          <p className="text-sm font-bold text-slate-800">Este juego viene con el Pase familia.</p>
          <p className="text-xs text-slate-600">
            Con el pase se bajan todos los juegos para imprimir de su curso.
            {elGratis ? ` «${elGratis.titulo}» es gratis para probar.` : ''}
          </p>
          {onPase ? (
            <button
              type="button"
              onClick={onPase}
              className="rounded-xl bg-amber-300 py-2.5 text-sm font-extrabold text-amber-950"
            >
              Activar pase
            </button>
          ) : null}
        </div>
      )}
      <p className="text-center text-xs text-slate-500">
        ¿Sin impresora? Pueden copiar los tableros y tarjetas a mano en una hoja.
      </p>
    </div>
  )
}

export default function JuegosParaImprimir({ hijo, estado, onPase }) {
  const [abierto, setAbierto] = useState('')
  const p = packsParaHijo(hijo).find((x) => x.id === abierto)
  if (p)
    return (
      <Detalle p={p} hijo={hijo} estado={estado} onPase={onPase} onVolver={() => setAbierto('')} />
    )
  return <Lista hijo={hijo} estado={estado} onAbrir={setAbierto} />
}
