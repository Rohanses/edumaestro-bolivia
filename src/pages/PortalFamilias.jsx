import { useEffect, useState } from 'react'
import { useAuth } from '../hooks/useAuth.js'
import { supabase } from '../lib/supabase.js'
import Button from '../components/ui/Button.jsx'
import Field from '../components/seguimiento/Field.jsx'
import { exportarInforme } from '../lib/seguimiento/exportar.js'

export default function PortalFamilias() {
  const { user } = useAuth()
  const [reports, setReports] = useState([]),
    [selected, setSelected] = useState(''),
    [messages, setMessages] = useState([]),
    [body, setBody] = useState(''),
    [error, setError] = useState(''),
    [busy, setBusy] = useState(false)
  useEffect(() => {
    let active = true
    supabase
      .from('edu_family_reports')
      .select('*')
      .order('created_at', { ascending: false })
      .limit(200)
      .then(({ data, error }) => {
        if (!active) return
        if (error)
          setError('No se pudieron cargar los informes. Revisa la conexión o consulta al docente.')
        else setReports(data || [])
      })
    return () => {
      active = false
    }
  }, [user?.id])
  const report = reports.find((r) => r.id === selected)
  useEffect(() => {
    let active = true
    if (selected)
      supabase
        .from('edu_family_messages')
        .select('*')
        .eq('report_id', selected)
        .order('created_at')
        .limit(500)
        .then(({ data, error }) => {
          if (!active) return
          if (error) setError('No se pudieron cargar los mensajes.')
          else setMessages(data || [])
        })
    return () => {
      active = false
    }
  }, [selected])
  async function send(e) {
    e.preventDefault()
    setBusy(true)
    setError('')
    const { data, error } = await supabase
      .from('edu_family_messages')
      .insert({ report_id: selected, author_id: user.id, body: body.trim() })
      .select()
      .single()
    if (error) setError('El mensaje no se envió. Comprueba la conexión y tu acceso al informe.')
    else {
      setMessages((p) => [...p, data])
      setBody('')
    }
    setBusy(false)
  }
  return (
    <main className="max-w-4xl mx-auto space-y-5">
      <header>
        <p className="text-xs uppercase tracking-widest text-primary">Escuela y familia</p>
        <h1 className="text-3xl font-bold">Seguimiento compartido</h1>
        <p className="text-sm mt-2">
          Informes revisados por el docente y conversación sobre actividades y apoyos. Este canal no
          se supervisa de forma permanente ni atiende emergencias.
        </p>
      </header>
      {error && (
        <p role="alert" className="text-danger">
          {error}
        </p>
      )}
      {!reports.length && (
        <p className="rounded-xl bg-card p-5">
          Aún no hay informes para esta cuenta. El docente debe verificar el vínculo y publicarlos
          para tu correo confirmado.
        </p>
      )}
      {reports.length > 0 && (
        <Field
          label="Informe"
          value={selected}
          options={[
            { value: '', label: 'Selecciona un informe' },
            ...reports.map((r) => ({
              value: r.id,
              label: `${r.report.nombre} · ${r.report.periodo} · ${r.report.fecha}`,
            })),
          ]}
          onChange={(e) => {
            setSelected(e.target.value)
            setMessages([])
            setBody('')
          }}
        />
      )}
      {report && (
        <>
          <article className="rounded-2xl bg-card border border-primary/15 p-5 space-y-3">
            <h2 className="text-xl font-semibold">{report.report.nombre}</h2>
            <p>
              {report.report.curso} · {report.report.periodo}
            </p>
            {report.report.objetivos?.map((g, i) => (
              <div key={i}>
                <p className="font-medium">{g.objective}</p>
                <p className="text-sm">
                  En casa: {g.home || 'Sin actividad asignada'} · Revisión: {g.reviewDate}
                </p>
              </div>
            ))}
            {report.report.evidencias?.map((e, i) => (
              <p key={i} className="text-sm">
                {e.date} · {e.activity}: {e.feedback}
              </p>
            ))}
            <Button onClick={() => exportarInforme(report.report)}>
              Descargar informe completo
            </Button>
            {report.owner_id === user.id && (
              <Button
                variant="ghost"
                onClick={async () => {
                  const { error } = await supabase
                    .from('edu_family_reports')
                    .delete()
                    .eq('id', report.id)
                  if (error) setError('No se pudo retirar el acceso.')
                  else {
                    setReports((p) => p.filter((r) => r.id !== report.id))
                    setSelected('')
                  }
                }}
              >
                Retirar publicación y acceso
              </Button>
            )}
          </article>
          <section className="space-y-3">
            <h2 className="font-semibold">Conversación sobre este informe</h2>
            {messages.map((m) => (
              <div
                key={m.id}
                className={`rounded-xl p-3 ${m.author_id === user.id ? 'bg-primary/10' : 'bg-card'}`}
              >
                <p className="text-xs text-slate-500">
                  {m.author_id === user.id
                    ? 'Tú'
                    : m.author_id === report.owner_id
                      ? 'Docente'
                      : 'Familia'}{' '}
                  · {new Date(m.created_at).toLocaleString('es-BO')}
                </p>
                <p className="whitespace-pre-wrap">{m.body}</p>
              </div>
            ))}
            <form onSubmit={send} className="space-y-3">
              <Field
                label="Mensaje"
                multiline
                maxLength={4000}
                required
                value={body}
                onChange={(e) => setBody(e.target.value)}
              />
              <Button type="submit" loading={busy} disabled={!body.trim()}>
                Enviar mensaje
              </Button>
            </form>
          </section>
        </>
      )}
    </main>
  )
}
