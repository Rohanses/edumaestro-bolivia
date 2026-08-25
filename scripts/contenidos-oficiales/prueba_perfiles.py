"""Prueba del lector de perfiles de Primaria sobre un PDF de mentira.

No es un test automático del repositorio (los de `npm test` son de la app): es lo
que hay que poder ejecutar sin tener delante el PDF oficial, que pesa demasiado
para versionarlo. Reconstruye la maqueta de Primaria —dos columnas, y el
epígrafe de la segunda área a media página, debajo del último logro de la
primera— y comprueba las dos averías que este lector arrastraba:

1. **Atribución cruzada.** Leer la página entera y quedarse con la última marca
   le colgaba a la segunda área el perfil de la primera, y perdía la primera
   entera porque nunca llegaba a guardarse.
2. **Ligaduras.** La fuente del PDF no mapea `ti`/`fi`/`fl` a Unicode y parte las
   palabras («Iden fi ca las caracterís cas»).

`ROTAS` guarda además, tal cual salieron de la extracción real, un ejemplo de cada
forma del daño. Son la prueba de la que se dedujo `ligaduras.REPARACIONES`: sin
ellas esa tabla sería una lista de palabras sin nada que la ate al PDF.

    pip install pdfplumber reportlab
    python scripts/contenidos-oficiales/prueba_perfiles.py
"""
import sys
import tempfile
from pathlib import Path

from reportlab.lib.pagesizes import landscape, letter
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.pdfgen import canvas

import reportlab
import rutas
from ligaduras import reparar

#: Las fuentes de siempre del PDF (Helvetica y compañía) no llevan la viñeta: sale
#: como «(cid:127)» y `borde_contenidos` —que separa las dos columnas contando
#: viñetas— no encuentra ninguna. Vera viene dentro de reportlab, así que la
#: prueba no depende de las fuentes que tenga instalada la máquina.
FUENTE = 'Vera'

#: El lector sólo mira las páginas 44-105 del PDF oficial, así que la maqueta
#: tiene que caer dentro de esa ventana.
PAGINA = 44

#: El perfil vive en la columna izquierda y los contenidos en la derecha; el
#: borde se deduce de los dos grupos de viñetas, no de una x fija.
X_PERFIL, X_CONTENIDOS = 50, 380

PRIMERA = ('CIENCIAS NATURALES', [
    ('EL CUERPO Y SALUD INTEGRAL', None),
    (None, 'Explora y describe la función de los sen dos, proponiendo acciones de cuidado'),
    ('SERES VIVOS', None),
    (None, 'Observa e iden fi ca las caracterís cas de los seres vivos de su entorno'),
])
SEGUNDA = ('MATEMÁTICA', [
    ('NÚMEROS Y OPERACIONES', None),
    (None, 'U liza los números naturales hasta el 1.000 para representar can dades'),
    ('GEOMETRÍA', None),
    (None, 'Iden fi ca y compara las fi guras y cuerpos geométricos de su entorno'),
])


#: Fragmentos tal cual los devolvió la extracción del PDF oficial, uno por cada
#: forma del daño, con lo que tendría que salir al repararlos.
ROTAS = (
    # el glifo se pierde y parte la palabra
    ('las caracterís cas del cuerpo', 'las características del cuerpo'),
    ('a par r de la exploración', 'a partir de la exploración'),
    ('su vida co diana', 'su vida cotidiana'),
    # el glifo sobrevive, pegado a la izquierda o suelto, pero parte igual
    ('en gráfi cos de barras', 'en gráficos de barras'),
    ('Iden fi ca las unidades', 'Identifica las unidades'),
    ('refl exiona sobre la polí ca', 'reflexiona sobre la política'),
    # dos huecos en una palabra, y uno de ellos con tilde
    ('la gimnasia rítmica, ar s ca', 'la gimnasia rítmica, artística'),
    # la ligadura abría palabra: la anterior es otra palabra, no un trozo
    ('el empo y sistema monetario', 'el tiempo y sistema monetario'),
    ('ejercicios sicos de fuerza', 'ejercicios físicos de fuerza'),
    ('los seres vivos enen diferentes', 'los seres vivos tienen diferentes'),
    # con puntuación pegada delante: sin mirarla se duplicaba el glifo
    ('(fi guras, dibujos)', '(figuras, dibujos)'),
    # de REPARACIONES: el corpus no trae la palabra entera
    ('a disciplinas depor vas básicas', 'a disciplinas deportivas básicas'),
    ('un vocabulario per nente', 'un vocabulario pertinente'),
    ('los múl plos y submúl plos', 'los múltiplos y submúltiplos'),
    ('manera coherente y ar culada', 'manera coherente y articulada'),
    ('Interactúa para compar r ideas', 'Interactúa para compartir ideas'),
    # de REPARACIONES: la tilde se fue con el glifo, no hay lexicón que la decida
    ('movimientos de la coreogra a', 'movimientos de la coreografía'),
    ('características geogra cas', 'características geográficas'),
)

#: Espacios de verdad pegados a un trozo roto. Reparar «produc vas» está bien;
#: comerse además la conjunción de al lado —«productivasy»— es inventar. Aquí es
#: donde se nota si el lexicón se ha vuelto demasiado permisivo.
SIN_FUNDIR = (
    ('PERFIL DE SALIDA', 'PERFIL DE SALIDA'),
    ('actividades produc vas y lugares', 'actividades productivas y lugares'),
    ('demuestra sus habilidades y destrezas', 'demuestra sus habilidades y destrezas'),
    ('reconoce el empo de la clase', 'reconoce el tiempo de la clase'),
)


#: Texto que ya está bien y no se puede tocar. Es la comprobación que descubrió
#: que «Abya Yala» acababa en «AbyaYala»: basta con que el corpus traiga la
#: palabra pegada una vez para que un espacio de verdad parezca una ligadura.
#: Secundaria no pasa por `reparar()`, pero su texto sirve de patrón de lo sano.
LIMPIAS = (
    'Expresa su espiritualidad a partir de las grandes civilizaciones del Abya Yala',
    'Demuestra expresión psicomotora y cognitiva, a través de la conceptualización',
    'Resuelve problemas de adición y sustracción de números naturales',
)


def prueba_ligaduras():
    """Las ligaduras, sobre el texto real, sin necesidad de abrir ningún PDF."""
    fallos = []
    for roto, sano in ROTAS:
        salio = reparar(roto)
        if salio != sano:
            fallos.append(f'«{roto}» → «{salio}», se esperaba «{sano}»')
    for texto in LIMPIAS:
        salio = reparar(texto)
        if salio != texto:
            fallos.append(f'texto sano alterado: «{texto}» → «{salio}»')
    for texto, sano in SIN_FUNDIR:
        salio = reparar(texto)
        if salio != sano:
            fallos.append(f'«{texto}» → «{salio}»: se fundió un espacio de verdad')
    return fallos


def _tabla(c, y, area, entradas):
    """Una tabla de área: fila de cabecera, y debajo las dos columnas."""
    c.setFont(FUENTE, 8)
    c.drawString(X_PERFIL, y, 'CAMPO DE SABERES Y CONOCIMIENTO: VIDA TIERRA TERRITORIO')
    c.drawString(X_PERFIL + 260, y, 'ÁREA DE SABERES Y CONOCIMIENTO: %s' % area)
    y -= 12
    c.drawString(X_PERFIL, y, 'PERFIL DE SALIDA')
    c.drawString(X_CONTENIDOS, y, 'CONTENIDOS')
    y -= 16
    for rotulo, vineta in entradas:
        if rotulo:
            c.drawString(X_PERFIL, y, rotulo)
        else:
            c.drawString(X_PERFIL, y, '• ' + vineta)
        # los contenidos de la derecha: lo que NO debe entrar en el perfil
        c.drawString(X_CONTENIDOS, y, '• Contenido de %s que no es perfil' % area)
        y -= 14
    return y - 10


def pdf_de_mentira(destino):
    pdfmetrics.registerFont(TTFont(FUENTE, Path(reportlab.__file__).parent / 'fonts' / 'Vera.ttf'))
    c = canvas.Canvas(str(destino), pagesize=landscape(letter))
    for _ in range(PAGINA):
        c.showPage()                       # relleno hasta la ventana del lector
    ancho, alto = landscape(letter)
    y = alto - 50
    c.setFont(FUENTE, 9)
    c.drawString(X_PERFIL, y, '4.1. Primer año de escolaridad')
    y = _tabla(c, y - 20, *PRIMERA)
    # la segunda área arranca a media página, debajo de la primera: ésta es la
    # trampa que hacía que todo lo de arriba se le atribuyera a ella
    y = _tabla(c, y, *SEGUNDA)
    c.showPage()
    c.save()


def main():
    with tempfile.TemporaryDirectory() as tmp:
        falso = Path(tmp) / 'primaria-de-mentira.pdf'
        pdf_de_mentira(falso)
        rutas.PDF_PRIMARIA = falso
        import perfiles
        perfiles.PDF_PRIMARIA = falso
        salida = perfiles.de_primaria()

    fallos = prueba_ligaduras()
    perfil = {a: t for (_, a, _), t in
              ((k, '\n'.join(v)) for k, v in salida.items())}

    for area in ('Ciencias Naturales', 'Matemática'):
        if area not in perfil:
            fallos.append(f'falta el perfil de {area}')

    # 1. cada área se queda con lo suyo
    if 'Matemática' in perfil and 'seres vivos' in perfil['Matemática']:
        fallos.append('Matemática arrastra el perfil de Ciencias Naturales')
    if 'Ciencias Naturales' in perfil and 'números naturales' in perfil['Ciencias Naturales']:
        fallos.append('Ciencias Naturales arrastra el perfil de Matemática')

    # 2. ni la columna de contenidos ni la cabecera de la tabla
    for area, texto in perfil.items():
        if 'que no es perfil' in texto:
            fallos.append(f'{area} se trajo la columna de contenidos')
        if 'PERFIL DE SALIDA' in texto or 'CAMPO DE SABERES' in texto:
            fallos.append(f'{area} se trajo la cabecera de la tabla')

    # 3. las ligaduras
    for roto, sano in (('Iden fi ca', 'Identifica'), ('caracterís cas', 'características'),
                       ('sen dos', 'sentidos'), ('can dades', 'cantidades'),
                       ('fi guras', 'figuras'), ('U liza', 'Utiliza')):
        junto = '\n'.join(perfil.values())
        if roto in junto:
            fallos.append(f'ligadura sin reparar: «{roto}»')
        elif sano not in junto:
            fallos.append(f'se perdió «{sano}» al reparar «{roto}»')

    # 4. el rótulo encabeza su viñeta, no cuelga de la anterior
    if 'Matemática' in perfil:
        lineas_mat = perfil['Matemática'].split('\n')
        if 'GEOMETRÍA' not in lineas_mat:
            fallos.append('el rótulo GEOMETRÍA no quedó en su propia línea')
        elif not lineas_mat[lineas_mat.index('GEOMETRÍA') + 1:]:
            fallos.append('el rótulo GEOMETRÍA quedó al final, sin su viñeta')

    for a, t in sorted(perfil.items()):
        print(f'── {a}\n{t}\n')
    if fallos:
        print('FALLA:')
        for f in fallos:
            print('  ·', f)
        return 1
    print('OK: %d áreas, cada una con lo suyo y sin ligaduras rotas' % len(perfil))
    return 0


if __name__ == '__main__':
    sys.exit(main())
