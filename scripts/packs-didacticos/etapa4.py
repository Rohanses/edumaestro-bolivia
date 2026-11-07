# ------------------------------------------------------------------ PACKS 9 a 20 (etapa 3)
# Se ejecuta desde generar.py, después de etapa3.py (usa dib(), pagina(), doc(), registro()).
# Cada pack: hojas en el orden de HOJAS[pid] de src/lib/packsDidacticos.js; la última es el registro.
lineas_ = lambda n, h=30: '<div style="border-bottom:1.5px dashed #111;height:%dpx"></div>' % h * n
def reg(pref, num, total, titulo, materia, tipo, criterios, filas=35, niveles=('L', 'EP', 'NL'), nota='L = Logrado · EP = En proceso · NL = No logrado', extra=('Observaciones',)):
    doc(f'{pref}-0{num}-registro' if num < 10 else f'{pref}-{num}-registro', [pagina(f'{titulo}', num, total, 'Registro', f'Lista de cotejo · {filas} estudiantes', curso_linea() +
        f'<div class="leyenda">{nota}</div>' + registro(filas, criterios, list(niveles), list(extra)), materia, tipo, nombre=False)], horizontal=True)
grid = lambda cols, cont, gap=10: f'<div style="display:grid;grid-template-columns:repeat({cols},1fr);grid-auto-rows:1fr;gap:{gap}px;flex:1">{cont}</div>'

# ---------------------------------------------- 9 · Estaciones por nivel
P = 'PACK 9 &nbsp;/&nbsp; ESTACIONES POR NIVEL'; M = 'MATEMÁTICA · PRIMARIA 1.º a 6.º'; T = 5
prueba = '''<div class="tarj corte" style="flex:1;display:flex;flex-direction:column;gap:6px;padding:9px 14px">
<div style="font-size:15px;font-weight:700">Nombre: ____________________________ &nbsp; Fecha: ________</div>
<div style="display:grid;grid-template-columns:repeat(5,1fr);gap:8px;flex:1">''' + ''.join(
    f'<div style="border:2px solid #111;border-radius:10px;padding:6px;display:flex;flex-direction:column"><div style="font-size:11px;font-weight:700">{i}</div><div style="font-size:24px;font-weight:700;text-align:center;margin:auto 0">{o}</div><div style="border-bottom:1.5px solid #111;height:20px"></div></div>'
    for i, o in enumerate(['4 + 3', '9 + 6', '27 + 15', '63 − 28', '6 × 7'], 1)) + '''</div>
<div style="font-size:13px">Correctas: ____ de 5 &nbsp;→&nbsp; 0 a 2: <b>Estación 1</b> · 3 o 4: <b>Estación 2</b> · 5: <b>Estación 3</b></div></div>'''
doc('p9-01-prueba-un-minuto', [pagina(P, 1, T, 'Prueba de un minuto', '3 tiras por hoja · se toma al inicio y al cierre de la semana',
    prueba * 3, M, 'estaciones', nombre=False, inst='Un minuto con reloj, sin ayuda y sin nota. Solo sirve para saber en qué estación empieza cada uno.')])
EST = [('1', 'CONTAR Y SUMAR CON MATERIAL', 'Hasta 20, con palitos o tapas.', 'Tengo 8 tapas y junto 5 más: cuento desde 8: 9, 10, 11, 12, 13. Son 13.', 'Palitos, tapas, tablero del 1 al 20.'),
       ('2', 'SUMAS Y RESTAS DE 2 CIFRAS', 'Con dibujo de decenas (|) y unidades (·).', '27 + 15: ||  ······· más | ····· = ||| y 12 unidades = 4 decenas y 2 = 42.', 'Atados de 10 palitos, hoja cuadriculada.'),
       ('3', 'MULTIPLICAR Y PROBLEMAS', 'Tablas y problemas de dos pasos.', '6 × 7: 6 × 5 = 30 y 6 × 2 = 12; 30 + 12 = 42.', 'Tarjetas de tablas, problemas de la feria.')]
tarjeta_est = lambda n, t, d, e, m: f'''<div class="tarj" style="flex:1;display:flex;gap:14px;padding:10px 14px"><div style="width:1in;height:1in;border:4px solid #111;border-radius:16px;display:flex;align-items:center;justify-content:center;font-size:60px;font-weight:700;flex:none">{n}</div>
<div style="flex:1;display:flex;flex-direction:column;gap:5px"><div style="font-size:22px;font-weight:700">ESTACIÓN {n} · {t}</div><div style="font-size:15px">{d}</div>
<div style="border:2px dashed #111;border-radius:10px;padding:6px 10px;font-size:15px"><b>Ejemplo resuelto:</b> {e}</div><div style="font-size:14px"><b>Material:</b> {m}</div></div></div>'''
doc('p9-02-tarjetas-estacion', [pagina(P, 2, T, 'Tarjetas de estación', 'Una en cada mesa · con su ejemplo resuelto', ''.join(tarjeta_est(*e) for e in EST),
    M, 'estaciones', nombre=False, inst='La maestra o el maestro explica el ejemplo en la estación 1 primero: ahí están los que más necesitan.')])
mesa = lambda n: f'<div class="tarj" style="display:flex;flex-direction:column"><div style="font-size:20px;font-weight:700">ESTACIÓN {n}</div>{lineas_(8, 28)}</div>'
doc('p9-03-mapa-grupos', [pagina(P, 3, T, 'Mapa de grupos', 'Quién está en cada estación esta semana', f'''
<div style="display:grid;grid-template-columns:repeat(3,1fr);gap:10px;flex:1">{mesa(1)}{mesa(2)}{mesa(3)}</div>
<table class="reg" style="font-size:13px"><tr><th>Semana</th><th>Prueba: ¿cuántos subieron de estación?</th><th>¿Quién necesita volver a la estación anterior?</th></tr>
{''.join(f'<tr><td style="height:.38in;text-align:center;font-size:13px">{i}</td><td></td><td></td></tr>' for i in range(1, 5))}</table>''',
    M, 'estaciones', nombre=False, inst='Los grupos cambian cada semana con la prueba: nadie se queda fijo en una estación.')], horizontal=True)
ej = {1: ['5 + 3', '8 + 4', '7 + 6', '9 + 9', '12 − 5', '15 − 7', '6 + 8', '13 − 4'],
      2: ['34 + 25', '48 + 37', '56 − 23', '72 − 38', '29 + 46', '81 − 45', '65 + 19', '90 − 27'],
      3: ['7 × 8', '9 × 6', '12 × 4', '48 ÷ 6', 'Ana tiene 3 bolsas de 12 panes y vende 15. ¿Cuántos le quedan?', 'Un cuaderno cuesta Bs 7. ¿Cuánto cuestan 5 y cuánto sobra de Bs 50?']}
col = lambda n: f'<div class="tarj" style="display:flex;flex-direction:column;justify-content:space-around"><div style="font-size:20px;font-weight:700">ESTACIÓN {n}</div>' + ''.join(
    f'<div style="display:flex;gap:6px;align-items:baseline;font-size:{16 if len(o) > 12 else 26}px;line-height:1.25"><b style="font-size:12px">{i}.</b><span style="flex:1">{o}{"" if len(o) > 12 else " = ____"}</span></div>' + ('<div style="height:34px"></div>' if len(o) > 12 else '')
    for i, o in enumerate(ej[n], 1)) + '</div>'
doc('p9-04-practica-por-estacion', [pagina(P, 4, T, 'Práctica por estación', 'Cada uno resuelve solo la columna de su estación', grid(3, col(1) + col(2) + col(3)),
    M, 'estaciones', inst='Si terminas, resuelve una de la columna siguiente. Si te trabas, mira el ejemplo de tu tarjeta.')])
reg('p9', 5, T, P, M, 'estaciones', ['Prueba inicial', 'Prueba final'], niveles=('E1', 'E2', 'E3'), nota='Marque la estación que dio la prueba (E1, E2, E3). Subir de estación es el avance que se busca.', extra=('Correctas ini.', 'Correctas fin.'))

# ---------------------------------------------- 10 · Lectura en 4 roles
P = 'PACK 10 &nbsp;/&nbsp; LECTURA EN 4 ROLES'; M = 'COMUNICACIÓN Y LENGUAJES · PRIMARIA 3.º a 6.º'; T = 5
ROLES = [('PREDIGO', 'luz', 'Miro el título y los dibujos. Digo qué creo que va a pasar.', ['Creo que va a pasar…', 'porque…', 'Acerté / no acerté porque…']),
         ('PREGUNTO', 'nina-mano', 'Hago una pregunta sobre lo que leímos para que otro responda.', ['¿Quién…?', '¿Por qué…?', '¿Qué pasaría si…?']),
         ('ACLARO', 'lupa', 'Busco palabras o partes que no entendimos y las explicamos.', ['No entendí la palabra…', 'Creo que quiere decir…', 'Lo leemos otra vez.']),
         ('RESUMO', 'cuaderno', 'Digo lo más importante en pocas palabras.', ['Lo más importante es…', 'Primero… después… al final…', 'En una oración:'])]
rol_t = lambda t, i, d, fr: f'''<div class="tarj corte" style="display:flex;flex-direction:column;gap:6px;padding:10px 14px"><div style="display:flex;align-items:center;gap:10px">{dib(i, 80)}<div style="font-size:30px;font-weight:700">{t}</div></div>
<div style="font-size:15px;line-height:1.3">{d}</div>{''.join(f'<div style="font-size:15px;border-left:4px solid #111;padding-left:8px">{f}</div>' for f in fr)}<div style="margin-top:auto">{lineas_(3, 26)}</div></div>'''
doc('p10-01-tarjetas-roles', [pagina(P, 1, T, 'Tarjetas de los 4 roles', 'Una por estudiante · cambian en cada párrafo', grid(2, ''.join(rol_t(*r) for r in ROLES)),
    M, 'roles', nombre=False, inst='Recorta. Antes de leer en grupo, la maestra o el maestro muestra cada rol con el primer párrafo.')])
PIC = ['Un día hubo un gran fuego en el bosque. Todos los animales corrieron asustados hacia el río: el jucumari, el venado, el zorro y los monos. Desde la orilla miraban cómo se quemaban los árboles donde vivían.',
       'Entonces vieron a un picaflor muy pequeño. Volaba al río, tomaba una gota de agua en su pico y la dejaba caer sobre el fuego. Volvía al río y otra vez llevaba una gota. No se cansaba.',
       '—¿Qué haces, picaflor? —le gritó el zorro, riéndose—. ¿Crees que con tus gotitas vas a apagar el fuego?',
       '—Yo sé que solo no puedo —respondió el picaflor—. Pero estoy haciendo mi parte. Los otros animales se quedaron callados. Uno a uno fueron al río a buscar agua, y esa tarde el fuego se apagó.']
doc('p10-02-picaflor-fuego', [pagina(P, 2, T, 'El picaflor y el fuego', 'Cuento para leer en grupo · 4 párrafos', f'''
<div class="tarj" style="display:flex;gap:16px;align-items:center;padding:8px 14px">{dib("picaflor", 120)}<div style="font-size:15px;line-height:1.4"><b>Antes de leer (PREDIGO):</b> mira el título y el dibujo. ¿Qué puede hacer un pájaro tan pequeño frente a un fuego grande?</div></div>
{''.join(f'<div class="tarj" style="display:flex;gap:12px;padding:9px 14px"><span class="pill" style="font-size:16px;align-self:flex-start">{i}</span><div style="font-size:20px;line-height:1.5">{t}</div></div>' for i, t in enumerate(PIC, 1))}''',
    M, 'roles', inst='Versión libre de un cuento tradicional que se cuenta en varios pueblos de América. Después de cada párrafo, cada rol habla.')])
filas_g = ''.join(f'<tr><td style="height:.82in;text-align:center;font-size:18px;font-weight:700">{i}</td><td></td><td></td><td></td><td></td></tr>' for i in range(1, 5))
doc('p10-03-hoja-grupo', [pagina(P, 3, T, 'Hoja del grupo', 'Anotamos lo que dijo cada rol en cada párrafo', curso_linea() +
    f'<table class="reg" style="font-size:13px"><tr><th style="font-size:12px">Párrafo</th>{"".join(f"<th style=\'font-size:13px\'>{r[0]}</th>" for r in ROLES)}</tr>{filas_g}</table>' +
    '<div class="tarj" style="font-size:15px;line-height:1.9">Nuestro resumen de todo el cuento, en una oración:<br>' + lineas_(2) + '</div>',
    M, 'roles', nombre=False, inst='Una sola hoja por grupo. Quien tiene el rol escribe; los demás ayudan.')], horizontal=True)
marca = lambda t, i, d, fr: f'''<div class="tarj corte" style="display:flex;flex-direction:column;align-items:center;gap:8px;padding:10px">{dib(i, 90)}<div style="font-size:24px;font-weight:700">{t}</div>
<div style="font-size:13.5px;text-align:center">{d}</div>{''.join(f'<div style="font-size:13.5px;width:100%;border-bottom:1.5px dashed #111;padding:6px 0">{f}</div>' for f in fr)}</div>'''
doc('p10-04-marcapaginas', [pagina(P, 4, T, 'Marcapáginas', 'Para leer solo con los 4 roles', grid(4, ''.join(marca(*r) for r in ROLES)),
    M, 'roles', nombre=False, inst='Cuando ya leen bien en grupo, cada uno usa su marcapáginas para hacer los 4 roles solo.')], horizontal=True)
reg('p10', 5, T, P, M, 'roles', ['Predice con razones', 'Hace preguntas', 'Aclara palabras', 'Resume lo importante'])

# ---------------------------------------------- 11 · Escribo a mano en 4 pasos
P = 'PACK 11 &nbsp;/&nbsp; ESCRIBO A MANO EN 4 PASOS'; M = 'COMUNICACIÓN Y LENGUAJES · PRIMARIA 1.º a 4.º'; T = 5
# Pauta de caligrafía: tres líneas (la del medio punteada) para el tamaño de letra de 1.º y 2.º.
pauta = lambda n, h=46: ''.join(f'<div style="height:{h}px;border-bottom:2px solid #111;position:relative;margin-bottom:12px"><div style="position:absolute;left:0;right:0;top:{h // 2}px;border-top:1.5px dashed #777"></div><div style="position:absolute;left:0;right:0;top:0;border-top:1px solid #bbb"></div></div>' for _ in range(n))
pasos_de = lambda k: '<div style="display:flex;gap:6px">' + ''.join(f'<span class="pill" style="font-size:13px;{"border-width:3.5px;font-size:14px" if i == k else "opacity:.55"}">{i}. {t}</span>' for i, t in enumerate(['PIENSO', 'ESCRIBO', 'REVISO', 'PASO EN LIMPIO'], 1)) + '</div>'
doc('p11-01-pienso-y-dibujo', [pagina(P, 1, T, 'Pienso y dibujo', 'Paso 1 · antes de escribir', pasos_de(1) + f'''
<div class="tarj" style="font-size:18px">Voy a escribir sobre: ________________________________________</div>
<div class="tarj" style="flex:1"><div class="leyenda">DIBUJO LO QUE VOY A CONTAR</div></div>
<div style="display:grid;grid-template-columns:repeat(3,1fr);gap:10px">{''.join(f'<div class="tarj"><div class="leyenda">{q}</div>{lineas_(2, 28)}</div>' for q in ['¿QUIÉN?', '¿DÓNDE?', '¿QUÉ PASA?'])}</div>
<div class="tarj"><div class="leyenda">PALABRAS QUE VOY A USAR</div>{lineas_(1, 28)}</div>''',
    M, 'escribo', inst='Temas para empezar: mi lugar favorito, un día en la feria, mi animal, lo que hago los domingos.')])
doc('p11-02-mi-borrador', [pagina(P, 2, T, 'Mi borrador', 'Paso 2 · escribo sin miedo a equivocarme', pasos_de(2) +
    '<div class="tarj" style="flex:1;padding:12px 16px">' + pauta(8) + '</div>',
    M, 'escribo', inst='Escribe en una línea sí y en otra no: el espacio libre es para corregir en el paso 3. Tacha con una raya, no borres.')])
LISTA = ['Empecé con mayúscula.', 'Puse punto al final de cada idea.', 'Dejé espacio entre palabras.', 'Se entiende lo que quise decir.', 'Mi letra se puede leer.', 'Conté quién, dónde y qué pasa.']
doc('p11-03-reviso-con-mi-lista', [pagina(P, 3, T, 'Reviso con mi lista', 'Paso 3 · primero yo, después mi compañero', pasos_de(3) +
    '<table class="reg" style="font-size:17px"><tr><th style="font-size:14px">Lo que reviso</th><th style="font-size:14px;width:1.1in">Yo</th><th style="font-size:14px;width:1.4in">Mi compañero</th></tr>' +
    ''.join(f'<tr><td style="height:.55in;font-size:17px;padding-left:10px">{c}</td><td style="text-align:center;font-size:22px">☐</td><td style="text-align:center;font-size:22px">☐</td></tr>' for c in LISTA) + '</table>' +
    '<div class="tarj"><div class="leyenda">MI COMPAÑERO ME DICE · Lo que más me gustó:</div>' + lineas_(2) + '<div class="leyenda" style="margin-top:8px">Una cosa para mejorar:</div>' + lineas_(2) + '</div>',
    M, 'escribo', inst='Revisor: primero di algo bueno, después una sola cosa para mejorar.')])
doc('p11-04-paso-en-limpio', [pagina(P, 4, T, 'Paso en limpio', 'Paso 4 · mi texto terminado', pasos_de(4) +
    '<div class="tarj" style="font-size:18px">Título: ____________________________________________</div>' +
    '<div class="tarj" style="flex:1;padding:12px 16px">' + pauta(7, 40) + '</div><div class="tarj" style="height:1.5in"><div class="leyenda">MI DIBUJO</div></div>',
    M, 'escribo', inst='Copia con tu mejor letra, ya con las correcciones. Este se puede exponer en el aula o llevar a casa.')])
reg('p11', 5, T, P, M, 'escribo', ['Planifica (dibujo e ideas)', 'Usa mayúscula y punto', 'Corrige con la lista', 'Letra legible'])

# ---------------------------------------------- 12 · Leemos conversando
P = 'PACK 12 &nbsp;/&nbsp; LEEMOS CONVERSANDO'; M = 'COMUNICACIÓN Y LENGUAJES · INICIAL 2.º y PRIMARIA 1.º'; T = 5
CUENTO = [(['gallina', 'choclo'], 'La gallina Kantuta encontró unos granos de maíz. —¿Quién me ayuda a sembrarlos? —preguntó. —Yo no —dijo el pato. —Yo no —dijo el gato.'),
          (['gallina', 'brote'], 'Kantuta sembró sola. Cuando salieron las plantitas, preguntó: —¿Quién me ayuda a regar? —Yo no —dijo el perro. Y Kantuta regó sola.'),
          (['choclo', 'gallina'], 'Las plantas crecieron y dieron choclos grandes. —¿Quién me ayuda a cosechar? —Yo no, yo no, yo no —dijeron todos. Kantuta cosechó sola.'),
          (['gallina', 'compartimos'], 'Kantuta cocinó los choclos. —¿Quién quiere comer? —¡Yo! ¡Yo! ¡Yo! Kantuta compartió con todos y dijo: —La próxima vez, ayudamos todos.')]
cuadro = lambda i, imgs, t: f'''<div class="tarj" style="display:flex;flex-direction:column;gap:6px"><div style="display:flex;justify-content:space-around;align-items:center;flex:1">{''.join(dib(x, 150) for x in imgs)}</div>
<div style="display:flex;gap:8px;align-items:baseline"><span class="pill" style="font-size:15px">{i}</span><div style="font-size:16px;line-height:1.35">{t}</div></div></div>'''
doc('p12-01-gallina-y-maiz', [pagina(P, 1, T, 'La gallina y el maíz', 'Cuento en 4 cuadros · lo lee la maestra o el maestro',
    grid(2, ''.join(cuadro(i, *c) for i, c in enumerate(CUENTO, 1))), M, 'conversando', nombre=False,
    inst='Versión de un cuento tradicional. Muestra cada cuadro, lee el texto y detente con una pregunta de la hoja 2.')], horizontal=True)
PREG = [('COMPLETA', 'Deja la frase sin terminar y el niño la completa.', ['La gallina encontró unos granos de…', '—¿Quién me ayuda? —Yo no —dijo el…']),
        ('RECUERDA', 'Pregunta por lo que ya pasó.', ['¿A quién le pidió ayuda primero?', '¿Qué hizo Kantuta cuando nadie la ayudó?']),
        ('¿QUÉ PASA AQUÍ?', 'Pregunta abierta mirando el dibujo.', ['¿Qué está haciendo Kantuta?', '¿Cómo crees que se siente?']),
        ('¿QUÉ ES?', 'Señala algo del dibujo y pregunta su nombre.', ['¿Qué es esto? (el choclo, la plantita)', '¿Para qué sirve?']),
        ('Y TÚ…', 'Relaciona el cuento con su vida.', ['¿Tú ayudas en tu casa? ¿En qué?', '¿Qué comida se hace con choclo en tu casa?'])]
tp = lambda t, d, ej: f'''<div class="tarj corte" style="display:flex;flex-direction:column;gap:5px;padding:9px 13px"><div style="font-size:22px;font-weight:700">{t}</div><div style="font-size:14px;font-style:italic">{d}</div>
{''.join(f'<div style="font-size:15.5px;border-left:4px solid #111;padding-left:8px">{e}</div>' for e in ej)}</div>'''
doc('p12-02-tarjetas-preguntas', [pagina(P, 2, T, 'Tarjetas de preguntas', 'Cinco maneras de conversar mientras leemos',
    grid(2, ''.join(tp(*x) for x in PREG) + f'<div class="tarj" style="display:flex;align-items:center;font-size:15.5px;text-align:center;padding:12px"><div>Después de cada respuesta: <b>repite</b> lo que dijo el niño <b>y agrega</b> una palabra más.<br>«Sí, es un choclo… un choclo <b>grande y amarillo</b>».</div></div>'),
    M, 'conversando', nombre=False, inst='No hace falta usar todas: dos o tres preguntas por cuadro bastan. El niño habla más que la maestra.')])
PAL = [('sembrar', 'brote'), ('regar', 'vaso'), ('cosechar', 'choclo'), ('compartir', 'compartimos'), ('ayudar', 'ayudamos'), ('gallina', 'gallina')]
doc('p12-03-palabras-nuevas', [pagina(P, 3, T, 'Palabras nuevas', 'Tarjetas con dibujo · se dicen, no se escriben',
    grid(3, ''.join(f'<div class="tarj corte" style="display:flex;flex-direction:column;align-items:center;justify-content:center;gap:6px">{dib(i, 140)}<div style="font-size:30px;font-weight:700">{w}</div></div>' for w, i in PAL)),
    M, 'conversando', nombre=False, inst='En Inicial la palabra se dice y se actúa (hacer como que siembran, riegan, cosechan). Nadie tiene que leerla.')])
doc('p12-04-lo-contamos-en-casa', [pagina(P, 4, T, 'Lo contamos en casa', 'Para la familia', f'''
<div class="tarj" style="font-size:17px;line-height:1.5"><b>Querida familia:</b> hoy en clase conversamos el cuento «La gallina y el maíz». Pídanle a su niña o niño que se lo cuente. No importa si lo cuenta distinto: lo importante es que hable.</div>
<div class="tarj" style="font-size:16px;line-height:1.6"><b>Pueden preguntarle:</b><br>• ¿Quién ayudó a Kantuta? &nbsp; • ¿Qué hizo ella sola? &nbsp; • ¿Qué hubieras hecho tú?<br>• ¿En qué nos ayudamos en esta casa?</div>
<div class="tarj" style="flex:1;display:flex;flex-direction:column"><div class="leyenda">LA PARTE QUE MÁS ME GUSTÓ (LA DIBUJO)</div><div style="flex:1;display:flex;align-items:flex-end;justify-content:flex-end">{dib("gallina", 110)}</div></div>
<div class="tarj" style="font-size:15px">Me lo contó: ☐ con ayuda &nbsp; ☐ casi solo &nbsp; ☐ solo &nbsp;&nbsp;&nbsp; Firma: ________________</div>''',
    M, 'conversando', inst='Se manda a casa el día del cuento. En Inicial el niño solo dibuja; la familia marca y firma.')])
reg('p12', 5, T, P, M, 'conversando', ['Responde preguntas', 'Usa palabras nuevas', 'Vuelve a contar el cuento', 'Espera su turno'], filas=30,
    nota='L = Logrado · EP = En proceso · NL = No logrado (en Inicial marque solo EP o L)')

# ---------------------------------------------- 13 · Yo lo hago, lo hacemos, lo haces
P = 'PACK 13 &nbsp;/&nbsp; YO LO HAGO, LO HACEMOS, LO HACES'; M = 'TODAS LAS ÁREAS · PRIMARIA 1.º a 6.º'; T = 5
TRES = [('1', 'YO LO HAGO', 'La maestra o el maestro lo hace y dice en voz alta lo que piensa. Yo miro y escucho.', 'maestra-pizarra'),
        ('2', 'LO HACEMOS', 'Lo hacemos juntos. Yo digo el paso que sigue y me pueden ayudar.', 'nina-explica'),
        ('3', 'LO HACES', 'Lo hago solo. Si me trabo, miro la lista de pasos.', 'nino-escribe')]
doc('p13-01-cartel-3-pasos', [pagina(P, 1, T, 'Cartel de los 3 pasos', 'Para el aula', ''.join(paso(n, t, d, i) for n, t, d, i in TRES),
    M, 'hacemos', nombre=False, inst='Señala en el cartel en qué paso están: así saben cuándo mirar, cuándo participar y cuándo hacerlo solos.')])
fila_p = lambda t, n=2: f'<div class="tarj" style="padding:8px 12px"><div class="leyenda">{t}</div>{lineas_(n, 26)}</div>'
doc('p13-02-plan-maestra', [pagina(P, 2, T, 'Plan de la maestra o el maestro', 'Para preparar cualquier procedimiento nuevo',
    fila_p('LO QUE VAN A APRENDER A HACER', 1) + fila_p('LOS PASOS (CORTOS, EN ORDEN)', 4) +
    '<div style="display:grid;grid-template-columns:1fr 1fr;gap:10px">' + fila_p('EJEMPLO 1 · YO LO HAGO (QUÉ DIGO EN VOZ ALTA)', 3) + fila_p('EJEMPLO 2 · LO HACEMOS (QUÉ PREGUNTO)', 3) + '</div>' +
    fila_p('3 EJERCICIOS · LO HACES (DEL MÁS FÁCIL AL MÁS DIFÍCIL)', 3) +
    '<div style="display:grid;grid-template-columns:1fr 1fr;gap:10px">' + fila_p('ERRORES QUE ESPERO', 4) + fila_p('PREGUNTA DE LA TARJETA DE SALIDA', 4) + '</div>',
    M, 'hacemos', nombre=False, inst='Si en «lo hacemos» más de la mitad se equivoca, vuelve a «yo lo hago» con otro ejemplo antes de seguir.')])
doc('p13-03-hoja-estudiante', [pagina(P, 3, T, 'Hoja del estudiante', 'Ejemplo: sumar con canje (Matemática 3.º)', f'''
<div class="tarj" style="font-size:15px;line-height:1.5"><b>Mis pasos:</b> 1. Sumo las unidades. 2. Si pasan de 9, canjeo 10 unidades por 1 decena y la anoto arriba. 3. Sumo las decenas con la que llevo.</div>
<div style="display:grid;grid-template-columns:repeat(3,1fr);gap:10px">
<div class="tarj"><div class="leyenda">1 · YO LO HAGO</div><div style="font-size:34px;font-weight:700;text-align:right;line-height:1.2;font-family:monospace"><span style="font-size:18px">1</span>&nbsp;<br>47<br>+ 36<br><span style="border-top:3px solid #111">83</span></div><div style="font-size:13px">7 + 6 = 13: dejo 3 y llevo 1 decena. 1 + 4 + 3 = 8.</div></div>
<div class="tarj"><div class="leyenda">2 · LO HACEMOS</div><div style="font-size:34px;font-weight:700;text-align:right;line-height:1.2;font-family:monospace">&nbsp;<br>58<br>+ 27<br><span style="border-top:3px solid #111">&nbsp;&nbsp;&nbsp;</span></div><div style="font-size:13px">¿Cuánto es 8 + 7? ¿Llevamos?</div></div>
<div class="tarj"><div class="leyenda">3 · LO HACES</div><div style="display:grid;grid-template-columns:1fr 1fr 1fr;font-size:24px;font-weight:700;text-align:right;line-height:1.25;font-family:monospace;gap:6px">{"".join(f"<div>&nbsp;<br>{a}<br>+ {b}<br><span style='border-top:3px solid #111'>&nbsp;&nbsp;&nbsp;</span></div>" for a, b in [(39, 25), (64, 18), (46, 47)])}</div></div></div>
<div class="tarj" style="flex:1"><div class="leyenda">PARA OTRO TEMA: MIS PASOS</div>{lineas_(3, 28)}<div class="leyenda" style="margin-top:8px">YO LO HAGO / LO HACEMOS / LO HACES</div><div style="display:grid;grid-template-columns:repeat(3,1fr);gap:10px;height:1.6in">{'<div style="border:2px dashed #111;border-radius:10px"></div>' * 3}</div></div>''',
    M, 'hacemos', inst='La parte de abajo queda en blanco para usar la hoja con cualquier tema.')])
ts = '<div class="tarj corte" style="display:flex;flex-direction:column;gap:6px;padding:9px 13px"><div style="font-size:15px;font-weight:700">Nombre: ___________________</div><div style="font-size:15px">Lo resuelvo solo:</div><div style="flex:1;border:2px dashed #111;border-radius:10px;min-height:.9in"></div><div style="font-size:14px">El paso que más me costó: ☐ 1 ☐ 2 ☐ 3 ☐ ninguno</div></div>'
doc('p13-04-tarjeta-salida', [pagina(P, 4, T, 'Tarjeta de salida', '6 tarjetas · la maestra copia el ejercicio en la pizarra', grid(2, ts * 6),
    M, 'hacemos', nombre=False, inst='Mañana: los que acertaron pasan a ejercicios nuevos; los demás vuelven a «lo hacemos» con la maestra.')])
reg('p13', 5, T, P, M, 'hacemos', ['Sigue los pasos con ayuda', 'Lo hace solo', 'Explica el paso difícil'])

# ---------------------------------------------- 14 · Predigo, observo, explico
P = 'PACK 14 &nbsp;/&nbsp; PREDIGO, OBSERVO, EXPLICO'; M = 'CIENCIAS NATURALES · PRIMARIA 3.º a 6.º'; T = 5
EXP = [('¿Flota o se hunde?', 'piedra', 'Un balde con agua, una piedra, una hoja, una tapa, una papa, una llave.', '¿Cuáles flotarán? ¿Las cosas grandes se hunden siempre?'),
       ('La vela y el vaso', 'vela', 'Una vela en un plato con un poco de agua y un vaso. <b>Lo hace solo la maestra o el maestro.</b>', '¿Qué pasará con la llama si tapo la vela con el vaso?'),
       ('Germina el frijol', 'brote', 'Frijoles, algodón húmedo, dos frascos: uno a la luz y otro en un cajón.', '¿En cuál crecerá más? ¿Saldrá primero la raíz o la hoja?'),
       ('El hielo al sol', 'hielo', 'Dos cubos de hielo iguales, uno al sol y otro a la sombra. Reloj.', '¿Cuál se derretirá primero? ¿Cuánto tardará?'),
       ('¿Qué atrae el imán?', 'iman', 'Un imán, un clavo, un clip, una moneda, papel, una tapa de plástico.', '¿Qué cosas atraerá? ¿Todo lo que es de metal?'),
       ('Mi sombra', 'sol', 'El patio en la mañana y al mediodía, tiza para marcar la sombra.', '¿Mi sombra será igual de larga a las 9 y a las 12?')]
exp_t = lambda t, i, m, q: f'''<div class="tarj" style="display:flex;gap:10px;padding:8px 12px">{dib(i, 85)}<div style="flex:1"><div style="font-size:19px;font-weight:700">{t}</div>
<div style="font-size:13.5px;line-height:1.3;margin-top:3px"><b>Necesito:</b> {m}</div><div style="font-size:14px;line-height:1.3;margin-top:4px;border-left:4px solid #111;padding-left:7px">{q}</div></div></div>'''
doc('p14-01-seis-experimentos', [pagina(P, 1, T, 'Seis experimentos', 'Con materiales del aula y de la casa', grid(2, ''.join(exp_t(*e) for e in EXP)),
    M, 'poe', nombre=False, inst='Haz la pregunta antes de mostrar nada: primero predicen, después se experimenta. El fuego lo maneja solo la maestra o el maestro.')])
col3 = lambda t, d, i: f'<div class="tarj" style="display:flex;flex-direction:column"><div style="display:flex;align-items:center;gap:8px">{dib(i, 60)}<div style="font-size:22px;font-weight:700">{t}</div></div><div style="font-size:13px;margin:4px 0">{d}</div><div style="flex:1;border:2px dashed #111;border-radius:10px;min-height:2.4in"></div></div>'
doc('p14-02-predigo-observo-explico', [pagina(P, 2, T, 'Predigo, observo, explico', 'Mi hoja de científico', f'''
<div class="tarj" style="font-size:17px">Experimento: _____________________________ &nbsp; La pregunta: ______________________________</div>
<div style="display:grid;grid-template-columns:repeat(3,1fr);gap:10px;flex:1">{col3("1. PREDIGO", "Creo que va a pasar… porque… (dibujo o escribo)", "luz")}{col3("2. OBSERVO", "Lo que vi de verdad (dibujo y anoto)", "lupa")}{col3("3. EXPLICO", "Pasó así porque…", "cuaderno")}</div>
<div class="tarj" style="font-size:16px;line-height:1.8">¿Acerté mi predicción? ☐ Sí ☐ En parte ☐ No &nbsp;&nbsp; Ahora pienso que: ________________________________________</div>''',
    M, 'poe', inst='Cambiar de idea con lo que observaste no es equivocarse: es lo que hacen los científicos.')], horizontal=True)
VOC = [('predecir', 'luz'), ('observar', 'lupa'), ('explicar', 'nina-explica'), ('flotar', 'vaso'), ('derretir', 'hielo'), ('atraer', 'iman'), ('germinar', 'brote'), ('sombra', 'sol')]
doc('p14-03-palabras-de-ciencia', [pagina(P, 3, T, 'Mis palabras de ciencia', 'La palabra, un dibujo y lo que quiere decir',
    grid(2, ''.join(f'<div class="tarj" style="display:flex;gap:10px;align-items:center;padding:8px 12px">{dib(i, 70)}<div style="flex:1"><div style="font-size:21px;font-weight:700">{w}</div>{lineas_(2, 26)}</div></div>' for w, i in VOC)),
    M, 'poe', inst='Escribe con tus palabras qué quiere decir. Usa la palabra cuando expliques tu experimento.')])
REG_C = ['Primero predigo y digo por qué.', 'Observo con cuidado, sin apurarme.', 'Anoto y dibujo lo que veo.', 'Si lo que vi es distinto, cambio de idea.', 'Cuido los materiales y a mis compañeros.']
doc('p14-04-buen-cientifico', [pagina(P, 4, T, 'El buen científico', 'Cartel para el aula',
    ''.join(f'<div class="tarj" style="display:flex;align-items:center;gap:16px;flex:1;padding:8px 16px"><div style="width:.8in;height:.8in;border:4px solid #111;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:42px;font-weight:700;flex:none">{i}</div><div style="font-size:26px;font-weight:700;line-height:1.2">{c}</div></div>' for i, c in enumerate(REG_C, 1)),
    M, 'poe', nombre=False, inst='Léanlo juntos antes de cada experimento.')])
reg('p14', 5, T, P, M, 'poe', ['Predice con razones', 'Registra lo observado', 'Explica con la evidencia', 'Trabaja con cuidado'])

# ---------------------------------------------- 15 · Profe por un día
P = 'PACK 15 &nbsp;/&nbsp; PROFE POR UN DÍA'; M = 'TODAS LAS ÁREAS · PRIMARIA 3.º a 6.º'; T = 5
doc('p15-01-preparo-mi-clase', [pagina(P, 1, T, 'Preparo mi clase', 'En pareja · 10 minutos', f'''
<div class="tarj" style="font-size:18px">Vamos a enseñar: _____________________________________________</div>
<div class="tarj"><div class="leyenda">LO EXPLICAMOS EN 3 PASOS</div>{''.join(f'<div style="display:flex;gap:8px;align-items:flex-end;font-size:17px;font-weight:700;margin-top:6px">{i}.<div style="flex:1;border-bottom:1.5px dashed #111;height:26px"></div></div>' for i in (1, 2, 3))}</div>
<div style="display:grid;grid-template-columns:1fr 1fr;gap:10px;flex:1"><div class="tarj"><div class="leyenda">NUESTRO EJEMPLO</div></div><div class="tarj"><div class="leyenda">NUESTRO DIBUJO O ESQUEMA</div></div></div>
<div class="tarj"><div class="leyenda">PREGUNTA PARA SABER SI NOS ENTENDIERON</div>{lineas_(2, 28)}</div>''',
    M, 'profe', inst='Una buena explicación tiene pasos cortos, un ejemplo y una pregunta al final.')])
FRASES = ['Hoy les voy a enseñar…', 'Primero… después… al final…', 'Miren este ejemplo:', '¿Quién me dice cuál es el paso que sigue?', '¡Muy bien! ¿Por qué lo hiciste así?', 'Casi. Probemos otra vez juntos.']
doc('p15-02-tarjeta-ayuda', [pagina(P, 2, T, 'Tarjeta de ayuda', 'Frases para explicar · el profe la tiene en la mano',
    grid(2, ''.join(f'<div class="tarj corte" style="display:flex;align-items:center;font-size:24px;font-weight:700;padding:10px 16px">{f}</div>' for f in FRASES)),
    M, 'profe', nombre=False, inst='Si el profe se traba, mira la tarjeta. Los compañeros ayudan, no se burlan.')])
est = '''<div class="tarj corte" style="display:flex;flex-direction:column;gap:5px;padding:9px 13px"><div style="font-size:15px;font-weight:700">Profe de hoy: ___________________</div>
<div style="font-size:15px;line-height:1.7">☆ Se le entendió.<br>☆ Usó un ejemplo.<br>☆ Nos dejó participar.</div><div style="font-size:14px">Un consejo para la próxima:</div><div style="border-bottom:1.5px dashed #111;height:24px"></div><div style="font-size:13px;margin-top:auto">Pinto las estrellas que se ganó.</div></div>'''
doc('p15-03-estrellas-profe', [pagina(P, 3, T, 'Estrellas para el profe', '6 tarjetas · las llena el grupo', grid(2, est * 6),
    M, 'profe', nombre=False, inst='El consejo es para ayudar: se dice cómo hacerlo mejor, no lo que salió mal.')])
NORM = [('Escucho al profe', 'nina-mano'), ('Levanto la mano para hablar', 'mano'), ('Ayudo si se traba', 'ayudamos'), ('Doy un consejo amable', 'feliz')]
doc('p15-04-normas-grupo', [pagina(P, 4, T, 'Normas del grupo', 'Cartel para el aula',
    grid(2, ''.join(f'<div class="tarj" style="display:flex;flex-direction:column;align-items:center;justify-content:center;gap:10px">{dib(i, 160)}<div style="font-size:28px;font-weight:700;text-align:center">{t}</div></div>' for t, i in NORM)),
    M, 'profe', nombre=False, inst='Repásenlas antes de empezar. Los dibujos son para pintar entre todos.')])
reg('p15', 5, T, P, M, 'profe', ['Prepara su explicación', 'Explica con un ejemplo', 'Comprueba si le entendieron', 'Escucha a sus compañeros'])

# ---------------------------------------------- 16 · Sale y vale
P = 'PACK 16 &nbsp;/&nbsp; SALE Y VALE: 3 PREGUNTAS'; M = 'TODAS LAS ÁREAS · PRIMARIA 2.º a 6.º'; T = 4
t321 = '''<div class="tarj corte" style="display:flex;flex-direction:column;gap:2px;padding:6px 12px"><div style="display:flex;justify-content:space-between;font-size:14px;font-weight:700"><span>Nombre: ______________</span><span>SALE Y VALE</span></div>
<div style="font-size:13.5px"><b>3</b> cosas que aprendí hoy:</div>''' + lineas_(3, 17) + '<div style="font-size:13.5px"><b>2</b> que me parecieron interesantes:</div>' + lineas_(2, 17) + '<div style="font-size:13.5px"><b>1</b> pregunta que me quedó:</div>' + lineas_(1, 17) + '</div>'
doc('p16-01-tarjetas-321', [pagina(P, 1, T, 'Tarjetas 3-2-1', '6 tarjetas · para cualquier clase', grid(2, t321 * 6, 8),
    M, 'sale', nombre=False, inst='En 2.º pueden responder 1-1-1: una cosa que aprendí, una que me gustó, una pregunta.')])
AREAS = [('MATEMÁTICA', 'Resuelve: ________ = ____', '¿Cómo lo hiciste?'), ('LENGUAJE', 'Escribe una oración con la palabra nueva de hoy.', '¿Qué quiere decir?'),
         ('CIENCIAS NATURALES', 'Dibuja lo que observamos hoy.', '¿Por qué pasó?'), ('CIENCIAS SOCIALES', 'Escribe una idea importante de hoy.', '¿Dónde la ves en tu comunidad?'),
         ('CUALQUIER ÁREA', 'Explícale a un compañero que faltó lo de hoy.', '¿Qué parte es la más difícil?'), ('CUALQUIER ÁREA', '¿Qué harías distinto si lo hicieras otra vez?', '¿Qué necesitas para avanzar?')]
ta = lambda a, q1, q2: f'''<div class="tarj corte" style="display:flex;flex-direction:column;gap:3px;padding:7px 12px"><div style="font-size:16px;font-weight:700">{a}</div><div style="font-size:13px">Nombre: ______________________</div>
<div style="font-size:15px">{q1}</div><div style="flex:1;border:2px dashed #111;border-radius:10px;min-height:.4in"></div><div style="font-size:14px">{q2}</div>{lineas_(1, 18)}
<div style="font-size:13px">¿Cómo me fue? ☐ Ya lo sé ☐ Casi ☐ Todavía no</div></div>'''
doc('p16-02-tarjetas-por-area', [pagina(P, 2, T, 'Tarjetas por área', '6 tarjetas con preguntas listas', grid(2, ''.join(ta(*a) for a in AREAS), 8),
    M, 'sale', nombre=False, inst='La última línea la marca el estudiante: ayuda a separar las tarjetas más rápido.')])
colm = lambda t, d: f'<div class="tarj" style="display:flex;flex-direction:column"><div style="font-size:22px;font-weight:700">{t}</div><div style="font-size:13px;margin-bottom:4px">{d}</div>{lineas_(9, 24)}<div class="leyenda" style="margin-top:6px">MAÑANA EMPIEZO CON:</div>{lineas_(2, 24)}</div>'
doc('p16-03-clasifico-tarjetas', [pagina(P, 3, T, 'Clasifico las tarjetas', 'Para la maestra o el maestro · 5 minutos después de clase',
    '<div class="tarj" style="font-size:16px">Clase: ____________________ &nbsp; Fecha: ________ &nbsp; Pregunta de hoy: _____________________________</div>' +
    grid(3, colm('YA LO SABE', 'Mañana: reto o ayuda a otro.') + colm('CASI', 'Mañana: un ejemplo más.') + colm('TODAVÍA NO', 'Mañana: grupo pequeño conmigo.')),
    M, 'sale', nombre=False, inst='No hace falta poner nota: escribe solo los nombres. Si más de la mitad está en «Todavía no», vuelve a enseñar a todo el curso.')], horizontal=True)
reg('p16', 4, T, P, M, 'sale', ['Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes'], niveles=('S', 'C', 'T'), nota='S = Ya lo sabe · C = Casi · T = Todavía no (según su tarjeta de salida)', extra=())

# ---------------------------------------------- 17 · Detectives de la naturaleza
P = 'PACK 17 &nbsp;/&nbsp; DETECTIVES DE LA NATURALEZA'; M = 'CIENCIAS NATURALES · INICIAL 2.º a PRIMARIA 3.º'; T = 5
lupa_p = '''<div style="display:flex;flex-direction:column;align-items:center"><div style="width:2.1in;height:2.1in;border:16px solid #111;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:12px;color:#555;background:repeating-linear-gradient(45deg,#fff 0 6px,#eee 6px 8px)">recorta el centro</div>
<div style="width:.45in;height:1.5in;border:3px solid #111;border-top:none;border-radius:0 0 12px 12px"></div></div>'''
doc('p17-01-lupa-para-armar', [pagina(P, 1, T, 'Lupa para armar', '4 lupas de papel · una para cada detective', f'<div style="display:grid;grid-template-columns:1fr 1fr;gap:14px;flex:1;place-items:center">{lupa_p * 4}</div>',
    M, 'detectives', nombre=False, inst='Imprime en cartulina, recorta por fuera y el centro, y pinta el mango. No aumenta: sirve para enfocar la mirada en una cosa.')])
BUSCA = ['hoja', 'piedra', 'hormiga', 'flor', 'rama', 'mariposa', 'caracol', 'arbol', 'brote']
NOMB = {'arbol': 'árbol', 'brote': 'planta nueva'}
doc('p17-02-lista-detective', [pagina(P, 2, T, 'Lista del detective', '¿Cuántas cosas encuentras en el patio?',
    grid(3, ''.join(f'<div class="tarj" style="display:flex;flex-direction:column;align-items:center;justify-content:center;gap:4px;padding:6px">{dib(b, 115)}<div style="font-size:20px;font-weight:700">{NOMB.get(b, b)}</div><div style="font-size:15px">☐ La encontré</div></div>' for b in BUSCA)),
    M, 'detectives', inst='Marca lo que encuentres. ¡Mira sin arrancar ni dañar! Los bichos se quedan donde están.')])
doc('p17-03-mi-bitacora', [pagina(P, 3, T, 'Mi bitácora de detective', 'Lo que encontré, dibujado', '''
<div class="tarj" style="font-size:17px">Lugar: ______________________ &nbsp; Encontré: ______________________</div>
<div class="tarj" style="flex:1"><div class="leyenda">LO DIBUJO COMO LO VEO</div></div>
<div class="tarj" style="font-size:17px;line-height:2">Es: ☐ grande ☐ pequeño &nbsp;&nbsp; Se siente: ☐ suave ☐ duro ☐ áspero<br>Su color es: ______________ &nbsp;&nbsp; ¿Está vivo? ☐ Sí ☐ No ☐ No sé<br>Lo que más me llamó la atención: ______________________________________</div>''',
    M, 'detectives', inst='En Inicial el niño dibuja y la maestra o el maestro escribe lo que el niño dice.')])
VIVO = ['hormiga', 'flor', 'arbol', 'gato', 'piedra', 'vaso', 'zapato', 'pez']
doc('p17-04-vivo-no-vivo', [pagina(P, 4, T, '¿Vivo o no vivo?', 'Recorta las tarjetas y pégalas donde van', f'''
<div style="display:grid;grid-template-columns:1fr 1fr;gap:10px;flex:1"><div class="tarj"><div style="font-size:26px;font-weight:700;text-align:center">VIVO</div><div style="font-size:13px;text-align:center">nace, crece, se alimenta</div></div>
<div class="tarj"><div style="font-size:26px;font-weight:700;text-align:center">NO VIVO</div><div style="font-size:13px;text-align:center">no nace ni crece</div></div></div>
<div style="display:grid;grid-template-columns:repeat(4,1fr);gap:8px">{''.join(f'<div class="tarj corte" style="display:flex;flex-direction:column;align-items:center;padding:5px">{dib(v, 80)}<div style="font-size:15px;font-weight:700">{NOMB.get(v, v)}</div></div>' for v in VIVO)}</div>''',
    M, 'detectives', inst='Después de pegar, cada uno explica una: «La hormiga está viva porque…».')])
reg('p17', 5, T, P, M, 'detectives', ['Observa con atención', 'Describe lo que ve', 'Distingue vivo y no vivo', 'Cuida a los seres vivos'], filas=30,
    nota='L = Logrado · EP = En proceso · NL = No logrado (en Inicial marque solo EP o L)')

# ---------------------------------------------- 18 · Cuento en 4 cuadros
P = 'PACK 18 &nbsp;/&nbsp; CUENTO EN 4 CUADROS'; M = 'COMUNICACIÓN Y LENGUAJES · PRIMARIA 1.º a 4.º'; T = 5
PERS = [('llama', 'una llama'), ('zorro', 'un zorro'), ('condor', 'un cóndor'), ('gallina', 'una gallina'), ('rana', 'una rana'), ('raton', 'un ratón'), ('picaflor', 'un picaflor'), ('oso', 'un jucumari')]
doc('p18-01-tarjetas-personajes', [pagina(P, 1, T, 'Tarjetas de personajes', '8 tarjetas · saca una sin mirar',
    grid(4, ''.join(f'<div class="tarj corte" style="display:flex;flex-direction:column;align-items:center;justify-content:center;gap:4px">{dib(i, 130)}<div style="font-size:21px;font-weight:700">{t}</div></div>' for i, t in PERS)),
    M, 'cuento', nombre=False, inst='Recorta y guarda en una bolsa. El jucumari es el oso andino de los bosques de Bolivia.')], horizontal=True)
LUG = [('casa-cerro', 'en el cerro'), ('puesto-feria', 'en la feria'), ('arbol', 'en el bosque'), ('casa', 'en una casa')]
PROB = ['…se perdió y no sabía volver.', '…llovió tanto que el río creció.', '…perdió algo muy importante.', '…tenía hambre y no había comida.', '…llegó alguien nuevo y nadie le hablaba.', '…tenía que cruzar al otro lado.']
doc('p18-02-lugares-problemas', [pagina(P, 2, T, 'Lugares y problemas', 'Saca un lugar y un problema', f'''
<div class="leyenda">LUGARES</div><div style="display:grid;grid-template-columns:repeat(4,1fr);gap:8px">{''.join(f'<div class="tarj corte" style="display:flex;flex-direction:column;align-items:center;padding:6px">{dib(i, 95)}<div style="font-size:18px;font-weight:700">{t}</div></div>' for i, t in LUG)}</div>
<div class="leyenda" style="margin-top:4px">PROBLEMAS · UN DÍA…</div><div style="display:grid;grid-template-columns:1fr 1fr;grid-auto-rows:1fr;gap:8px;flex:1">{''.join(f'<div class="tarj corte" style="display:flex;align-items:center;font-size:21px;font-weight:700;padding:8px 14px">{p}</div>' for p in PROB)}</div>''',
    M, 'cuento', nombre=False, inst='Con un personaje, un lugar y un problema ya hay cuento. La solución la inventa cada uno.')])
CON = ['Había una vez…', 'Un día…', 'Entonces…', 'Al final…']
doc('p18-03-mis-4-cuadros', [pagina(P, 3, T, 'Mis 4 cuadros', 'Dibujo primero, escribo después',
    '<div class="tarj" style="font-size:17px">Título: _____________________________ &nbsp; Personaje: ______________</div>' +
    grid(2, ''.join(f'<div class="tarj" style="display:flex;flex-direction:column;gap:4px;padding:8px 12px"><div style="font-size:17px;font-weight:700">{i}. {c}</div><div style="flex:1;border:2px dashed #111;border-radius:10px;min-height:1.6in"></div>{lineas_(3, 24)}</div>' for i, c in enumerate(CON, 1))),
    M, 'cuento', inst='Cuadro 1: quién y dónde. Cuadro 2: el problema. Cuadro 3: qué hizo. Cuadro 4: cómo terminó.')])
REV = ['Mi cuento tiene inicio, problema y final.', 'Se entiende quién es el personaje.', 'Usé «Había una vez», «Un día», «Entonces», «Al final».', 'Empecé cada oración con mayúscula y terminé con punto.', 'Mi dibujo y lo que escribí cuentan lo mismo.', 'Le leí mi cuento a un compañero.']
doc('p18-04-reviso-mi-cuento', [pagina(P, 4, T, 'Reviso mi cuento', 'Antes de pasarlo en limpio',
    '<table class="reg" style="font-size:17px"><tr><th style="font-size:14px">Lo que reviso</th><th style="font-size:14px;width:1.1in">Yo</th><th style="font-size:14px;width:1.4in">Mi compañero</th></tr>' +
    ''.join(f'<tr><td style="height:.55in;font-size:16px;padding-left:10px">{c}</td><td style="text-align:center;font-size:22px">☐</td><td style="text-align:center;font-size:22px">☐</td></tr>' for c in REV) + '</table>' +
    '<div class="tarj" style="flex:1"><div class="leyenda">LA PARTE QUE MÁS LE GUSTÓ A MI COMPAÑERO</div>' + lineas_(2) + '<div class="leyenda" style="margin-top:8px">LO QUE VOY A MEJORAR</div>' + lineas_(2) + '</div>',
    M, 'cuento', inst='En 1.º se revisa de forma oral con la maestra o el maestro; la lista se lee en voz alta.')])
reg('p18', 5, T, P, M, 'cuento', ['Inicio, problema y final', 'Usa conectores', 'Dibujo y texto coinciden', 'Lee su cuento a otro'])

# ---------------------------------------------- 19 · El tejo y la rayuela
P = 'PACK 19 &nbsp;/&nbsp; EL TEJO Y LA RAYUELA'; M = 'EDUCACIÓN FÍSICA Y MATEMÁTICA · INICIAL 2.º a PRIMARIA 3.º'; T = 5
cas = lambda n, w=1: f'<div style="grid-column:span {w};border:3px solid #111;display:flex;align-items:center;justify-content:center;font-size:30px;font-weight:700;height:.78in">{n}</div>'
rayuela = f'''<div style="display:grid;grid-template-columns:repeat(2,.95in);justify-content:center">{cas("CIELO", 2)}{cas(9)}{cas(10)}{cas(8, 2)}{cas(6)}{cas(7)}{cas(5, 2)}{cas(4, 2)}{cas(2)}{cas(3)}{cas(1, 2)}</div>'''
doc('p19-01-rayuela-patio', [pagina(P, 1, T, 'La rayuela en el patio', 'Para dibujar con tiza · cada casilla de 50 cm', f'''
<div style="display:grid;grid-template-columns:1fr 1.3fr;gap:14px;flex:1"><div style="display:flex;align-items:center">{rayuela}</div>
<div class="tarj" style="font-size:16px;line-height:1.5"><div class="leyenda">CÓMO SE JUEGA</div>1. Tira el tejo (una piedra plana o una tapa) a la casilla 1.<br>2. Salta en un pie por las casillas simples y con los dos pies en las dobles, <b>sin pisar la del tejo</b>.<br>3. En el cielo, da la vuelta y regresa diciendo los números.<br>4. Al volver, levanta el tejo sin apoyar el otro pie.<br>5. Si lo logras, la próxima vez tiras a la casilla 2.<br><br><b>Regla de matemática:</b> en cada casilla que pisas, dices el número en voz alta. {dib("nino-salta", 110)}</div></div>''',
    M, 'tejo', nombre=False, inst='Grupos de 4 o 5 por rayuela: así nadie espera mucho su turno.')])
VAR = [('APOYO', 'Rayuela del 1 al 6. Cuentan en voz alta cada salto. La maestra o el maestro salta con ellos la primera vez.'),
       ('CONSOLIDACIÓN', 'Rayuela del 1 al 10. Tiran el tejo dos veces y suman las casillas donde cayó. Saltan hacia atrás contando de 10 a 1.'),
       ('PROFUNDIZACIÓN', 'Casillas con 10, 20, 30… hasta 100. Tres tiros, suman los puntos y anotan en la hoja 3. Gana quien se acerca más a 100 sin pasarse.')]
doc('p19-02-variantes', [pagina(P, 2, T, 'Variantes por nivel', 'El mismo juego, tres dificultades',
    ''.join(f'<div class="tarj" style="flex:1;display:flex;flex-direction:column;justify-content:center;padding:12px 18px"><div style="font-size:28px;font-weight:700">{t}</div><div style="font-size:19px;line-height:1.45;margin-top:4px">{d}</div></div>' for t, d in VAR),
    M, 'tejo', nombre=False, inst='En Inicial basta con la de apoyo: lo que se trabaja es contar, el equilibrio y esperar el turno.')])
fila_t = lambda: '<tr>' + '<td style="height:.5in"></td>' * 5 + '</tr>'
doc('p19-03-puntos-tejo', [pagina(P, 3, T, 'Mis puntos del tejo', 'Anoto mis tres tiros y los sumo',
    '<table class="reg" style="font-size:16px"><tr><th style="font-size:14px">Ronda</th><th style="font-size:14px">Tiro 1</th><th style="font-size:14px">Tiro 2</th><th style="font-size:14px">Tiro 3</th><th style="font-size:14px">Total</th></tr>' + fila_t() * 8 + '</table>' +
    '<div class="tarj" style="font-size:17px;line-height:2">Mi mejor total: ______ &nbsp; ¿En qué ronda? ______<br>¿Cuánto me faltó para llegar a 100? ______ &nbsp; ¿Cómo lo calculé? ______________________</div>',
    M, 'tejo', inst='Para 1.º y 2.º, usa la rayuela del 1 al 10 y suma solo dos tiros.')])
RETOS = ['Salta solo en los números pares.', 'Di el número que sigue antes de saltar.', 'Salta hacia atrás contando.', 'Suma tus dos tiros.', 'Salta solo en las casillas mayores que 5.', 'Di el doble del número donde cayó tu tejo.', 'Salta con el pie izquierdo hasta el 5 y con el derecho hasta el 10.', 'Inventa una regla para tu grupo.', 'Di cuánto le falta a tu casilla para llegar a 10.']
doc('p19-04-tarjetas-retos', [pagina(P, 4, T, 'Tarjetas de retos', '9 retos · saca uno antes de tu turno',
    grid(3, ''.join(f'<div class="tarj corte" style="display:flex;align-items:center;justify-content:center;text-align:center;font-size:21px;font-weight:700;padding:10px">{r}</div>' for r in RETOS)),
    M, 'tejo', nombre=False, inst='Para Inicial, usa solo los retos 2, 3 y 7.')])
reg('p19', 5, T, P, M, 'tejo', ['Cuenta y dice los números', 'Suma sus tiros', 'Mantiene el equilibrio', 'Respeta turnos y reglas'], filas=30,
    nota='L = Logrado · EP = En proceso · NL = No logrado (en Inicial marque solo EP o L)')

# ---------------------------------------------- 20 · Mi tarjeta de mejora
P = 'PACK 20 &nbsp;/&nbsp; MI TARJETA DE MEJORA'; M = 'TODAS LAS ÁREAS · PRIMARIA 3.º a 6.º'; T = 4
estrella_s = '<svg viewBox="0 0 40 40" style="width:24px;height:24px;flex:none"><path d="M20 3l5 11 12 1-9 8 3 12-11-6-11 6 3-12-9-8 12-1z" fill="none" stroke="#111" stroke-width="2.5"/></svg>'
deseo_s = '<svg viewBox="0 0 40 40" style="width:24px;height:24px;flex:none"><path d="M10 30a8 8 0 0 1 0-16 11 11 0 0 1 21 2 7 7 0 0 1-1 14z" fill="none" stroke="#111" stroke-width="2.5"/></svg>'
tm = f'''<div class="tarj corte" style="display:flex;flex-direction:column;gap:2px;padding:7px 12px"><div style="font-size:15px;font-weight:700">Para: ______________________</div>
<div style="display:flex;gap:6px;align-items:center;font-size:14px">{estrella_s}<b>Lo hiciste bien:</b></div>{lineas_(1, 17)}<div style="display:flex;gap:6px;align-items:center;font-size:14px">{estrella_s}<b>Lo hiciste bien:</b></div>{lineas_(1, 17)}
<div style="display:flex;gap:6px;align-items:center;font-size:14px">{deseo_s}<b>Puedes mejorar:</b></div>{lineas_(1, 17)}<div style="font-size:13px;margin-top:auto">☐ Lo corregí &nbsp; ☐ Quedó mejor</div></div>'''
doc('p20-01-tarjetas-mejora', [pagina(P, 1, T, 'Dos estrellas y un deseo', '6 tarjetas · se pegan en el trabajo', grid(2, tm * 6, 8),
    M, 'mejora', nombre=False, inst='El deseo es una sola pista concreta: «revisa la tercera suma», no «estudia más». Deja tiempo en clase para corregir.')])
doc('p20-02-antes-y-despues', [pagina(P, 2, T, 'Antes y después', 'Así estaba y así quedó', '''
<div class="tarj" style="font-size:17px">Trabajo: _______________________________ &nbsp; La pista que recibí: ______________________________</div>
<div style="display:grid;grid-template-columns:1fr 1fr;gap:10px;flex:1"><div class="tarj"><div style="font-size:24px;font-weight:700">ANTES</div><div style="font-size:13px">Copio o pego la parte que tenía que mejorar.</div></div>
<div class="tarj"><div style="font-size:24px;font-weight:700">DESPUÉS</div><div style="font-size:13px">La escribo otra vez, ya corregida.</div></div></div>
<div class="tarj" style="font-size:17px;line-height:2">¿Qué cambié? ____________________________________________________<br>¿Quedó mejor? ☐ Sí ☐ Un poco ☐ Necesito ayuda</div>''',
    M, 'mejora', inst='Comparar el antes y el después ayuda a ver que sí se avanza.')], horizontal=True)
doc('p20-03-plan-mejora', [pagina(P, 3, T, 'Mi plan de mejora', 'Lo que me pidieron mejorar en el trimestre',
    '<table class="reg" style="font-size:15px"><tr><th style="font-size:13px">Fecha</th><th style="font-size:13px">Lo que tengo que mejorar</th><th style="font-size:13px">Lo que hice</th><th style="font-size:13px">¿Quedó mejor?</th></tr>' +
    ''.join('<tr><td style="height:.62in"></td><td></td><td></td><td style="text-align:center;font-size:15px">☐ Sí ☐ No</td></tr>' for _ in range(10)) + '</table>' +
    '<div class="tarj" style="font-size:16px;line-height:1.9">Lo que más mejoré este trimestre: ______________________________________</div>',
    M, 'mejora', inst='Se guarda en el cuaderno. Al final del trimestre sirve para la autoevaluación.')])
reg('p20', 4, T, P, M, 'mejora', ['Lee la pista', 'Corrige lo que dice la pista', 'Mejora el trabajo'])
