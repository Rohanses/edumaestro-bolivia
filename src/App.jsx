import { lazy, Suspense, useEffect, useState } from 'react'
import { BrowserRouter, Routes, Route, Navigate, useLocation } from 'react-router-dom'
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
import IrAChispa, { CuentaDeMaestro, IrAMaestros } from './components/IrAChispa.jsx'
import { marcarCuentaFamilia } from './lib/familiaQueries.js'
import AvisosChispa from './components/AvisosChispa.jsx'
import { CHISPA_ACTIVA, URL_MAESTROS, esChispa, esRutaDeMaestro } from './lib/sitio.js'
import { POA_ABIERTO } from './lib/poa/poa.js'

// ¿pdcfaster.com (maestros) o chispa.pdcfaster.com (niños y familias)? Se
// decide una vez, al abrir: la dirección no cambia sin recargar la página.
const EN_CHISPA = esChispa()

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
const Direccion = lazy(() => import('./pages/Direccion.jsx'))
const MiColegio = lazy(() => import('./pages/MiColegio.jsx'))
const UnirmeColegio = lazy(() => import('./pages/UnirmeColegio.jsx'))
const Poa = lazy(() => import('./pages/Poa.jsx'))
const PoaRecibir = lazy(() => import('./pages/PoaRecibir.jsx'))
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
  const { user, identidad, loading } = useAuth()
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

// El pase se paga con créditos: la recarga por QR va aquí también.
const EspacioFamilia = () => (
  <FamiliaAbierta>
    <RecargaProvider>
      <Familia />
    </RecargaProvider>
  </FamiliaAbierta>
)

const EntradaFamilia = () => (
  <FamiliaAbierta>
    <FamiliaEntrarRuta />
  </FamiliaAbierta>
)

// Separación de maestros y familias (dueño, 17-12-2026: «sepáralo bien para
// los usuarios»: el maestro nunca ve CHISPAS y la familia nunca ve las
// pantallas del maestro). El administrador ve las dos.
const veLasDos = (perfil) => perfil?.rol === 'admin'

/**
 * En CHISPAS sólo entran cuentas de familia. Una cuenta recién creada aquí
 * todavía puede venir como de maestro (Google la crea antes de marcarla):
 * se intenta marcar una vez; la base sólo lo acepta en una cuenta nueva y sin
 * PDC, así que un maestro de verdad queda como maestro y se le indica el camino.
 */
function SoloFamilias({ children }) {
  const { user, identidad, loading, refreshProfile } = useAuth()
  const [revisado, setRevisado] = useState(false)
  const pasa = !user || esFamilia(identidad) || veLasDos(identidad)
  useEffect(() => {
    if (loading || pasa || !identidad || revisado) return
    let vivo = true
    marcarCuentaFamilia()
      .then(async (ok) => {
        if (ok) await refreshProfile?.()
      })
      .finally(() => vivo && setRevisado(true))
    return () => {
      vivo = false
    }
  }, [loading, pasa, identidad, revisado, refreshProfile])
  if (loading || (user && !identidad)) return <Cargando />
  if (pasa) return children
  if (!revisado) return <Cargando />
  return <CuentaDeMaestro />
}

/**
 * En pdcfaster.com, /familia lleva a CHISPAS a las familias y a quien llega
 * sin sesión (un enlace de invitación). Un maestro con sesión vuelve a su Inicio.
 */
function PuertaFamilias() {
  const { user, identidad, loading } = useAuth()
  if (loading || (user && !identidad)) return <Cargando />
  if (user && !esFamilia(identidad) && !veLasDos(identidad))
    return <Navigate to="/dashboard" replace />
  return <IrAChispa />
}

// En CHISPA, una pantalla del maestro (un enlace viejo, «Soy maestro») se abre
// en pdcfaster.com; cualquier otra cosa vuelve a la portada de CHISPA.
function FueraDeChispa() {
  const { pathname, search } = useLocation()
  if (esRutaDeMaestro(pathname)) return <IrAMaestros url={`${URL_MAESTROS}${pathname}${search}`} />
  return <Navigate to="/" replace />
}

/**
 * CHISPA (chispa.pdcfaster.com): sólo la entrada de familias, su espacio y lo
 * legal. Nada del maestro, para que nadie se confunda de puerta (dueño,
 * 16-12-2026). La portada ES la entrada: con sesión, directo al espacio.
 */
function RutasChispa() {
  return (
    <Routes>
      <Route
        path="/"
        element={
          <SoloFamilias>
            <EntradaFamilia />
          </SoloFamilias>
        }
      />
      <Route
        path="/familia"
        element={
          <SoloFamilias>
            <EspacioFamilia />
          </SoloFamilias>
        }
      />
      <Route path="/familia/entrar" element={<Navigate to="/" replace />} />
      <Route path="/restablecer" element={<RestablecerPassword />} />
      <Route path="/terminos" element={<Terminos />} />
      <Route path="/privacidad" element={<Privacidad />} />
      <Route path="*" element={<FueraDeChispa />} />
    </Routes>
  )
}

export default function App() {
  return (
    <ErrorBoundary>
      <ToastProvider>
        <BrowserRouter>
          <ActualizarAlCambiarDePantalla />
          {EN_CHISPA && <AvisosChispa />}
          <AuthProvider>
            <TourProvider>
              <Suspense fallback={<Cargando />}>
                {EN_CHISPA ? (
                  <RutasChispa />
                ) : (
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
                      element={CHISPA_ACTIVA ? <PuertaFamilias /> : <EspacioFamilia />}
                    />
                    <Route
                      path="/familia/entrar"
                      element={CHISPA_ACTIVA ? <PuertaFamilias /> : <EntradaFamilia />}
                    />
                    {/* Páginas legales: accesibles con o sin sesión. */}
                    <Route path="/terminos" element={<Terminos />} />
                    <Route path="/privacidad" element={<Privacidad />} />
                    {/* El enlace del POA que el director manda a sus maestros: con o sin sesión,
                        porque el paso por /login perdería lo que va después del «#». */}
                    <Route path="/poa/recibir" element={<PoaRecibir />} />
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
                      {/* Módulo Dirección: sólo el administrador hasta que se apruebe abrirlo. */}
                      <Route
                        path="/direccion"
                        element={
                          <RutaAdmin>
                            <Direccion />
                          </RutaAdmin>
                        }
                      />
                      {/* Canjear el código de la dirección (datos por colegio, paso 3):
                          cerrado como Dirección hasta que el dueño lo abra. */}
                      <Route
                        path="/unirme"
                        element={
                          <RutaAdmin>
                            <UnirmeColegio />
                          </RutaAdmin>
                        }
                      />
                      {/* Lo que ve la familia en el colegio (recojo): sólo el administrador por ahora. */}
                      <Route
                        path="/mi-colegio"
                        element={
                          <RutaAdmin>
                            <MiColegio />
                          </RutaAdmin>
                        }
                      />
                      {/* POA del colegio: sólo el administrador hasta que el dueño lo abra (POA_ABIERTO). */}
                      <Route
                        path="/poa"
                        element={
                          POA_ABIERTO ? (
                            <Poa />
                          ) : (
                            <RutaAdmin>
                              <Poa />
                            </RutaAdmin>
                          )
                        }
                      />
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
                )}
              </Suspense>
            </TourProvider>
          </AuthProvider>
        </BrowserRouter>
      </ToastProvider>
    </ErrorBoundary>
  )
}
