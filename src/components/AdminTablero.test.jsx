// @vitest-environment happy-dom
import { afterEach, describe, expect, it } from 'vitest'
import { cleanup, render, screen } from '../test/domTesting.js'
import AdminTablero from './AdminTablero.jsx'

/**
 * El tablero sustituye a unos contadores que seguían midiendo el plan Pro,
 * muerto desde el 28-08. Lo que se le pide es que diga DÓNDE se cae la gente:
 * de 630 registrados, 307 nunca hicieron un PDC y 194 guardaron sin descargar.
 */
const DATOS = {
  usuarios: 630,
  usuarios_30d: 572,
  pdcs: 731,
  pdcs_30d: 400,
  comprobantes_pendientes: 2,
  reportes_abiertos: 1,
  embudo: {
    registrados: 630,
    empezaron: 534,
    guardaron: 325,
    descargaron: 123,
    sin_saldo: 66,
    pagaron: 11,
  },
  altas_dia: [
    { d: '2026-08-30', n: 0 },
    { d: '2026-08-31', n: 12 },
    { d: '2026-09-01', n: 4 },
  ],
  pdcs_dia: [{ d: '2026-09-01', n: 7 }],
  pdcs_por_nivel: { Primaria: 400, Secundaria: 300, CEA: 31 },
  dinero: {
    bs_mes: 75,
    bs_total: 175,
    vendidos: 140,
    regalados: 1200,
    consumidos: 900,
    en_circulacion: 440,
  },
}

afterEach(cleanup)

describe('AdminTablero', () => {
  it('mide cada paso del embudo contra el anterior, que es donde está el agujero', () => {
    render(<AdminTablero datos={DATOS} />)
    // 325 guardaron de 534 que empezaron = 61 %
    expect(screen.getByText('61%')).toBeTruthy()
    // 123 descargaron de 325 = 38 %
    expect(screen.getByText('38%')).toBeTruthy()
  })

  // Quedarse sin créditos no es una fuga del embudo sino el momento de vender:
  // medirlo contra el paso anterior daría un porcentaje que no significa nada.
  it('no calcula porcentaje sobre el muro de los créditos', () => {
    const { container } = render(<AdminTablero datos={DATOS} />)
    const fila = [...container.querySelectorAll('div')].find((d) =>
      d.textContent?.startsWith('Se quedan sin créditos'),
    )
    expect(fila.textContent).toContain('66')
    expect(fila.textContent).not.toMatch(/\d+%/)
  })

  it('muestra el dinero del mes y los créditos sin gastar', () => {
    render(<AdminTablero datos={DATOS} />)
    expect(screen.getByText('75')).toBeTruthy()
    expect(screen.getByText(/Bs\. 175 en total/)).toBeTruthy()
    expect(screen.getByText(/En circulación/)).toBeTruthy()
  })

  // Un día sin altas tiene que ocupar su sitio: si se omitiera, la curva uniría
  // dos picos separados por una semana muerta y parecería actividad sostenida.
  it('pinta también los días vacíos de la serie', () => {
    const { container } = render(<AdminTablero datos={DATOS} />)
    const barras = container.querySelectorAll('[title^="2026-08-30"]')
    expect(barras.length).toBe(1)
  })

  // Las cuentas de padres no son maestros: se cuentan aparte y sólo cuando la
  // base ya las distingue (migración del Espacio familia).
  it('cuenta las familias aparte de los maestros', () => {
    const { container, rerender } = render(<AdminTablero datos={DATOS} />)
    expect(container.textContent).not.toContain('Familias')
    rerender(
      <AdminTablero
        datos={{
          ...DATOS,
          familias: { cuentas: 12, cuentas_30d: 12, vinculadas: 9, registros_7d: 20 },
        }}
      />,
    )
    expect(screen.getByText('Familias')).toBeTruthy()
    expect(screen.getByText('Con su hijo vinculado')).toBeTruthy()
    expect(screen.getByText(/20 actividades en 7 días/)).toBeTruthy()
  })

  // Los pagos del Pase familia están en otra tabla: antes esperaban sin que el
  // tablero los contara (04-11-2026).
  it('«Por atender» suma también los pagos de familias', () => {
    render(<AdminTablero datos={DATOS} pagosFamiliaPendientes={3} />)
    expect(screen.getByText(/5 pagos · 1 mensajes/)).toBeTruthy()
  })

  it('mientras no llegan los datos no pinta cifras inventadas', () => {
    const { container } = render(<AdminTablero datos={null} />)
    expect(container.textContent).toBe('')
  })
})

describe('Panel del Espacio familia (15-11-2026)', () => {
  afterEach(cleanup)
  const FAM = {
    cuentas: 40,
    cuentas_30d: 12,
    con_hijo: 31,
    hijos: 45,
    hijos_prueba: 6,
    hijos_pase: 14,
    hijos_vencidos: 25,
    familias_promo: 9,
    hijos_promo: 11,
    activas_7d: 18,
    jugaron_7d: 22,
    casa_7d: 7,
    bs_mes: 290,
    bs_total: 410,
    creditos_pase_30d: 30,
    pagos_pendientes: 2,
  }

  it('cuenta los hijos que el papá agregó solo y los que juegan, no sólo los del código', () => {
    render(<AdminTablero datos={DATOS} familias={FAM} />)
    expect(screen.getByText('Con al menos un hijo')).toBeTruthy()
    expect(screen.getByText('45 hijos registrados')).toBeTruthy()
    expect(screen.getByText('22 hijos jugaron · 7 en casa')).toBeTruthy()
    expect(screen.queryByText('Con su hijo vinculado')).toBeNull()
  })

  it('reparte los hijos en prueba, con pase o promo y vencidos, y muestra los Bs de familias', () => {
    const { container } = render(<AdminTablero datos={DATOS} familias={FAM} />)
    expect(container.querySelector('[title="En prueba: 6"]')).toBeTruthy()
    expect(container.querySelector('[title="Con pase o promo: 14"]')).toBeTruthy()
    expect(container.querySelector('[title="Vencidos: 25"]')).toBeTruthy()
    expect(screen.getByText('Bs. 410 en total')).toBeTruthy()
    expect(screen.getByText('2 pagos por revisar')).toBeTruthy()
  })

  it('sin la función nueva en la base, sigue mostrando el bloque de antes', () => {
    render(<AdminTablero datos={{ ...DATOS, familias: { cuentas: 3, vinculadas: 1 } }} />)
    expect(screen.getByText('Con su hijo vinculado')).toBeTruthy()
  })
})
