"""Page cachée « noel2026 » (messe de Noël, sans rapport avec la chorale).

usage : python noel2026.py            (tout)
Écrit site/noel2026.html, site/noel2026-partition.html et site/noel2026/ :
partitions, lecteur (copie adaptée de celui de la chorale) et MP3 voix par voix.
Rien n'est ajouté à chants.js ni à precache.js."""
import hashlib, json, os, re, shutil, subprocess, sys
from concurrent.futures import ProcessPoolExecutor
import numpy as np
import build, noel2026_psaume as ps

SITE = build.SITE
OUT = os.path.join(SITE, 'noel2026')
SR = 44100
CPL = {'Cpl': ['Couplets', 'Coupl.'], 'Solo': ['Mélodie', 'Mél.'], 'Org': ['Orgue', 'Orgue']}
SONGS = [
    {'id': 'psaume-88', 'file': 'noel2026-psaume', 'title': 'Psaume 88 – Ton amour, Seigneur', 'authors': 'Texte : AELF · Musique : Michel Wackenheim',
     'voices': ['S', 'A', 'T', 'B', 'Cpl', 'Org'], 'names': {**CPL, 'Cpl': ['Strophes', 'Stroph.']}, 'keep': ['Cpl'],
     'tempo': {'bpm': 60, 'unit': 0.375},
     'structure': {'verses': 3, 'intro': ps.REFRAIN, 'couplet': ps.STROPHES, 'between': ps.REFRAIN, 'last': ps.REFRAIN}},
    {'id': 'c-est-par-ta-grace', 'file': 'noel2026-grace', 'title': 'C’est par ta grâce', 'authors': 'Chants de l’Emmanuel (L. Pavageau)',
     'voices': ['S', 'A', 'T', 'B', 'Solo', 'Cpl'], 'names': CPL, 'keep': ['Cpl'],
     'tempo': {'bpm': 64, 'unit': 0.5},
     'structure': {'verses': 2, 'couplet': {'*': [[0, 16]]}, 'between': [[16, 32]], 'last': [[16, 32]]}},
    {'id': 'venez-approchons-nous', 'file': 'noel2026-venez', 'title': 'Venez, approchons-nous', 'authors': 'Texte et musique : A. Dumont',
     'voices': ['S', 'A', 'T', 'B'], 'names': {}, 'keep': [],
     'tempo': {'bpm': 116, 'unit': 0.25},
     'structure': {'verses': 3, 'intro': [[0, 6.125]], 'couplet': {'*': [[6.125, 12.5]]}, 'between': [[0, 6.125]], 'last': [[0, 6.125]]}},
]


def engrave(s):
    build.SITE = os.path.join(build.ROOT, 'build', 'noel2026')
    build.build_song({**s, 'video': False})
    dst = os.path.join(OUT, s['id'])
    os.makedirs(dst, exist_ok=True)
    for f in ('data.js', s['id'] + '.pdf'):
        shutil.copyfile(os.path.join(build.SITE, 'chants', s['id'], f), os.path.join(dst, f))


# ---------- MP3 : les notes viennent de la partition gravée ----------
def notes_of(s):
    t = open(os.path.join(OUT, s['id'], 'data.js'), encoding='utf-8').read()
    ns = []
    for page in json.loads(t[len('window.CHANT = '):-2])['pages']:
        for m in re.findall(r'<use class="nh" ([^>]*?) xlink', page):
            a = dict(re.findall(r'data-(\w+)="([^"]*)"', m))
            ns.append({'v': a['v'], 't': float(a['t']), 'p': int(a['p']), 'd': float(a['d']), 'tie': a.get('tie')})
    ns.sort(key=lambda n: n['t'])
    by = {(n['v'], n['p'], round(n['t'], 3)): n for n in ns}
    for n in reversed(ns):          # liaisons : la note de départ garde toute la durée
        nx = n['tie'] and by.get((n['v'], n['p'], round(n['t'] + n['d'], 3)))
        if nx:
            n['d'] += nx['d']; nx['mute'] = 1
    return [n for n in ns if 'mute' not in n]


def order(st):
    o = [*st.get('intro', [])]
    for v in range(1, st['verses'] + 1):
        o += st['couplet'].get(str(v)) or st['couplet']['*']
        o += st['last' if v == st['verses'] else 'between']
    return o


def samples():
    base = {'C': 0, 'Ds': 3, 'Fs': 6, 'A': 9}
    d, out = os.path.join(SITE, 'assets', 'piano'), {}
    for f in os.listdir(d):
        m = re.match(r'(C|Ds|Fs|A)(\d)\.mp3$', f)
        raw = subprocess.run(['ffmpeg', '-nostdin', '-v', 'error', '-i', os.path.join(d, f), '-ac', '1', '-ar', str(SR), '-f', 'f32le', '-'], capture_output=True).stdout
        out[12 * (int(m[2]) + 1) + base[m[1]]] = np.frombuffer(raw, np.float32)
    return out


def render(s):
    smp, ns, spw = samples(), notes_of(s), 60 / s['tempo']['bpm'] / s['tempo']['unit']
    ord_ = order(s['structure'])
    total = sum(b - a for a, b in ord_) * spw
    stems = {v: np.zeros(int((total + 3) * SR), np.float32) for v in s['voices']}
    cache, t0 = {}, 0.3
    for a, b in ord_:
        for n in ns:
            if not a - 1e-4 <= n['t'] < b - 1e-4:
                continue
            i, L = int((t0 + (n['t'] - a) * spw) * SR), int(max(.08, n['d'] * spw - .03) * SR)
            if n['p'] not in cache:
                k = min(smp, key=lambda x: abs(x - n['p']))
                x = smp[k]
                cache[n['p']] = np.interp(np.arange(0, len(x) - 1, 2 ** ((n['p'] - k) / 12)), np.arange(len(x)), x).astype(np.float32)
            rel = int(.35 * SR)
            x = cache[n['p']][:L + rel].copy()
            if len(x) > L:
                x[L:] *= np.exp(-np.arange(len(x) - L) / (.09 * SR))
            j = min(len(x), len(stems[n['v']]) - i)
            stems[n['v']][i:i + j] += x[:j]
        t0 += (b - a) * spw
    e = {'voices': {}, 'd': {}}
    for v in ['Tutti', 'S', 'A', 'T', 'B']:
        g = lambda k: ({'S': 1, 'Cpl': 1, 'Solo': .8, 'Org': .35}.get(k, .85) if v == 'Tutti' else 1 if k == v else .85 if k == 'Cpl' else .2)
        mix = sum(stems[k] * g(k) for k in stems)
        mix = mix / np.abs(mix).max() * .9
        dst = os.path.join(OUT, f"{s['id']}-{v}.mp3")
        subprocess.run(['ffmpeg', '-nostdin', '-v', 'error', '-y', '-f', 'f32le', '-ar', str(SR), '-ac', '1', '-i', '-',
                        '-af', 'aecho=0.9:0.5:45|73:0.18|0.12', '-b:a', '96k', dst], input=mix.astype(np.float32).tobytes(), check=True)
        e['voices'][v] = hashlib.md5(open(dst, 'rb').read()).hexdigest()[:8]
        e['d'][v] = round(len(mix) / SR, 1)
    return s['id'], e


# ---------- Lecteur : copie adaptée, celui de la chorale n'est pas modifié ----------
def patch(src, reps):
    for a, b in reps:
        assert a in src, a
        src = src.replace(a, b)
    return src


def pages():
    read = lambda f: open(os.path.join(SITE, f), encoding='utf-8').read()
    def write(f, t): open(os.path.join(SITE, f), 'w', encoding='utf-8', newline='\n').write(t)
    js = patch(read('assets/player.js'), [
        ('`chants/${id}/', '`noel2026/${id}/'),
        ('const VOICE_NAMES = C.VOICE_NAMES;', 'const VOICE_NAMES = { ...C.VOICE_NAMES };'),
        ('    vbox.appendChild(el);\n', "    el.classList.toggle('muted', !audible(v)); el.classList.toggle('solo', solo === v);\n    vbox.appendChild(el);\n"),
        ('  if (!meta) {', '  if (meta) for (const [k, [n, c]] of Object.entries(meta.names || {})) { VOICE_NAMES[k] = n; SHORT[k] = c; }\n  if (!meta) {'),
        ("{ adoration: ['adoration.html', 'Adoration'] }[qs.get('from')]", "['noel2026.html', 'Mes chants']"),
        ('href="index.html"', 'href="noel2026.html"'),
        (" — Chorale Scouts d'Europe Lyon 2026`", ' — Noël 2026`'),
        # une voix isolée garde les couplets à l'unisson, que tout le monde chante
        ('const audible = v => solo ? v === solo : vstate[v];', 'const audible = v => solo ? v === solo || (meta.keep || []).includes(v) : vstate[v];'),
        ('let solo = null;', "let solo = voices.includes(qs.get('v')) ? qs.get('v') : null;"),
    ])
    assert js.rstrip().endswith('})();')
    write('noel2026/player.js', js)
    h = hashlib.md5(js.encode()).hexdigest()[:8]
    t = read('chant.html')
    t = re.sub(r'\n    <a class="brand".*?</a>', '', t, flags=re.S)
    t = re.sub(r'<link rel="manifest"[^>]*>\n', '', t)
    t = re.sub(r'<script>/\* liste des chants.*?</script>\'\)</script>|<script>/\* liste des chants.*?\n', "<script>document.write('<script src=\"noel2026/chants.js?' + Date.now() + '\"><\\\\/script>')</script>\n", t, count=1)
    t = patch(t, [("<title>Chant — Chorale Scouts d'Europe Lyon 2026</title>", '<title>Noël 2026</title>\n<meta name="robots" content="noindex, nofollow">'),
                  ('href="index.html" id="backBtn" title="Tous les chants"', 'href="noel2026.html" id="backBtn" title="Mes chants"'),
                  ('assets/player.js?v=17', 'noel2026/player.js?' + h),
                  ('<script src="assets/pwa.js?v=1"></script>\n', ''),
                  ('</head>', '<style>@media (max-width: 600px) { .voices.compact { grid-template-columns: repeat(3, minmax(0, 1fr)); } }</style>\n</head>')])
    write('noel2026-partition.html', t)


if __name__ == '__main__':
    sys.stdout.reconfigure(encoding='utf-8')
    os.makedirs(OUT, exist_ok=True)
    with ProcessPoolExecutor(3) as ex:
        list(ex.map(engrave, SONGS))
        pistes = dict(ex.map(render, SONGS))
    with open(os.path.join(OUT, 'chants.js'), 'w', encoding='utf-8', newline='\n') as f:
        f.write('window.CHANTS = ' + json.dumps([{k: v for k, v in s.items() if k != 'file'} | {'video': False} for s in SONGS], ensure_ascii=False, indent=1)
                + ';\nwindow.PISTES = ' + json.dumps(pistes, indent=1) + ';\n')
    pages()
    print({k: e['d']['S'] for k, e in pistes.items()})
