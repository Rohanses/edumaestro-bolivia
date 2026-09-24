import { lazy, Suspense } from 'react'
import { BrowserRouter, Routes, Route, Navigate } from 'react-router-dom'
import { AuthProvider, useAuth } from './hooks/useAuth.js'
import { TourProvider } from './hooks/useTour.jsx'
import ErrorBoundary from './components/ErrorBoundary.jsx'
import { ToastProvider } from './components/ui/Toast.jsx'
import Layout from './components/Layout.jsx'
import ActualizarAlCambiarDePantalla from './components/ActualizarAlCambiarDePantalla.jsx'
import Logo from './components/Logo.jsx'

// Páginas con carga diferida (code-splitting): cada ruta es su propio chunk.
const Landing = lazy(() => import('./pages/Landing.jsx'))
const Login = lazy(() => import('./pages/Login.jsx'))
const Register = lazy(() => import('./pages/Register.jsx'))
const RestablecerPassword = lazy(() => import('./pages/RestablecerPassword.jsx'))
const Dashboard = lazy(() => import('./pages/Dashboard.jsx'))
const NuevoPDC = lazy(() => import('./pages/NuevoPDC.jsx'))
const NuevoPDCModular = lazy(() => import('./pages/NuevoPDCModular.jsx'))
const NuevoPDCMultigrado = lazy(() => import('./pages/NuevoPDCMultigrado.jsx'))
const NuevoPDCEspecial = lazy(() => import('./pages/NuevoPDCEspecial.jsx'))
const Historial = lazy(() => import('./pages/Historial.jsx'))
const CuadernoPedagogico = lazy(() => import('./pages/CuadernoPedagogico.jsx'))
const SeguimientoEducativo = lazy(() => import('./pages/SeguimientoEducativo.jsx'))
const PortalFamilias = lazy(() => import('./pages/PortalFamilias.jsx'))
const Biblioteca = lazy(() => import('./pages/Biblioteca.jsx'))
const Tutoriales = lazy(() => import('./pages/Tutoriales.jsx'))
const Perfil = lazy(() => import('./pages/Perfil.jsx'))
const Suscripcion = lazy(() => import('./pages/Suscripcion.jsx'))
const CentroAyuda = lazy(() => import('./pages/CentroAyuda.jsx'))
const Admin = lazy(() => import('./pages/Admin.jsx'))
const Terminos = lazy(() => import('./pages/Terminos.jsx'))
const Privacidad = lazy(() => import('./pages/Privacidad.jsx'))

// Mientras la app arranca gira el propio logo, no un disco anónimo: el maestro
// ve la marca trabajando en vez de una rueda de espera cualquiera.
function Cargando() {
  return (
    <div className="min-h-screen flex items-center justify-center">
      <Logo size={56} girando />
    </div>
  )
}

function RutaProtegida({ children }) {
  const { user, loading } = useAuth()
  if (loading) return <Cargando />
  if (!user) return <Navigate to="/login" replace />
  return children
}

function RutaPublica({ children }) {
  const { user, loading } = useAuth()
  if (loading) return <Cargando />
  if (user) return <Navigate to="/dashboard" replace />
  return children
}

function RutaAdmin({ children }) {
  const { user, profile, loading } = useAuth()
  if (loading) return <Cargando />
  if (user && profile === null) return <Cargando /> // perfil aún cargando
  if (profile?.rol !== 'admin') return <Navigate to="/dashboard" replace />
  return children
}

export default function App() {
  return (
    <ErrorBoundary>
      <ToastProvider>
        <BrowserRouter>
          <ActualizarAlCambiarDePantalla />
          <AuthProvider>
            <TourProvider>
              <Suspense fallback={<Cargando />}>
                <Routes>
                  {/* Portada pública: presenta la app a quien llega sin sesión. */}
                  <Route
                    path="/"
                    element={
                      <RutaPublica>
                        <Landing />
                      </RutaPublica>
                    }
                  />
                  <Route
                    path="/login"
                    element={
                      <RutaPublica>
                        <Login />
                      </RutaPublica>
                    }
                  />
                  <Route
                    path="/register"
                    element={
                      <RutaPublica>
                        <Register />
                      </RutaPublica>
                    }
                  />
                  <Route path="/restablecer" element={<RestablecerPassword />} />
                  {/* Páginas legales: accesibles con o sin sesión. */}
                  <Route path="/terminos" element={<Terminos />} />
                  <Route path="/privacidad" element={<Privacidad />} />
                  <Route
                    element={
                      <RutaProtegida>
                        <Layout />
                      </RutaProtegida>
                    }
                  >
                    <Route path="/dashboard" element={<Dashboard />} />
                    <Route path="/nuevo-pdc" element={<NuevoPDC />} />
                    <Route path="/nuevo-pdc-modular" element={<NuevoPDCModular />} />
                    <Route path="/nuevo-pdc-multigrado" element={<NuevoPDCMultigrado />} />
                    <Route path="/nuevo-pdc-especial" element={<NuevoPDCEspecial />} />
                    <Route path="/historial" element={<Historial />} />
                    <Route path="/cuaderno" element={<CuadernoPedagogico />} />
                    {/* En prueba: el seguimiento educativo sale primero sólo para
                        la cuenta de administración. Cuando esté rodado se saca de
                        aquí y se pone junto a las demás rutas del maestro. */}
                    <Route
                      path="/seguimiento"
                      element={
                        <RutaAdmin>
                          <SeguimientoEducativo />
                        </RutaAdmin>
                      }
                    />
                    <Route
                      path="/familias"
                      element={
                        <RutaAdmin>
                          <PortalFamilias />
                        </RutaAdmin>
                      }
                    />
                    <Route path="/biblioteca" element={<Biblioteca />} />
                    <Route path="/tutoriales" element={<Tutoriales />} />
                    <Route path="/perfil" element={<Perfil />} />
                    <Route path="/suscripcion" element={<Suscripcion />} />
                    <Route path="/ayuda" element={<CentroAyuda />} />
                    <Route
                      path="/admin"
                      element={
                        <RutaAdmin>
                          <Admin />
                        </RutaAdmin>
                      }
                    />
                  </Route>
                  <Route path="*" element={<Navigate to="/dashboard" replace />} />
                </Routes>
              </Suspense>
            </TourProvider>
          </AuthProvider>
        </BrowserRouter>
      </ToastProvider>
    </ErrorBoundary>
  )
}
