"""Écrit noel2026-psaume.ly : les strophes psalmodiées (« brèves » de récitation) sont écrites
syllabe par syllabe, pour que le lecteur puisse les jouer et allumer les paroles."""
import os, re
# demi-verset : (corde de récitation | groupe | finale) ; « -- » : le mot continue
T = [
 ("L’a -- mour du Sei -- gneur, sans | fin je le | \"chante ;\"", "ta fi -- dé -- li -- té, je l’an -- | non -- ce d’â -- ge~en | âge.",
  "Je le \"dis :\" C’est un a -- mour bâ -- | ti pour tou -- | \"jours ;\"", "ta fi -- dé -- li -- té est plus | sta -- ble que les | cieux."),
 ("Heu -- reux le peu -- ple qui con -- | naît l’o -- va -- | \"tion !\"", "Sei -- gneur, il mar -- che~à la lu -- | miè -- re de ta | \"face ;\"",
  "tout le jour, à ton nom il | dan -- se de | joie,", "fier de ton | jus -- te pou -- | voir."),
 ("Tu es no -- tre | for -- ce~é -- cla -- | \"tante ;\"", "ta grâ -- ce~ac -- | croît no -- tre vi -- | gueur.",
  "Oui, no -- tre | roi est au Sei -- | \"gneur ;\"", "no -- tre bou -- cli -- er, au Dieu | saint d’Is -- ra -- | ël."),
]
# par demi-verset : (mélodie, orgue main droite, orgue main gauche, accords), un élément par groupe
M = [
 (["bes'", "g'", "ees'"], ["<g' bes'>", "<ees' g'>", "ees'"], ["<ees ees'>", "<ees bes>", "<g bes>"], ["Mi♭", None, None]),
 (["aes'", "g'", "f'"], ["<c' aes'>", "<ees' g'>", "<d' f'>"], ["<f aes>", "<ees bes>", "<bes, bes>"], ["Fam", "Mi♭", "Si♭"]),
 (["ees'", "f'", "g'"], ["<c' ees'>", "<d' f'>", "<ees' g'>"], ["<c g>", "<bes, bes>", "<ees bes>"], ["Dom", "Si♭", "Mi♭"]),
 (["g'", "aes'", "bes'"], ["<ees' g'>", "<f' aes'>", "<f' bes'>"], ["<c c'>", "<f c'>", "<bes d'>"], ["Dom", "Fam", "Si♭"]),
]
gl, mel, od, og, ch, ly = [], [], [], [], [], []
bornes, t = [], 24   # en croches ; refrain = 4 mesures à 6/8
for s, versets in enumerate(T):
    deb = t
    gl.append(f'\\sectionLabel "STROPHE {s + 1}"')
    for h, txt in enumerate(versets):
        parts = [p.strip() for p in txt.split('|')]
        if h in (0, 2):
            ly.append(f'\\set stanza = "{s + 1}."')
        ly.append(' '.join(parts))
        n = [len([w for w in re.findall(r'"[^"]*"|\S+', p) if w != '--']) for p in parts]
        fin = 6 if h == 3 else 4
        dur = [n[0], n[1] + 1, fin]
        tot = sum(dur); t += tot
        a, b, c = M[h][0]
        mel.append(' '.join([a + '8'] * n[0]) + f' {b}4 ' + ' '.join([b + '8'] * (n[1] - 1)) + (f' {c}4. r4. |' if h == 3 else f' {c}4. r8 |'))
        for out, notes in ((od, M[h][1]), (og, M[h][2])):
            out.append(f'{notes[0]}\\breve*{dur[0]}/16 {notes[1]}1*{dur[1]}/8 {notes[2]}4*{fin}/2 |')
        for x, d in zip(M[h][3], dur):
            ch.append(f'\\ch "{x}" 8*{d}' if x else f's8*{d}')
        gl.append(f'\\time {tot}/8 s8*{tot} ' + ("\\bar \"'\"" if h in (0, 2) else '\\bar "|" \\break' if h == 1 else '\\bar "||" \\break' if s < 2 else '\\bar "|."'))
    bornes.append((deb / 8, t / 8))
NL = '\n  '
src = r'''\version "2.24.4"
% Écrit par noel2026_psaume.py
\include "chorale.ily"
\include "noel2026.ily"
#(set-global-staff-size 18)

\header {
  title = "Psaume 88 – Ton amour, Seigneur"
  subtitle = "13e dimanche du temps ordinaire – A"
  poet = "Texte : AELF"
  composer = "Musique : Michel Wackenheim"
  copyright = "© ADF Musique"
}

global = {
  \key ees \major
  \time 6/8
  \sectionLabel "REFRAIN"
  s2.*4 \bar "||" \break
  \override Staff.TimeSignature.stencil = ##f
  @GL@
}

sopMus = { ees'4 f'8 g'4 f'8 | g'4. b'4\rest ees'8 | c''4. c''4 bes'8 | bes'4. bes' | }
altoMus = { bes4 d'8 ees'4 d'8 | ees'4. s4 ees'8 | ees'4. ees'4 d'8 | g'4. g' | }
tenMus = { g4 bes8 bes4 bes8 | bes4. d4\rest bes8 | aes4. aes4 aes8 | bes4. bes | }
basMus = { ees4 bes,8 ees4 bes,8 | ees4. s4 g8 | aes4. f4 f8 | ees4. ees | }

% Strophes : mélodie à l'unisson, orgue à la main droite et à la main gauche
melMus = { s2.*4 \autoBeamOff
  @MEL@
}
orgD = { s2.*4
  @OD@
}
orgG = { s2.*4
  @OG@
}

accords = {
  \ch "Mi♭" 4 \ch "Si♭" 8 \ch "Mi♭" 4 \ch "Si♭" 8 \ch "Mi♭" 2. \ch "La♭" 4. \ch "Fam" 4 \ch "Si♭" 8 \ch "Mi♭" 2.
  @CH@
}

refrain = \lyricmode { Ton a -- mour, Sei -- gneur, sans fin je le chan -- "te !" }
strophes = \lyricmode {
  @LY@
}

\score {
  <<
    \new ChordNames \accords
    \new ChoirStaff <<
      \new Staff \with { \RemoveAllEmptyStaves } <<
        \global
        \new Voice = "sop" \with \voiceAttrs "S" { \voiceOne \sopMus }
        \new Voice = "alto" \with \voiceAttrs "A" { \voiceTwo \altoMus }
      >>
      \new Lyrics \lyricsto "sop" \refrain
      \new Staff \with { \RemoveAllEmptyStaves } <<
        \global \clef bass
        \new Voice = "ten" \with \voiceAttrs "T" { \voiceOne \tenMus }
        \new Voice = "bas" \with \voiceAttrs "B" { \voiceTwo \basMus }
      >>
    >>
    \new Staff \with { \RemoveAllEmptyStaves instrumentName = "" } <<
      \global
      \new Voice = "mel" \with \voiceAttrs "Cpl" { \melMus }
    >>
    \new Lyrics \lyricsto "mel" \strophes
    \new PianoStaff <<
      \new Staff \with { \RemoveAllEmptyStaves } << \global \new Voice = "orgd" \with \voiceAttrs "Org" { \orgD } >>
      \new Staff \with { \RemoveAllEmptyStaves } << \global \clef bass \new Voice = "orgg" \with \voiceAttrs "Org" { \orgG } >>
    >>
  >>
  \layout { \chorusLayout \context { \Score \override NonMusicalPaperColumn.line-break-permission = ##f } }
}
'''
for k, v in (('GL', gl), ('MEL', mel), ('OD', od), ('OG', og), ('CH', ch), ('LY', ly)):
    src = src.replace(f'@{k}@', NL.join(v))
open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'noel2026-psaume.ly'), 'w', encoding='utf-8').write(src)
REFRAIN, STROPHES = [[0, 3.0]], {str(i + 1): [list(b)] for i, b in enumerate(bornes)}
if __name__ == '__main__':
    print(STROPHES)
