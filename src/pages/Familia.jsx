import { useCallback, useEffect, useRef, useState } from 'react'
import { Link, Navigate } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { useRecarga } from '../hooks/recargaContext.js'
import Logo from '../components/Logo.jsx'
import Button from '../components/ui/Button.jsx'
import JuegosFamilia from '../components/familia/JuegosFamilia.jsx'
import FamiliaSecundaria from '../components/familia/FamiliaSecundaria.jsx'
import PasarDeCurso from '../components/familia/PasarDeCurso.jsx'
import {
  ETAPAS,
  MOMENTOS,
  RESULTADOS,
  actividadDeCasa,
  codigoValido,
  etapaFamilia,
  formatoCodigo,
  nombreLegible,
  semanaDe,
} from '../lib/familia.js'
import { hayEntradaFamilia, limpiarEntradaFamilia } from '../lib/familiaEntrada.js'
import {
  codigoPendiente,
  limpiarCodigoPendiente,
  tomarCodigoDeLaUrl,
} from '../lib/codigoPendiente.js'
import {
  agregarHijo,
  desvincular,
  marcarCuentaFamilia,
  misHijos,
  misHijosPropios,
  misRegistros,
  registrarResultado,
  sugerirUnidades,
  unirHijoConCodigo,
  vincularCodigo,
  canjearInvitacion,
  verInvitacion,
} from '../lib/familiaQueries.js'
import {
  COMO_LE_VA,
  DEPARTAMENTOS_BOLIVIA,
  HIJO_VACIO,
  actividadDeAprendizaje,
  aprendizajePorId,
  aprendizajesDelHijo,
  cargarActividadesAprendizaje,
  cursoDelHijo,
  erroresHijo,
  filaHijo,
  hijoRepetido,
} from '../lib/familiaHijos.js'
import { actividadSecundaria, capacidadFamilia } from '../lib/familiaSecundaria/capacidades.js'
import { AREAS_REFUERZO } from '../lib/rutaRefuerzoDatos.js'
import { esAprendizaje, esGeneral } from '../lib/refuerzoCasa.js'
import { traducirError } from '../lib/traducirError.js'
import { estadoPaseHijo } from '../lib/paseFamilia.js'
import { esIlimitado } from '../lib/planes.js'
import {
  HIJOS_PROMO,
  PROMO_ILIMITADO,
  ULTIMO_DIA_FAMILIA_TEXTO,
  ULTIMO_DIA_TEXTO,
  VENCE_TEXTO,
  hijosPagadosDe,
  promoAbierta,
} from '../lib/promoIlimitado.js'
import { fetchMisPromosAprobadas } from '../lib/pagosQueries.js'
import { QUE_ES, QUE_ES_SECUNDARIA, REGLAS } from '../lib/guiaFamilia.js'
import { cargarProgreso } from '../lib/juegosFamilia/progreso.js'
import { INVITA_EN_CERO, fraseKusi } from '../lib/juegosFamilia/kusiHabla.js'
import { leerMascota, mascotaDe } from '../lib/juegosFamilia/mascota.js'
import { MATERIAS, totalMonedas } from '../lib/juegosFamilia/escalera.js'
import { ALDEA, aldeaDe } from '../lib/aldeaNavidena.js'
import { usePantallaFamilia } from '../lib/historialFamilia.js'
import { ICONO_MATERIA, img3d } from '../lib/juegosFamilia/imagenes3d.js'

/**
 * El Espacio familia (ver lib/familia.js). Pensado para el celular del papá o
 * la mamá: una columna, botones grandes, sin el menú del maestro.
 */
const NAV_INICIO = { vista: 'inicio', hijo: '' }
// Las pantallas de un hijo dependen de cuál; las demás son las mismas para todos.
const claveNav = (n) =>
  ['aprendizajes', 'patio', 'aldea', 'actividad', 'actividadPropia'].includes(n.vista)
    ? `${n.vista}|${n.hijo}`
    : n.vista

export default function Familia() {
  const { user, loading, identidad, profile, refreshProfile, signOut } = useAuth()
  const { abrirRecarga } = useRecarga()
  const [hijos, setHijos] = useState(null)
  const [registros, setRegistros] = useState([])
  const [error, setError] = useState('')
  const [sinActivar, setSinActivar] = useState(false)
  // Cada pantalla deja su paso en el historial: el atrás del celular vuelve a
  // la pantalla anterior del Espacio familia, no al Inicio del maestro
  // (lib/historialFamilia.js).
  const [nav, irA] = usePantallaFamilia(0, NAV_INICIO, { clave: claveNav })
  const { vista, hijo: hijoActivo } = nav
  const setVista = useCallback((v, op) => irA((n) => ({ ...n, vista: v }), op), [irA])
  const abrirHijo = (id, v) => irA({ vista: v, hijo: id })
  // El QR del pack «La tiendita del curso» (/familia?juego=tiendita) entra
  // directo a los juegos del hijo; JuegosFamilia abre la tiendita y limpia la URL.
  const [porQr, setPorQr] = useState(() => {
    try {
      return new URLSearchParams(window.location.search).get('juego') === 'tiendita'
    } catch {
      return false
    }
  })
  // Hijos que el padre agregó solo. `null` mientras la tabla no exista (el
  // frontend sale antes que la migración): entonces sólo se entra con código.
  const [propios, setPropios] = useState(null)
  const [practica, setPractica] = useState(null)
  // Cuántos hijos abre la promo que pagó la cuenta (por estudiante desde el
  // 15-11-2026). Mientras no se sabe, los HIJOS_PROMO de siempre.
  const [hijosPagados, setHijosPagados] = useState(HIJOS_PROMO)
  // El enlace del maestro (/familia?codigo=…): se guarda antes de mandar a
  // crear la cuenta y, al volver, el código ya está puesto.
  const [conCodigo, setConCodigo] = useState(() => tomarCodigoDeLaUrl() || codigoPendiente())

  const cargar = useCallback(async () => {
    try {
      const [h, r, p] = await Promise.all([
        misHijos(),
        misRegistros(),
        misHijosPropios().catch((err) => {
          if (err.sinActivar) return null
          throw err
        }),
      ])
      setHijos(h)
      setRegistros(r)
      setPropios(p ? p.map(conNombreLegible) : p)
      setError('')
      const pendiente = codigoPendiente()
      if (pendiente && h.some((x) => x.codigo === pendiente)) {
        // Ya estaba unido (volvió a tocar el enlace): directo a su Inicio.
        limpiarCodigoPendiente()
        setConCodigo('')
      } else if (pendiente) setVista('vincular', { reemplazar: !h.length && !p?.length })
      else if (!h.length && !p?.length) setVista(p ? 'agregar' : 'vincular', { reemplazar: true })
    } catch (err) {
      if (err.sinActivar) setSinActivar(true)
      else setError(traducirError(err))
      setHijos([])
    }
  }, [setVista])

  const ilimitado = esIlimitado(profile)
  useEffect(() => {
    if (!ilimitado) return
    let vivo = true
    fetchMisPromosAprobadas().then((claves) => {
      // Sin comprobante de promo (plan puesto a mano desde el panel): lo de siempre.
      if (vivo) setHijosPagados(hijosPagadosDe(claves) || HIJOS_PROMO)
    })
    return () => {
      vivo = false
    }
  }, [ilimitado])

  useEffect(() => {
    if (!user) return
    // Volvió de crear su cuenta con Google desde aquí: se marca como familia.
    if (hayEntradaFamilia()) {
      limpiarEntradaFamilia()
      marcarCuentaFamilia().then((ok) => ok && refreshProfile())
    }
    Promise.resolve().then(cargar)
  }, [user, cargar, refreshProfile])

  if (loading)
    return (
      <Pantalla>
        <p className="py-10 text-center text-slate-500">Cargando…</p>
      </Pantalla>
    )
  if (!user) return <Navigate to="/familia/entrar" replace />

  const nombre = String(identidad?.nombre_completo ?? '').split(' ')[0]
  const hijo = hijos?.find((h) => h.codigo === hijoActivo)
  // Por el QR, con un solo hijo se entra directo; con varios, la familia elige.
  const propio =
    propios?.find((h) => h.id === hijoActivo) ??
    (porQr && !hijoActivo && propios?.length === 1 ? propios[0] : undefined)
  // El pase es de cada hijo (dueño, 31-10-2026). Al pagar, el hijo vuelve con
  // su `pase_hasta` nuevo y se reemplaza en la lista: los juegos se abren ya.
  // El administrador nunca ve el candado ni el cobro (dueño, 06-11-2026): tiene
  // que poder probar todo, igual que no gasta créditos en los PDC.
  // Lo mismo una cuenta con acceso ilimitado vigente (promo hasta el 31-12,
  // lib/promoIlimitado.js): todos sus hijos juegan sin Pase.
  // La promo cubre a los primeros hijos registrados: HIJOS_PROMO con la del
  // maestro o la de familia de antes, y los que se pagaron con la de familia
  // por estudiante (15-11-2026). Desde el siguiente se paga el Pase de siempre.
  const indiceHijo = propio ? (propios ?? []).findIndex((h) => h.id === propio.id) : -1
  const sinCobro =
    profile?.rol === 'admin' || (ilimitado && indiceHijo >= 0 && indiceHijo < hijosPagados)
  const pase = propio ? estadoPaseHijo(propio, undefined, { admin: sinCobro }) : null
  // Refuerzo en casa (08-11-2026): el aprendizaje que mandó su maestro con el código.
  const delCodigo = propio?.codigo ? hijos?.find((h) => h.codigo === propio.codigo) : null
  const encargo =
    delCodigo && esAprendizaje(delCodigo.ind_id)
      ? { id: delCodigo.ind_id, docente: delCodigo.docente_nombre ?? '' }
      : null
  const alPagar = (h) => {
    if (h?.id) setPropios((ps) => (ps ?? []).map((x) => (x.id === h.id ? conNombreLegible(h) : x)))
    refreshProfile()
  }
  // Hasta el 31-12 la familia paga SÓLO la promo por hijo, con QR y sin
  // créditos (dueño, 15-11-2026): la pantalla del pase la ofrece a ella. Lo de
  // créditos (06-11-2026) queda para cuando cierre la promo.
  const promoFamilia = promoAbierta(undefined, { familia: true })
  const cuenta = {
    saldo: profile?.creditos ?? 0,
    admin: sinCobro,
    promo: promoFamilia,
    pagados: ilimitado ? hijosPagados : 0,
    onRecargar: () =>
      abrirRecarga(promoFamilia ? 'promo-familia' : 'familia-pase', {
        hijos: (propios ?? []).length,
        // Ya pagó la promo: el hermano nuevo se suma a Bs 20 (15-11-2026).
        pagados: ilimitado ? hijosPagados : 0,
      }),
  }
  // Un hijo propio que ya se unió con el código del maestro se muestra una sola
  // vez: con lo que manda el maestro.
  const codigosVinculados = new Set((hijos ?? []).map((h) => h.codigo))
  const propiosSueltos = (propios ?? []).filter(
    (h) => !h.codigo || !codigosVinculados.has(h.codigo),
  )
  const hayHijos = Boolean(hijos?.length || propiosSueltos.length)
  const conPromo = (propios ?? []).some((h) => estadoPaseHijo(h).estado !== 'prueba')
  // Familias importadas por el admin (ya pagaron fuera): con todos sus hijos
  // con pase vigente no se les vuelve a ofrecer la promo (15-11-2026).
  const todosPagados =
    Boolean(propiosSueltos.length) &&
    propiosSueltos.every((h) => estadoPaseHijo(h).estado === 'pase')
  const lugarConocido = propios?.find((h) => h.departamento && h.municipio)
  // A dónde lleva el «← Volver» de arriba: el código y «agrégalo tú» vuelven a
  // la elección; lo demás, al Inicio. Sin hijos todavía no hay Inicio al que ir.
  const atras =
    vista === 'inicio'
      ? null
      : (vista === 'vincular' || vista === 'nuevoHijo') && propios
        ? 'agregar'
        : hayHijos
          ? 'inicio'
          : null

  if (sinActivar) {
    return (
      <Pantalla titulo={nombre ? `Hola, ${nombre}` : 'Espacio familia'} onSalir={signOut}>
        <div className="rounded-2xl bg-card p-5 shadow-sm">
          <p className="font-semibold text-slate-800">
            El Espacio familia todavía no está abierto.
          </p>
          <p className="mt-2 text-sm text-slate-600">
            Tu cuenta ya está creada. En cuanto se abra, podrás ingresar el código que te dio el
            maestro.
          </p>
        </div>
      </Pantalla>
    )
  }

  if (vista === 'actividad' && hijo) {
    return (
      <Actividad
        act={actividadDeCasa({
          areaClave: hijo.area_clave,
          indId: hijo.ind_id,
          nivel: hijo.nivel,
          indicador: hijo.indicador,
        })}
        nombre={hijo.estudiante}
        docente={hijo.docente_nombre || 'Su maestro'}
        registro={{ codigo: hijo.codigo, indId: hijo.ind_id, nivel: hijo.nivel }}
        onVolver={() => setVista('inicio')}
        onRegistrado={(r) => setRegistros((rs) => [r, ...rs])}
      />
    )
  }

  if (vista === 'actividadPropia' && propio && practica) {
    const act = actividadDeAprendizaje(practica.id, practica.nivel)
    if (act) {
      return (
        <Actividad
          act={act}
          nombre={propio.apodo}
          registro={{ hijoId: propio.id, indId: practica.id, nivel: practica.nivel }}
          onVolver={() => setVista('aprendizajes')}
          onRegistrado={(r) => setRegistros((rs) => [r, ...rs])}
        />
      )
    }
  }

  // Primaria juega: Matemática y Lenguaje como camino de juegos con la
  // escalera 🌱 → ✅. Inicial sigue eligiendo el aprendizaje de la lista.
  if (
    (vista === 'aprendizajes' ||
      vista === 'patio' ||
      vista === 'aldea' ||
      (vista === 'inicio' && porQr)) &&
    propio?.nivel === 'Primaria'
  ) {
    return (
      <JuegosFamilia
        key={vista === 'patio' || vista === 'aldea' ? vista : 'juegos'}
        inicio={vista === 'patio' || vista === 'aldea' ? vista : undefined}
        hijo={propio}
        encargo={encargo}
        pase={pase}
        onPagado={alPagar}
        cuenta={cuenta}
        Marco={Pantalla}
        onPuente={() => setVista('puente')}
        onVolver={() => {
          setPorQr(false)
          setVista('inicio')
        }}
        verActividad={({ id, nivel, onVolver, onRegistrado, pie }) => {
          const act = actividadDeAprendizaje(id, nivel)
          if (!act) return <ActividadPendiente id={id} onVolver={onVolver} />
          return (
            <Actividad
              act={act}
              nombre={propio.apodo}
              registro={{ hijoId: propio.id, indId: id, nivel }}
              onVolver={onVolver}
              pie={pie}
              onRegistrado={(r) => {
                setRegistros((rs) => [r, ...rs])
                onRegistrado?.(r)
              }}
            />
          )
        }}
      />
    )
  }

  // Secundaria (dueño, 20-10-2026): las cinco capacidades de la Estrategia
  // Nacional, con juegos de Lectura y Lógico y lo demás en casa. Desde 6.° de
  // Primaria se entra como «Reto de 1.° de Secundaria» (18-11-2026): el mismo
  // espacio, con el hijo de siempre (sus monedas y su pase) visto en 1.°.
  const puente = vista === 'puente' && propio?.nivel === 'Primaria' && Number(propio.grado) === 6
  if (
    ((vista === 'aprendizajes' || vista === 'aldea') && propio?.nivel === 'Secundaria') ||
    puente
  ) {
    return (
      <FamiliaSecundaria
        key={vista}
        entrada={vista}
        hijo={
          puente ? { ...propio, nivel: 'Secundaria', grado: 1, paralelo: '', puente: true } : propio
        }
        pase={pase}
        onPagado={alPagar}
        cuenta={cuenta}
        Marco={Pantalla}
        onVolver={() => setVista(puente ? 'aprendizajes' : 'inicio')}
        verActividad={({ id, nivel, onVolver, onRegistrado, pie }) => (
          <Actividad
            act={actividadSecundaria(id, nivel)}
            nombre={propio.apodo}
            registro={{ hijoId: propio.id, indId: id, nivel }}
            onVolver={onVolver}
            pie={pie}
            onRegistrado={(r) => {
              setRegistros((rs) => [r, ...rs])
              onRegistrado?.(r)
            }}
          />
        )}
      />
    )
  }

  if (vista === 'aprendizajes' && propio) {
    return (
      <Aprendizajes
        hijo={propio}
        registros={registros}
        onVolver={() => setVista('inicio')}
        onElegir={(p) => {
          setPractica(p)
          setVista('actividadPropia')
        }}
      />
    )
  }

  return (
    <Pantalla
      titulo={
        vista === 'vincular'
          ? 'Ingresa el código de tu hijo'
          : vista === 'nuevoHijo'
            ? 'Agrega a tu hijo'
            : vista === 'agregar'
              ? hayHijos
                ? 'Agrega otro hijo'
                : `Bienvenida, bienvenido${nombre ? `, ${nombre}` : ''}`
              : vista === 'avance'
                ? 'Así van tus hijos'
                : nombre
                  ? `Hola, ${nombre}`
                  : 'Espacio familia'
      }
      onSalir={signOut}
      onAtras={atras ? () => setVista(atras) : undefined}
      amplio={vista === 'inicio' || vista === 'avance'}
      kusi={hayHijos && vista === 'inicio'}
      pie={
        hayHijos ? (
          <Pestanas
            activa={vista}
            onCambiar={setVista}
            opciones={[
              ['inicio', 'Inicio', '🏠'],
              ['avance', 'Avance', '📈'],
              [propios ? 'agregar' : 'vincular', 'Otro hijo', '＋'],
            ]}
          />
        ) : null
      }
    >
      {error ? <p className="rounded-xl bg-danger/10 p-3 text-sm text-danger">{error}</p> : null}
      {hijos === null ? <p className="py-10 text-center text-slate-500">Cargando…</p> : null}

      {hijos && vista === 'agregar' ? (
        <ComoAgregar
          primero={!hayHijos}
          onCodigo={() => setVista('vincular')}
          onPropio={() => setVista('nuevoHijo')}
        />
      ) : null}

      {hijos && vista === 'nuevoHijo' ? (
        <NuevoHijo
          propios={propios}
          onExistente={(h) => {
            abrirHijo(h.id, 'aprendizajes')
          }}
          onCancelar={() => setVista(hayHijos ? 'inicio' : 'agregar')}
          onAgregado={(h) => {
            setPropios((ps) => [...(ps ?? []), h])
            abrirHijo(h.id, 'aprendizajes')
          }}
        />
      ) : null}

      {hijos && vista === 'vincular' ? (
        <Vincular
          primero={!hayHijos}
          inicial={conCodigo}
          propios={propiosSueltos.filter((h) => !h.codigo)}
          lugarConocido={lugarConocido}
          onSoltar={() => {
            limpiarCodigoPendiente()
            setConCodigo('')
          }}
          onInvitacion={(nuevos) => {
            // Invitación ya pagada (importada por el admin): sus hijos ya están.
            limpiarCodigoPendiente()
            // La base acaba de marcar la cuenta como de familia: se relee el
            // perfil para que desaparezca «← Mi Inicio de maestro» ya mismo,
            // no recién al recargar la página.
            refreshProfile()
            setConCodigo('')
            setPropios((ps) => [
              ...(ps ?? []).filter((x) => !nuevos.some((n) => n.id === x.id)),
              ...nuevos.map(conNombreLegible),
            ])
            setVista('inicio')
          }}
          onVinculado={(h, unidoA, creado) => {
            limpiarCodigoPendiente()
            setConCodigo('')
            setHijos((hs) => [...(hs ?? []).filter((x) => x.codigo !== h.codigo), h])
            if (unidoA)
              setPropios((ps) => ps.map((x) => (x.id === unidoA ? { ...x, codigo: h.codigo } : x)))
            if (creado) {
              // Refuerzo en casa: directo a su camino, que empieza con la prueba de inicio.
              setPropios((ps) => [...(ps ?? []), creado])
              return abrirHijo(creado.id, 'aprendizajes')
            }
            setVista('inicio')
          }}
        />
      ) : null}

      {hayHijos && vista === 'inicio' ? (
        <>
          {/* Promo de fin de año: la de Bs 30 si es cuenta de familia; un
              maestro ve la suya (Bs 33), que también abre a sus hijos. */}
          {/* Mientras todos sus hijos están en los días gratis, la promo no va
              primero: una familia que recién entra ve a su hijo, no un cobro
              (09-11-2026). Aparece cuando algún hijo terminó la prueba. */}
          {/* La promo por estudiante se está vendiendo ahora (15-11-2026): la
              cuenta de familia la ve desde el primer día, no recién al terminar
              la prueba. */}
          {profile &&
            !ilimitado &&
            !todosPagados &&
            promoAbierta(undefined, { familia: profile.tipo_cuenta === 'familia' }) &&
            (conPromo || profile.tipo_cuenta === 'familia') && (
              <button
                type="button"
                onClick={() => abrirRecarga('promo-familia', { hijos: (propios ?? []).length })}
                className="flex w-full items-center gap-3 rounded-2xl border-2 border-accent/50 bg-accent/5 p-3.5 text-left transition-colors hover:border-accent"
              >
                <img src="/promo/ic-infinito.webp" alt="" className="h-9 w-auto shrink-0" />
                <span className="min-w-0 flex-1">
                  <span className="block text-sm font-bold text-slate-900">
                    {profile.tipo_cuenta === 'familia'
                      ? `Juegos ilimitados hasta el ${VENCE_TEXTO}: Bs. ${PROMO_ILIMITADO.precioFamilia} el primer hijo, Bs. ${PROMO_ILIMITADO.precioHermano} cada hermano`
                      : `Todo ilimitado hasta el ${VENCE_TEXTO} por Bs. ${PROMO_ILIMITADO.precio}, también tus hijos`}
                  </span>
                  <span className="block text-xs text-slate-600">
                    {profile.tipo_cuenta === 'familia'
                      ? `Pago único con QR, sin créditos · se compra hasta el ${ULTIMO_DIA_FAMILIA_TEXTO}`
                      : `Última promoción del año · se compra hasta el ${ULTIMO_DIA_TEXTO}`}
                  </span>
                </span>
                <span className="shrink-0 text-sm font-semibold text-accent-strong">Ver →</span>
              </button>
            )}
          {/* «Lo siento muy vacío» (dueño, 07-11-2026): el Inicio era sólo la
              tarjeta del hijo. Ahora dice qué hacer hoy, cómo va cada hijo y
              para qué sirve: al lado en la computadora, debajo en el celular. */}
          <div className="grid items-start gap-3 md:grid-cols-[minmax(0,1fr)_19rem] md:gap-4">
            <div className="flex min-w-0 flex-col gap-3">
              <ComoFunciona />
              <div className="grid gap-3 md:gap-4 lg:grid-cols-2">
                {(hijos ?? []).map((h) => {
                  // El hijo que el papá agregó y después unió con este código: su
                  // camino y su avance siguen en la base, y se entra desde aquí.
                  const unido = (propios ?? []).find((p) => p.codigo === h.codigo)
                  return (
                    <TarjetaHijo
                      key={h.codigo}
                      hijo={h}
                      propio={unido}
                      registros={registros}
                      lugarConocido={lugarConocido}
                      onActividad={() => {
                        abrirHijo(h.codigo, 'actividad')
                      }}
                      onPropio={() => {
                        abrirHijo(unido.id, 'aprendizajes')
                      }}
                      onCamino={(creado) => {
                        setPropios((ps) => [...(ps ?? []), creado])
                        abrirHijo(creado.id, 'aprendizajes')
                      }}
                    />
                  )
                })}
                {propiosSueltos.map((h) => (
                  <TarjetaPropio
                    key={h.id}
                    hijo={h}
                    registros={registros}
                    onAbrir={() => {
                      abrirHijo(h.id, 'aprendizajes')
                    }}
                    onPatio={() => abrirHijo(h.id, 'patio')}
                    onAldea={() => abrirHijo(h.id, 'aldea')}
                    onCurso={alPagar}
                  />
                ))}
              </div>
            </div>
            <PanelFamilia
              secundaria={
                propiosSueltos.length > 0 && propiosSueltos.every((h) => h.nivel === 'Secundaria')
              }
              onAvance={() => setVista('avance')}
            />
          </div>
        </>
      ) : null}

      {hayHijos && vista === 'avance' ? (
        <Avance
          hijos={hijos ?? []}
          propios={propiosSueltos}
          unidos={propios ?? []}
          registros={registros}
        />
      ) : null}
    </Pantalla>
  )
}

/**
 * La actividad en casa todavía no está en memoria (viene en el archivo del
 * curso). Se la pide aquí mismo y, si la red falla, se dice y se puede volver:
 * antes quedaba «Cargando…» para siempre, sin botón de salida.
 */
function ActividadPendiente({ id, onVolver }) {
  const [, setListo] = useState(false)
  const [fallo, setFallo] = useState(false)
  const [intento, setIntento] = useState(0)
  useEffect(() => {
    let vivo = true
    cargarActividadesAprendizaje(id)
      .then(() => vivo && setListo(true))
      .catch(() => vivo && setFallo(true))
    return () => {
      vivo = false
    }
  }, [id, intento])
  return (
    <Pantalla>
      <div className="rounded-2xl bg-card p-5 text-center shadow-sm">
        <p className="text-slate-600">
          {fallo ? 'No se pudo cargar la actividad. Revisa tu conexión.' : 'Cargando…'}
        </p>
        <div className="mt-4 flex justify-center gap-2">
          {fallo ? (
            <Button
              onClick={() => {
                setFallo(false)
                setIntento((n) => n + 1)
              }}
            >
              Reintentar
            </Button>
          ) : null}
          <Button variant="secondary" onClick={onVolver}>
            Volver
          </Button>
        </div>
      </div>
    </Pantalla>
  )
}

function Pantalla({
  titulo = 'Espacio familia',
  subtitulo = 'pdcfaster · Familia',
  onSalir,
  onAtras,
  pie,
  amplio = false,
  kusi = false,
  children,
}) {
  // Un maestro que también es papá entra aquí con su misma cuenta: necesita
  // su camino de vuelta. Las cuentas sólo de familia no tienen Inicio de maestro.
  const { profile } = useAuth()
  const esMaestro = Boolean(profile) && profile.tipo_cuenta !== 'familia'
  // En la computadora la columna de celular dejaba media pantalla vacía (dueño,
  // 07-11-2026): las listas usan el ancho en dos columnas; una actividad que se
  // lee de corrido se queda más angosta para que las líneas no sean eternas.
  const ancho = amplio ? 'max-w-md md:max-w-5xl' : 'max-w-md md:max-w-3xl'
  return (
    <div className="min-h-screen bg-surface pb-24">
      <header className="cabecera-inicio cabecera-familia rounded-b-[28px] px-5 pb-8 pt-5 text-white md:px-0 md:pb-10 md:pt-6">
        <div className={`mx-auto flex ${ancho} items-center justify-between gap-3 md:px-6`}>
          <div className="flex items-center gap-2">
            <Logo size={30} />
            <span className="text-xs font-semibold uppercase tracking-wider text-white/80">
              {subtitulo}
            </span>
          </div>
          {esMaestro ? (
            <Link
              to="/dashboard"
              className="rounded-full bg-white/15 px-3 py-1.5 text-xs font-semibold"
            >
              ← Mi Inicio de maestro
            </Link>
          ) : onSalir ? (
            <button
              type="button"
              onClick={onSalir}
              className="rounded-full bg-white/15 px-3 py-1.5 text-xs font-semibold"
            >
              Salir
            </button>
          ) : null}
        </div>
        {/* Un «Volver» a la vista en cada pantalla que no es el Inicio. */}
        {onAtras ? (
          <div className={`mx-auto mt-3 ${ancho} md:px-6`}>
            <button
              type="button"
              onClick={onAtras}
              className="rounded-full bg-white/15 px-3 py-1.5 text-xs font-semibold"
            >
              ← Volver
            </button>
          </div>
        ) : null}
        {/* En el Inicio saluda Kusi, la llama de los juegos: la misma del camino. */}
        <div className={`mx-auto mt-3 flex ${ancho} items-end justify-between gap-3 md:px-6`}>
          <div className="min-w-0">
            <h1 className="font-display text-2xl font-extrabold leading-tight md:text-3xl">
              {titulo}
            </h1>
            {kusi ? (
              <p className="mt-1 text-sm font-medium text-white/85">¿Jugamos 10 minutos hoy?</p>
            ) : null}
          </div>
          {/* Kusi ya no se para en la cabecera: ahora habla dentro de la tarjeta
              de cada hijo (KusiDice), y dos llamas en la misma pantalla sobraban. */}
        </div>
      </header>
      <main className={`mx-auto -mt-4 flex ${ancho} flex-col gap-3 px-4 md:px-6`}>{children}</main>
      {pie}
    </div>
  )
}

function Pestanas({ activa, onCambiar, opciones }) {
  // En la computadora no hay pulgar: la barra flota al centro, no pegada al borde.
  return (
    <nav
      aria-label="Menú de la familia"
      className="fixed inset-x-0 bottom-0 border-t border-border bg-card pb-[env(safe-area-inset-bottom)] md:inset-x-auto md:bottom-5 md:left-1/2 md:w-[28rem] md:-translate-x-1/2 md:rounded-2xl md:border md:pb-0 md:shadow-lg"
    >
      <div className="mx-auto grid max-w-md grid-cols-3">
        {opciones.map(([id, texto, icono]) => (
          <button
            key={id}
            type="button"
            aria-current={activa === id ? 'page' : undefined}
            onClick={() => onCambiar(id)}
            className={`flex flex-col items-center gap-0.5 py-2.5 text-xs font-bold ${activa === id ? 'text-primary' : 'text-slate-400'}`}
          >
            <span className="text-lg" aria-hidden="true">
              {icono}
            </span>
            {texto}
          </button>
        ))}
      </div>
    </nav>
  )
}

function Etapas({ nivel }) {
  const e = etapaFamilia(nivel)
  if (e === null) return null
  return (
    <div className="mt-3 grid grid-cols-3 gap-1.5">
      {ETAPAS.map((x, i) => (
        <div
          key={x.id}
          className={`rounded-xl px-1 py-2 text-center text-[11px] font-bold leading-tight ${
            i === e
              ? 'bg-success/15 text-success ring-2 ring-success'
              : i < e
                ? 'bg-success/10 text-success'
                : 'bg-slate-100 text-slate-400'
          }`}
        >
          <span
            className={`block text-xl ${i > e ? 'opacity-40 grayscale' : ''}`}
            aria-hidden="true"
          >
            {x.icono}
          </span>
          {x.texto}
        </div>
      ))}
    </div>
  )
}

function TarjetaHijo({ hijo, propio, registros, lugarConocido, onActividad, onPropio, onCamino }) {
  // Refuerzo en casa: el maestro mandó un aprendizaje del camino. Todo se hace
  // ahí (prueba de inicio, juegos, actividades, prueba de cierre).
  if (esAprendizaje(hijo.ind_id))
    return (
      <TarjetaRefuerzo
        hijo={hijo}
        propio={propio}
        registros={registros}
        lugarConocido={lugarConocido}
        onPropio={onPropio}
        onCamino={onCamino}
      />
    )
  const act = actividadDeCasa({
    areaClave: hijo.area_clave,
    indId: hijo.ind_id,
    nivel: hijo.nivel,
    indicador: hijo.indicador,
  })
  const area = esGeneral(hijo.ind_id)
    ? 'Matemática y Lenguaje'
    : (AREAS_REFUERZO[hijo.area_clave]?.nombre ?? '')
  return (
    <section className="rounded-2xl bg-card p-4 shadow-sm">
      <div className="flex items-center gap-3">
        <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-full bg-accent/15 font-display text-lg font-extrabold text-accent-strong">
          {hijo.estudiante.charAt(0)}
        </span>
        <div className="min-w-0">
          <p className="truncate font-bold text-slate-900">{nombreLegible(hijo.estudiante)}</p>
          <p className="text-xs leading-snug text-slate-500">
            {[hijo.curso_label, area].filter(Boolean).join(' · ')}
            {hijo.docente_nombre ? (
              <>
                <br />
                Prof. {hijo.docente_nombre}
              </>
            ) : null}
          </p>
        </div>
      </div>
      <p className="mt-3 text-sm leading-relaxed text-slate-600">
        Está fortaleciendo: <strong className="text-slate-800">{hijo.indicador}</strong>
      </p>
      <Etapas nivel={hijo.nivel} />
      <button
        type="button"
        onClick={onActividad}
        className="mt-3 flex w-full items-center gap-3 rounded-xl bg-primary/10 p-3 text-left"
      >
        <span className="min-w-0 flex-1">
          <span className="block text-sm font-bold text-primary">
            Actividad de hoy: {act.titulo}
          </span>
          <span className="text-xs text-slate-600">
            {act.minutos} minutos · con cosas de la casa
          </span>
        </span>
        <span
          aria-hidden="true"
          className="flex h-9 w-9 items-center justify-center rounded-full bg-primary text-white"
        >
          ›
        </span>
      </button>
      {propio ? (
        <button
          type="button"
          onClick={onPropio}
          className="mt-2 w-full rounded-xl border border-border p-3 text-left text-sm font-semibold text-slate-700"
        >
          {propio.nivel === 'Inicial' ? '📚 Sus aprendizajes' : '🎮 Sus juegos y su camino'} ›
        </button>
      ) : null}
    </section>
  )
}

/**
 * Refuerzo en casa: el hijo del código se crea con su camino de juegos, ya unido
 * al código. Del código salen el nombre, el curso y el colegio; la familia sólo
 * dice dónde viven (la base lo pide para todos los hijos).
 */
/**
 * La nómina del SIE trae «APELLIDOS NOMBRES»: con tres palabras o más, las dos
 * primeras son los apellidos. Kusi lo saluda por su nombre, no por apellido.
 */
function nombreDePila(nombre) {
  const p = String(nombre ?? '')
    .trim()
    .split(/\s+/)
    .filter(Boolean)
  const pila = p.length >= 3 ? p.slice(2) : p.length === 2 ? p.slice(1) : p
  // «Juan Carlos», no «JUAN CARLOS»: así lo saluda Kusi y así sale en su informe.
  return nombreLegible(pila.join(' ')).slice(0, 40)
}

/**
 * Los hijos creados con el código antes del 09-11-2026 quedaron con el nombre
 * en MAYÚSCULAS de la nómina. Se muestran legibles sin tocar la base; un nombre
 * que la familia escribió a su manera se respeta.
 */
const conNombreLegible = (h) =>
  h?.apodo && h.apodo.length > 2 && h.apodo === h.apodo.toUpperCase()
    ? { ...h, apodo: nombreLegible(h.apodo) }
    : h

async function crearCaminoDelCodigo(c, lugar) {
  if (!DEPARTAMENTOS_BOLIVIA.includes(lugar.departamento)) throw new Error('Elige el departamento.')
  if (String(lugar.municipio ?? '').trim().length < 2)
    throw new Error('Escribe el municipio o la ciudad.')
  const grado = Number(String(c.grado ?? '').match(/\d/)?.[0] ?? 0)
  const paralelo = String(c.curso_label ?? '').match(/\b([A-Z])\b/)?.[1] ?? ''
  const ue = String(c.unidad_educativa ?? '').trim()
  return agregarHijo({
    ...filaHijo({
      apodo: nombreDePila(c.estudiante),
      nivel: c.area_clave === 'ini' ? 'Inicial' : 'Primaria',
      grado,
      paralelo,
      departamento: lugar.departamento,
      municipio: lugar.municipio,
      unidad_educativa: ue.length >= 3 ? ue : 'Sin dato',
    }),
    codigo: c.codigo,
  })
}

function LugarDelHijo({ lugar, onCambiar }) {
  const campo =
    'mt-1 w-full rounded-xl border border-border bg-card px-3 py-2.5 text-sm font-normal'
  return (
    <div className="mt-3 grid grid-cols-2 gap-2">
      <label htmlFor="codigo-departamento" className="text-sm font-semibold text-slate-700">
        Departamento
        <select
          id="codigo-departamento"
          value={lugar.departamento}
          onChange={(e) => onCambiar({ ...lugar, departamento: e.target.value })}
          className={campo}
        >
          <option value="">Elige</option>
          {DEPARTAMENTOS_BOLIVIA.map((d) => (
            <option key={d}>{d}</option>
          ))}
        </select>
      </label>
      <label htmlFor="codigo-municipio" className="text-sm font-semibold text-slate-700">
        Municipio o ciudad
        <input
          id="codigo-municipio"
          value={lugar.municipio}
          maxLength={80}
          placeholder="Ej.: El Alto"
          onChange={(e) => onCambiar({ ...lugar, municipio: e.target.value })}
          className={campo}
        />
      </label>
    </div>
  )
}

/** La tarjeta del hijo cuando el maestro mandó un aprendizaje del camino. */
function TarjetaRefuerzo({ hijo, propio, registros = [], lugarConocido, onPropio, onCamino }) {
  const [abierto, setAbierto] = useState(false)
  // El hijo del código juega en su camino (un hijo propio unido al código):
  // la tarjeta cuenta cómo va igual que la de un hijo agregado por la familia.
  const prog = useProgresoJuegos(propio)
  const casa = propio
    ? registros.filter((r) => r.hijo_id === propio.id || r.codigo === hijo.codigo)
    : []
  const [lugar, setLugar] = useState({
    departamento: lugarConocido?.departamento ?? '',
    municipio: lugarConocido?.municipio ?? '',
  })
  const [creando, setCreando] = useState(false)
  const [error, setError] = useState('')
  const area = esGeneral(hijo.ind_id)
    ? 'Matemática y Lenguaje'
    : (AREAS_REFUERZO[hijo.area_clave]?.nombre ?? '')
  return (
    <section className="rounded-2xl bg-card p-4 shadow-sm">
      <div className="flex items-center gap-3">
        <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-full bg-accent/15 font-display text-lg font-extrabold text-accent-strong">
          {hijo.estudiante.charAt(0)}
        </span>
        <div className="min-w-0">
          <p className="truncate font-bold text-slate-900">{nombreLegible(hijo.estudiante)}</p>
          <p className="text-xs leading-snug text-slate-500">
            {[hijo.curso_label, area].filter(Boolean).join(' · ')}
            {hijo.docente_nombre ? (
              <>
                <br />
                Prof. {hijo.docente_nombre}
              </>
            ) : null}
          </p>
        </div>
      </div>
      <p className="mt-3 text-sm leading-relaxed text-slate-600">
        Su maestro pide reforzar en casa:{' '}
        <strong className="text-slate-800">{hijo.indicador}</strong>
      </p>
      {propio && propio.nivel !== 'Inicial' ? <DatosJuego prog={prog} casa={casa} /> : null}
      {propio ? <AvanceMaterias hijo={propio} prog={prog} /> : null}
      {propio ? (
        <button type="button" onClick={onPropio} className="boton-familia mt-3 w-full">
          {propio.nivel === 'Inicial' ? '📚 Sus actividades' : '🎮 Su camino y sus juegos'} ›
        </button>
      ) : abierto ? (
        <>
          <LugarDelHijo lugar={lugar} onCambiar={setLugar} />
          <Button
            size="lg"
            className="mt-3 w-full"
            loading={creando}
            onClick={async () => {
              setCreando(true)
              setError('')
              try {
                onCamino(await crearCaminoDelCodigo(hijo, lugar))
              } catch (err) {
                setError(/^(Elige|Escribe)/.test(err.message) ? err.message : traducirError(err))
              } finally {
                setCreando(false)
              }
            }}
          >
            Empezar su camino
          </Button>
          {error ? <p className="mt-2 text-sm text-danger">{error}</p> : null}
        </>
      ) : (
        <button
          type="button"
          onClick={() => setAbierto(true)}
          className="boton-familia mt-3 w-full"
        >
          Empezar su camino ›
        </button>
      )}
      <p className="mt-2 text-xs text-slate-500">
        Su maestro ve cómo avanza{' '}
        {esGeneral(hijo.ind_id) ? 'en cada aprendizaje' : 'en este aprendizaje'}: los días que
        practicó y lo que resolvió.
      </p>
    </section>
  )
}

function Vincular({
  primero,
  inicial = '',
  propios = [],
  lugarConocido,
  onSoltar,
  onVinculado,
  onInvitacion,
}) {
  const [texto, setTexto] = useState(inicial ? formatoCodigo(inicial) : '')
  const [encontrado, setEncontrado] = useState(null)
  // Invitación ya pagada que armó el admin desde la hoja (15-11-2026).
  const [invitacion, setInvitacion] = useState(null)
  const [mismo, setMismo] = useState('')
  // Otro hijo de la misma cuenta: casi siempre viven en el mismo lugar.
  const [lugar, setLugar] = useState({
    departamento: lugarConocido?.departamento ?? '',
    municipio: lugarConocido?.municipio ?? '',
  })
  const [uniendo, setUniendo] = useState(false)
  const [error, setError] = useState('')
  const [cargando, setCargando] = useState(false)

  const buscar = async (e) => {
    e?.preventDefault()
    setError('')
    if (!codigoValido(texto)) {
      setError('El código tiene 8 letras y números, por ejemplo K7Q2-M9XD.')
      return
    }
    setCargando(true)
    try {
      const inv = await verInvitacion(texto)
      if (inv) {
        if (inv.usada && !inv.mia) {
          setError(
            'Esta invitación ya la usó otra cuenta. Entra con la cuenta con la que la abriste la primera vez, o escríbenos por WhatsApp.',
          )
          return
        }
        if (inv.mia) {
          onInvitacion(await canjearInvitacion(texto))
          return
        }
        setInvitacion(inv)
        return
      }
      const h = await vincularCodigo(texto)
      if (h) setEncontrado(h)
      else
        setError(
          'No encontramos ese código. Revísalo letra por letra o pídeselo otra vez al maestro.',
        )
    } catch (err) {
      setError(
        /demasiados/.test(err.message)
          ? 'Esta cuenta ya tiene demasiados hijos vinculados.'
          : traducirError(err),
      )
    } finally {
      setCargando(false)
    }
  }

  // Llegó por el enlace del maestro: se busca solo, sin escribir nada.
  const buscado = useRef(false)
  useEffect(() => {
    if (!inicial || buscado.current) return
    buscado.current = true
    Promise.resolve().then(() => buscar())
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [inicial])

  if (invitacion) {
    const varios = invitacion.hijos.length > 1
    return (
      <section className="rounded-2xl border-2 border-success bg-card p-4">
        <p className="text-xs font-bold uppercase tracking-wider text-success">
          {varios ? 'Encontramos a tus hijos' : 'Encontramos a tu hijo'}
        </p>
        <ul className="mt-2 divide-y divide-border text-sm">
          {invitacion.hijos.map((h) => (
            <li key={`${h.apodo}-${h.grado}`} className="flex justify-between gap-3 py-1.5">
              <span className="font-semibold text-slate-800">{h.apodo}</span>
              <span className="text-slate-500">
                {h.grado}.° {h.paralelo} · {h.nivel}
              </span>
            </li>
          ))}
        </ul>
        <p className="mt-1 text-sm text-slate-500">{invitacion.unidad_educativa}</p>
        <p className="mt-3 rounded-xl bg-success/10 px-3 py-2 text-sm font-semibold text-success">
          ✅ Pago registrado: todos los juegos abiertos hasta el 31 de diciembre.
        </p>
        <p className="mt-3 text-xs leading-relaxed text-slate-500">
          Al continuar, {varios ? 'quedan' : 'queda'} en tu cuenta sólo con su nombre y su curso,
          para que practique en casa.
        </p>
        <Button
          size="lg"
          className="mt-3 w-full"
          loading={uniendo}
          onClick={async () => {
            setUniendo(true)
            setError('')
            try {
              onInvitacion(await canjearInvitacion(texto))
            } catch (err) {
              setError(
                /invitacion_usada/.test(err.message)
                  ? 'Esta invitación ya la usó otra cuenta.'
                  : /demasiados/.test(err.message)
                    ? 'Esta cuenta ya tiene demasiados hijos.'
                    : traducirError(err),
              )
            } finally {
              setUniendo(false)
            }
          }}
        >
          {varios ? 'Sí, son mis hijos' : 'Sí, es mi hijo'}
        </Button>
        {error ? <p className="mt-2 text-sm text-danger">{error}</p> : null}
        <button
          type="button"
          disabled={uniendo}
          onClick={() => {
            onSoltar?.()
            setInvitacion(null)
            setTexto('')
          }}
          className="mt-3 w-full text-center text-sm font-semibold text-slate-500 hover:underline"
        >
          No son mis hijos, probar otro código
        </button>
      </section>
    )
  }

  if (encontrado) {
    const area = esGeneral(encontrado.ind_id)
      ? 'Matemática y Lenguaje'
      : (AREAS_REFUERZO[encontrado.area_clave]?.nombre ?? '')
    const filas = [
      ['Estudiante', nombreLegible(encontrado.estudiante)],
      ['Unidad educativa', encontrado.unidad_educativa],
      ['Curso', encontrado.curso_label],
      ['Maestro', encontrado.docente_nombre],
      ['Materia', area],
    ].filter(([, v]) => v)
    return (
      <section className="rounded-2xl border-2 border-success bg-card p-4">
        <p className="text-xs font-bold uppercase tracking-wider text-success">
          Encontramos a tu hijo
        </p>
        <dl className="mt-2 divide-y divide-border text-sm">
          {filas.map(([k, v]) => (
            <div key={k} className="flex justify-between gap-3 py-1.5">
              <dt className="text-slate-500">{k}</dt>
              <dd className="text-right font-semibold text-slate-800">{v}</dd>
            </div>
          ))}
        </dl>
        {propios.length ? (
          <label htmlFor="mismo-hijo" className="mt-3 block text-sm font-semibold text-slate-700">
            ¿Ya lo agregaste antes?
            <select
              id="mismo-hijo"
              value={mismo}
              onChange={(e) => setMismo(e.target.value)}
              className="mt-1 w-full rounded-xl border border-border bg-card px-3 py-2.5 text-sm font-normal"
            >
              <option value="">No, es otro hijo</option>
              {propios.map((h) => (
                <option key={h.id} value={h.id}>
                  Sí, es {h.apodo} ({cursoDelHijo(h)})
                </option>
              ))}
            </select>
          </label>
        ) : null}
        {!mismo && esAprendizaje(encontrado.ind_id) ? (
          <LugarDelHijo lugar={lugar} onCambiar={setLugar} />
        ) : null}
        <Button
          size="lg"
          className="mt-3 w-full"
          loading={uniendo}
          onClick={async () => {
            // Refuerzo en casa: un hijo nuevo con su camino, ya unido al código.
            if (!mismo && esAprendizaje(encontrado.ind_id)) {
              setUniendo(true)
              setError('')
              try {
                onVinculado(encontrado, null, await crearCaminoDelCodigo(encontrado, lugar))
              } catch (err) {
                setError(/^(Elige|Escribe)/.test(err.message) ? err.message : traducirError(err))
              } finally {
                setUniendo(false)
              }
              return
            }
            // Mismo hijo: se une con el código y no queda registrado dos veces.
            let unido = null
            if (mismo) {
              setUniendo(true)
              try {
                await unirHijoConCodigo(mismo, encontrado.codigo)
                unido = mismo
              } catch {
                // Si no se pudo unir, el hijo igual queda vinculado con el
                // código; en pantalla no se da por unido lo que la base no unió,
                // o al recargar aparecería dos veces.
              }
              setUniendo(false)
            }
            onVinculado(encontrado, unido)
          }}
        >
          {!mismo && esAprendizaje(encontrado.ind_id)
            ? 'Empezar su camino'
            : 'Listo, ver su actividad'}
        </Button>
        {error ? <p className="mt-2 text-sm text-danger">{error}</p> : null}
        {/* Un código equivocado (un compañero, una letra mal) ya quedó unido al
            buscar: se suelta aquí, sin que el maestro lo vea como otra familia. */}
        <button
          type="button"
          disabled={uniendo}
          onClick={async () => {
            setUniendo(true)
            setError('')
            try {
              await desvincular(encontrado.codigo)
              onSoltar?.()
              setEncontrado(null)
              setTexto('')
            } catch (err) {
              setError(traducirError(err))
            } finally {
              setUniendo(false)
            }
          }}
          className="mt-3 w-full text-center text-sm font-semibold text-slate-500 hover:underline"
        >
          No es mi hijo, probar otro código
        </button>
      </section>
    )
  }

  return (
    <>
      <form onSubmit={buscar} className="rounded-2xl bg-card p-4 shadow-sm">
        <label htmlFor="codigo-familia" className="text-sm font-semibold text-slate-700">
          Código que te dio el maestro
        </label>
        <input
          id="codigo-familia"
          autoComplete="off"
          autoCapitalize="characters"
          value={texto}
          onChange={(e) => setTexto(e.target.value)}
          placeholder="K7Q2-M9XD"
          className="mt-2 w-full rounded-xl border border-border bg-card px-3 py-3 text-center font-display text-2xl font-extrabold uppercase tracking-[0.15em] text-slate-900"
        />
        {error ? <p className="mt-2 text-sm text-danger">{error}</p> : null}
        <Button type="submit" size="lg" className="mt-3 w-full" loading={cargando}>
          Buscar
        </Button>
      </form>
      <p className="rounded-xl border border-dashed border-border bg-card/60 p-3 text-xs leading-relaxed text-slate-600">
        {primero
          ? 'El maestro de tu hijo te manda un código por WhatsApp o en una tira de papel. Cada código es de un solo estudiante.'
          : 'Si tienes otro hijo en la escuela, ingresa el código que te dio su maestro.'}
      </p>
    </>
  )
}

/**
 * Una actividad en cuatro momentos. `docente`: a quién le llega el resultado
 * (sin maestro, el registro queda sólo para la familia).
 */
function Actividad({ act, nombre, docente = '', registro, onVolver, onRegistrado, pie = null }) {
  // Sin preguntas ni cosas que mirar, el cuarto momento es sólo «cómo les fue».
  const [momento, setMomento] = useState(0)
  const [respuestas, setRespuestas] = useState({})
  const [vistos, setVistos] = useState({})
  const [ayuda, setAyuda] = useState('')
  const [resultado, setResultado] = useState('')
  const [nota, setNota] = useState('')
  const [guardado, setGuardado] = useState(false)
  const [guardando, setGuardando] = useState(false)
  const [error, setError] = useState('')

  const guardar = async () => {
    setGuardando(true)
    setError('')
    try {
      const r = await registrarResultado({ ...registro, resultado, nota })
      onRegistrado(r)
      setGuardado(true)
    } catch (err) {
      setError(traducirError(err))
    } finally {
      setGuardando(false)
    }
  }

  const lista = (items, ordenada) => {
    const Tag = ordenada ? 'ol' : 'ul'
    return (
      <Tag
        className={`mt-2 space-y-1 pl-5 text-[15px] leading-relaxed text-slate-800 ${ordenada ? 'list-decimal' : 'list-disc'}`}
      >
        {items.map((x) => (
          <li key={x}>{x}</li>
        ))}
      </Tag>
    )
  }
  const tarjeta = 'rounded-2xl bg-card p-4 shadow-sm'
  const rotulo = 'text-xs font-bold uppercase tracking-wider text-slate-400'

  return (
    <Pantalla titulo={`${act.titulo} · ${act.minutos} min`} subtitulo={nombre}>
      <button
        type="button"
        onClick={onVolver}
        className="self-start rounded-full bg-card px-3 py-1.5 text-sm font-semibold text-primary shadow-sm"
      >
        ← Volver
      </button>
      <div className="grid grid-cols-4 gap-1" role="tablist" aria-label="Momentos de la actividad">
        {MOMENTOS.map((m, i) => (
          <button
            key={m}
            type="button"
            role="tab"
            aria-selected={i === momento}
            onClick={() => setMomento(i)}
            className={`rounded-xl px-1 py-2 text-[11px] font-bold ${i === momento ? 'bg-primary text-white' : i < momento ? 'bg-success/15 text-success' : 'bg-slate-100 text-slate-500'}`}
          >
            <span className="block text-sm">{i < momento ? '✓' : i + 1}</span>
            {m}
          </button>
        ))}
      </div>

      {momento === 0 ? (
        <>
          <section className={tarjeta}>
            <p className={rotulo}>Necesitas</p>
            {lista(act.materiales)}
          </section>
          {act.preparar ? (
            <section className={tarjeta}>
              <p className={rotulo}>Antes de empezar</p>
              <p className="mt-2 text-[15px] leading-relaxed text-slate-800">{act.preparar}</p>
            </section>
          ) : null}
          {act.texto ? <Cuento texto={act.texto} /> : null}
        </>
      ) : null}

      {momento === 1 ? (
        <>
          <section className="rounded-2xl bg-accent/10 p-4">
            <p className="text-xs font-bold uppercase tracking-wider text-accent-strong">
              Puedes decirle
            </p>
            <p className="mt-1 text-[15px] leading-relaxed text-slate-800">«{act.decir}»</p>
          </section>
          {act.explicar.length ? (
            <section className={tarjeta}>
              <p className={rotulo}>Paso a paso</p>
              {lista(act.explicar, true)}
            </section>
          ) : null}
          {act.imagen ? <DibujoGuia imagen={act.imagen} /> : null}
        </>
      ) : null}

      {momento === 2 ? (
        <>
          {act.texto ? <Cuento texto={act.texto} /> : null}
          <section className={tarjeta}>
            <p className={rotulo}>Ahora le toca a {String(nombre).split(' ')[0]}</p>
            {lista(act.practicar, true)}
          </section>
          <section className={tarjeta}>
            <p className="text-sm font-bold text-success">Cómo ayudar sin hacer la tarea</p>
            {lista(act.ayuda)}
          </section>
        </>
      ) : null}

      {momento === 3 ? (
        <>
          {act.comprobar?.tipo === 'preguntas' ? (
            <section className={`${tarjeta} space-y-4`}>
              <p className={rotulo}>Pregúntale y deja que responda</p>
              {act.comprobar.preguntas.map((p, pi) => {
                const r = respuestas[pi]
                return (
                  <div key={p.q}>
                    <p className="font-semibold leading-snug text-slate-900">{p.q}</p>
                    <div className="mt-2 flex gap-1.5">
                      {p.o.map((o, oi) => (
                        <button
                          key={o}
                          type="button"
                          onClick={() => setRespuestas((x) => ({ ...x, [pi]: oi }))}
                          className={`flex-1 rounded-xl border-[1.5px] py-2.5 font-bold ${
                            r === oi
                              ? oi === p.ok
                                ? 'border-success bg-success/10 text-success'
                                : 'border-accent bg-accent/10 text-accent-strong'
                              : 'border-border bg-card text-slate-800'
                          }`}
                        >
                          {o}
                        </button>
                      ))}
                    </div>
                    {r !== undefined ? (
                      <p className="mt-1 text-xs text-slate-600" aria-live="polite">
                        {r === p.ok ? '¡Muy bien!' : `Casi. ${p.pista}`}
                      </p>
                    ) : null}
                  </div>
                )
              })}
            </section>
          ) : null}
          {act.comprobar?.tipo === 'observar' ? (
            <section className={tarjeta}>
              <p className={rotulo}>Mira mientras juegan</p>
              <div className="mt-2 space-y-1.5">
                {act.comprobar.items.map((it) => (
                  <label
                    key={it}
                    className="flex items-center gap-3 rounded-xl border border-border px-3 py-2.5 text-sm text-slate-800"
                  >
                    <input
                      type="checkbox"
                      checked={Boolean(vistos[it])}
                      onChange={(e) => setVistos((v) => ({ ...v, [it]: e.target.checked }))}
                      className="h-5 w-5 accent-success"
                    />
                    {it}
                  </label>
                ))}
              </div>
            </section>
          ) : null}

          {act.logro ? (
            <section className="rounded-2xl bg-success/10 p-4">
              <p className="text-xs font-bold uppercase tracking-wider text-success">
                Ya lo logró si…
              </p>
              <p className="mt-1 text-[15px] leading-relaxed text-slate-800">{act.logro}</p>
            </section>
          ) : null}
          <section className={`${tarjeta} space-y-3`}>
            <p className={rotulo}>¿Cómo les fue hoy?</p>
            <div className="grid grid-cols-3 gap-1.5">
              {Object.entries(RESULTADOS).map(([id, r]) => (
                <button
                  key={id}
                  type="button"
                  aria-pressed={resultado === id}
                  disabled={guardado}
                  onClick={() => setResultado(id)}
                  className={`flex flex-col items-center gap-0.5 rounded-xl border-[1.5px] py-2.5 text-xs font-bold ${resultado === id ? 'border-primary bg-primary/10 text-primary' : 'border-border text-slate-700'}`}
                >
                  <span className="text-xl" aria-hidden="true">
                    {r.icono}
                  </span>
                  {r.texto}
                </button>
              ))}
            </div>
            <label htmlFor="nota-familia" className={`${rotulo} block`}>
              {docente ? 'Nota para el maestro (opcional)' : 'Una nota para recordar (opcional)'}
            </label>
            <textarea
              id="nota-familia"
              value={nota}
              disabled={guardado}
              maxLength={300}
              onChange={(e) => setNota(e.target.value)}
              placeholder="Ej.: Se confunde cuando tiene que llevar."
              className="min-h-[70px] w-full rounded-xl border border-border bg-card p-3 text-sm text-slate-800"
            />
            {error ? <p className="text-sm text-danger">{error}</p> : null}
            {guardado ? (
              <p className="rounded-xl bg-success/10 p-3 text-sm font-semibold text-success">
                {docente
                  ? `Guardado. ${docente === 'Su maestro' ? docente : `Prof. ${docente}`} lo verá en su Cuaderno. Mañana pueden repetirla o descansar.`
                  : 'Guardado. Lo verás en «Avance». Mañana pueden repetirla o descansar.'}
              </p>
            ) : (
              <Button
                size="lg"
                className="w-full"
                disabled={!resultado}
                loading={guardando}
                onClick={guardar}
              >
                {docente ? 'Enviar al maestro' : 'Guardar'}
              </Button>
            )}
          </section>
          {guardado ? pie : null}
        </>
      ) : null}

      <div className="flex flex-wrap gap-1.5">
        {[
          ['sinMateriales', 'No tengo esos materiales'],
          ['seFrustro', 'Se frustró'],
        ].map(([k, t]) => (
          <button
            key={k}
            type="button"
            aria-expanded={ayuda === k}
            onClick={() => setAyuda((a) => (a === k ? '' : k))}
            className={`rounded-full border px-3 py-2 text-xs font-bold ${ayuda === k ? 'border-primary bg-primary/10 text-primary' : 'border-border bg-card text-slate-600'}`}
          >
            {t}
          </button>
        ))}
      </div>
      {ayuda ? (
        <p className="rounded-xl bg-primary/10 p-3 text-sm leading-relaxed text-slate-800">
          {act[ayuda]}
        </p>
      ) : null}

      <div className="flex gap-2 pb-4">
        {momento > 0 ? (
          <Button variant="secondary" onClick={() => setMomento((m) => m - 1)}>
            Atrás
          </Button>
        ) : null}
        {momento < 3 ? (
          <Button className="flex-1" onClick={() => setMomento((m) => m + 1)}>
            Siguiente: {MOMENTOS[momento + 1]}
          </Button>
        ) : null}
      </div>
    </Pantalla>
  )
}

function Cuento({ texto }) {
  return (
    <p className="rounded-2xl border border-border bg-card p-4 font-display text-xl font-bold leading-relaxed text-slate-900">
      {texto}
    </p>
  )
}

function Avance({ hijos, propios = [], unidos = [], registros }) {
  return (
    <div className="grid gap-3 md:grid-cols-2 md:gap-4">
      {hijos.map((h) => {
        // El hijo del código juega en su camino: sus registros van con hijo_id.
        const unido = unidos.find((p) => p.codigo === h.codigo)
        return (
          <AvanceHijo
            key={h.codigo}
            titulo={nombreLegible(h.estudiante)}
            hijoJuegos={unido}
            etapa={esAprendizaje(h.ind_id) ? null : etapaFamilia(h.nivel)}
            registros={registros.filter(
              (r) => r.codigo === h.codigo || (unido && r.hijo_id === unido.id),
            )}
            pie={`Código ${formatoCodigo(h.codigo)}`}
          />
        )
      })}
      {propios.map((h) => (
        <AvanceHijo
          key={h.id}
          titulo={h.apodo}
          detalle={cursoDelHijo(h)}
          hijoJuegos={h}
          registros={registros.filter((r) => r.hijo_id === h.id)}
        />
      ))}
      {hijos.some((h) => !esAprendizaje(h.ind_id)) ? (
        <p className="rounded-xl border border-dashed border-border bg-card/60 p-3 text-xs leading-relaxed text-slate-600 md:col-span-2">
          Al cierre del trimestre el maestro vuelve a revisar lo que su hijo estaba fortaleciendo.
          Si sube de etapa, aquí lo verás con una ⭐.
        </p>
      ) : null}
    </div>
  )
}

/**
 * Un hijo en «Así van tus hijos». Antes contaba sólo las actividades de casa
 * registradas: un niño que jugaba todos los días salía con «0 veces» (09-11-2026).
 * Ahora los días que jugó en el celular también marcan la semana.
 */
function AvanceHijo({
  titulo,
  detalle = '',
  hijoJuegos = null,
  etapa = null,
  registros,
  pie = '',
}) {
  const dias = ['L', 'M', 'M', 'J', 'V', 'S', 'D']
  const prog = useProgresoJuegos(hijoJuegos)
  const jugados = diasDeJuego(prog)
  const semanaJuego = semanaDe(jugados)
  const semanaCasa = semanaDe(registros)
  const semana = semanaCasa.map((r, i) => r || (semanaJuego[i] ? 'juego' : ''))
  const veces = semana.filter(Boolean).length
  const jugoDias = semanaJuego.filter(Boolean).length
  const suyos = [...registros].sort((a, b) => String(b.creado).localeCompare(String(a.creado)))
  return (
    <section className="rounded-2xl bg-card p-4 shadow-sm">
      <div className="flex items-center justify-between gap-2">
        <div className="min-w-0">
          <p className="truncate font-bold text-slate-900">{titulo}</p>
          <p className="text-xs text-slate-500">
            {detalle ? `${detalle} · ` : ''}
            Practicaron {veces} {veces === 1 ? 'día' : 'días'} esta semana
          </p>
        </div>
        {etapa !== null ? (
          <span className="shrink-0 rounded-full bg-success/10 px-2.5 py-1 text-[11px] font-bold text-success">
            {ETAPAS[etapa].icono} {ETAPAS[etapa].texto}
          </span>
        ) : null}
      </div>
      <div className="mt-3 grid grid-cols-7 gap-1 text-center text-[11px] font-bold text-slate-400">
        {dias.map((d, i) => (
          <div key={`${d}${i}`}>
            {d}
            <span
              className={`mx-auto mt-1 flex aspect-square max-w-[36px] items-center justify-center rounded-full text-sm ${
                semana[i] === 'si'
                  ? 'bg-success text-white'
                  : semana[i] === 'juego'
                    ? 'bg-primary text-white'
                    : semana[i] === 'costo'
                      ? 'bg-accent text-white'
                      : semana[i] === 'no'
                        ? 'bg-slate-300 text-white'
                        : 'bg-slate-100'
              }`}
            >
              {semana[i] === 'si'
                ? '✓'
                : semana[i] === 'juego'
                  ? '🎮'
                  : semana[i] === 'costo'
                    ? '~'
                    : ''}
            </span>
          </div>
        ))}
      </div>
      <AvanceMaterias hijo={hijoJuegos} prog={prog} />
      {jugoDias ? (
        <p className="mt-3 text-sm text-slate-700">
          🎮 Jugó en el celular {jugoDias} {jugoDias === 1 ? 'día' : 'días'} esta semana.
        </p>
      ) : null}
      {suyos.length ? (
        <ul className="mt-2 divide-y divide-border text-sm">
          {suyos.slice(0, 4).map((r) => (
            <li key={r.id} className="py-2">
              <span className="font-semibold text-slate-800">{RESULTADOS[r.resultado]?.texto}</span>
              <span className="text-slate-500">
                {' '}
                ·{' '}
                {aprendizajePorId(r.ind_id)?.texto ??
                  capacidadFamilia(r.ind_id)?.nombre ??
                  new Date(r.creado).toLocaleDateString('es-BO', {
                    weekday: 'long',
                    day: 'numeric',
                  })}
              </span>
              {r.nota ? (
                <span className="block text-xs italic text-slate-500">«{r.nota}»</span>
              ) : null}
            </li>
          ))}
        </ul>
      ) : (
        <p className="mt-3 text-sm text-slate-500">
          {jugoDias
            ? 'Las actividades en casa que marquen como hechas también aparecen aquí.'
            : 'Todavía no practicaron. Con 5 minutos al día alcanza.'}
        </p>
      )}
      {pie ? <p className="mt-2 text-[11px] text-slate-400">{pie}</p> : null}
    </section>
  )
}

// ── Hijos que el padre agrega solo ──────────────────────────────────────────

function ComoAgregar({ primero, onCodigo, onPropio }) {
  const opcion = 'flex w-full items-center gap-3 rounded-2xl bg-card p-4 text-left shadow-sm'
  return (
    <>
      {primero ? (
        <p className="rounded-2xl bg-card p-4 text-sm leading-relaxed text-slate-700 shadow-sm">
          Aquí acompañas a tu hijo en casa con actividades cortas, de 10 a 15 minutos, para los
          aprendizajes más importantes de su curso.
        </p>
      ) : null}
      <button type="button" onClick={onPropio} className={opcion}>
        <span
          aria-hidden="true"
          className="flex h-11 w-11 shrink-0 items-center justify-center rounded-full bg-primary/10 text-xl"
        >
          👧
        </span>
        <span className="min-w-0 flex-1">
          <span className="block font-bold text-slate-900">Agregar a mi hijo</span>
          <span className="text-sm text-slate-600">
            Con su curso y su colegio. No necesitas código.
          </span>
        </span>
        <span aria-hidden="true" className="text-xl text-primary">
          ›
        </span>
      </button>
      <button type="button" onClick={onCodigo} className={opcion}>
        <span
          aria-hidden="true"
          className="flex h-11 w-11 shrink-0 items-center justify-center rounded-full bg-success/10 text-xl"
        >
          🔑
        </span>
        <span className="min-w-0 flex-1">
          <span className="block font-bold text-slate-900">Tengo un código del maestro</span>
          <span className="text-sm text-slate-600">
            Ves lo que el maestro marcó y él ve cómo les fue.
          </span>
        </span>
        <span aria-hidden="true" className="text-xl text-primary">
          ›
        </span>
      </button>
    </>
  )
}

function NuevoHijo({ propios, onExistente, onCancelar, onAgregado }) {
  const [f, setF] = useState(HIJO_VACIO)
  // Antes de guardar un hijo que ya parece estar, se pregunta: si no, el
  // mismo niño queda dos veces y sus prácticas se reparten entre los dos.
  const [repetido, setRepetido] = useState(null)
  const [errores, setErrores] = useState({})
  const [sugeridos, setSugeridos] = useState([])
  const [guardando, setGuardando] = useState(false)
  const [error, setError] = useState('')
  const cambiar = (campo, valor) => {
    setF((x) => ({ ...x, [campo]: valor, ...(campo === 'nivel' ? { grado: '' } : {}) }))
    setErrores((e) => ({ ...e, [campo]: undefined }))
    setRepetido(null)
  }

  // Al escribir el colegio, los nombres que ya usan maestros y familias: así el
  // mismo colegio no queda escrito de diez formas.
  useEffect(() => {
    let vivo = true
    const t = setTimeout(() => {
      sugerirUnidades(f.unidad_educativa, f.departamento).then((l) => vivo && setSugeridos(l))
    }, 300)
    return () => {
      vivo = false
      clearTimeout(t)
    }
  }, [f.unidad_educativa, f.departamento])

  const enviar = async (e, confirmado = false) => {
    e?.preventDefault()
    const errs = erroresHijo(f)
    setErrores(errs)
    if (Object.keys(errs).length) return
    const ya = confirmado ? null : hijoRepetido(propios, f)
    if (ya) {
      setRepetido(ya)
      return
    }
    setRepetido(null)
    setGuardando(true)
    setError('')
    try {
      onAgregado(await agregarHijo(filaHijo(f)))
    } catch (err) {
      setError(
        /demasiados/.test(err.message)
          ? 'Esta cuenta ya tiene 10 hijos agregados.'
          : // Secundaria entra con la migración 2026-10-20-familia-secundaria.sql, que va después del frontend.
            f.nivel === 'Secundaria' && /check|23514/i.test(err.message)
            ? 'Secundaria se está abriendo en estos días. Vuelve a intentarlo un poco más tarde.'
            : traducirError(err),
      )
    } finally {
      setGuardando(false)
    }
  }

  const campo =
    'mt-1 w-full rounded-xl border border-border bg-card px-3 py-2.5 text-[15px] font-normal text-slate-900'
  const etiqueta = 'block text-sm font-semibold text-slate-700'
  const aviso = (k) =>
    errores[k] ? (
      <span className="mt-1 block text-xs font-normal text-danger">{errores[k]}</span>
    ) : null
  const grados = f.nivel === 'Inicial' ? [1, 2] : [1, 2, 3, 4, 5, 6]

  return (
    <form onSubmit={enviar} noValidate className="flex flex-col gap-3">
      <section className="space-y-3 rounded-2xl bg-card p-4 shadow-sm">
        <p className="text-xs font-bold uppercase tracking-wider text-slate-400">Tu hijo</p>
        <label htmlFor="hijo-apodo" className={etiqueta}>
          Nombre o como le dicen en casa
          <input
            id="hijo-apodo"
            value={f.apodo}
            maxLength={40}
            onChange={(e) => cambiar('apodo', e.target.value)}
            placeholder="Ej.: Mati"
            className={campo}
          />
          {aviso('apodo')}
        </label>
        <div className="grid grid-cols-3 gap-2">
          {['Inicial', 'Primaria', 'Secundaria'].map((n) => (
            <button
              key={n}
              type="button"
              aria-pressed={f.nivel === n}
              onClick={() => cambiar('nivel', n)}
              className={`rounded-xl border-[1.5px] py-2.5 text-sm font-bold ${f.nivel === n ? 'border-primary bg-primary/10 text-primary' : 'border-border text-slate-700'}`}
            >
              {n}
            </button>
          ))}
        </div>
        <div className="grid grid-cols-[1fr_6rem] gap-2">
          <label htmlFor="hijo-grado" className={etiqueta}>
            {f.nivel === 'Inicial' ? 'Año' : 'Curso'}
            <select
              id="hijo-grado"
              value={f.grado}
              onChange={(e) => cambiar('grado', e.target.value)}
              className={campo}
            >
              <option value="">Elige</option>
              {grados.map((g) => (
                <option key={g} value={g}>
                  {f.nivel === 'Inicial'
                    ? `${g === 1 ? '1.er' : '2.°'} año`
                    : `${g}.° de ${f.nivel}`}
                </option>
              ))}
            </select>
            {aviso('grado')}
          </label>
          <label htmlFor="hijo-paralelo" className={etiqueta}>
            Paralelo
            <input
              id="hijo-paralelo"
              value={f.paralelo}
              maxLength={3}
              onChange={(e) => cambiar('paralelo', e.target.value)}
              placeholder="A"
              className={`${campo} uppercase`}
            />
            {aviso('paralelo')}
          </label>
        </div>
      </section>

      <section className="space-y-3 rounded-2xl bg-card p-4 shadow-sm">
        <p className="text-xs font-bold uppercase tracking-wider text-slate-400">Su colegio</p>
        <label htmlFor="hijo-departamento" className={etiqueta}>
          Departamento
          <select
            id="hijo-departamento"
            value={f.departamento}
            onChange={(e) => cambiar('departamento', e.target.value)}
            className={campo}
          >
            <option value="">Elige</option>
            {DEPARTAMENTOS_BOLIVIA.map((d) => (
              <option key={d}>{d}</option>
            ))}
          </select>
          {aviso('departamento')}
        </label>
        <label htmlFor="hijo-municipio" className={etiqueta}>
          Municipio o ciudad
          <input
            id="hijo-municipio"
            value={f.municipio}
            maxLength={80}
            onChange={(e) => cambiar('municipio', e.target.value)}
            placeholder="Ej.: El Alto"
            className={campo}
          />
          {aviso('municipio')}
        </label>
        <label htmlFor="hijo-ue" className={etiqueta}>
          Unidad educativa
          <input
            id="hijo-ue"
            value={f.unidad_educativa}
            maxLength={120}
            autoComplete="off"
            onChange={(e) => cambiar('unidad_educativa', e.target.value)}
            placeholder="Escribe al menos 3 letras"
            className={campo}
          />
          {aviso('unidad_educativa')}
        </label>
        {sugeridos.length && !sugeridos.includes(f.unidad_educativa.trim()) ? (
          <div>
            <p className="text-xs text-slate-500">¿Es alguno de estos? Tócalo para elegirlo.</p>
            <div className="mt-1.5 flex flex-wrap gap-1.5">
              {sugeridos.map((n) => (
                <button
                  key={n}
                  type="button"
                  onClick={() => cambiar('unidad_educativa', n)}
                  className="rounded-full border border-primary/40 bg-primary/5 px-3 py-1.5 text-left text-xs font-semibold text-primary"
                >
                  {n}
                </button>
              ))}
            </div>
          </div>
        ) : null}
      </section>

      <label
        htmlFor="hijo-acepto"
        className="flex gap-3 rounded-2xl bg-card p-4 text-sm leading-relaxed text-slate-700 shadow-sm"
      >
        <input
          id="hijo-acepto"
          type="checkbox"
          checked={f.acepto}
          onChange={(e) => cambiar('acepto', e.target.checked)}
          className="mt-1 h-5 w-5 shrink-0 accent-primary"
        />
        <span>
          Soy su madre, padre o tutor y acepto que pdcfaster guarde estos datos para darle
          actividades y saber a qué colegios llegamos. No pedimos apellidos, RUDE ni fotos.
          {aviso('acepto')}
        </span>
      </label>

      {error ? <p className="rounded-xl bg-danger/10 p-3 text-sm text-danger">{error}</p> : null}
      {repetido ? (
        <div
          role="alert"
          className="rounded-2xl border-2 border-accent/40 bg-accent-soft p-4 text-sm text-slate-800"
        >
          <p className="font-semibold">
            Ya agregaste a {repetido.apodo} en {cursoDelHijo(repetido)}, {repetido.unidad_educativa}
            . ¿Es el mismo?
          </p>
          <div className="mt-3 flex flex-col gap-2">
            <Button type="button" className="w-full" onClick={() => onExistente(repetido)}>
              Sí, es el mismo: ir a sus actividades
            </Button>
            <Button
              type="button"
              variant="secondary"
              className="w-full"
              loading={guardando}
              onClick={() => enviar(null, true)}
            >
              No, es otro hijo: agregarlo
            </Button>
          </div>
        </div>
      ) : (
        <Button type="submit" size="lg" className="w-full" loading={guardando}>
          Agregar
        </Button>
      )}
      <button
        type="button"
        onClick={onCancelar}
        className="pb-4 text-sm font-semibold text-slate-500"
      >
        Cancelar
      </button>
    </form>
  )
}

/** Qué hacer hoy, en tres pasos y con los íconos 3D de los juegos. */
function ComoFunciona() {
  const pasos = [
    // Le habla al niño, no a los papás (opinión de un maestro, 24-11-2026).
    ['ic-jugar', 'Juega', '5 a 10 minutos en el celular'],
    ['ic-corazon', 'En casa', 'Una actividad con tu familia'],
    ['ic-trofeo', 'Avanza', 'Gana monedas y estrellas ⭐'],
  ]
  return (
    <section className="flex items-center gap-3 rounded-2xl bg-card p-4 shadow-sm">
      <div className="min-w-0 flex-1">
        <p className="font-display text-base font-extrabold text-slate-900">¿Qué hacemos hoy?</p>
        <ol className="mt-2 grid grid-cols-3 gap-2">
          {pasos.map(([ic, t, d], i) => (
            <li key={t} className="flex flex-col items-center text-center">
              <img src={img3d(ic)} alt="" className="h-9 w-9" loading="lazy" />
              <span className="mt-1 text-xs font-bold text-slate-800">
                {i + 1}. {t}
              </span>
              <span className="text-[11px] leading-tight text-slate-500">{d}</span>
            </li>
          ))}
        </ol>
      </div>
    </section>
  )
}

/** Para qué sirve, el consejo del día y el camino al avance. */
function PanelFamilia({ secundaria, onAvance }) {
  // Un consejo distinto cada día, el mismo durante todo el día.
  const [dia] = useState(() => Math.floor(Date.now() / 86400000))
  const consejo = REGLAS[dia % REGLAS.length]
  // La pantalla es del niño: lo de los adultos (la Estrategia, el consejo, el
  // avance) queda detrás de «Para papá y mamá». Un niño de 4.° no sabía si la
  // pantalla era para él o para sus papás (opinión de un maestro, 24-11-2026).
  const [abierto, setAbierto] = useState(false)
  return (
    <aside className="flex flex-col gap-3">
      <button
        type="button"
        aria-expanded={abierto}
        onClick={() => setAbierto((a) => !a)}
        className="flex items-center gap-3 rounded-2xl border-2 border-primary/25 bg-card p-4 text-left shadow-sm transition-colors hover:bg-primary/5"
      >
        <span aria-hidden="true" className="text-2xl">
          👨‍👩‍👧
        </span>
        <span className="min-w-0 flex-1">
          <span className="block text-sm font-extrabold text-slate-900">Para papá y mamá</span>
          <span className="block text-xs text-slate-500">Qué es, el consejo de hoy y cómo van</span>
        </span>
        <span aria-hidden="true" className="text-primary">
          {abierto ? '▴' : '▾'}
        </span>
      </button>
      {abierto ? <ParaPapas secundaria={secundaria} consejo={consejo} onAvance={onAvance} /> : null}
    </aside>
  )
}

function ParaPapas({ secundaria, consejo, onAvance }) {
  return (
    <>
      <section className="rounded-2xl bg-card p-4 shadow-sm">
        <div className="flex items-center gap-2">
          <img src={img3d('ic-brujula')} alt="" className="h-9 w-9" loading="lazy" />
          <p className="font-display text-sm font-extrabold text-slate-900">
            La Estrategia Nacional en casa
          </p>
        </div>
        <p className="mt-2 text-[13px] leading-relaxed text-slate-600">
          {secundaria ? QUE_ES_SECUNDARIA : QUE_ES}
        </p>
      </section>
      <section className="rounded-2xl border-2 border-accent/40 bg-accent/5 p-4">
        <div className="flex items-center gap-2">
          <img src={img3d('ic-pista')} alt="" className="h-9 w-9" loading="lazy" />
          <p className="font-display text-sm font-extrabold text-slate-900">Consejo de hoy</p>
        </div>
        <p className="mt-2 text-sm leading-relaxed text-slate-700">{consejo}</p>
      </section>
      <button
        type="button"
        onClick={onAvance}
        className="flex items-center gap-3 rounded-2xl bg-card p-4 text-left shadow-sm transition-colors hover:bg-primary/5"
      >
        <img src={img3d('ic-mapa')} alt="" className="h-9 w-9" loading="lazy" />
        <span className="min-w-0 flex-1">
          <span className="block text-sm font-bold text-slate-900">Ver cómo van</span>
          <span className="block text-xs text-slate-500">Los días que practicaron esta semana</span>
        </span>
        <span aria-hidden="true" className="text-primary">
          ›
        </span>
      </button>
      <p className="px-1 text-center text-[11px] leading-snug text-slate-500">
        Actividades de pdcfaster basadas en la Estrategia Nacional. No son material oficial del
        Ministerio.
      </p>
    </>
  )
}

/**
 * El avance de los juegos de un hijo (monedas, superados y fechas en que jugó).
 * `null` mientras carga; Inicial no tiene juegos.
 */
function useProgresoJuegos(hijo) {
  const [prog, setProg] = useState(null)
  const conJuegos = Boolean(hijo) && hijo.nivel !== 'Inicial'
  const id = hijo?.id
  useEffect(() => {
    if (!conJuegos) return undefined
    let vivo = true
    cargarProgreso(id)
      .then((p) => vivo && setProg(p ?? {}))
      .catch(() => vivo && setProg({}))
    return () => {
      vivo = false
    }
  }, [id, conJuegos])
  return conJuegos ? prog : null
}

/** Los días que jugó, como registros «lo hicimos» para la semana de Avance. */
function diasDeJuego(prog) {
  const fechas = new Set(
    Object.values(prog ?? {}).flatMap((pr) =>
      (pr?.historial ?? []).map((h) => h?.fecha).filter(Boolean),
    ),
  )
  return [...fechas].map((f) => ({ creado: `${f}T12:00:00`, resultado: 'si', juego: true }))
}

/**
 * Cuánto lleva superado en cada materia (Primaria): la misma barra que ve
 * adentro de los juegos, ya en la tarjeta del Inicio y en «Así van tus hijos».
 */
function AvanceMaterias({ hijo, prog }) {
  if (hijo?.nivel !== 'Primaria' || prog === null) return null
  const areas = aprendizajesDelHijo(hijo).filter((x) => MATERIAS[x.area])
  if (!areas.length) return null
  return (
    <div className="mt-3 flex flex-col gap-2">
      {areas.map(({ area, aprendizajes }) => {
        const ok = aprendizajes.filter((a) => prog?.[a.id]?.nivel === 'OK').length
        const empezados = aprendizajes.filter((a) => prog?.[a.id]?.historial?.length).length
        return (
          <div key={area} className="flex items-center gap-2.5">
            <img
              src={img3d(ICONO_MATERIA[area])}
              alt=""
              className="h-8 w-8 shrink-0"
              loading="lazy"
            />
            <div className="min-w-0 flex-1">
              <div className="flex items-baseline justify-between gap-2 text-xs">
                <span className="font-bold text-slate-800">{MATERIAS[area].nombre}</span>
                <span className="text-slate-500">
                  {ok
                    ? `${ok} de ${aprendizajes.length} superados`
                    : empezados
                      ? `${empezados} de ${aprendizajes.length} empezados`
                      : '¡Empieza hoy!'}
                </span>
              </div>
              <div
                className="mt-1 h-2 overflow-hidden rounded-full bg-slate-100"
                role="img"
                aria-label={`${MATERIAS[area].nombre}: ${ok} de ${aprendizajes.length} superados`}
              >
                {/* Lo empezado se ve clarito y lo superado, lleno: con un día de juego ya hay barra. */}
                <div
                  className="h-full rounded-full bg-success/30"
                  style={{ width: `${(Math.max(empezados, ok) / aprendizajes.length) * 100}%` }}
                >
                  <div
                    className="h-full rounded-full bg-success"
                    style={{
                      width: `${empezados || ok ? (ok / Math.max(empezados, ok)) * 100 : 0}%`,
                    }}
                  />
                </div>
              </div>
            </div>
          </div>
        )
      })}
    </div>
  )
}

/** Monedas, superados y días de esta semana: para que la tarjeta cuente cómo va. */
function DatosJuego({ prog, casa = [] }) {
  // Lunes a domingo, igual que «Así van tus hijos»: un día cuenta si jugó o si
  // registraron una actividad en casa.
  const juego = semanaDe(diasDeJuego(prog))
  const enCasa = semanaDe(casa)
  const diasSemana = juego.filter((d, i) => d || enCasa[i]).length
  const datos = [
    ['ic-moneda', totalMonedas(prog), 'monedas', INVITA_EN_CERO.monedas],
    [
      'ic-trofeo',
      Object.values(prog ?? {}).filter((pr) => pr?.nivel === 'OK').length,
      'superados',
      INVITA_EN_CERO.superados,
    ],
    ['ic-racha', diasSemana, 'días esta semana', INVITA_EN_CERO.dias],
  ]
  return (
    <div className="mt-3 grid grid-cols-3 gap-2">
      {datos.map(([ic, n, t, invita]) => (
        <div
          key={t}
          className="flex flex-col items-center rounded-xl bg-surface px-1 py-2 text-center"
        >
          <img src={img3d(ic)} alt="" className="h-8 w-8" loading="lazy" />
          {/* Un «0» le dice al niño que no hizo nada; una invitación, que empiece. */}
          {prog !== null && !n ? (
            <span className="mt-1 text-[11px] font-bold leading-tight text-primary">{invita}</span>
          ) : (
            <>
              <span className="mt-0.5 font-display text-lg font-extrabold leading-none text-slate-900">
                {prog === null ? '·' : n}
              </span>
              <span className="text-[11px] leading-tight text-slate-500">{t}</span>
            </>
          )}
        </div>
      ))}
    </div>
  )
}

/**
 * Kusi (o la mascota que el niño eligió) le habla por su nombre y le dice por
 * dónde seguir: «¡Hola, Ana! Avanzaste mucho en Matemática. ¿Seguimos?».
 */
function KusiDice({ hijo, prog, conJuegos }) {
  const [mascota] = useState(() => mascotaDe(leerMascota(hijo.id)))
  const frase = fraseKusi({
    nombre: hijo.apodo,
    prog,
    conJuegos,
    // «Matemática» y «Lenguaje», como en la barra de avance de la tarjeta.
    areas:
      hijo.nivel === 'Primaria'
        ? aprendizajesDelHijo(hijo)
            .filter((g) => MATERIAS[g.area])
            .map((g) => ({ ...g, nombre: MATERIAS[g.area].nombre }))
        : [],
  })
  return (
    <div className="mt-3 flex items-end gap-2">
      <img
        src={img3d(mascota.img)}
        alt={mascota.nombre}
        className="h-16 w-auto shrink-0 drop-shadow"
        loading="lazy"
      />
      <p
        aria-live="polite"
        className="relative mb-3 min-w-0 flex-1 rounded-2xl rounded-bl-sm border-2 border-primary/20 bg-primary/5 px-3 py-2 text-sm font-semibold leading-snug text-slate-800"
      >
        {frase}
      </p>
    </div>
  )
}

function TarjetaPropio({ hijo, registros, onAbrir, onPatio, onAldea, onCurso }) {
  const casa = registros.filter((r) => r.hijo_id === hijo.id)
  const veces = semanaDe(casa).filter(Boolean).length
  const conJuegos = hijo.nivel !== 'Inicial'
  const prog = useProgresoJuegos(hijo)

  return (
    <section className="rounded-2xl bg-card p-4 shadow-sm">
      <div className="flex items-center gap-3">
        <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-full bg-primary/15 font-display text-lg font-extrabold text-primary">
          {hijo.apodo.charAt(0).toUpperCase()}
        </span>
        <div className="min-w-0">
          <p className="truncate font-bold text-slate-900">{hijo.apodo}</p>
          <p className="truncate text-xs leading-snug text-slate-500">
            {cursoDelHijo(hijo)} · {hijo.unidad_educativa}
          </p>
        </div>
      </div>
      <KusiDice hijo={hijo} prog={prog} conJuegos={conJuegos} />
      {conJuegos ? <DatosJuego prog={prog} casa={casa} /> : null}
      <AvanceMaterias hijo={hijo} prog={prog} />
      <button
        type="button"
        onClick={onAbrir}
        className="boton-familia mt-3 flex w-full items-center gap-3 text-left"
      >
        <span className="min-w-0 flex-1">
          <span className="block text-base font-extrabold">
            {hijo.nivel === 'Inicial' ? 'Elegir qué practicar hoy' : '🎮 Jugar y practicar hoy'}
          </span>
          <span className="block text-xs font-medium text-white/85">
            {veces
              ? `Practicaron ${veces} ${veces === 1 ? 'vez' : 'veces'} esta semana`
              : hijo.nivel === 'Primaria'
                ? 'Matemática y Lenguaje: juegos y actividades en casa'
                : hijo.nivel === 'Secundaria'
                  ? 'Lectura, Lógico-matemático y 3 capacidades más: juegos y actividades en casa'
                  : 'Los aprendizajes más importantes de su curso'}
          </span>
        </span>
        <span
          aria-hidden="true"
          className="flex h-9 w-9 shrink-0 items-center justify-center rounded-full bg-white/20 text-lg"
        >
          ›
        </span>
      </button>
      {/* El patio de juegos (lib/juegosFamilia/patio.js): la tiendita y los que
          vengan, a un toque desde el Inicio. */}
      {hijo.nivel === 'Primaria' && onPatio ? (
        <button
          type="button"
          onClick={onPatio}
          className="mt-2 flex w-full items-center gap-2 rounded-xl bg-accent/10 px-3 py-2.5 text-left text-sm font-bold text-accent-strong"
        >
          <span aria-hidden="true">🎠</span>
          <span className="flex-1">
            Patio de juegos{' '}
            <span className="font-medium text-slate-600">· La tiendita, el ábaco y más</span>
          </span>
          <span aria-hidden="true">›</span>
        </button>
      ) : null}
      {/* La aldea navideña de papel (AldeaNavidena.jsx), a un toque desde el Inicio. */}
      {conJuegos && onAldea ? (
        <button
          type="button"
          onClick={onAldea}
          className="mt-2 flex w-full items-center gap-2 rounded-xl bg-[#1f6b45]/10 px-3 py-2.5 text-left text-sm font-bold text-[#164a34]"
        >
          <span aria-hidden="true">🎄</span>
          <span className="flex-1">
            Aldea navideña de papel{' '}
            <span className="font-medium text-slate-600">
              · {aldeaDe(totalMonedas(prog)).abiertas} de {ALDEA.length} figuras para imprimir
            </span>
          </span>
          <span aria-hidden="true">›</span>
        </button>
      ) : null}
      <PasarDeCurso hijo={hijo} onCambiado={onCurso} />
    </section>
  )
}

/** Los aprendizajes de su curso y, al elegir uno, cómo le va: eso decide la actividad. */
function Aprendizajes({ hijo, registros, onVolver, onElegir }) {
  const [abierto, setAbierto] = useState('')
  const [cargando, setCargando] = useState(false)
  const areas = aprendizajesDelHijo(hijo)
  const hechas = new Set(registros.filter((r) => r.hijo_id === hijo.id).map((r) => r.ind_id))

  const elegir = async (id, nivel) => {
    setCargando(true)
    await cargarActividadesAprendizaje(id)
    setCargando(false)
    onElegir({ id, nivel })
  }

  return (
    <Pantalla amplio titulo={`¿Qué practicamos con ${hijo.apodo}?`} subtitulo={cursoDelHijo(hijo)}>
      <button
        type="button"
        onClick={onVolver}
        className="self-start rounded-full bg-card px-3 py-1.5 text-sm font-semibold text-primary shadow-sm"
      >
        ← Volver
      </button>
      <p className="rounded-2xl bg-card p-4 text-sm leading-relaxed text-slate-700 shadow-sm">
        Son los aprendizajes fundamentales de su curso, de la Estrategia Nacional de Fortalecimiento
        del Ministerio. Elige uno y dinos cómo le va.
      </p>
      <div className="grid items-start gap-3 md:grid-cols-2 md:gap-4">
        {areas.map((g) => (
          <section key={g.area} className="rounded-2xl bg-card p-4 shadow-sm">
            <p className="text-xs font-bold uppercase tracking-wider text-slate-400">{g.nombre}</p>
            <ul className="mt-2 divide-y divide-border">
              {g.aprendizajes.map((a) => (
                <li key={a.id} className="py-2">
                  {a.listo ? (
                    <button
                      type="button"
                      aria-expanded={abierto === a.id}
                      onClick={() => setAbierto((x) => (x === a.id ? '' : a.id))}
                      className="flex w-full items-start gap-2 text-left"
                    >
                      <span className="min-w-0 flex-1 text-[15px] leading-snug text-slate-800">
                        {a.texto}
                      </span>
                      {hechas.has(a.id) ? (
                        <span className="shrink-0 rounded-full bg-success/10 px-2 py-0.5 text-[11px] font-bold text-success">
                          Practicado
                        </span>
                      ) : null}
                      <span aria-hidden="true" className="text-primary">
                        {abierto === a.id ? '▴' : '▾'}
                      </span>
                    </button>
                  ) : (
                    <p className="flex items-start gap-2 text-[15px] leading-snug text-slate-400">
                      <span className="min-w-0 flex-1">{a.texto}</span>
                      <span className="shrink-0 rounded-full bg-slate-100 px-2 py-0.5 text-[11px] font-bold">
                        Pronto
                      </span>
                    </p>
                  )}
                  {abierto === a.id ? (
                    <div className="mt-2 grid grid-cols-3 gap-1.5">
                      {COMO_LE_VA.map((c) => (
                        <button
                          key={c.nivel}
                          type="button"
                          disabled={cargando}
                          onClick={() => elegir(a.id, c.nivel)}
                          className="flex flex-col items-center gap-0.5 rounded-xl border-[1.5px] border-border px-1 py-2 text-center text-xs font-bold text-slate-700 disabled:opacity-50"
                        >
                          <span className="text-xl" aria-hidden="true">
                            {c.icono}
                          </span>
                          {c.texto}
                          <span className="text-[10px] font-normal leading-tight text-slate-500">
                            {c.detalle}
                          </span>
                        </button>
                      ))}
                    </div>
                  ) : null}
                </li>
              ))}
            </ul>
          </section>
        ))}
      </div>
      <p className="pb-4 text-center text-xs text-slate-500">
        Son propuestas de pdcfaster para la casa, no actividades oficiales del Ministerio.
      </p>
    </Pantalla>
  )
}

/** El dibujo que guía la actividad: SVG propio del banco, con los colores del tema. */
function DibujoGuia({ imagen }) {
  return (
    <figure className="dibujo-guia rounded-2xl bg-card p-3 shadow-sm">
      <div
        className="mx-auto max-w-sm"
        role="img"
        aria-label={imagen.alt ?? ''}
        dangerouslySetInnerHTML={{ __html: imagen.svg }}
      />
      {imagen.pie ? (
        <figcaption className="mt-2 text-center text-sm text-slate-600">{imagen.pie}</figcaption>
      ) : null}
    </figure>
  )
}
