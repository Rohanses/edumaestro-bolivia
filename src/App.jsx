import { lazy, Suspense } from 'react'
import { BrowserRouter, Routes, Route, Navigate } from 'react-router-dom'
import { AuthProvider, useAuth } from './hooks/useAuth.js'
import { TourProvider } from './hooks/useTour.jsx'
import ErrorBoundary from './components/ErrorBoundary.jsx'
import { ToastProvider } from './components/ui/Toast.jsx'
import Layout from './components/Layout.jsx'
import RecargaProvider from './components/RecargaProvider.jsx'
import ActualizarAlCambiarDePantalla from './components/ActualizarAlCambiarDePantalla.jsx'
import Logo from './components/Logo.jsx'
import { hayBienvenida } from './lib/registroPasos.js'
import { puedeEntrarAFamilia } from './lib/familiaCerrada.js'
import FamiliaCerrada from './components/FamiliaCerrada.jsx'

// Páginas con carga diferida (code-splitting): cada ruta es su propio chunk.
const Landing = lazy(() => import('./pages/Landing.jsx'))
const Login = lazy(() => import('./pages/Login.jsx'))
const Register = lazy(() => import('./pages/Register.jsx'))
const Bienvenida = lazy(() => import('./pages/Bienvenida.jsx'))
const RestablecerPassword = lazy(() => import('./pages/RestablecerPassword.jsx'))
const Dashboard = lazy(() => import('./pages/Dashboard.jsx'))
const NuevoPDC = lazy(() => import('./pages/NuevoPDC.jsx'))
const NuevoPDCModular = lazy(() => import('./pages/NuevoPDCModular.jsx'))
const NuevoPDCMultigrado = lazy(() => import('./pages/NuevoPDCMultigrado.jsx'))
const NuevoPlanSemestralCEA = lazy(() => import('./pages/NuevoPlanSemestralCEA.jsx'))
const NuevoPDCEspecial = lazy(() => import('./pages/NuevoPDCEspecial.jsx'))
const Historial = lazy(() => import('./pages/Historial.jsx'))
const CuadernoPedagogico = lazy(() => import('./pages/CuadernoPedagogico.jsx'))
const Biblioteca = lazy(() => import('./pages/Biblioteca.jsx'))
const PacksDidacticos = lazy(() => import('./pages/PacksDidacticos.jsx'))
const Tutoriales = lazy(() => import('./pages/Tutoriales.jsx'))
const Perfil = lazy(() => import('./pages/Perfil.jsx'))
const Suscripcion = lazy(() => import('./pages/Suscripcion.jsx'))
const CentroAyuda = lazy(() => import('./pages/CentroAyuda.jsx'))
const Admin = lazy(() => import('./pages/Admin.jsx'))
const Terminos = lazy(() => import('./pages/Terminos.jsx'))
const Privacidad = lazy(() => import('./pages/Privacidad.jsx'))
const Familia = lazy(() => import('./pages/Familia.jsx'))
const FamiliaEntrar = lazy(() => import('./pages/FamiliaEntrar.jsx'))

// Mientras la app arranca gira el propio logo, no un disco anónimo: el maestro
// ve la marca trabajando en vez de una rueda de espera cualquiera.
function Cargando() {
  return (
    <div className="min-h-screen flex items-center justify-center">
      <Logo size={56} girando />
    </div>
  )
}

// Las cuentas del Espacio familia no tienen nada que hacer en el Inicio del
// maestro: van a su propio espacio.
const esFamilia = (profile) => profile?.tipo_cuenta === 'familia'

function RutaProtegida({ children, conBienvenida = false }) {
  const { user, profile, identidad, loading } = useAuth()
  if (loading) return <Cargando />
  if (!user) return <Navigate to="/login" replace />
  // `identidad` = el perfil del servidor o, sin señal, el guardado en el
  // celular: una familia sin internet tampoco entra al espacio del maestro.
  if (esFamilia(identidad)) return <Navigate to="/familia" replace />
  // Google vuelve a /dashboard: quien venía de crear su cuenta sigue en el
  // paso 2 del registro (ver lib/registroPasos.js).
  if (conBienvenida && hayBienvenida()) return <Navigate to="/bienvenida" replace />
  return children
}

function RutaPublica({ children }) {
  const { user, identidad, loading } = useAuth()
  if (loading) return <Cargando />
  if (user && esFamilia(identidad)) return <Navigate to="/familia" replace />
  // Recién registrado: sigue con los pasos 2 y 3 en vez de ir al Inicio.
  if (user) return <Navigate to={hayBienvenida() ? '/bienvenida' : '/dashboard'} replace />
  return children
}

function RutaAdmin({ children }) {
  const { user, profile, loading } = useAuth()
  if (loading) return <Cargando />
  if (user && profile === null) return <Cargando /> // perfil aún cargando
  if (profile?.rol !== 'admin') return <Navigate to="/dashboard" replace />
  return children
}

// Espacio familia cerrado por un rato: solo el administrador pasa.
function FamiliaAbierta({ children }) {
  const { user, profile, loading } = useAuth()
  if (loading) return <Cargando />
  if (user && profile === null) return <Cargando /> // perfil aún cargando
  if (!puedeEntrarAFamilia(profile)) return <FamiliaCerrada />
  return children
}

// Con sesión no hay nada que crear: directo al espacio.
function FamiliaEntrarRuta() {
  const { user, loading } = useAuth()
  if (loading) return <Cargando />
  if (user) return <Navigate to="/familia" replace />
  return <FamiliaEntrar />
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
                  {/* Pasos 2 y 3 del registro: con sesión pero sin el menú. */}
                  <Route
                    path="/bienvenida"
                    element={
                      <RutaProtegida>
                        <Bienvenida />
                      </RutaProtegida>
                    }
                  />
                  <Route path="/restablecer" element={<RestablecerPassword />} />
                  {/* Espacio familia: el padre con su cuenta, sin el menú del maestro. */}
                  <Route
                    path="/familia"
                    element={
                      // El pase se paga con créditos: la recarga por QR va aquí también.
                      <FamiliaAbierta>
                        <RecargaProvider>
                          <Familia />
                        </RecargaProvider>
                      </FamiliaAbierta>
                    }
                  />
                  <Route
                    path="/familia/entrar"
                    element={
                      <FamiliaAbierta>
                        <FamiliaEntrarRuta />
                      </FamiliaAbierta>
                    }
                  />
                  {/* Páginas legales: accesibles con o sin sesión. */}
                  <Route path="/terminos" element={<Terminos />} />
                  <Route path="/privacidad" element={<Privacidad />} />
                  <Route
                    element={
                      <RutaProtegida conBienvenida>
                        <Layout />
                      </RutaProtegida>
                    }
                  >
                    <Route path="/dashboard" element={<Dashboard />} />
                    <Route path="/nuevo-pdc" element={<NuevoPDC />} />
                    <Route path="/nuevo-pdc-modular" element={<NuevoPDCModular />} />
                    <Route path="/nuevo-pdc-multigrado" element={<NuevoPDCMultigrado />} />
                    <Route path="/plan-semestral-cea" element={<NuevoPlanSemestralCEA />} />
                    <Route path="/nuevo-pdc-especial" element={<NuevoPDCEspecial />} />
                    <Route path="/historial" element={<Historial />} />
                    <Route path="/cuaderno" element={<CuadernoPedagogico />} />
                    <Route path="/biblioteca" element={<Biblioteca />} />
                    <Route path="/packs" element={<PacksDidacticos />} />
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
