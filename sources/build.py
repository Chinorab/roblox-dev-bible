"""Rebuild the local explorer, reference guide and exercises. No network or third party packages."""
from pathlib import Path
import json,re
base=Path(__file__).resolve().parent
def read(p):return p.read_text(encoding="utf-8")
def save(n,s):(base/n).write_text(s,encoding="utf-8")
def data(n):return json.loads(read(base/(n+'.json')))
def safe(s):return s.replace('[','\\[').replace(']','\\]').replace('|','\\|').replace('\n',' ')
docs,vid,lessons=[data(s) for s in ('docs','videos','notes')]
rev='589c6d4227f1c89145ba8735f279362ae51233cc'
origin='https://github.com/Roblox/creator-docs/blob/'+rev+'/content/en-us/'
yt='https://www.youtube.com/watch?v='
db={v['id']:v for v in vid}
assert len(db)==len(vid)
assert len(set(a['id'] for a in lessons))==len(lessons)
api={a[1]:a[2] for a in docs if a[0]=='API'}
skills={}
for p in sorted((base.parent/'skills').glob('*/SKILL.md')):
    s=read(p);slug=p.parent.name
    skill=slug.removeprefix('rbx-')
    skills[skill]=[re.search(r'^# (.+)',s,re.M)[1],json.loads(re.search('^description: (.+)',s,re.M)[1]),s.split('---',2)[-1].strip(),{l.name:read(l) for l in p.parent.rglob('*.luau')}]
head='# Ateliers vidéo\n\nChaque lien ouvre le passage étudié, pas simplement le début du tutoriel. Les repères proviennent des sous-titres et peuvent décaler de quelques secondes. Les tests sont des exercices originaux, pas des résultats mesurés. Vérifier la disponibilité des fonctions dans sa version de Studio.\n\n'
body=''
for index,a in enumerate(lessons):
    key=a['id'];assert key in db and a['api'] in api
    slug=a['skill']
    assert slug in skills
    a['skill']=slug
    v=db[key]
    sec=a['t'];assert 0<=sec<sum(int(x)*60**n for n,x in enumerate(reversed(v['duration'].split(':'))))
    v['note']=a
    body+=f"""## {index+1:02d} · {a['title']}

[{safe(v['title'])} · {sec//60}:{sec%60:02d}]({yt}{key}&t={sec}s)  ·  [Fiche {slug}](../skills/rbx-{slug}/SKILL.md)  ·  [API {a['api']}]({api[a['api']]})

{a['idea']}

**Essai dans Studio.** {a['test']}

"""
save('ateliers.md',(head+body).rstrip()+'\n')
li='# Répertoire vidéo\n\nLes vidéos de Learn et de sa page « More » apparaissent en premier. Les autres viennent des archives du catalogue officiel. « Repère » désigne un passage étudié à partir de ses sous-titres, pas un visionnage intégral.\n\n'
for i,v in enumerate(vid):
    if i==0:li+='## Learn et More\n\n'
    elif vid[i-1]['featured'] and not v['featured']:li+='\n## Archives complémentaires\n\n'
    t=v.get('note',{}).get('t')
    m=f" · [Repère {t//60}:{t%60:02d}]({yt}{v['id']}&t={t}s)" if t is not None else ''
    li+=f"- [{safe(v['title'])}]({yt}{v['id']}) · {v['duration']}{m}\n"
save('videos.md',li)
# Prefer source links for partials and for entries not present in the official web index.
for d in docs:
    if d[4].startswith('includes/') or (d[0]=='Guide' and (d[4].endswith('README.md') or d[4].startswith('videos/'))):d[2]=origin+d[4]
    if d[0]=='Guide' and d[1]=='include':d[1]=d[4].split('/')[-1][:-3].replace('-',' ')
    if d[4]=='index.md':d[2]='https://create.roblox.com/docs'
    assert d[2].startswith(('https://create.roblox.com/docs','https://github.com/Roblox/creator-docs/'))
for v in vid:assert re.fullmatch('[a-zA-Z0-9_-]{11}',v['id'])
slim=[d[:5] for d in docs]
payload=json.dumps([skills,vid,slim],ensure_ascii=False,separators=(',',':')).replace('<','\\u003c')
save('Explorer.html',read(base/'template.html').replace('/*PAYLOAD*/null',payload))
print(len(skills),'skills,',len(lessons),'ateliers,',len(vid),'vidéos,',len(docs),'entrées de documentation')
