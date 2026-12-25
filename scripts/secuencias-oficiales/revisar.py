"""Revisa la calidad de las secuencias de datos/*.tsv contra el enunciado oficial.

Uso:  python3 scripts/secuencias-oficiales/revisar.py

Mide, por tema: qué parte de las palabras propias del enunciado oficial aparece
en los cuatro momentos (cobertura), si SABER/HACER nombran el tema, y qué
textos se repiten entre temas. Ver REVISION.md.
"""
import json,re,glob,collections,unicodedata,sys
import pathlib
B=str(pathlib.Path(__file__).resolve().parent)+'/'
temas={t['id']:t for t in json.load(open(B+'temas.json'))}
STOP=set("""para como entre sobre desde hasta segun según sus los las del una uno unos unas con sin por que cual cuales este esta estos estas otros otras otro otra sus nuestra nuestro nuestros nuestras mismo misma tipos tipo forma formas desarrollo nuestra relación relacion contexto vida comunidad bolivia boliviano boliviana proceso procesos través traves aplicación aplicacion importancia caracteristicas características principales elementos general""".split())
def norm(s):
    s=unicodedata.normalize('NFD',s.lower()); s=''.join(c for c in s if unicodedata.category(c)!='Mn'); return s
def raices(s):
    return {w[:5] for w in re.findall(r'[a-zñ]{5,}',norm(s)) if w not in {norm(x) for x in STOP}}
filas={}
for f in sorted(glob.glob(B+'datos/*.tsv')):
    for l in open(f,encoding='utf8'):
        if l.startswith('#') or not l.strip(): continue
        p=[x.strip() for x in l.split('|')]
        filas[p[0]]=dict(zip(['id','enfoque','titulo','pr','te','pd','va','ser','saber','hacer'],p),archivo=f.split('/')[-1])
res=[]
dup=collections.Counter()
for r in filas.values():
    for k in ['pr','te','pd','va','ser','saber','hacer']: dup[r[k]]+=1
for i,r in filas.items():
    t=temas[i]; of=raices(t['titulo']+' '+t['descripcion'])
    txt=' '.join(r[k] for k in ['pr','te','pd','va'])
    cov=len(of&raices(txt))/max(1,len(of))
    sab=len(of&raices(r['saber']+' '+r['hacer']))>0
    ndup=sum(1 for k in ['pr','te','pd','va','saber','hacer'] if dup[r[k]]>1)
    res.append((cov,sab,ndup,i,t['nivel'],t['area'],t['grado'],t['titulo'][:90]))
res.sort()
import statistics
print('n',len(res),'cobertura media',round(statistics.mean(x[0] for x in res),2))
print('cobertura<0.34:',sum(x[0]<0.34 for x in res),' saber/hacer sin palabra del tema:',sum(not x[1] for x in res),' con textos repetidos (saber/hacer/momentos):',sum(x[2]>0 for x in res))
rep=[(v,k) for k,v in dup.items() if v>2]; rep.sort(reverse=True)
print('textos repetidos >2 veces:',len(rep)); [print(' ',v,k[:100]) for v,k in rep[:15]]
print('PEORES'); [print(' ',round(x[0],2),x[1],x[2],*x[3:]) for x in res[:40]]
