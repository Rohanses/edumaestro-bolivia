# ------------------------------------------------------------------ PACK 5 · La carrera de la llama
# El tablero va en UNA línea recta: en el estudio de Siegler y Ramani el tablero circular no dio el mismo avance.
P5 = 'PACK 5 &nbsp;/&nbsp; LA CARRERA DE LA LLAMITA'
M5 = 'MATEMÁTICA · INICIAL 2.º y PRIMARIA 1.º'
T5 = 6
COL = ['#fff', 'repeating-linear-gradient(45deg,#fff 0 7px,#d9d9d9 7px 9px)']
llama_img = f'<img src="file://{IMG}linea/llama.jpg" style="width:70px;height:70px;object-fit:contain">'
meta = f'<img src="file://{IMG}linea/casa-cerro.jpg" style="width:100%;height:100%;object-fit:contain">'
def tira(a, b, alto='1.05in', salida=True, llegada=True):
    cel = ''.join(f'<div style="flex:1;height:{alto};border:2px solid #111;border-left:none;background:{COL[(n - 1) % 2]};display:flex;align-items:center;justify-content:center;font-size:34px;font-weight:900;color:#111">{n}</div>' for n in range(a, b + 1))
    ini = f'<div style="width:.95in;height:{alto};border:2px solid #111;display:flex;flex-direction:column;align-items:center;justify-content:center;font-size:10px;font-weight:700">{llama_img}SALIDA</div>' if salida else '<div style="width:0;border-left:2px solid #111"></div>'
    fin = f'<div style="width:1.1in;height:{alto};border:2px solid #111;border-left:none;padding:3px;display:flex;flex-direction:column;font-size:10px;font-weight:700;text-align:center">{meta}LLEGADA</div>' if llegada else ''
    return f'<div style="display:flex">{ini}{cel}{fin}</div>'
doc('p5-01-tablero-1-al-10', [pagina(P5, 1, T5, 'Tablero del 1 al 10', 'Grupo de apoyo · dado de 1 y 2 puntos',
    tira(1, 10, '1.6in') + '<div class="tarj" style="font-size:13px;line-height:1.6"><b style="color:#111">Cómo se juega.</b> Cada niño pone su llama en la salida. Tira el dado y avanza <b>diciendo en voz alta cada número que pisa</b>: «cinco, seis». Gana quien llega primero a la casa. Al final preguntamos: ¿quién va más adelante? ¿Cuántos le faltan?</div>',
    M5, 'llama', nombre=False, inst='Decir el número de cada casilla, y no solo contar los saltos, es lo que hace que el juego enseñe.')], horizontal=True)
doc('p5-02-tablero-1-al-20', [pagina(P5, 2, T5, 'Tablero del 1 al 20', 'Recorta las dos tiras y pégalas en una sola línea',
    tira(1, 10, '1.25in', llegada=False) + '<div style="text-align:center;font-size:10px;color:#444;margin:4px 0">✂ - - - - - - - - - - - - recorta aquí y pega el 11 a continuación del 10 - - - - - - - - - - - - ✂</div>' + tira(11, 20, '1.25in', salida=False),
    M5, 'llama', nombre=False, inst='Grupos de consolidación (dado de 1 a 3) y profundización (dos dados: suman antes de avanzar).')], horizontal=True)
def red(caras):
    cara = lambda n: '<div style="width:1.05in;height:1.05in;border:2px solid #111;display:grid;grid-template-columns:repeat(3,1fr);grid-template-rows:repeat(3,1fr);padding:7px">' + ''.join(f'<div style="display:flex;align-items:center;justify-content:center">{"<span style=\'width:16px;height:16px;border-radius:50%;background:#111;display:block\'></span>" if i in {1: [4], 2: [0, 8], 3: [0, 4, 8]}[n] else ""}</div>' for i in range(9)) + '</div>'
    v = '<div style="width:1.05in;height:1.05in"></div>'
    pe = '<div style="width:1.05in;height:.35in;border:1.5px dashed #444;border-radius:0 0 12px 12px;font-size:13px;color:#333;text-align:center;line-height:.35in">pegar</div>'
    c = [cara(n) for n in caras]
    return f'<div style="display:grid;grid-template-columns:repeat(4,1.05in);justify-content:center">{v}{c[0]}{v}{v}{c[1]}{c[2]}{c[3]}{c[4]}{v}{c[5]}{v}{v}{v}{pe}{v}{v}</div>'
doc('p5-03-dados', [pagina(P5, 3, T5, 'Dados para armar', 'Dado de apoyo (1 y 2) y dado de consolidación (1, 2 y 3)',
    '<div style="display:flex;gap:16px;justify-content:center"><div><div class="leyenda">DADO DE 1 Y 2</div>' + red([1, 2, 1, 2, 1, 2]) + '</div><div><div class="leyenda">DADO DE 1, 2 Y 3</div>' + red([1, 2, 3, 1, 2, 3]) + '</div></div>',
    M5, 'llama', nombre=False, inst='Imprime en cartulina, recorta, dobla por las líneas y pega la pestaña.')], horizontal=True)
ficha_ll = lambda c: f'<div class="tarj corte" style="display:flex;flex-direction:column;align-items:center;padding:6px;border-color:{c};border-width:3px">{llama_img}<div style="width:70%;height:10px;border-top:1.5px dashed #444;margin-top:4px"></div><div style="font-size:13px;color:#333">doblar</div></div>'
doc('p5-04-fichas-llamas', [pagina(P5, 4, T5, 'Fichas de llamas', '12 fichas en 4 colores, una por jugador',
    '<div style="display:grid;grid-template-columns:repeat(4,1fr);gap:12px">' + ''.join(ficha_ll(c) for c in ['#111'] * 12) + '</div>',
    M5, 'llama', nombre=False, inst='Recorta, dobla la base hacia atrás y la ficha se para sola. Cada niño escribe su inicial atrás.')])
recta = '<div style="display:flex">' + ''.join(f'<div style="flex:1;height:.42in;border:1.5px solid #111;border-left:{"1.5px solid #111" if n == 1 else "none"};display:flex;align-items:center;justify-content:center;font-size:13px;font-weight:700">{n}</div>' for n in range(1, 21)) + '</div>'
ronda = lambda k: f'<div class="tarj"><div class="leyenda">PARTIDA {k}</div>{recta}<div style="font-size:13px;margin-top:8px">Pinto hasta donde llegó mi llama. &nbsp; Llegué al <b>____</b>. &nbsp; Mi compañero llegó al <b>____</b>. &nbsp; Llegó más lejos: ☐ yo &nbsp; ☐ mi compañero</div></div>'
doc('p5-05-hasta-donde-llegue', [pagina(P5, 5, T5, '¿Hasta dónde llegué?', 'Pinto y comparo después de cada partida',
    ronda(1) + ronda(2) + ronda(3), M5, 'llama', inst='En Inicial, la maestra o el maestro escribe el número que dice el niño.')])
doc('p5-06-registro', [pagina(P5, 6, T5, 'Registro del juego de tablero', 'Lista de cotejo · 30 estudiantes', curso_linea() +
    '<div class="leyenda">L = Logrado · EP = En proceso · NL = No logrado &nbsp;(en Inicial marque solo EP o L)</div>' +
    registro(30, ['Dice el número de cada casilla', 'Reconoce los números hasta 10 / 20', 'Compara quién va más adelante'], ['L', 'EP', 'NL'], ['Observaciones']),
    M5, 'llama', nombre=False)], horizontal=True)

# ------------------------------------------------------------------ PACK 6 · Charla de números
P6 = 'PACK 6 &nbsp;/&nbsp; CHARLA DE NÚMEROS'
M6 = 'MATEMÁTICA · PRIMARIA 1.º a 6.º'
T6 = 6
POS = {1: [(50, 50)], 2: [(30, 30), (70, 70)], 3: [(25, 25), (50, 50), (75, 75)], 4: [(30, 30), (70, 30), (30, 70), (70, 70)],
       5: [(28, 28), (72, 28), (50, 50), (28, 72), (72, 72)], 6: [(30, 22), (70, 22), (30, 50), (70, 50), (30, 78), (70, 78)]}
def puntos(n, marco=False):
    if marco:  # cuadro de diez: se ve cuánto falta para 10
        return '<svg viewBox="0 0 110 46" style="width:100%;height:100%">' + ''.join(f'<rect x="{3 + (i % 5) * 21}" y="{3 + (i // 5) * 20}" width="20" height="19" fill="none" stroke="#111" stroke-width="1.5"/>' + (f'<circle cx="{13 + (i % 5) * 21}" cy="{12.5 + (i // 5) * 20}" r="6.5" fill="#111"/>' if i < n else '') for i in range(10)) + '</svg>'
    if n <= 6:
        pts = POS[n]
    else:  # dos grupos que se ven de un golpe: 5 + resto
        pts = [(x * .48, y) for x, y in POS[5]] + [(52 + x * .48, y) for x, y in POS[n - 5]]
    return '<svg viewBox="0 0 100 100" style="width:100%;height:100%">' + ''.join(f'<circle cx="{x}" cy="{y}" r="8" fill="#111"/>' for x, y in pts) + '</svg>'
cartas = [(n, False) for n in [3, 4, 5, 6, 7, 8]] + [(n, True) for n in [6, 7, 8, 9, 4, 10]]
carta_p = lambda n, m: f'<div class="tarj corte" style="display:flex;flex-direction:column;align-items:center;justify-content:center;padding:7px"><div style="width:{"2.2in" if m else "1.5in"};height:{"0.95in" if m else "1.5in"}">{puntos(n, m)}</div><div style="font-size:13px;color:#333;margin-top:4px">{n}{" · cuadro de diez" if m else ""}</div></div>'
doc('p6-01-tarjetas-puntos', [pagina(P6, 1, T6, 'Tarjetas de puntos', '12 tarjetas: puntos y cuadros de diez',
    '<div style="display:grid;grid-template-columns:repeat(3,1fr);grid-auto-rows:1fr;gap:10px;flex:1">' + ''.join(carta_p(n, m) for n, m in cartas) + '</div>',
    M6, 'charla', nombre=False, inst='Muestra la tarjeta 3 segundos y guárdala. Pregunta: ¿cuántos viste? ¿Cómo los viste?')])
ops = {'1.º': ['5 + 5', '6 + 5', '8 + 2', '9 + 3', '10 − 4'], '2.º': ['9 + 6', '18 + 5', '25 + 10', '40 − 15', '7 + 7 + 1'],
       '3.º': ['99 + 46', '150 − 48', '25 × 4', '3 × 12', '200 − 75'], '4.º': ['125 × 4', '360 ÷ 9', '999 + 250', '48 × 5', '1000 − 375'],
       '5.º': ['0,5 + 0,75', '25 % de 80', '3/4 de 20', '99 × 6', '1,5 × 4'], '6.º': ['2,5 × 4', '15 % de 200', '1/3 + 1/6', '0,1 × 450', '72 ÷ 0,5']}
dias5 = ['Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes']
tabla_ops = '<table class="reg" style="font-size:15px"><tr><th style="font-size:11px">Día</th>' + ''.join(f'<th style="font-size:11px">{g}</th>' for g in ops) + '</tr>' + ''.join(
    f'<tr><td style="height:.62in;font-size:11px;font-weight:700;text-align:center">{d}</td>' + ''.join(f'<td style="height:.62in;font-size:17px;text-align:center;font-weight:700">{ops[g][i]}</td>' for g in ops) + '</tr>' for i, d in enumerate(dias5)) + '</table>'
doc('p6-02-operaciones-por-grado', [pagina(P6, 2, T6, 'Una semana de operaciones', 'Una por día y por grado · para hacer de memoria',
    tabla_ops + '<div class="tarj" style="font-size:14px;margin-top:10px"><b style="color:#111">Ejemplos de maneras que saldrán.</b> 9 + 6: «le quito 1 al 6 y hago 10 + 5». 99 + 46: «100 + 46 y le quito 1». 25 × 4: «dos veces 50». 48 × 5: «la mitad de 48 por 10». 72 ÷ 0,5: «cuántas mitades hay en 72: el doble».</div>',
    M6, 'charla', nombre=False, inst='Escribe la operación en la pizarra. Nadie usa cuaderno: se piensa, se dice y se escucha.')], horizontal=True)
frases = ['Yo empecé por…', 'Primero junté…', 'Lo cambié por uno más fácil:…', 'Lo hice como mi compañero…', 'Mi compañero lo hizo diferente:…', '¿Me lo puedes explicar otra vez?']
doc('p6-03-como-lo-pensaste', [pagina(P6, 3, T6, '¿Cómo lo pensaste?', 'Cartel para el aula · frases para explicar',
    '<div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;flex:1">' + ''.join(f'<div class="tarj" style="display:flex;align-items:center;font-size:26px;font-weight:800;color:#111;border-color:{["#111", "#111"][i % 2]};border-width:2.5px">{f}</div>' for i, f in enumerate(frases)) + '</div>',
    M6, 'charla', nombre=False, inst='Pégalo junto a la pizarra. Si alguien no sabe cómo empezar, elige una frase.')])
caja = lambda t, h: f'<div class="tarj" style="height:{h}"><div class="leyenda">{t}</div></div>'
doc('p6-04-mis-maneras', [pagina(P6, 4, T6, 'Mis maneras', 'Lo que pensé y lo que aprendí de otro',
    '<div class="tarj" style="font-size:16px;font-weight:700">La operación de hoy: ______________________ = ______</div>' + caja('ASÍ LO PENSÉ YO (DIBUJO O ESCRIBO)', '2.6in') + caja('ASÍ LO PENSÓ ____________________', '2.6in') +
    '<div class="tarj" style="font-size:13px">La manera que más me gustó: ☐ la mía &nbsp; ☐ la de mi compañero &nbsp; ☐ otra &nbsp;&nbsp; ¿Por qué? ___________________________</div>',
    M6, 'charla', inst='Se llena después de la charla, no durante: primero se piensa y se habla.')])
cien = '<div style="display:grid;grid-template-columns:repeat(10,1fr);flex:1">' + ''.join(f'<div style="border:1px solid #444;display:flex;align-items:center;justify-content:center;font-size:20px;font-weight:700;background:{"#d4d4d4" if n % 10 == 0 else ("#efefef" if n % 5 == 0 else "#fff")}">{n}</div>' for n in range(1, 101)) + '</div>'
doc('p6-05-tabla-del-100', [pagina(P6, 5, T6, 'Tabla del 100', 'Para contar de 10 en 10 y ver los saltos', cien, M6, 'charla', nombre=False,
    inst='Las decenas van en gris oscuro y los cinco en gris claro. Sirve para «+10 es bajar una fila».')])
doc('p6-06-registro', [pagina(P6, 6, T6, 'Registro de la charla de números', 'Lista de cotejo · 35 estudiantes', curso_linea() +
    '<div class="leyenda">L = Logrado · EP = En proceso · NL = No logrado</div>' +
    registro(35, ['Explica cómo lo pensó', 'Calcula sin contar uno a uno', 'Usa la manera de otro'], ['L', 'EP', 'NL'], ['Observaciones']),
    M6, 'charla', nombre=False)], horizontal=True)
