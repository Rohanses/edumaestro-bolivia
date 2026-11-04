# ------------------------------------------------------------------ PACK 7 · Problemas de la feria
# Se ejecuta desde generar.py. Los precios de la hoja 1 son los que usan todos los problemas:
# si cambias uno, cambia también las cuentas de las hojas 3 a 5.
P7 = 'PACK 7 &nbsp;/&nbsp; PROBLEMAS DE LA FERIA'
M7 = 'MATEMÁTICA · PRIMARIA 2.º a 4.º'
T7 = 7
dib = lambda n, px: f'<img class="pic" src="file://{LIN}{n}.jpg" style="width:{px}px;height:{px}px">'
PRECIOS = [('papa', 'Papa', '1 kg', 6), ('choclo', 'Choclo', '1 unidad', 3), ('tomate', 'Tomate', '1 kg', 8), ('naranja', 'Naranja', '1 unidad', 1),
           ('platano', 'Plátano', '1 unidad', 1), ('huevo', 'Huevo', '1 unidad', 1), ('queso', 'Queso', '1 unidad', 15), ('pan', 'Pan', '2 panes', 1)]
cartel = lambda c, t, u, v: f'''<div class="tarj corte" style="display:flex;align-items:center;gap:10px;padding:8px 12px">{dib(c, 92)}
<div><div style="font-size:24px;font-weight:700;line-height:1.05">{t}</div><div style="font-size:14px">{u}</div><div style="font-size:40px;font-weight:700;line-height:1.05">Bs {v}</div></div></div>'''
doc('p7-01-carteles-precios', [pagina(P7, 1, T7, 'Carteles de precios', 'Para armar la feria en el aula · recorta y pega en cada puesto',
    '<div style="display:grid;grid-template-columns:1fr 1fr;grid-auto-rows:1fr;gap:10px;flex:1">' + ''.join(cartel(*x) for x in PRECIOS) + '</div>',
    M7, 'feria', nombre=False, inst='Son precios de práctica, redondos para poder calcular. Si en tu feria cuestan otra cosa, conversen la diferencia.')])

PASOS = [('1', 'ENTIENDO', '¿Qué me preguntan? ¿Qué datos tengo? Lo digo con mis palabras.', 'lupa'),
         ('2', 'PLANEO', '¿Junto, quito, repito o reparto? Hago un dibujo de la compra.', 'cuaderno'),
         ('3', 'RESUELVO', 'Hago la cuenta con cuidado, en columnas si hace falta.', 'lapiz'),
         ('4', 'REVISO', '¿Mi respuesta tiene sentido? ¿Alcanza el dinero? Escribo la respuesta completa.', 'balanza')]
paso = lambda n, t, d, i: f'''<div class="tarj" style="display:flex;align-items:center;gap:16px;flex:1;padding:10px 16px">
<div style="width:.95in;height:.95in;border:4px solid #111;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:54px;font-weight:700;flex:none">{n}</div>
<div style="flex:1"><div style="font-size:34px;font-weight:700;line-height:1">{t}</div><div style="font-size:18px;line-height:1.3;margin-top:4px">{d}</div></div>{dib(i, 100)}</div>'''
doc('p7-02-los-4-pasos', [pagina(P7, 2, T7, 'Los 4 pasos para resolver', 'Cartel para el aula', ''.join(paso(*p) for p in PASOS),
    M7, 'feria', nombre=False, inst='Pégalo junto a la pizarra. Cuando alguien se traba, pregunta: ¿en qué paso estás?')])

def caja4(n, texto):
    celdas = ''.join(f'<div style="border:2px solid #111;border-radius:10px;padding:5px 7px;font-size:12.5px;min-height:.95in"><b>{t}</b></div>'
                     for t in ['1. ENTIENDO · Datos:', '2. PLANEO · Dibujo:', '3. RESUELVO · Cuenta:', '4. REVISO · Respuesta:'])
    return f'''<div class="tarj" style="padding:9px 12px;flex:1;display:flex;flex-direction:column"><div style="display:flex;gap:10px;align-items:baseline"><span class="pill" style="font-size:15px">{n}</span>
<div style="font-size:16.5px;line-height:1.3">{texto}</div></div><div style="display:grid;grid-template-columns:1fr 1.25fr 1fr 1.25fr;gap:7px;margin-top:7px;flex:1">{celdas}</div></div>'''
N1 = ['Ana compra <b>1 kg de papa</b> y <b>1 choclo</b>. ¿Cuánto paga?',
      'Luis tiene <b>Bs 10</b> y compra <b>1 kg de tomate</b>. ¿Cuánto dinero le sobra?',
      'Mamá compra <b>5 naranjas</b> y <b>4 plátanos</b>. ¿Cuánto paga en total?',
      'La casera tenía <b>24 choclos</b> y vendió <b>9</b>. ¿Cuántos choclos le quedan?']
N2 = ['Pedro compra <b>2 kg de papa</b> y <b>1 queso</b>. Paga con <b>Bs 50</b>. ¿Cuánto le devuelven?',
      'Rosa compra <b>3 choclos</b> y <b>1 kg de tomate</b>. Paga con <b>Bs 20</b>. ¿Cuánto le devuelven?',
      'Una docena de huevos son 12 huevos. Don Mario compra <b>2 docenas</b> y <b>1 queso</b>. ¿Cuánto paga?',
      'Juan tenía <b>Bs 40</b>. Compró <b>2 kg de tomate</b> y <b>6 panes</b>. ¿Cuánto le queda?']
precios_cortos = ' · '.join(f'{t} {u} Bs {v}' for _, t, u, v in PRECIOS)
for k, (titulo, sub, lista, ins) in enumerate([
        ('Problemas · nivel 1', 'Un paso · para el grupo de apoyo', N1, 'Usa el dinero de papel para comprobar. Haz primero el dibujo, después la cuenta.'),
        ('Problemas · nivel 2', 'Dos pasos · para el grupo de consolidación', N2, 'Primero calcula cuánto cuesta la compra; después, el vuelto o lo que queda.')], 3):
    doc(f'p7-0{k}-problemas-nivel-{k - 2}', [pagina(P7, k, T7, titulo, sub,
        f'<div style="font-size:12.5px;border:2px dashed #111;border-radius:10px;padding:5px 10px"><b>Precios:</b> {precios_cortos}</div>' + ''.join(caja4(i, t) for i, t in enumerate(lista, 1)),
        M7, 'feria', inst=ins)])
fila_compra = '<tr>' + '<td style="height:.42in"></td>' * 4 + '</tr>'
doc('p7-05-problemas-nivel-3', [pagina(P7, 5, T7, 'Problemas · nivel 3', 'Presupuesto · para el grupo de profundización', f'''
<div class="tarj" style="font-size:18px;line-height:1.4">Tienes <b>Bs 50</b> para el almuerzo de tu familia. Tu compra debe tener <b>papa</b>, <b>una verdura</b> y <b>una fruta</b>. ¿Qué compras?</div>
<div style="font-size:12.5px;border:2px dashed #111;border-radius:10px;padding:5px 10px"><b>Precios:</b> {precios_cortos}</div>
<table class="reg" style="font-size:14px"><tr><th style="font-size:13px">Producto</th><th style="font-size:13px">Cantidad</th><th style="font-size:13px">Precio de uno</th><th style="font-size:13px">Total</th></tr>{fila_compra * 6}
<tr><td colspan="3" style="height:.42in;text-align:right;font-weight:700;font-size:15px">TOTAL DE MI COMPRA &nbsp;</td><td></td></tr></table>
<div class="tarj" style="font-size:16px;line-height:2">¿Cuánto te sobra? ______________ &nbsp; ¿Te alcanzó? ☐ Sí ☐ No<br>Si te sobra, ¿qué más comprarías? ______________________________</div>
<div class="tarj" style="font-size:15px;line-height:1.5"><b>Reto:</b> Compara con tu compañero. ¿Quién gastó menos? ¿Las dos compras cumplen las reglas?</div>''',
    M7, 'feria', inst='Antes de escribir el total, estima: ¿será más o menos de Bs 50?')])
doc('p7-06-inventa-tu-problema', [pagina(P7, 6, T7, 'Inventa tu problema', 'Para que lo resuelva otro grupo', f'''
<div class="tarj" style="display:flex;gap:14px;align-items:center">{dib("puesto-feria", 130)}<div style="font-size:17px;line-height:1.45">Elige un puesto de la feria. Piensa en <b>quién</b> compra, <b>qué</b> compra y <b>cuánto dinero</b> tiene. Después escribe la pregunta.</div></div>
<div class="tarj" style="flex:1"><div class="leyenda">MI PROBLEMA</div>{'<div style="border-bottom:1.5px dashed #111;height:34px"></div>' * 5}</div>
<div class="tarj"><div class="leyenda">LA PREGUNTA</div>{'<div style="border-bottom:1.5px dashed #111;height:34px"></div>' * 2}</div>
<div class="tarj" style="font-size:15px;line-height:1.9">Mi respuesta (la tapo con un papel): ______________<br>Lo resolvió: ______________ &nbsp; ¿Llegó a lo mismo? ☐ Sí ☐ No &nbsp; ¿Mi problema se entendía? ☐ Sí ☐ Hay que mejorarlo</div>''',
    M7, 'feria', inst='Un buen problema tiene todos los datos que hacen falta y una sola pregunta.')])
doc('p7-07-registro', [pagina(P7, 7, T7, 'Registro de resolución de problemas', 'Lista de cotejo · 35 estudiantes', curso_linea() +
    '<div class="leyenda">L = Logrado · EP = En proceso · NL = No logrado</div>' +
    registro(35, ['Identifica datos y pregunta', 'Elige la operación', 'Calcula bien', 'Revisa si tiene sentido'], ['L', 'EP', 'NL'], ['Nivel']),
    M7, 'feria', nombre=False)], horizontal=True)

# ------------------------------------------------------------------ PACK 8 · Mi semáforo
# Autoevaluación (RM 0001/2026, 5 puntos). El semáforo NO es nota: la nota sale de la hoja 4,
# que el estudiante llena al final del trimestre mirando sus colores.
P8 = 'PACK 8 &nbsp;/&nbsp; MI SEMÁFORO'
M8 = 'TODAS LAS ÁREAS · PRIMARIA 2.º a 6.º'
T8 = 5
FOCO = {'VERDE': '#5cbf8a', 'AMARILLO': '#f9d66b', 'ROJO': '#e8553e'} if COLOR else {}
luz = lambda t, d: f'<div style="display:flex;align-items:center;gap:10px"><div style="width:.78in;height:.78in;border:3px solid #111;border-radius:50%;flex:none;background:{FOCO.get(t, "#fff")};display:flex;align-items:center;justify-content:center;font-size:9.5px;font-weight:700">{t}</div><div style="font-size:16px;line-height:1.2">{d}</div></div>'
semaf = f'''<div class="tarj corte" style="display:flex;gap:10px;align-items:center;padding:8px 10px">{dib("semaforo", 105)}<div style="display:flex;flex-direction:column;gap:6px">
{luz("VERDE", "<b>Ya lo hago solo</b>")}{luz("AMARILLO", "<b>Lo hago con ayuda</b>")}{luz("ROJO", "<b>Todavía no me sale</b>")}</div></div>'''
doc('p8-01-semaforo-recortar', [pagina(P8, 1, T8, 'Semáforo para recortar', '6 tarjetas · una para cada estudiante',
    '<div style="display:grid;grid-template-columns:1fr 1fr;grid-auto-rows:1fr;gap:10px;flex:1">' + semaf * 6 + '</div>',
    M8, 'semaforo', nombre=False, inst=('Recorta las tarjetas.' if COLOR else 'Pinten cada círculo de su color.') + ' Al cierre, cada uno pone el dedo (o un clip) en el color de cómo le fue.')])
meta = f'''<div class="tarj corte" style="flex:1;display:flex;flex-direction:column;gap:6px;padding:9px 14px"><div style="font-size:18px;font-weight:700">Mi meta de hoy · Fecha: ________</div>
<div style="font-size:16px">Hoy voy a aprender a: _______________________________________________</div>
<div style="font-size:16px">Sabré que lo logré cuando pueda: ______________________________________</div>
<div style="display:flex;gap:18px;font-size:14px;margin-top:auto">Al cierre pinto: &nbsp;◯ Verde &nbsp; ◯ Amarillo &nbsp; ◯ Rojo</div></div>'''
doc('p8-02-mi-meta-de-hoy', [pagina(P8, 2, T8, 'Mi meta de hoy', '4 tiras por hoja · se pegan en el cuaderno', meta * 4,
    M8, 'semaforo', nombre=False, inst='La maestra o el maestro escribe la meta en la pizarra al empezar; el estudiante la copia con sus palabras.')])
salida = '''<div class="tarj corte" style="display:flex;flex-direction:column;gap:5px;padding:8px 12px"><div style="font-size:15px;font-weight:700">Nombre: ______________________</div>
<div style="font-size:14px">Mi color de hoy: ◯ Verde ◯ Amarillo ◯ Rojo</div><div style="font-size:14px">Lo que aprendí:</div><div style="border-bottom:1.5px dashed #111;height:22px"></div>
<div style="font-size:14px">Lo que me costó:</div><div style="border-bottom:1.5px dashed #111;height:22px"></div><div style="font-size:14px">Mañana necesito: ☐ practicar más ☐ una pista ☐ ayudar a otro</div></div>'''
doc('p8-03-tarjeta-salida', [pagina(P8, 3, T8, 'Tarjeta de salida', '6 tarjetas · se entregan en la puerta',
    '<div style="display:grid;grid-template-columns:1fr 1fr;grid-auto-rows:1fr;gap:10px;flex:1">' + salida * 6 + '</div>',
    M8, 'semaforo', nombre=False, inst='Léelas el mismo día y separa en tres montones: así sabes con quién empezar mañana.')])
semanas = ''.join(f'<tr><td style="height:.36in;text-align:center;font-size:13px;font-weight:700">{i}</td><td></td><td></td><td></td><td></td></tr>' for i in range(1, 13))
CRIT = ['Pregunto cuando no entiendo.', 'Termino mis trabajos.', 'Corrijo mis errores.', 'Ayudo y respeto a mis compañeros.', 'Digo la verdad sobre cómo me fue.']
doc('p8-04-mi-autoevaluacion', [pagina(P8, 4, T8, 'Mi autoevaluación del trimestre', 'Mis colores semana a semana y mi nota de 1 a 5', f'''
<table class="reg" style="font-size:13px"><tr><th style="font-size:12px">Semana</th><th style="font-size:12px">Tema</th><th style="font-size:12px">Verdes</th><th style="font-size:12px">Amarillos</th><th style="font-size:12px">Rojos</th></tr>{semanas}</table>
<div class="tarj" style="padding:9px 14px"><div class="leyenda">AL FINAL DEL TRIMESTRE MARCO LO QUE ES VERDAD</div>{''.join(f'<div style="font-size:15px;line-height:1.75">☐ {c}</div>' for c in CRIT)}</div>
<div class="tarj" style="font-size:16px;line-height:1.6">Cada casilla marcada vale 1 punto. <b>Mi autoevaluación: ____ de 5.</b><br>Lo que haré mejor el próximo trimestre: ______________________________</div>''',
    M8, 'semaforo', inst='La autoevaluación vale 5 puntos (RM 0001/2026). El color de cada día no es nota: sirve para que pienses cómo aprendes.')])
doc('p8-05-registro', [pagina(P8, 5, T8, 'Registro del semáforo', 'Colores por semana · 35 estudiantes', curso_linea() +
    '<div class="leyenda">Escriba V, A o R. Al final, la nota de autoevaluación (de 1 a 5) que dio el estudiante.</div>' +
    registro(35, ['Semanas 1 a 4', 'Semanas 5 a 8', 'Semanas 9 a 12'], ['1', '2', '3', '4'], ['Autoev. /5']),
    M8, 'semaforo', nombre=False)], horizontal=True)
