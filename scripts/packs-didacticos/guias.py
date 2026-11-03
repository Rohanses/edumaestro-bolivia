# ------------------------------------------------------------------ Guía de la maestra (página 1 de cada pack)
# Sale de los mismos datos que muestra la app (src/lib/packsDidacticos.js → guias.json), para que
# la guía impresa y la pantalla digan lo mismo.
import json
G = json.load(open(os.path.dirname(os.path.abspath(__file__)) + '/guias.json'))
NUM = {'tiendita': 1, 'lectura': 2, 'rincones': 3, 'sonidos': 4, 'llama': 5, 'charla': 6}
TIPO = {'tiendita': 'tiendita', 'lectura': 'lectura', 'rincones': 'rincones', 'sonidos': 'sonidos', 'llama': 'llama', 'charla': 'charla'}

def guia_html(pid):
    d = G[pid]; p = d['pack']; g = d['guia']; n = NUM[pid]
    total = sum(m[1] for m in g['momentos'])
    pasos = ''.join(f'''<div class="tarj" style="padding:9px 12px"><div style="display:flex;justify-content:space-between;align-items:center;font-size:18px;font-weight:700">
<span>{i}. {t}</span><span class="pill" style="font-size:13px">{m} min</span></div><div style="font-size:14.5px;line-height:1.35;margin-top:3px">{desc}</div></div>'''
                    for i, (t, m, desc) in enumerate(g['momentos'], 1))
    estilos = ['dotted', 'dashed', 'solid', 'double']
    grupos = ''.join(f'<div style="border:3px {estilos[i % 4]} #111;border-radius:14px;padding:9px 11px;font-size:14px;line-height:1.35"><b style="display:block;font-size:16px">{t}</b>{desc}</div>'
                     for i, (t, desc) in enumerate(g['grupos']))
    cols = 4 if len(g['grupos']) == 4 else 3
    hojas = ''.join(f'<li style="font-size:14px;margin:2px 0">{h}</li>' for h in d['hojas'][1:])
    titulo_grupos = g.get('titulo') or 'Tres grupos, el mismo juego'
    cuerpo = f'''
<div class="tarj" style="font-size:17px;line-height:1.4;padding:10px 14px"><b>Para qué:</b> para que el curso {g['para']}.</div>
<div class="leyenda" style="font-size:16px;margin:2px 0 -4px">Paso a paso · {total} minutos</div>
<div style="display:grid;grid-template-columns:1fr 1fr;gap:10px">{pasos}</div>
<div class="leyenda" style="font-size:16px;margin:2px 0 -4px">{titulo_grupos}</div>
<div style="display:grid;grid-template-columns:repeat({cols},1fr);gap:8px">{grupos}</div>
<div style="display:grid;grid-template-columns:1.2fr 1fr;gap:10px;flex:1;min-height:0">
<div class="tarj"><div class="leyenda">HOJAS DE ESTE PACK</div><ol style="margin:0;padding-left:20px">{hojas}</ol></div>
<div class="tarj"><div class="leyenda">MIS NOTAS</div>{'<div style="border-bottom:1.5px dashed #111;height:24px"></div>' * 5}</div></div>
<div class="tarj" style="border-style:dashed;font-size:13.5px;line-height:1.4;padding:8px 14px"><b>Para mi PDC</b> (estrategia metodológica): {g['pdc']}</div>'''
    sub = f"{p['area']} · {p['nivel']} {p['grado']} · {p['duracion']}"
    pack_lbl = f"PACK {n} &nbsp;/&nbsp; {p['titulo'].upper()}"
    html = pagina(pack_lbl, 0, 0, p['titulo'], 'Guía para la maestra o el maestro · ' + sub, cuerpo, f"{p['area'].upper()} · {p['nivel'].upper()} {p['grado']}", TIPO[pid], nombre=False)
    # La guía no es «hoja 0»: se rotula como guía.
    html = html.replace(' · HOJA 0</span>', ' · GUÍA</span>').replace('<b>Hoja 0 de 0</b>', '<b>Guía</b>')
    doc(f'p{n}-00-guia', [html])

for pid in NUM:
    guia_html(pid)
