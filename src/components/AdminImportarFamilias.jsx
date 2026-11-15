import { useMemo, useState } from 'react'
import Card from './ui/Card.jsx'
import Badge from './ui/Badge.jsx'
import Button from './ui/Button.jsx'
import Input from './ui/Input.jsx'
import { useToast } from './ui/Toast.jsx'
import { useCarga } from '../hooks/useCarga.js'
import {
  LUGAR_POR_DEFECTO,
  agruparFamilias,
  cursoTexto,
  enlaceWhatsApp,
  leerHoja,
  mensajeInvitacion,
  paraImportar,
} from '../lib/importarFamilias.js'
import {
  borrarInvitacion,
  importarFamilias,
  invitacionesFamilia,
  marcarInvitacionEnviada,
} from '../lib/familiaQueries.js'

const DEPARTAMENTOS = [
  'Chuquisaca',
  'La Paz',
  'Cochabamba',
  'Oruro',
  'Potosí',
  'Tarija',
  'Santa Cruz',
  'Beni',
  'Pando',
]

const origen = () => (typeof window !== 'undefined' ? window.location.origin : undefined)

/**
 * Importar familias vendidas fuera de la plataforma (dueño, 15-11-2026).
 *
 * 1. Pegar la hoja del formulario (curso, paralelo, estudiante, tutor, celular).
 * 2. Revisar: los hermanos (mismo celular) van juntos, los repetidos salen una
 *    vez y lo que tiene problemas se marca en rojo y no entra.
 * 3. Importar: una invitación ya pagada por celular, con su código.
 * 4. Mandar a cada papá su mensaje por WhatsApp y ver quién ya entró.
 */
export default function AdminImportarFamilias() {
  const { toast, confirmar } = useToast()
  const [texto, setTexto] = useState('')
  const [lugar, setLugar] = useState(LUGAR_POR_DEFECTO)
  const [importando, setImportando] = useState(false)
  const [version, setVersion] = useState(0)
  const [filtro, setFiltro] = useState('todas')

  const filas = useMemo(() => leerHoja(texto), [texto])
  const familias = useMemo(() => agruparFamilias(filas), [filas])
  const buenas = familias.filter((f) => !f.errores.length)
  const repetidas = filas.reduce((s, f) => s + f.repetidas, 0)

  const { data: invitaciones, error } = useCarga(`adm-invitaciones|${version}`, invitacionesFamilia)
  const sinActivar = error?.sinActivar

  const importar = async () => {
    setImportando(true)
    try {
      const r = await importarFamilias(paraImportar(familias, lugar))
      const nuevas = r.filter((x) => x.estado === 'nueva').length
      const ya = r.length - nuevas
      toast(
        `${nuevas} ${nuevas === 1 ? 'familia nueva' : 'familias nuevas'}` +
          (ya ? ` · ${ya} ya estaban` : ''),
      )
      setTexto('')
      setVersion((v) => v + 1)
    } catch (e) {
      toast(e.message, 'error')
    } finally {
      setImportando(false)
    }
  }

  const enviar = async (inv) => {
    window.open(enlaceWhatsApp(inv.celular, mensajeInvitacion(inv, origen())), '_blank', 'noopener')
    if (inv.enviado) return
    try {
      await marcarInvitacionEnviada(inv.codigo)
      setVersion((v) => v + 1)
    } catch {
      /* el mensaje ya salió; la marca es sólo para la lista */
    }
  }

  const borrar = async (inv) => {
    const ok = await confirmar({
      titulo: 'Borrar invitación',
      mensaje: `Se borra la invitación de ${inv.tutor || inv.celular}. Nadie la canjeó todavía.`,
      textoConfirmar: 'Borrar',
      peligro: true,
    })
    if (!ok) return
    try {
      await borrarInvitacion(inv.codigo)
      setVersion((v) => v + 1)
    } catch (e) {
      toast(/usada/.test(e.message) ? 'Esa invitación ya se usó.' : e.message, 'error')
    }
  }

  const lista = (invitaciones ?? []).filter((i) =>
    filtro === 'sin_enviar'
      ? !i.enviado && !i.canjeado
      : filtro === 'sin_entrar'
        ? !i.canjeado
        : true,
  )
  const cuenta = {
    total: invitaciones?.length ?? 0,
    entraron: invitaciones?.filter((i) => i.canjeado).length ?? 0,
    hijos: invitaciones?.reduce((s, i) => s + (i.hijos?.length ?? 0), 0) ?? 0,
    bs: invitaciones?.reduce((s, i) => s + Number(i.monto ?? 0), 0) ?? 0,
  }

  return (
    <div className="space-y-4">
      <Card className="space-y-3 p-4">
        <div>
          <h2 className="text-lg font-bold text-slate-800">📥 Importar familias</h2>
          <p className="text-sm text-slate-500">
            Copia las filas de tu hoja de cálculo (con los títulos) y pégalas aquí. Cada celular
            recibe una invitación ya pagada hasta el 31 de diciembre: Bs 30 el primer hijo y Bs 20
            cada hermano.
          </p>
        </div>
        <textarea
          aria-label="Filas de la hoja"
          value={texto}
          onChange={(e) => setTexto(e.target.value)}
          rows={6}
          placeholder={
            'Curso del estudiante\tParalelo\tNombre completo del estudiante\tNombre del tutor\tCelular\n2do de primaria\tA\tLuciana Naomi Jiménez Huallpa\tReyna Huallpa\t62404438'
          }
          className="w-full rounded-xl border border-border bg-card px-3 py-2 font-mono text-xs text-slate-800 focus:outline-none focus:ring-2 focus:ring-primary/40"
        />
        <details className="text-sm">
          <summary className="cursor-pointer font-medium text-slate-600">
            Colegio si la hoja no lo trae: {lugar.unidad_educativa} · {lugar.municipio},{' '}
            {lugar.departamento}
          </summary>
          <div className="mt-2 grid gap-2 sm:grid-cols-3">
            <Input
              label="Unidad educativa"
              value={lugar.unidad_educativa}
              onChange={(e) => setLugar({ ...lugar, unidad_educativa: e.target.value })}
            />
            <Input
              label="Municipio"
              value={lugar.municipio}
              onChange={(e) => setLugar({ ...lugar, municipio: e.target.value })}
            />
            <label className="text-sm font-medium text-slate-700">
              Departamento
              <select
                value={lugar.departamento}
                onChange={(e) => setLugar({ ...lugar, departamento: e.target.value })}
                className="mt-1 w-full rounded-xl border border-border bg-card px-3 py-2.5 text-sm"
              >
                {DEPARTAMENTOS.map((d) => (
                  <option key={d}>{d}</option>
                ))}
              </select>
            </label>
          </div>
        </details>

        {familias.length ? (
          <div className="space-y-2">
            <p className="text-sm font-semibold text-slate-700">
              {buenas.length} {buenas.length === 1 ? 'familia lista' : 'familias listas'} ·{' '}
              {buenas.reduce((s, f) => s + f.hijos.length, 0)} estudiantes · Bs{' '}
              {buenas.reduce((s, f) => s + f.monto, 0)}
              {repetidas ? ` · ${repetidas} fila(s) repetida(s) se cuentan una vez` : ''}
            </p>
            <ul className="divide-y divide-border rounded-xl border border-border">
              {familias.map((f) => (
                <li
                  key={f.celular + f.hijos[0].linea}
                  className={`p-2.5 text-sm ${f.errores.length ? 'bg-danger/5' : ''}`}
                >
                  <div className="flex flex-wrap items-center justify-between gap-2">
                    <span className="font-semibold text-slate-800">{f.tutor || 'Sin nombre'}</span>
                    <span className="text-slate-500">
                      📱 {f.celular || '—'} · Bs {f.monto}
                    </span>
                  </div>
                  <p className="text-slate-600">
                    {f.hijos.map((h) => `${h.estudiante} (${cursoTexto(h)})`).join(' · ')}
                  </p>
                  {f.errores.map((e) => (
                    <p key={e} className="font-medium text-danger">
                      ⚠ {e} — corrígelo en la hoja y vuelve a pegar
                    </p>
                  ))}
                </li>
              ))}
            </ul>
            <Button
              className="w-full"
              size="lg"
              loading={importando}
              disabled={!buenas.length || sinActivar}
              onClick={importar}
            >
              Importar {buenas.length} {buenas.length === 1 ? 'familia' : 'familias'}
            </Button>
            <p className="text-xs text-slate-500">
              Puedes pegar la hoja completa otra vez cuando lleguen respuestas nuevas: quien ya
              estaba no se repite.
            </p>
          </div>
        ) : null}
      </Card>

      <Card className="space-y-3 p-4">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <h2 className="text-lg font-bold text-slate-800">Invitaciones</h2>
          <div className="flex gap-1 text-sm">
            {[
              ['todas', 'Todas'],
              ['sin_enviar', 'Sin enviar'],
              ['sin_entrar', 'Todavía no entran'],
            ].map(([id, t]) => (
              <button
                key={id}
                type="button"
                onClick={() => setFiltro(id)}
                className={`rounded-lg px-2.5 py-1 ${filtro === id ? 'bg-primary/10 font-semibold text-primary' : 'text-slate-500'}`}
              >
                {t}
              </button>
            ))}
          </div>
        </div>
        {sinActivar ? (
          <p className="rounded-xl bg-accent/20 p-3 text-sm text-amber-800">
            Falta activar las invitaciones en la base de datos.
          </p>
        ) : error ? (
          <p className="text-sm text-danger">{error.message}</p>
        ) : (
          <p className="text-sm text-slate-500">
            {cuenta.total} familias · {cuenta.hijos} estudiantes · Bs {cuenta.bs} ·{' '}
            <strong className="text-success">{cuenta.entraron} ya entraron</strong>
          </p>
        )}
        <ul className="divide-y divide-border">
          {lista.map((inv) => (
            <li key={inv.codigo} className="flex flex-wrap items-center gap-2 py-2.5 text-sm">
              <div className="min-w-0 flex-1">
                <p className="font-semibold text-slate-800">
                  {inv.tutor || inv.celular}{' '}
                  {inv.canjeado ? (
                    <Badge variant="green">✓ Entró</Badge>
                  ) : inv.enviado ? (
                    <Badge variant="blue">Enviado</Badge>
                  ) : (
                    <Badge variant="amber">Sin enviar</Badge>
                  )}
                </p>
                <p className="text-slate-600">
                  {(inv.hijos ?? []).map((h) => `${h.apodo} (${cursoTexto(h)})`).join(' · ')}
                </p>
                <p className="text-xs text-slate-400">
                  📱 {inv.celular} · código {inv.codigo.slice(0, 4)}-{inv.codigo.slice(4)} · Bs{' '}
                  {Number(inv.monto)}
                  {inv.canjeado ? ` · cuenta ${inv.email ?? inv.padre ?? ''}` : ''}
                </p>
              </div>
              {!inv.canjeado ? (
                <div className="flex gap-1.5">
                  <Button size="sm" onClick={() => enviar(inv)}>
                    {inv.enviado ? 'Reenviar' : 'Enviar por WhatsApp'}
                  </Button>
                  <Button size="sm" variant="ghost" onClick={() => borrar(inv)} aria-label="Borrar">
                    🗑
                  </Button>
                </div>
              ) : null}
            </li>
          ))}
        </ul>
      </Card>
    </div>
  )
}
