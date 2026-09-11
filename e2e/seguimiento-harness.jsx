// Entrada exclusiva del servidor de desarrollo para E2E con datos ficticios.
// Vite no la incluye en dist ni crea una vía alternativa de autenticación.
import { createRoot } from 'react-dom/client'
import { BrowserRouter } from 'react-router-dom'
import { EspacioEducativo } from '../src/pages/SeguimientoEducativo.jsx'
import '../src/index.css'
import { importarLote, listar } from '../src/lib/seguimiento/store.js'
const localList =
  import.meta.env.DEV && new URLSearchParams(location.search).get('lista') === 'local'
const userId = localList ? 'demo-lista-local' : 'demo-test'
const client = {
  auth: { getUser: async () => ({ data: { user: { id: userId } } }) },
  rpc: async () => ({ error: { code: 'PGRST202' } }),
  from: () => ({ select: () => ({ order: () => ({ limit: async () => ({ data: [] }) }) }) }),
}
async function start() {
  if (localList && !(await listar(userId, true)).length) {
    const files = import.meta.glob('./private/lista.json')
    const load = files['./private/lista.json']
    if (!load) throw new Error('Prepara la lista local con scripts/preparar-lista-local.mjs.')
    const { default: data } = await load()
    await importarLote(
      userId,
      data.students.map((student) => ({ ...student, source: data.source })),
    )
  }
  createRoot(document.getElementById('root')).render(
    <BrowserRouter>
      <div className="p-5 sm:p-10">
        {localList && (
          <p className="mb-5 rounded-lg border p-3 font-medium">
            Prueba local con tu lista · Datos guardados en este navegador · Sin conexión con
            Supabase
          </p>
        )}
        <EspacioEducativo userId={userId} client={client} />
      </div>
    </BrowserRouter>,
  )
}
start().catch((error) => {
  document.getElementById('root').textContent = error.message
})
