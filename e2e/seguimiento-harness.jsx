// Entrada exclusiva del servidor de desarrollo para E2E con datos ficticios.
// Vite no la incluye en dist ni crea una vía alternativa de autenticación.
import { createRoot } from 'react-dom/client'
import { BrowserRouter } from 'react-router-dom'
import { EspacioEducativo } from '../src/pages/SeguimientoEducativo.jsx'
import '../src/index.css'
const client = {
  auth: { getUser: async () => ({ data: { user: { id: 'demo-test' } } }) },
  rpc: async () => ({ error: { code: 'PGRST202' } }),
  from: () => ({ select: () => ({ order: () => ({ limit: async () => ({ data: [] }) }) }) }),
}
createRoot(document.getElementById('root')).render(
  <BrowserRouter>
    <div className="p-5 sm:p-10">
      <EspacioEducativo userId="demo-test" client={client} />
    </div>
  </BrowserRouter>,
)
