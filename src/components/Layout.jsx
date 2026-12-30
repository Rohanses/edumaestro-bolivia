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
    imagen: '/buho/ic-casa.webp',
    etiqueta: 'Inicio',
    movil: true,
  },
  {
    to: '/nuevo-pdc',
    imagen: '/familia/3d/ic-escribir.webp',
    etiqueta: 'Nuevo PDC',
    etiquetaCorta: 'Nuevo',
    grupo: 'planificar',
    // Fuera de la barra del celular (21-11-2026): el botón grande de Inicio ya
    // crea el PDC, y repetirlo en la barra era una opción más para dudar.
    movil: false,
  },
  {
    to: '/historial',
    etiqueta: 'Mis PDC',
    imagen: '/buho/ic-hoja.webp',
    grupo: 'planificar',
    movil: true,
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
  },
  {
    to: '/packs',
    imagen: '/familia/3d/ic-regalo.webp',
    etiqueta: 'Packs didácticos',
    grupo: 'herramientas',
  },
  {
    to: '/biblioteca',
    imagen: '/familia/3d/ic-libro-abierto.webp',
    etiqueta: 'Biblioteca',
    grupo: 'herramientas',
  },
  {
    // Para el director (29-12-2026): el POA de la unidad educativa paso a paso.
    // Va en Herramientas y no en la barra del celular: lo usa poca gente, unas
    // veces al año.
    to: '/poa',
    imagen: '/buho/ic-calendario.webp',
    etiqueta: 'POA del colegio',
    grupo: 'herramientas',
  },
  {
    // La única página que puede cobrar no tenía entrada en el menú. Estuvo en la
    // barra del móvil; desde que el saldo está siempre a la vista arriba (y abre
    // la recarga), va en «Mi cuenta» y su lugar en la barra lo ocupa «Mis PDC».
    to: '/suscripcion',
    imagen: '/familia/3d/ic-rayo.webp',
    etiqueta: 'Créditos',
    grupo: 'cuenta',
  },
  {
    // Soporte con entrada propia: el buzón vivía sólo en el pie de página y en
    // toda la vida del producto llegó UN mensaje. Quien tiene un problema no
    // baja a buscarlo; y quien recibe respuesta necesita dónde volver a leerla.
    to: '/ayuda',
    imagen: '/buho/ic-mensaje.webp',
    // Con los tutoriales dentro: eran dos entradas para lo mismo, y «Ayuda» sola
    // la abrió una persona en un mes.
    etiqueta: 'Ayuda',
    grupo: 'cuenta',
  },
  {
    to: '/perfil',
    imagen: '/buho/ic-perfil.webp',
    etiqueta: 'Perfil',
    grupo: 'cuenta',
  },
]

const ADMIN_ITEM = {
  to: '/admin',
  imagen: '/buho/ic-engranaje.webp',
  etiqueta: 'Admin',
  grupo: 'cuenta',
}

// Barra lateral de la computadora (dueño, 21-11-2026: «mejora todo hasta los
// botones de la izquierda»). Eran diez entradas en tres bloques; ahora un botón
// para crear el PDC, los dos productos con su imagen y lo demás plegado en
// «Más herramientas», igual que en Inicio.
// La caja de herramientas: «Más» en la barra del celular y «Más herramientas» al costado.
const IMAGEN_MAS = '/familia/3d/cosas/caja.webp'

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
          <img src={IMAGEN_MAS} alt="" aria-hidden="true" className="-my-1 h-7 w-7 object-contain" />
          Más herramientas
        </span>
        <span
          aria-hidden="true"
          className={`transition-transform ${abierto || dentro ? 'rotate-90' : ''}`}
        >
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
                ? 'nav-buho-activo font-bold'
                : 'text-slate-600 hover:bg-card/70 hover:translate-x-0.5'
            }`
          : `flex flex-col items-center gap-0.5 px-3 pb-1.5 pt-1.5 text-[11px] font-medium transition-colors ${
              isActive ? 'nav-buho-abajo-activo' : 'text-slate-500'
            }`
      }
    >
      {/* Dibujo 3D de arcilla (estilo búho, 30-12-2026) también en la barra del
          celular: las líneas finas de antes eran lo único que no tenía el estilo. */}
      <img
        src={item.imagen}
        alt=""
        aria-hidden="true"
        draggable="false"
        decoding="async"
        className={vertical ? '-my-1 h-7 w-7 object-contain' : 'icono-barra h-7 w-7 object-contain'}
      />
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
          <aside className="chat-buho hidden md:flex md:flex-col md:w-60 md:shrink-0 p-4 sticky top-0 h-screen">
            <Logo size={40} conNombre className="mb-6 px-1" />
            <Link
              to="/nuevo-pdc"
              className="arcilla-principal mb-4 flex items-center justify-center gap-2 px-4 text-sm"
            >
              <span aria-hidden="true" className="text-lg leading-none">
                ＋
              </span>{' '}
              Crear PDC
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
          <main className="fondo-buho flex-1 pb-20 md:pb-8">
            <AvisoSinConexion />
            {/* En móvil la barra lateral no existe (`hidden md:flex`), así que el
            saldo no se veía en ninguna parte y el maestro sólo se enteraba al
            chocar con el muro. Esta tira lo pone siempre a la vista. */}
            <div className="chat-buho barra-buho sticky top-0 z-20 flex items-center justify-between px-4 py-2 md:hidden">
              {/* En el celular la marca no aparecía en NINGUNA pantalla: el logo
                  vive en la barra lateral, que es sólo de escritorio. Aquí va,
                  en la única tira que el maestro ve siempre. */}
              <Logo size={28} conNombre />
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
              <div className="chat-buho tarjeta-buho fixed inset-x-3 bottom-20 z-40 p-2 shadow-lg md:hidden">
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
          <nav className="chat-buho barra-buho barra-buho-abajo fixed bottom-0 inset-x-0 z-40 flex justify-around pb-[env(safe-area-inset-bottom)] md:hidden">
            {principales.map((item) => (
              <ItemNav key={item.to} item={item} onNavegar={() => setMasAbierto(false)} />
            ))}
            {secundarios.length > 0 && (
              <button
                type="button"
                aria-expanded={masAbierto}
                onClick={() => setMasAbierto((v) => !v)}
                className={`flex flex-col items-center gap-0.5 px-3 pb-1.5 pt-1.5 text-[11px] font-medium transition-colors ${
                  masAbierto ? 'nav-buho-abajo-activo' : 'text-slate-500'
                }`}
              >
                <img
                  src={IMAGEN_MAS}
                  alt=""
                  aria-hidden="true"
                  draggable="false"
                  className="icono-barra h-7 w-7 object-contain"
                />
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
