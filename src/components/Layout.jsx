import { useEffect, useState } from 'react'
import { ponerOrientacionPreferida } from '../lib/formatoPreferido.js'
import { Link, NavLink, Outlet, useLocation } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import Logo from './Logo.jsx'
import SelectorTema from './SelectorTema.jsx'
import { Avatar } from './FotoPerfil.jsx'
import LegalFooter from './LegalFooter.jsx'
import BotonesFlotantes from './BotonesFlotantes.jsx'
import SaldoCreditos from './SaldoCreditos.jsx'
import AvisoSinConexion from './AvisoSinConexion.jsx'
import AvisoSaldoAgotado from './AvisoSaldoAgotado.jsx'
import RecargaProvider from './RecargaProvider.jsx'
import AyudaProvider from './AyudaProvider.jsx'
import AvisoRespuestaSoporte from './AvisoRespuestaSoporte.jsx'

// `movil: true` = va en la barra inferior del móvil (máx. 4 + el botón «Más»).
// El resto se agrupa dentro de «Más» para que la barra no quede apretada.
//
// `grupo` ordena la barra lateral en tres bloques. POR QUÉ (2026-09-13): la barra
// del móvil llevaba Cuaderno y Créditos y dejaba «Historial» dentro de «Más»,
// cuando ahí viven la descarga de lo ya hecho y el siguiente PDC —lo que hace
// volver al maestro cada trimestre—. El Cuaderno casi no aparece en los cobros y
// los Créditos se abren tocando el saldo, que está siempre a la vista arriba.
const ITEMS = [
  {
    to: '/dashboard',
    etiqueta: 'Inicio',
    movil: true,
    icono: (
      <path
        strokeLinecap="round"
        strokeLinejoin="round"
        d="m2.25 12 8.954-8.955a1.126 1.126 0 0 1 1.591 0L21.75 12M4.5 9.75v10.125c0 .621.504 1.125 1.125 1.125H9.75v-4.875c0-.621.504-1.125 1.125-1.125h2.25c.621 0 1.125.504 1.125 1.125V21h4.125c.621 0 1.125-.504 1.125-1.125V9.75"
      />
    ),
  },
  {
    to: '/nuevo-pdc',
    etiqueta: 'Nuevo PDC',
    etiquetaCorta: 'Nuevo',
    grupo: 'planificar',
    // Fuera de la barra del celular (21-11-2026): el botón grande de Inicio ya
    // crea el PDC, y repetirlo en la barra era una opción más para dudar.
    movil: false,
    icono: <path strokeLinecap="round" strokeLinejoin="round" d="M12 4.5v15m7.5-7.5h-15" />,
  },
  {
    to: '/historial',
    etiqueta: 'Mis PDC',
    imagen: '/familia/3d/ic-escribir.webp',
    grupo: 'planificar',
    movil: true,
    icono: (
      <path
        strokeLinecap="round"
        strokeLinejoin="round"
        d="M12 6v6h4.5m4.5 0a9 9 0 1 1-18 0 9 9 0 0 1 18 0Z"
      />
    ),
  },
  {
    to: '/cuaderno',
    etiqueta: 'Cuaderno',
    etiquetaLarga: 'Mi Cuaderno',
    imagen: '/familia/tiendita/cuaderno.webp',
    grupo: 'herramientas',
    // En la barra del celular: es donde se pasa lista y se evalúa cada día, y
    // escondido en «Más» costaba llegar (revisión del recorrido, 30-09-2026).
    movil: true,
    icono: (
      <path
        strokeLinecap="round"
        strokeLinejoin="round"
        d="M9 12h3.75M9 15h3.75M9 18h3.75m3 .75H18a2.25 2.25 0 0 0 2.25-2.25V6.108c0-1.135-.845-2.098-1.976-2.192a48.424 48.424 0 0 0-1.123-.08m-5.801 0c-.065.21-.1.433-.1.664 0 .414.336.75.75.75h4.5a.75.75 0 0 0 .75-.75 2.25 2.25 0 0 0-.1-.664m-5.8 0A2.251 2.251 0 0 1 13.5 2.25H15c1.012 0 1.867.668 2.15 1.586m-5.8 0c-.376.023-.75.05-1.124.08C9.095 4.01 8.25 4.973 8.25 6.108V8.25m0 0H4.875c-.621 0-1.125.504-1.125 1.125v11.25c0 .621.504 1.125 1.125 1.125h9.75c.621 0 1.125-.504 1.125-1.125V9.375c0-.621-.504-1.125-1.125-1.125H8.25Z"
      />
    ),
  },
  {
    to: '/packs',
    etiqueta: 'Packs didácticos',
    grupo: 'herramientas',
    icono: (
      <path
        strokeLinecap="round"
        strokeLinejoin="round"
        d="M20.25 7.5l-.625 10.632a2.25 2.25 0 0 1-2.247 2.118H6.622a2.25 2.25 0 0 1-2.247-2.118L3.75 7.5m8.25 3v6.75m0 0-3-3m3 3 3-3M3.375 7.5h17.25c.621 0 1.125-.504 1.125-1.125v-1.5c0-.621-.504-1.125-1.125-1.125H3.375c-.621 0-1.125.504-1.125 1.125v1.5c0 .621.504 1.125 1.125 1.125Z"
      />
    ),
  },
  {
    to: '/biblioteca',
    etiqueta: 'Biblioteca',
    grupo: 'herramientas',
    icono: (
      <path
        strokeLinecap="round"
        strokeLinejoin="round"
        d="M12 6.042A8.967 8.967 0 0 0 6 3.75c-1.052 0-2.062.18-3 .512v14.25A8.987 8.987 0 0 1 6 18c2.305 0 4.408.867 6 2.292m0-14.25a8.966 8.966 0 0 1 6-2.292c1.052 0 2.062.18 3 .512v14.25A8.987 8.987 0 0 0 18 18a8.967 8.967 0 0 0-6 2.292m0-14.25v14.25"
      />
    ),
  },
  {
    // La única página que puede cobrar no tenía entrada en el menú. Estuvo en la
    // barra del móvil; desde que el saldo está siempre a la vista arriba (y abre
    // la recarga), va en «Mi cuenta» y su lugar en la barra lo ocupa «Mis PDC».
    to: '/suscripcion',
    etiqueta: 'Créditos',
    grupo: 'cuenta',
    icono: (
      <path
        strokeLinecap="round"
        strokeLinejoin="round"
        d="m3.75 13.5 10.5-11.25L12 10.5h8.25L9.75 21.75 12 13.5H3.75Z"
      />
    ),
  },
  {
    // Soporte con entrada propia: el buzón vivía sólo en el pie de página y en
    // toda la vida del producto llegó UN mensaje. Quien tiene un problema no
    // baja a buscarlo; y quien recibe respuesta necesita dónde volver a leerla.
    to: '/ayuda',
    // Con los tutoriales dentro: eran dos entradas para lo mismo, y «Ayuda» sola
    // la abrió una persona en un mes.
    etiqueta: 'Ayuda',
    grupo: 'cuenta',
    icono: (
      <path
        strokeLinecap="round"
        strokeLinejoin="round"
        d="M8.625 9.75a.375.375 0 1 1 .75 0 .375.375 0 0 1-.75 0Zm3.375 0a.375.375 0 1 1 .75 0 .375.375 0 0 1-.75 0Zm3.375 0a.375.375 0 1 1 .75 0 .375.375 0 0 1-.75 0ZM4.5 5.25h15a1.5 1.5 0 0 1 1.5 1.5v7.5a1.5 1.5 0 0 1-1.5 1.5H12l-4.5 3.75V15.75H4.5a1.5 1.5 0 0 1-1.5-1.5v-7.5a1.5 1.5 0 0 1 1.5-1.5Z"
      />
    ),
  },
  {
    // Espacio familia: antes sólo se llegaba por una tarjeta al final de Inicio
    // (y sólo si ya tenías un PDC). El dueño no la encontraba (06-11-2026).
    // «Mis hijos» no era nombre para el área del maestro (dueño, 07-11-2026):
    // es el apoyo en casa de la Estrategia Nacional.
    to: '/familia',
    etiqueta: 'Apoyo en casa',
    grupo: 'cuenta',
    icono: (
      <path
        strokeLinecap="round"
        strokeLinejoin="round"
        d="M15 19.128a9.38 9.38 0 0 0 2.625.372 9.337 9.337 0 0 0 4.121-.952 4.125 4.125 0 0 0-7.533-2.493M15 19.128v-.003c0-1.113-.285-2.16-.786-3.07M15 19.128v.106A12.318 12.318 0 0 1 8.624 21c-2.331 0-4.512-.645-6.374-1.766l-.001-.109a6.375 6.375 0 0 1 11.964-3.07M12 6.375a3.375 3.375 0 1 1-6.75 0 3.375 3.375 0 0 1 6.75 0Zm8.25 2.25a2.625 2.625 0 1 1-5.25 0 2.625 2.625 0 0 1 5.25 0Z"
      />
    ),
  },
  {
    to: '/perfil',
    etiqueta: 'Perfil',
    grupo: 'cuenta',
    icono: (
      <path
        strokeLinecap="round"
        strokeLinejoin="round"
        d="M15.75 6a3.75 3.75 0 1 1-7.5 0 3.75 3.75 0 0 1 7.5 0ZM4.5 20.25a8.25 8.25 0 0 1 15 0v.001H4.5v-.001Z"
      />
    ),
  },
]

const ADMIN_ITEM = {
  to: '/admin',
  etiqueta: 'Admin',
  grupo: 'cuenta',
  icono: (
    <path
      strokeLinecap="round"
      strokeLinejoin="round"
      d="M9.594 3.94c.09-.542.56-.94 1.11-.94h2.593c.55 0 1.02.398 1.11.94l.213 1.281c.063.374.313.686.645.87.074.04.147.083.22.127.324.196.72.257 1.075.124l1.217-.456a1.125 1.125 0 0 1 1.37.49l1.296 2.247a1.125 1.125 0 0 1-.26 1.431l-1.003.827c-.293.241-.438.613-.43.992a7.03 7.03 0 0 1 0 .255c-.008.378.137.75.43.991l1.004.827c.424.35.534.955.26 1.43l-1.298 2.247a1.125 1.125 0 0 1-1.369.491l-1.217-.456c-.355-.133-.75-.072-1.076.124a6.47 6.47 0 0 1-.22.128c-.331.183-.581.495-.644.869l-.213 1.281c-.09.543-.56.94-1.11.94h-2.594c-.55 0-1.019-.398-1.11-.94l-.213-1.281c-.062-.374-.312-.686-.644-.87a6.52 6.52 0 0 1-.22-.127c-.325-.196-.72-.257-1.076-.124l-1.217.456a1.125 1.125 0 0 1-1.369-.49l-1.297-2.247a1.125 1.125 0 0 1 .26-1.431l1.004-.827c.292-.24.437-.613.43-.991a6.93 6.93 0 0 1 0-.255c.007-.38-.138-.751-.43-.992l-1.004-.827a1.125 1.125 0 0 1-.26-1.43l1.297-2.247a1.125 1.125 0 0 1 1.37-.491l1.216.456c.356.133.751.072 1.076-.124.072-.044.146-.086.22-.128.332-.183.582-.495.644-.869l.214-1.28Z"
    />
  ),
}


// Barra lateral de la computadora (dueño, 21-11-2026: «mejora todo hasta los
// botones de la izquierda»). Eran diez entradas en tres bloques; ahora un botón
// para crear el PDC, los dos productos con su imagen y lo demás plegado en
// «Más herramientas», igual que en Inicio.
const PRINCIPALES_PC = ['/dashboard', '/historial', '/cuaderno']
const FUERA_DE_MAS = [...PRINCIPALES_PC, '/nuevo-pdc', '/ayuda', '/perfil']

function MasLateral({ items }) {
  const { pathname } = useLocation()
  const dentro = items.some((i) => pathname.startsWith(i.to))
  const [abierto, setAbierto] = useState(dentro)
  return (
    <div className="mt-2">
      <button
        type="button"
        aria-expanded={abierto || dentro}
        onClick={() => setAbierto((v) => !v)}
        className="flex w-full items-center justify-between rounded-xl px-3.5 py-2.5 text-sm font-medium text-slate-600 hover:bg-card/70"
      >
        <span className="flex items-center gap-3">
          <span aria-hidden="true" className="w-5 text-center">🧰</span>
          Más herramientas
        </span>
        <span aria-hidden="true" className={`transition-transform ${abierto || dentro ? 'rotate-90' : ''}`}>
          ›
        </span>
      </button>
      {(abierto || dentro) && (
        <div className="ml-3 mt-1 flex flex-col gap-0.5 border-l border-border pl-2">
          {items.map((item) => (
            <ItemNav key={item.to} item={item} vertical />
          ))}
        </div>
      )}
      {/* El tema se cambia una vez en la vida: va con lo que se abre a pedido. */}
      {(abierto || dentro) && <SelectorTema className="mt-3" />}
    </div>
  )
}

function ItemNav({ item, vertical, onNavegar }) {
  return (
    <NavLink
      to={item.to}
      onClick={onNavegar}
      className={({ isActive }) =>
        vertical
          ? `flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-sm font-medium transition-all duration-200 ${
              isActive
                ? 'cabecera-inicio font-semibold text-white shadow-sm'
                : 'text-slate-600 hover:bg-card/70 hover:translate-x-0.5'
            }`
          : `flex flex-col items-center gap-0.5 py-2 px-3 text-[11px] font-medium transition-colors ${
              isActive ? 'text-primary' : 'text-slate-500'
            }`
      }
    >
      {vertical && item.imagen ? (
        <img src={item.imagen} alt="" className="-my-1 h-7 w-7 object-contain" />
      ) : (
        <svg
          className="h-5 w-5"
          fill="none"
          viewBox="0 0 24 24"
          stroke="currentColor"
          strokeWidth={1.8}
        >
          {item.icono}
        </svg>
      )}
      {vertical ? (item.etiquetaLarga ?? item.etiqueta) : (item.etiquetaCorta ?? item.etiqueta)}
    </NavLink>
  )
}

export default function Layout() {
  // `identidad` es el perfil del servidor, o el guardado en el equipo cuando no
  // hay señal. Sólo para PINTAR quién es: el saldo sigue mirando `profile`, que
  // es lo único que sabe de verdad cuánto tiene.
  const { profile, identidad } = useAuth()
  const { pathname } = useLocation()
  // El formato de hoja de todos los PDC (formatoPreferido.js), de la cuenta.
  useEffect(() => ponerOrientacionPreferida(profile?.formato_pdc), [profile?.formato_pdc])
  const [masAbierto, setMasAbierto] = useState(false)
  const items = profile?.rol === 'admin' ? [...ITEMS, ADMIN_ITEM] : ITEMS
  // Móvil: 4 accesos principales en la barra + el resto dentro de «Más».
  const principales = items.filter((i) => i.movil)
  const secundarios = items.filter((i) => !i.movil)

  return (
    // El modal de recarga vive aquí arriba a propósito: cualquier pantalla de
    // dentro puede abrirlo con `useRecarga()` sin navegar a otro sitio, que es
    // lo que hacía perder el hilo —y la compra— a mitad de un PDC.
    <RecargaProvider>
      <AyudaProvider>
        <div className="min-h-screen md:flex">
          {/* Sidebar escritorio */}
          <aside className="glass hidden md:flex md:flex-col md:w-60 md:shrink-0 border-y-0 border-l-0 p-4 sticky top-0 h-screen rounded-none">
            <Logo size={40} conNombre className="mb-6 px-1" />
            <Link
              to="/nuevo-pdc"
              className="mb-4 flex items-center justify-center gap-2 rounded-2xl bg-primary px-4 py-3 text-sm font-bold text-white shadow-sm transition-colors hover:bg-primary-dark active:scale-[0.98]"
            >
              <span aria-hidden="true" className="text-lg leading-none">＋</span> Crear PDC
            </Link>
            {/* Sin overflow: con tres entradas ya no hace falta, y recortaba el
                selector de tema, que es más ancho que la barra. */}
            <nav className="flex flex-col gap-1">
              {PRINCIPALES_PC.map((to) => items.find((i) => i.to === to))
                .filter(Boolean)
                .map((item) => (
                  <ItemNav key={item.to} item={item} vertical />
                ))}
              <MasLateral items={items.filter((i) => !FUERA_DE_MAS.includes(i.to))} />
            </nav>
            <div className="mt-auto pt-4">
              {items
                .filter((i) => i.to === '/ayuda')
                .map((item) => (
                  <ItemNav key={item.to} item={item} vertical />
                ))}
            </div>
            <div className="px-1.5 pt-4 border-t border-border">
              <Link to="/perfil" className="flex items-center gap-2" title="Mi perfil">
                <Avatar
                  url={identidad?.avatar_url}
                  nombre={identidad?.nombre_completo}
                  email={identidad?.email}
                  size={34}
                />
                <p className="min-w-0 flex-1 truncate text-sm font-medium text-slate-700">
                  {identidad?.nombre_completo || 'Docente'}
                </p>
              </Link>
              <SaldoCreditos profile={profile} className="mt-1" />
            </div>
          </aside>

          {/* Contenido */}
          <main className="flex-1 pb-20 md:pb-8">
            <AvisoSinConexion />
            {/* En móvil la barra lateral no existe (`hidden md:flex`), así que el
            saldo no se veía en ninguna parte y el maestro sólo se enteraba al
            chocar con el muro. Esta tira lo pone siempre a la vista. */}
            <div className="sticky top-0 z-20 flex items-center justify-between bg-[#1b2560] px-4 py-2 md:hidden">
              {/* En el celular la marca no aparecía en NINGUNA pantalla: el logo
                  vive en la barra lateral, que es sólo de escritorio. Aquí va,
                  en la única tira que el maestro ve siempre. */}
              <Logo size={28} conNombre claro />
              <SaldoCreditos profile={profile} />
            </div>
            <div className="mx-auto max-w-4xl px-4 pt-6 md:px-8">
              {/* Responder no sirve de nada si el maestro no se entera: no vuelve
              solo a mirar la pantalla de ayuda. En el Inicio lo avisa la campana
              de la cabecera azul, que además quedaría encima del aviso. */}
              {pathname !== '/dashboard' && <AvisoRespuestaSoporte />}
              <Outlet />
              <LegalFooter className="mt-10 mb-2 hidden md:block" />
              {/* En el celular el pie completo (contacto, redes, aviso legal) ocupaba
              media pantalla al final de cada página: queda en una línea y el
              completo sigue en la computadora y en Ayuda (31-10-2026). */}
              <p className="mt-8 mb-2 text-center text-xs text-slate-500 md:hidden">
                <Link to="/terminos">Términos</Link> · <Link to="/privacidad">Privacidad</Link> ·{' '}
                <Link to="/ayuda">Ayuda y WhatsApp</Link>
              </p>
            </div>
          </main>

          {/* Panel «Más» (móvil): accesos secundarios agrupados */}
          {masAbierto && (
            <>
              <button
                type="button"
                aria-label="Cerrar menú"
                onClick={() => setMasAbierto(false)}
                className="fixed inset-0 z-30 bg-slate-900/30 md:hidden"
              />
              <div className="glass fixed inset-x-3 bottom-20 z-40 rounded-2xl p-2 shadow-lg md:hidden">
                <div className="grid grid-cols-3 gap-1">
                  {secundarios.map((item) => (
                    <ItemNav key={item.to} item={item} onNavegar={() => setMasAbierto(false)} />
                  ))}
                </div>
                <SelectorTema className="mt-2 border-t border-border pt-2" />
              </div>
            </>
          )}

          {/* Bottom nav móvil: 4 principales + «Más» */}
          <nav className="glass fixed bottom-0 inset-x-0 z-40 flex justify-around border-x-0 border-b-0 rounded-none pb-[env(safe-area-inset-bottom)] md:hidden">
            {principales.map((item) => (
              <ItemNav key={item.to} item={item} onNavegar={() => setMasAbierto(false)} />
            ))}
            {secundarios.length > 0 && (
              <button
                type="button"
                aria-expanded={masAbierto}
                onClick={() => setMasAbierto((v) => !v)}
                className={`flex flex-col items-center gap-0.5 px-3 py-2 text-[11px] font-medium transition-colors ${
                  masAbierto ? 'text-primary' : 'text-slate-500'
                }`}
              >
                <svg
                  className="h-5 w-5"
                  fill="none"
                  viewBox="0 0 24 24"
                  stroke="currentColor"
                  strokeWidth={1.8}
                >
                  <path
                    strokeLinecap="round"
                    strokeLinejoin="round"
                    d="M6.75 12a.75.75 0 1 1-1.5 0 .75.75 0 0 1 1.5 0Zm6 0a.75.75 0 1 1-1.5 0 .75.75 0 0 1 1.5 0Zm6 0a.75.75 0 1 1-1.5 0 .75.75 0 0 1 1.5 0Z"
                  />
                </svg>
                Más
              </button>
            )}
          </nav>

          {/* Avisa en el momento en que se agota el saldo, venga el gasto del flujo
          que venga. */}
          <AvisoSaldoAgotado />

          {/* En el celular, el botón flotante de WhatsApp tapaba tarjetas y botones
              en todas las pantallas (antes sólo se ocultaba en el editor). Ahí
              WhatsApp queda en el pie y en Ayuda (31-10-2026). */}
          <BotonesFlotantes ocultarEnCelular />
        </div>
      </AyudaProvider>
    </RecargaProvider>
  )
}
