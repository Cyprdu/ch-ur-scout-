"""Adoration : prend les MP3 voix par voix, les copie tels quels dans site/adoration/
et écrit site/adoration/pistes.js (même fonctionnement que noel_import.py).

usage : python adoration_import.py <dossier des MP3>
Les fichiers (dans le dossier ou dans un sous-dossier par chant) se terminent par
« - Soprano.mp3 », « - Alto.mp3 », « - Ténor.mp3 », « - Basse.mp3 » (ou « - Soprano 2 », « - Solo ») ;
le chant est reconnu au nom du fichier ou du sous-dossier (« Ave verum… », « Solo Dios… »).
L'enregistrement du chœur (« Chœur ») vient de la synchronisation : site/chants/<id>/enregistrement.mp3."""
import hashlib, json, os, shutil, subprocess, sys
import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
SITE = os.path.join(HERE, '..', 'site')
OUT = os.path.join(SITE, 'adoration')
CHANTS = {'ave': 'ave-verum', 'solo': 'solo-dios-basta', 'dios': 'solo-dios-basta'}
V = {'Soprano': 'S', 'Alto': 'A', 'Ténor': 'T', 'Tenor': 'T', 'Basse': 'B', 'Soprano 2': 'S2', 'Solo': 'Solo'}


# --- mêmes outils (ffmpeg) que noel_import.py ---
def ff(*a):
    return subprocess.run(['ffmpeg', '-nostdin', '-hide_banner', *a], capture_output=True)


def pcm(f):
    return np.frombuffer(ff('-v', 'error', '-i', f, '-ac', '1', '-ar', '8000', '-f', 's16le', '-').stdout, np.int16).astype(float)


def corr(r, x):
    """Ressemblance entre l'enregistrement du chœur et une piste (faible : voix seule au piano)."""
    best = 0
    for s in (60, 100):
        a, b = r[s * 8000:(s + 8) * 8000], x[(s - 1) * 8000:(s + 9) * 8000]
        if len(a) and len(b):
            L = 1 << 18
            c = np.fft.irfft(np.fft.rfft(b, L) * np.conj(np.fft.rfft(a, L)))[:16000]
            best = max(best, c.max() / np.sqrt((a @ a) * (b @ b) + 1))
    return best


def copy(src, dst):
    shutil.copyfile(src, dst)
    return hashlib.md5(open(dst, 'rb').read()).hexdigest()[:8]


def chant_of(path):
    low = path.lower()
    return next((v for k, v in CHANTS.items() if k in low), None)


def main(src):
    found = {}
    for dirpath, _, files in os.walk(src):
        for n in files:
            if not n.lower().endswith('.mp3') or ' - ' not in n:
                continue
            voix = V.get(n[:-4].rsplit(' - ', 1)[1].split(',')[-1].strip())   # « Chœur, Alto » → Alto
            k = chant_of(os.path.relpath(os.path.join(dirpath, n), src))
            if voix and k:
                found.setdefault(k, []).append((voix, os.path.join(dirpath, n)))
            else:
                print('  ignoré :', n)
    pistes = {}
    for k, todo in sorted(found.items()):
        e = pistes[k] = {'voices': {}, 'd': {}, 'piano': []}
        rec, r = os.path.join(SITE, 'chants', k, 'enregistrement.mp3'), None
        if os.path.exists(rec):
            r = pcm(rec)
            todo.insert(0, ('Tutti', rec))
        for v, f in todo:
            x = pcm(f)
            c = corr(r, x) if r is not None else 0
            e['voices'][v] = copy(f, os.path.join(OUT, f'{k}-{v}.mp3')) if v != 'Tutti' else hashlib.md5(open(f, 'rb').read()).hexdigest()[:8]
            e['d'][v] = round(len(x) / 8000, 1)
            if c < 0.12 and v != 'Tutti':
                e['piano'].append(v)   # piste sans le chœur derrière : « Voix au piano »
            print(k, v, e['d'][v], f'corr {c:.2f}', flush=True)
        e['choir'] = r is not None
    with open(os.path.join(OUT, 'pistes.js'), 'w', encoding='utf-8') as f:
        f.write('/* Écrit par sources/adoration_import.py */\nwindow.PISTES = ' + json.dumps(pistes, ensure_ascii=False, indent=1) + ';\n')
    print('pistes.js :', ', '.join(f'{k} ({len(e["voices"])})' for k, e in pistes.items()) or 'aucune piste')


if __name__ == '__main__':
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    main(sys.argv[1])
