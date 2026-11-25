# ------------------------------------------------------------------ Packs para la familia («versión casa»)
# Dueño, 25-11-2026: los packs didácticos llegan a los papás en el Espacio familia («Juegos para
# imprimir»). El pack del aula es para 30 niños (estaciones, grupos, lista de cotejo, línea del
# PDC) y a un papá lo confunde. La versión casa lleva:
#   - una guía de una hoja en palabras de papá y mamá (para qué, qué necesitan, cómo jugarlo en
#     3 pasos, qué hoja usar según cómo le va y lo que más ayuda);
#   - las hojas del pack que sirven con un niño en la mesa, con el rótulo «Para la familia» y sin
#     palabras de maestro («grupo de consolidación», «la maestra», «tu compañero»);
#   - nunca el registro ni la lista de cotejo.
# La tiendita tiene hojas propias (familia_tiendita.py). Los datos que ve la app (títulos,
# cursos, minutos) están en src/lib/packsFamilia.js: si cambias uno, cambia el otro.
# Uso: ver armar-familia.sh.
import os, re, glob
D = os.path.dirname(os.path.abspath(__file__))
_base = open(D + '/generar.py').read().split('# ------------------------------------------------------------------ PACK 2')[0]
exec(_base)  # CSS, pagina(), doc(), ilus() y COLOR

ORIGEN = D + ('/html-color' if COLOR else '/html')  # hojas del maestro ya generadas
OUT = D + ('/html-familia-color' if COLOR else '/html-familia')
os.makedirs(OUT, exist_ok=True)

AYUDA_COMUN = [('Pregunte', '«¿Cómo lo pensaste?» enseña más que decirle si está bien o mal.'),
               ('Felicite el esfuerzo', '«Lo intentaste de nuevo» en vez de «qué inteligente».'),
               ('Paren a tiempo', 'Mejor 15 minutos con ganas que una hora con llanto.')]

# id, número del pack del maestro (su lugar en PACKS), título, materia del pie, cursos, minutos,
# para qué, qué necesitan, pasos, niveles, un consejo propio, hojas (número del maestro, título
# nuevo o None) y los cambios de texto de esas hojas.
PACKS_CASA = [
 dict(id='llama', n=5, titulo='La carrera de la llamita', materia='MATEMÁTICA · INICIAL 2.ª SECCIÓN Y 1.º DE PRIMARIA',
  cursos='Inicial 2.ª sección y 1.º de Primaria', min=15,
  para='que su hijo cuente, compare y diga los números del 1 al 20 jugando a un juego de mesa.',
  necesitan='tijera, pegamento, una cartulina para el dado y un lápiz. Juegan de 2 a 4.',
  pasos=[('Armamos', 5, 'Recorten el tablero, el dado y las fichas de llama (hojas 1 a 4).'),
         ('Jugamos', 8, 'Tiren el dado y avancen diciendo en voz alta el número de cada casilla que pisan: «cinco, seis».'),
         ('Comparamos', 2, '¿Quién va más adelante? ¿Cuántos le faltan para llegar? Pinten hasta dónde llegó (hoja 5).')],
  niveles=[('Si le cuesta', 'Tablero del 1 al 10 con el dado de 1 y 2. Hojas 1 y 3.'),
           ('Si le sale bien', 'Tablero del 1 al 20 con el dado de 1, 2 y 3. Hoja 2.'),
           ('Si quiere un reto', 'Dos dados: suma los puntos antes de avanzar.')],
  consejo=('Que diga el número', 'de la casilla, no «uno, dos» de los saltos: eso es lo que le enseña.'),
  hojas=[(1, None), (2, None), (3, None), (4, None), (5, None)],
  cambios=[('Grupo de apoyo · dado de 1 y 2 puntos', 'Para empezar · dado de 1 y 2 puntos'),
           ('Cada niño pone su llama', 'Cada jugador pone su llama'),
           ('Al final preguntamos', 'Al final pregunten'),
           ('Grupos de consolidación (dado de 1 a 3) y profundización (dos dados: suman antes de avanzar).',
            'Cuando ya cuente bien: dado de 1 a 3. Para un reto: dos dados, suman antes de avanzar.'),
           ('Dado de apoyo (1 y 2) y dado de consolidación (1, 2 y 3)', 'Dado fácil (1 y 2) y dado de reto (1, 2 y 3)'),
           ('Cada niño escribe su inicial atrás.', 'Cada jugador escribe su inicial atrás.'),
           ('En Inicial, la maestra o el maestro escribe el número que dice el niño.', 'Si todavía no escribe, usted anota el número que dice su hijo.'),
           ('Mi compañero llegó al', 'Mi familia llegó al'), ('☐ mi compañero', '☐ mi familia')]),
 dict(id='sonidos', n=4, titulo='Juegos de sonidos', materia='COMUNICACIÓN Y LENGUAJES · INICIAL 2.ª SECCIÓN Y 1.º DE PRIMARIA',
  cursos='Inicial 2.ª sección y 1.º de Primaria', min=10,
  para='que su hijo escuche las partes y los sonidos de las palabras. Es la base para aprender a leer.',
  necesitan='tijera, pegamento y lápices de color. No hace falta que sepa leer.',
  pasos=[('Aplaudimos', 3, 'Muestre una tarjeta y digan la palabra aplaudiendo cada parte: «ma-ri-po-sa». Pinta un círculo por aplauso.'),
         ('Memoria de rimas', 5, 'Tarjetas boca abajo: busquen las parejas que suenan igual al final, como gato y pato.'),
         ('El dado', 2, 'Tiren el dado y digan otra palabra que empiece igual: «mono… mamá».')],
  niveles=[('Si le cuesta', 'Solo aplaudir palabras cortas: sol, pan, casa. Hojas 1 y 4.'),
           ('Si le sale bien', 'Memoria de rimas y el dado de los sonidos. Hojas 2 y 3.'),
           ('Si quiere un reto', 'Unir los dibujos que empiezan igual (1.º de Primaria). Hoja 5.')],
  consejo=('Exagere el sonido', '«ssssol», «mmmmano»: así lo escucha mejor. Es un juego de oído, no de lectura.'),
  hojas=[(1, None), (2, None), (3, None), (4, None), (5, None)], cambios=[]),
 dict(id='conversando', n=12, titulo='Leemos conversando', materia='COMUNICACIÓN Y LENGUAJES · INICIAL 2.ª SECCIÓN Y 1.º DE PRIMARIA',
  cursos='Inicial 2.ª sección y 1.º de Primaria', min=15,
  para='que su hijo hable más, aprenda palabras nuevas y entienda cuentos. Esta forma de leer se pensó para papás.',
  necesitan='el cuento impreso (hoja 1) y un lugar cómodo para leer juntos.',
  pasos=[('Miramos', 2, 'Antes de leer, miren el primer dibujo: ¿quién será? ¿Qué creen que pasará?'),
         ('Leemos conversando', 10, 'Lea un cuadro y pare con 2 o 3 preguntas de la hoja 2. Que su hijo hable más que usted.'),
         ('Actuamos', 3, 'Digan y actúen las palabras nuevas: hagan como que siembran, riegan y cosechan (hoja 3).')],
  niveles=[('Si le cuesta', 'Preguntas para completar: «La gallina encontró unos granos de…».'),
           ('Si le sale bien', 'Preguntas abiertas: «¿Qué pasa aquí? ¿Cómo se siente Kantuta?».'),
           ('Si quiere un reto', 'Que le cuente el cuento a otra persona de la casa. Hoja 4.')],
  consejo=('Repita y agregue', 'Repita lo que dijo y súmele una palabra: «Sí, un choclo… grande y amarillo».'),
  hojas=[(1, None), (2, None), (3, None), (4, 'Se lo contamos a alguien')],
  cambios=[('Cuento en 4 cuadros · lo lee la maestra o el maestro', 'Cuento en 4 cuadros · lo lee mamá o papá'),
           ('El niño habla más que la maestra.', 'Su hijo habla más que usted.'),
           ('Lo contamos en casa', 'Se lo contamos a alguien'),
           ('Se manda a casa el día del cuento. En Inicial el niño solo dibuja; la familia marca y firma.',
            'Al día siguiente de leer el cuento. Si todavía no escribe, solo dibuja; usted marca y firma.'),
           ('Querida familia:', 'Para la familia:'),
           ('hoy en clase conversamos el cuento «La gallina y el maíz». Pídanle a su niña o niño que se lo cuente.',
            'ayer leímos «La gallina y el maíz». Pídanle a su niña o niño que se lo cuente a la abuela, a un tío o a un hermano.')]),
 dict(id='tejo', n=19, titulo='El tejo y la rayuela', materia='ED. FÍSICA Y MATEMÁTICA · INICIAL 2.ª SECCIÓN A 3.º DE PRIMARIA',
  cursos='Inicial 2.ª sección a 3.º de Primaria', min=20,
  para='que su hijo cuente y sume saltando, y trabaje el equilibrio y esperar su turno.',
  necesitan='una tiza, una piedra plana o una tapa, y un patio o una vereda tranquila.',
  pasos=[('Dibujamos', 5, 'Dibujen la rayuela con tiza, casillas de unos 50 cm (hoja 1).'),
         ('Jugamos', 12, 'Tira el tejo y salta. En cada casilla que pisa, dice el número en voz alta.'),
         ('Sumamos', 3, 'Anoten los tiros y súmenlos (hoja 3). ¿Quién llegó más cerca de la meta?')],
  niveles=[('Si le cuesta', 'Rayuela del 1 al 6, contando en voz alta cada salto. Hoja 2.'),
           ('Si le sale bien', 'Del 1 al 10: suma los dos tiros y salta de regreso contando hacia atrás.'),
           ('Si quiere un reto', 'Casillas de 10 en 10 hasta 100 y una tarjeta de reto por turno. Hoja 4.')],
  consejo=('Jueguen todos', 'hermanos, primos, papá y mamá. Esperar el turno también se aprende.'),
  hojas=[(1, None), (2, 'Tres maneras de jugar'), (3, None), (4, None)],
  cambios=[('Grupos de 4 o 5 por rayuela: así nadie espera mucho su turno.', 'Jueguen todos los de la casa: hermanos, primos, papá y mamá.'),
           ('Variantes por nivel', 'Tres maneras de jugar'),
           ('En Inicial basta con la de apoyo: lo que se trabaja es contar, el equilibrio y esperar el turno.',
            'Para los más pequeños basta con la primera: lo que se trabaja es contar, el equilibrio y esperar el turno.'),
           ('>APOYO<', '>PARA EMPEZAR<'), ('>CONSOLIDACIÓN<', '>CUANDO YA CUENTA BIEN<'), ('>PROFUNDIZACIÓN<', '>PARA UN RETO<'),
           ('La maestra o el maestro salta con ellos la primera vez.', 'Usted salta con ellos la primera vez.'),
           ('Para 1.º y 2.º, usa', 'En 1.º y 2.º de Primaria, usen'),
           ('Para Inicial, usa solo los retos 2, 3 y 7.', 'Para los más pequeños, usen solo los retos 2, 3 y 7.'),
           ('Inventa una regla para tu grupo.', 'Inventa una regla para tu familia.')]),
 dict(id='detectives', n=17, titulo='Detectives de la naturaleza', materia='CIENCIAS NATURALES · INICIAL 2.ª SECCIÓN A 3.º DE PRIMARIA',
  cursos='Inicial 2.ª sección a 3.º de Primaria', min=20,
  para='que su hijo observe con atención la naturaleza, la describa y la dibuje.',
  necesitan='cartulina para la lupa, lápices y salir al patio, a la plaza o al parque.',
  pasos=[('Armamos la lupa', 5, 'Recorten la lupa de papel y píntenle el mango (hoja 1).'),
         ('Salimos a buscar', 10, 'Con la lista del detective, busquen y marquen lo que encuentran. Se mira sin arrancar ni dañar.'),
         ('Dibujamos', 5, 'Dibuja lo que más le llamó la atención en su bitácora (hoja 3).')],
  niveles=[('Si le cuesta', 'Solo la lista: buscar y marcar. Hoja 2.'),
           ('Si le sale bien', 'La bitácora: dibuja y dice si es grande, suave, de qué color. Hoja 3.'),
           ('Si quiere un reto', '¿Vivo o no vivo? y explicar por qué. Hoja 4.')],
  consejo=('Mire con él', 'y pregunte «¿qué más ves?». Agáchense a la altura de las hormigas.'),
  hojas=[(1, None), (2, None), (3, None), (4, None)],
  cambios=[('¿Cuántas cosas encuentras en el patio?', '¿Cuántas cosas encuentras en el patio o en la plaza?'),
           ('En Inicial el niño dibuja y la maestra o el maestro escribe lo que el niño dice.',
            'Si todavía no escribe, su hijo dibuja y usted escribe lo que le dicta.')]),
 dict(id='feria', n=7, titulo='Problemas de la feria', materia='MATEMÁTICA · 2.º A 4.º DE PRIMARIA',
  cursos='2.º a 4.º de Primaria', min=20,
  para='que su hijo resuelva problemas de compras en 4 pasos: entiendo, planeo, resuelvo y reviso.',
  necesitan='tijera, el dinero de juego de La tiendita (o monedas de verdad) y un lápiz.',
  pasos=[('Armamos la feria', 5, 'Peguen los carteles de precios en cosas de la cocina (hoja 1).'),
         ('Resolvemos', 12, 'Un problema a la vez con los 4 pasos (hoja 2). Primero el dibujo, después la cuenta.'),
         ('Inventamos', 3, 'Su hijo inventa un problema para que lo resuelva usted (hoja 6).')],
  niveles=[('Si le cuesta', 'Problemas de un paso, con el dinero en la mano. Hoja 3.'),
           ('Si le sale bien', 'Problemas de dos pasos: el total y después el cambio. Hoja 4.'),
           ('Si quiere un reto', 'Armar el almuerzo con Bs 50 sin pasarse. Hoja 5.')],
  consejo=('Vayan a la feria', 'de verdad: que calcule cuánto pagan antes de que lo diga la casera.'),
  hojas=[(1, None), (2, None), (3, None), (4, None), (5, None), (6, None)],
  cambios=[('Para armar la feria en el aula · recorta y pega en cada puesto', 'Para jugar a la feria en casa · recorta y pega en cada cosa'),
           ('Cartel para el aula', 'Para tener a la vista'),
           ('Pégalo junto a la pizarra. Cuando alguien se traba, pregunta: ¿en qué paso estás?',
            'Péguenlo donde hacen las tareas. Cuando se trabe, pregúntele: ¿en qué paso estás?'),
           ('Un paso · para el grupo de apoyo', 'Un paso · para empezar'),
           ('Dos pasos · para el grupo de consolidación', 'Dos pasos · cuando ya le sale'),
           ('Presupuesto · para el grupo de profundización', 'Presupuesto · para un reto'),
           ('Compara con tu compañero.', 'Compara con alguien de tu familia.'),
           ('Para que lo resuelva otro grupo', 'Para que lo resuelva alguien de tu familia')]),
 dict(id='charla', n=6, titulo='Charla de números', materia='MATEMÁTICA · 1.º A 6.º DE PRIMARIA',
  cursos='1.º a 6.º de Primaria', min=5,
  para='que su hijo calcule de memoria y cuente cómo lo pensó. Cinco minutos al día bastan.',
  necesitan='solo las hojas. Se juega en la mesa, en el micro o caminando.',
  pasos=[('Mostramos', 1, 'Una tarjeta de puntos 3 segundos, o la operación del día de su curso (hoja 2).'),
         ('Piensa', 2, 'En silencio y sin cuaderno. Cuando tiene la respuesta, levanta el pulgar.'),
         ('¿Cómo lo pensaste?', 2, 'Cada uno cuenta su manera, también usted. Puede anotarla en la hoja 4.')],
  niveles=[('Si le cuesta', 'Tarjetas de puntos: ¿cuántos viste y cómo los viste? Hoja 1.'),
           ('Si le sale bien', 'La operación del día en la columna de su curso. Hoja 2.'),
           ('Si quiere un reto', 'La columna del curso siguiente o saltos en la tabla del 100. Hoja 5.')],
  consejo=('No hay una sola manera', 'Cuente usted también cómo lo pensó, aunque sea distinto.'),
  hojas=[(1, None), (2, None), (4, None), (5, None)],
  cambios=[('Una por día y por grado · para hacer de memoria', 'Una por día · busquen la columna de su curso'),
           ('Escribe la operación en la pizarra. Nadie usa cuaderno: se piensa, se dice y se escucha.',
            'Díganla en la mesa o en el camino. Sin cuaderno: se piensa, se dice y se escucha.'),
           ('☐ la de mi compañero', '☐ la de mi familia')]),
 dict(id='lectura', n=2, titulo='Leo, repito y actúo', materia='COMUNICACIÓN Y LENGUAJES · 1.º A 4.º DE PRIMARIA',
  cursos='1.º a 4.º de Primaria', min=15,
  para='que su hijo lea con fluidez: más palabras por minuto, respetando los signos y con expresión.',
  necesitan='el reloj del celular, un lápiz y, para el teatro, lana o elástico para las máscaras.',
  pasos=[('Escucha', 3, 'Usted lee el texto en voz alta primero, despacio y con expresión.'),
         ('Lee tres veces', 8, 'Una vez juntos, después solo. Cuenten las palabras que lee en un minuto (hoja 3).'),
         ('Actuamos', 4, 'Con el guion y las máscaras, cada uno lee la parte de un personaje (3.º y 4.º de Primaria).')],
  niveles=[('Si le cuesta', 'La llama Lulu, leyendo juntos en voz alta. Hoja 1.'),
           ('Si le sale bien', 'La llama Lulu solo, y marcar el gráfico cada día. Hojas 1 y 3.'),
           ('Si quiere un reto', 'El zorro y el cóndor con voz de personaje. Hojas 2 y 5.')],
  consejo=('El mismo texto', 'varias veces no aburre: así gana velocidad y confianza.'),
  hojas=[(1, None), (2, None), (3, None), (4, 'Tarjeta del que escucha'), (5, None)],
  cambios=[('Leo con mi pareja', 'Leo con mi familia'), ('Leo en casa', 'Leo a otra persona'),
           ('La ensayo con mi grupo.', 'La ensayo con mi familia.'),
           ('Tu pareja cuenta las palabras con el reloj.', 'Alguien de la casa cuenta las palabras con el reloj del celular.'),
           ('Tarjeta de la pareja lectora', 'Tarjeta del que escucha'),
           ('Mientras tu pareja lee', 'Mientras su hijo lee'),
           ('PAREJA LECTORA · Escucho a:', 'EL QUE ESCUCHA · Escucho a:'),
           ('usa tu máscara el día de la presentación', 'usa tu máscara para presentar la obra en casa')]),
 dict(id='cuento', n=18, titulo='Cuento en 4 cuadros', materia='COMUNICACIÓN Y LENGUAJES · 1.º A 4.º DE PRIMARIA',
  cursos='1.º a 4.º de Primaria', min=20,
  para='que su hijo invente y cuente un cuento con inicio, problema y final: primero dibuja, después escribe.',
  necesitan='tijera, una bolsa para las tarjetas y lápices de color.',
  pasos=[('Sacamos', 3, 'Sin mirar, saquen un personaje, un lugar y un problema (hojas 1 y 2).'),
         ('Contamos y dibujamos', 14, 'Primero lo cuenta en voz alta. Después lo dibuja en los 4 cuadros (hoja 3).'),
         ('Lo leemos', 3, 'Le lee o le cuenta su cuento a alguien de la casa.')],
  niveles=[('Si le cuesta', 'Que lo cuente en voz alta y solo dibuje los cuadros.'),
           ('Si le sale bien', 'Dibuja y escribe una frase en cada cuadro.'),
           ('Si quiere un reto', 'Revisa su cuento con la lista y lo pasa en limpio. Hoja 4.')],
  consejo=('Escriba lo que dicta', 'si todavía no escribe solo. Lo importante es que invente.'),
  hojas=[(1, None), (2, None), (3, None), (4, None)],
  cambios=[('En 1.º se revisa de forma oral con la maestra o el maestro; la lista se lee en voz alta.',
            'En 1.º de Primaria se revisa conversando: usted lee la lista en voz alta.'),
           ('>Mi compañero<', '>Mi familia<'),
           ('Le leí mi cuento a un compañero.', 'Le leí mi cuento a alguien de mi familia.'),
           ('LA PARTE QUE MÁS LE GUSTÓ A MI COMPAÑERO', 'LA PARTE QUE MÁS LE GUSTÓ A MI FAMILIA')]),
 dict(id='poe', n=14, titulo='Predigo, observo, explico', materia='CIENCIAS NATURALES · 3.º A 6.º DE PRIMARIA',
  cursos='3.º a 6.º de Primaria', min=20,
  para='que su hijo piense como científico: dice qué cree que pasará, mira con cuidado y explica lo que vio.',
  necesitan='cosas de la casa según el experimento: agua, hielo, frijoles, un imán. La vela, solo con un adulto.',
  pasos=[('Predigo', 3, 'Antes de hacer nada: «¿Qué crees que va a pasar? ¿Por qué?». Lo dibuja o lo escribe.'),
         ('Observo', 12, 'Hagan el experimento y miren con calma (hoja 1). Anota lo que pasó de verdad.'),
         ('Explico', 5, '¿Pasó lo que pensabas? Si no, ¿qué piensas ahora? Cambiar de idea está bien.')],
  niveles=[('Si le cuesta', '¿Flota o se hunde? o El hielo al sol, contándolo en voz alta.'),
           ('Si le sale bien', 'Cualquier experimento con su hoja de científico. Hoja 2.'),
           ('Si quiere un reto', 'Usar las palabras de ciencia y cambiar una cosa del experimento. Hoja 3.')],
  consejo=('No le dé la respuesta', 'antes del experimento: equivocarse en la predicción es parte del juego.'),
  hojas=[(1, None), (2, None), (3, None), (4, None)],
  cambios=[('Con materiales del aula y de la casa', 'Con cosas de la casa'),
           ('El fuego lo maneja solo la maestra o el maestro.', 'El fuego lo maneja solo un adulto.'),
           ('Lo hace solo la maestra o el maestro.', 'Lo hace solo un adulto.'),
           ('Cartel para el aula', 'Para tener a la vista'),
           ('Cuido los materiales y a mis compañeros.', 'Cuido las cosas de la casa y a mi familia.')]),
]

def guia_casa(p, titulos):
    total = sum(m for _, m, _ in p['pasos'])
    assert total == p['min'], (p['id'], total)
    pasos = ''.join(f'''<div class="tarj" style="padding:6px 12px;display:flex;gap:12px;align-items:center">
<div style="width:.42in;height:.42in;border:3px solid #111;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:22px;font-weight:700;flex:none">{i}</div>
<div style="flex:1"><div style="display:flex;justify-content:space-between;align-items:center;font-size:17px;font-weight:700"><span>{t}</span><span class="pill" style="font-size:13px">{m} min</span></div>
<div style="font-size:14px;line-height:1.3;margin-top:1px">{d}</div></div></div>''' for i, (t, m, d) in enumerate(p['pasos'], 1))
    estilos = ['dotted', 'dashed', 'solid']
    niveles = ''.join(f'<div style="border:3px {estilos[i]} #111;border-radius:14px;padding:9px 11px;font-size:14px;line-height:1.35"><b style="display:block;font-size:16px">{t}</b>{d}</div>'
                      for i, (t, d) in enumerate(p['niveles']))
    ayuda = ''.join(f'<div style="font-size:13.5px;line-height:1.3;margin:2px 0"><b>{t}.</b> {d}</div>' for t, d in [p['consejo']] + AYUDA_COMUN)
    lista = ''.join(f'<li style="font-size:13.5px;margin:1px 0">{h}</li>' for h in titulos)
    cuerpo = f'''
<div class="tarj" style="font-size:16px;line-height:1.35;padding:8px 14px"><b>Para qué:</b> para {p['para']}</div>
<div class="tarj" style="font-size:14px;line-height:1.35;padding:6px 14px"><b>Necesitan:</b> {p['necesitan']}</div>
<div class="leyenda" style="font-size:16px;margin:2px 0 -4px">Cómo jugarlo · {p['min']} minutos</div>
{pasos}
<div class="leyenda" style="font-size:16px;margin:2px 0 -4px">Elija según cómo le va</div>
<div style="display:grid;grid-template-columns:repeat(3,1fr);gap:8px">{niveles}</div>
<div style="display:grid;grid-template-columns:1.25fr 1fr;gap:10px;flex:1;min-height:0">
<div class="tarj"><div class="leyenda">LO QUE MÁS AYUDA</div>{ayuda}</div>
<div class="tarj"><div class="leyenda">HOJAS PARA IMPRIMIR</div><ol style="margin:0;padding-left:20px">{lista}</ol></div></div>'''
    pill = f"PARA LA FAMILIA &nbsp;/&nbsp; {p['titulo'].upper()}"
    html = pagina(pill, 0, 0, p['titulo'], f"Guía para papá y mamá · {p['cursos']} · {p['min']} minutos", cuerpo, p['materia'], p['id'], nombre=False)
    html = html.replace(' · HOJA 0</span>', ' · GUÍA</span>').replace('<b>Hoja 0 de 0</b>', '<b>Guía</b>')
    return html.replace('Packs didácticos · pdcfaster.com', 'Espacio familia · pdcfaster.com')

def titulo_hoja(html):
    return re.search(r'<h1>(.*?)</h1>', html).group(1)

for p in PACKS_CASA:
    total = len(p['hojas'])
    titulos = []
    usados = {a: 0 for a, _ in p['cambios']}
    for j, (k, nuevo) in enumerate(p['hojas'], 1):
        src = glob.glob(f"{ORIGEN}/p{p['n']}-0{k}-*.html")
        assert len(src) == 1, (p['id'], k, src)
        h = open(src[0], encoding='utf-8').read()
        for a, b in p['cambios']:
            usados[a] += h.count(a)
            h = h.replace(a, b)
        # Rótulo, número de hoja y pie de la versión casa.
        h = re.sub(r'PACK \d+ · ', 'PARA LA FAMILIA · ', h)
        h = re.sub(r'· HOJA \d+</span>', f'· HOJA {j}</span>', h)
        h = re.sub(r'<b>Hoja \d+ de \d+</b>', f'<b>Hoja {j} de {total}</b>', h)
        h = re.sub(r'(<div class="pie"><span>)[^<|]*?(&nbsp;\|&nbsp;)', lambda m: m.group(1) + p['materia'] + ' ' + m.group(2), h)
        h = h.replace('Packs didácticos · pdcfaster.com', 'Espacio familia · pdcfaster.com')
        titulos.append(nuevo or titulo_hoja(h))
        open(f"{OUT}/{p['id']}-{j:02d}.html", 'w', encoding='utf-8').write(h)
    faltan = [a for a, c in usados.items() if not c]
    assert not faltan, (p['id'], faltan)  # un cambio que no encontró su texto: la hoja del maestro cambió
    doc(f"{p['id']}-00-guia", [guia_casa(p, titulos)])

print('familia ok', OUT)
