import re,glob,json
R='/home/user/edumaestro-bolivia/supabase/'
of=[]
tup=re.compile(r"\('Secundaria', '([^']+)', '(\d°)', (\d)::smallint, '((?:[^']|'')*)', '((?:[^']|'')*)', (\d)::smallint")
for f in glob.glob(R+'migrations/2026-08-18-contenidos-oficiales-secundaria-*.sql'):
    for m in tup.finditer(open(f).read()):
        of.append(dict(area=m[1],grado=m[2],trimestre=int(m[3]),titulo=m[4].replace("''","'"),descripcion=m[5].replace("''","'"),semana=int(m[6])))
red=[]
seed=re.compile(r"\('Secundaria',\s*'([^']+)',\s*'(\d°)',\s*(\d),\s*'((?:[^']|'')*)',\s*'((?:[^']|'')*)'",re.S)
for f in glob.glob(R+'seeds/*.sql')+glob.glob(R+'migrations/*.sql'):
    s=open(f).read()
    if 'cat_secuencias_didacticas' not in s: continue
    for m in seed.finditer(s):
        red.append(dict(area=m[1],grado=m[2],trimestre=int(m[3]),titulo=m[4].replace("''","'"),descripcion=m[5].replace("''","'")))
print(len(of),len(red))
json.dump(dict(of=of,red=red),open('/tmp/med/datos.json','w'),ensure_ascii=False)
