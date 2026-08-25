"""Repara las ligaduras que la fuente del PDF de Primaria no mapea a Unicode.

En la copia local de «Planes y Programas de Primaria 2023» la fuente compone
`ti`, `fi`, `fl`… como un solo glifo, y ese glifo no siempre llega a Unicode. El
resultado, en la columna del perfil de salida, es texto partido:

    Iden fi ca las caracterís cas          →  Identifica las características
    prác cas depor vas co dianas           →  prácticas deportivas cotidianas
    refl exiona sobre la polí ca           →  reflexiona sobre la política

Se ven dos daños, y son el mismo: **el glifo siempre parte la palabra**; a veces
además se pierde (`ti` en «caracterís cas»), a veces sobrevive pegado a la
izquierda («gráfi cos») o suelto («Iden fi ca»). Secundaria no lo sufre: su PDF
usa otra fuente.

**No todas las copias del PDF vienen así.** La descarga oficial de la DDE de
Chuquisaca extrae limpio, y sobre ella `reparar()` no toca una coma. Eso está
comprobado en `prueba_perfiles.py` con texto sano de verdad: el módulo sigue aquí
porque la copia que se tenga delante puede ser la mala, y un texto ya limpio
tiene que salir intacto pase por donde pase.

No se puede reparar a ojo, porque el hueco de una ligadura perdida y el de un
espacio de verdad se ven igual. Lo que los distingue es si al pegar los trozos
—insertando la ligadura— sale una palabra que existe. De ahí el lexicón.

## El lexicón sale del propio repositorio

Las migraciones versionadas traen los contenidos oficiales de los tres niveles y
los perfiles de Secundaria: es castellano boliviano del Ministerio, del mismo
registro y con el mismo vocabulario que el perfil que se está reparando. Nada de
leer código fuente como corpus: los identificadores camelCase inventan palabras
(`perfilDeSalida` hacía que «PERFIL DE SALIDA» se fundiera en «PERFILDESALIDA»).

Aun así el corpus no lo cubre todo, así que `REPARACIONES` cierra a mano lo que
falta. Es una tabla corta y revisable a propósito: esto acaba en un documento
normativo que la maestra firma, y una fusión inventada es peor que un hueco.
"""
import re
from functools import lru_cache

from rutas import MIGRACIONES

#: Ligaduras de la fuente. Las acentuadas existen: «coreogra a» es *coreografía*
#: (se perdió `fí`) y «ar s ca» es *artística* (se perdieron `tí` y `ti`). `ft`
#: sale una sola vez, en «so ware» (*software*), pero es la misma avería.
LIGADURAS = ('ti', 'tí', 'fi', 'fí', 'fl', 'ff', 'ft', 'ffi', 'ffl')

#: Palabras que nunca son el trozo suelto de otra: si el hueco cae junto a una de
#: ellas, es un espacio de verdad. Sin esto «produc vas y lugares» se fundía en
#: «productivasy lugares», porque el corpus traía «vasy» de algún sitio.
FUNCIONALES = {
    'a', 'al', 'ante', 'con', 'de', 'del', 'desde', 'e', 'el', 'en', 'entre',
    'hasta', 'la', 'las', 'lo', 'los', 'o', 'para', 'por', 'que', 'se', 'según',
    'sin', 'sobre', 'su', 'sus', 'un', 'una', 'unas', 'unos', 'y',
}

#: Lo que el corpus no resuelve. Clave = texto partido tal cual sale del PDF.
#: Revisado uno a uno contra el documento; el valor lleva la tilde que toca,
#: que el glifo perdido a veces se llevaba («coreogra a» → *coreografía*).
REPARACIONES = {
    # el corpus no trae la palabra entera, sólo parientes suyos
    'afi nación': 'afinación',
    'ar culada': 'articulada',
    'audi vas': 'auditivas',
    'come do': 'cometido',
    'compar r': 'compartir',
    'cons tuye': 'constituye',
    'crí cas': 'críticas',
    'depor vas': 'deportivas',
    'depor vos': 'deportivos',
    'des natario': 'destinatario',
    'dis nguiendo': 'distinguiendo',
    'emi endo': 'emitiendo',
    'empa a': 'empatía',
    'estereo pada': 'estereotipada',
    'Infi ere': 'Infiere',
    'injus cia': 'injusticia',
    'inves gaciones': 'investigaciones',
    'marí mo': 'marítimo',
    'múl plos': 'múltiplos',
    'per nente': 'pertinente',
    'per nentes': 'pertinentes',
    'prac cada': 'practicada',
    'recrea vos': 'recreativos',
    'submúl plos': 'submúltiplos',
    'u lizar': 'utilizar',
    # la ligadura abría palabra y la anterior también estaba rota, así que la
    # regla de prefijo no podía decidir sola
    'enen': 'tienen',
    # la tilde se fue con el glifo: ningún lexicón puede decidirla, hay que ponerla
    'coreogra a': 'coreografía',
    'coreográfi ca': 'coreográfica',
    'geogra cas': 'geográficas',
    # no es una ligadura sino una letra que se quedó en el borde de la columna,
    # pero deja igual de mal el documento que la maestra entrega
    'comunicació': 'comunicación',
    # el PDF pegó la conjunción a la palabra rota, y trae «historico» sin tilde
    'produc vasy': 'productivas y',
    'empo historico': 'tiempo histórico',
}

_PAL = re.compile(r'[A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+')
_TROZO = re.compile(r'^([^A-Za-zÁÉÍÓÚÜÑáéíóúüñ]*)'
                    r'([A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+)'
                    r'([^A-Za-zÁÉÍÓÚÜÑáéíóúüñ]*)$')
#: la propia migración de perfiles de Primaria se genera con este módulo: si se
#: leyera como corpus, el lexicón se validaría a sí mismo.
_NO_CORPUS = 'perfiles-salida-por-anio-primaria'


@lru_cache(maxsize=1)
def lexicon():
    """Vocabulario oficial sacado de los literales de texto de las migraciones."""
    trozos = []
    for sql in sorted(MIGRACIONES.glob('*.sql')):
        if _NO_CORPUS in sql.name:
            continue
        trozos += re.findall(r"'((?:[^']|'')*)'", sql.read_text(encoding='utf-8'))
    return frozenset(p.lower() for p in _PAL.findall(' '.join(trozos)))


def _pegados(partes):
    """Todas las formas de pegar `partes` insertando una ligadura en cada junta.

    Pegar SIN insertar nada sólo vale si el glifo sobrevivió y quedó al final de
    lo de la izquierda («gráfi|cos», «fi|guras», «Identifi|ca»). Un hueco sin
    rastro de ligadura es un espacio de verdad: sin esta condición bastaba con
    que el corpus trajera la palabra pegada una vez para que «Abya Yala» se
    volviera «AbyaYala».
    """
    formas = [partes[0]]
    for p in partes[1:]:
        siguientes = []
        for f in formas:
            if f.lower().endswith(LIGADURAS):
                siguientes.append(f + p)
            siguientes += [f + lg + p for lg in LIGADURAS]
        formas = siguientes
    return formas


def reparar(texto):
    """Devuelve `texto` con las palabras partidas por una ligadura recompuestas.

    Conservador por diseño: sólo une cuando el resultado es una palabra del
    lexicón. Lo que no reconoce lo deja como está —y `sospechas()` lo delata— antes
    que arriesgar una palabra inventada en un documento normativo.
    """
    lex = lexicon()
    texto = ' '.join(texto.split())
    for roto, sano in REPARACIONES.items():
        texto = re.sub(r'\b%s\b' % re.escape(roto), sano, texto)
    u = texto.split(' ')
    fuera, i = [], 0
    while i < len(u):
        unido = _unir_desde(u, i, lex)
        if unido:
            palabra, saltar = unido
            fuera.append(palabra)
            i += saltar
            continue
        fuera.append(_ligadura_inicial(u, i, lex))
        i += 1
    return ' '.join(fuera)


def _partir(unidad):
    """(puntuación de delante, letras, puntuación de detrás), o None si no es palabra."""
    m = _TROZO.match(unidad)
    return m.groups() if m else None


def _unir_desde(u, i, lex):
    """Intenta absorber hasta tres unidades más («ar s cas» son tres juntas)."""
    for k in range(3, 0, -1):
        if i + k >= len(u):
            continue
        trozos = [_partir(t) for t in u[i:i + k + 1]]
        if any(t is None for t in trozos):
            continue
        # la puntuación sólo cabe delante de la primera unidad y detrás de la
        # última: una coma en medio es un corte de verdad, no una ligadura. Sin
        # mirar la de delante, «(fi guras» no se unía y la regla de prefijo
        # acababa duplicando el glifo: «(fi figuras».
        if trozos[0][2] or trozos[-1][0] or any(a or b for a, _, b in trozos[1:-1]):
            continue
        nucleos = [n for _, n, _ in trozos]
        if any(n.lower() in FUNCIONALES for n in nucleos):
            continue
        for cand in _pegados(nucleos):
            if cand.lower() in lex:
                return trozos[0][0] + cand + trozos[-1][2], k + 1
    return None


def _ligadura_inicial(u, i, lex):
    """La ligadura perdida abría palabra: «el empo» es *el tiempo*, no *eltiempo*.

    Sólo se aplica si la unidad no es ya una palabra conocida y la de al lado sí
    lo es: si la vecina también está rota, el hueco es de otra cosa y unir aquí
    sería inventar («ar culada» no es «tiar culada»).
    """
    trozo = _partir(u[i])
    if not trozo or trozo[1].lower() in lex:
        return u[i]
    vecina = _partir(u[i + 1]) if i + 1 < len(u) else None
    if vecina and vecina[1].lower() not in lex:
        return u[i]
    for lg in LIGADURAS:
        if (lg + trozo[1]).lower() in lex:
            return trozo[0] + lg + trozo[1] + trozo[2]
    return u[i]


def sospechas(texto):
    """Lo que sigue partido después de reparar: dos trozos seguidos sin lexicón.

    Una palabra que el corpus simplemente no tiene («escribe», «observa») aparece
    sola, rodeada de palabras conocidas. Una ligadura que no se supo reparar deja
    en cambio DOS trozos pegados («audi vas», «crí cas»), y por eso el par es la
    señal: caben unos pocos falsos positivos, pero es la lista corta que hay que
    mirar antes de dar por buena una extracción y, si hace falta, llevar a
    `REPARACIONES`.
    """
    lex = lexicon()
    u = ' '.join(texto.split()).split(' ')

    def suelto(t):
        trozo = _partir(t)
        return bool(trozo) and trozo[1].lower() not in lex

    return sorted({' '.join(u[max(0, i - 1):i + 3])
                   for i in range(len(u) - 1) if suelto(u[i]) and suelto(u[i + 1])})
