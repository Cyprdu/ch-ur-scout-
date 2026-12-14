\version "2.24.4"
\include "chorale.ily"
#(set-global-staff-size 18)

\header {
  title = "Ave verum corpus"
  subtitle = "Hymne eucharistique — pour l’Adoration"
  poet = "Texte : hymne eucharistique (XIVe siècle)"
  copyright = "Tous droits réservés · Chorale Scouts de Lyon"
}

global = {
  \key a \major
  \time 4/4
  \tempo "Lent et soutenu" 4 = 60
  s1*8 \mark \markup \box "9"
  s1*8 \mark \markup \box "17"
  s1*8 \mark \markup \box "25"
  s1*9 \mark \markup \box "34"
  s1*7 \mark \markup \box "41"
  s1*7 \bar "|."
}

% Hauteurs absolues (le ténor est noté à sa hauteur réelle, clé de sol octaviée)
sopMus = {
  fis'2.\mp fis'4 | fis'2 fis' | gis'2. gis'4 | gis'2 gis' |
  a'2.\< a'4 | cis''2 b'\! | d''2. d''4 | cis''2~\> cis''4. r8\! |
  fis'2.\mp fis'4 | fis'2 fis' | gis'2. gis'4 | gis'2\< gis'8\! r8 gis'4\mf |
  a'2\< a'8\! r8 a'4 | cis''2 b'4 b' | d''2. d''4 | cis''2~\> cis''4. r8\! |
  cis''2.\mp e'4 | e'4( d') cis''2 | b'2. d'4 | d'4( cis') b'2 |
  a'2. a'4 | gis'2 a'4( gis') | fis'2. fis'4 | e'2~ e'4. r8 |
  cis''2.\mf e'4 | e'4( d') cis''2 | b'2. d'4 | d'4( cis') b'2 |
  a'2. a'4 | gis'2 a'4( gis') | fis'2. b'4 | gis'1~\> | gis'4\! r r cis'4\p |
  a'2 fis'2~ | fis'2 r4 cis'4 | gis'2 e'2~ | e'2 r4 e'4\mp | b'2 g'!2 |
  r4 e'4 g'!4 b'4 | b'2 fis'2 |
  r4 d'4(\mp\< fis') b' | d''2\f cis''2 | b'2\> a'4.\! r8 | gis'4. gis'8 a'4 e'4 |
  fis'2 fis'4. r8 | fis'1\p\> | fis'1\! |
}

altoMus = {
  cis'2.\mp e'4 | e'2 d' | <d' fis'>2. <d' fis'>4 | <cis' fis'>2 <cis' eis'>2 |
  gis'2(\< fis'4) e'!4 | <e' fis'>2 <d' fis'>2\! | <d' fis'>2 e'2 | <fis' gis'~>2(\> <eis' gis'>4.) r8\! |
  cis'4\mp cis'( fis' e'!) | e'2 d'2 | <d' fis'>2. <d' fis'>4 | <cis' fis'>2\< <b eis'>8\! r8 <cis' e'!>4\mf |
  gis'2\< fis'8\! r8 e'!4 | <e' fis'>2 <d' fis'>4 <d' fis'> | <d' fis'>2 e'2 | <fis' gis'~>2(\> <eis' gis'>4.) r8\! |
  e'!2.\mp e'4 | d'2 d' | e'2. b4 | a4( cis') fis'( eis') |
  fis'4( cis' a) fis' | e'2 e' | e'2( d'4) cis'4 | b2~ b4. r8 |
  e'2.\mf e'4 | d'2 d' | e'2. b4 | a4( cis') fis'( eis') |
  fis'4( cis' a) fis' | e'2 e' | e'2( d'4) fis'4 | fis'2(\> eis'2~ | eis'4)\! r r cis'4\p |
  <cis' e'>2 cis'2~ | cis'2 r4 cis'4 | cis'2 cis'2~ | cis'2 r4 cis'4\mp | <b e'>2 b2 |
  r4 b4 e'4 <e' g'!>4 | <d' fis'>2 <d' fis'>2 |
  r4 d'4(\mp\< fis') <d' fis'>4 | <a' b'>2\f <eis' a'>2 | gis'2\> fis'4.\! r8 | <b d'>4. <b d'>8 <b d'>4 <b d'>4 |
  e'2 d'4. r8 | <b d'>2(\p\> <a cis'>2) | <ais cis'>1\! |
}

tenMus = {
  a2.\mp a4 | a2 a | a2. a4 | b2 b |
  a2.\< <fis cis'>4 | <fis a>2 <fis a>\! | <a b>2 <gis b> | <gis b>2~\> <gis b>4. r8\! |
  a2.\mp a4 | a4 a( d' cis') | b4( a gis) fis | b4(\< a) gis8\! r8 b4\mf |
  a2\< a8\! r8 <fis cis'>4 | <fis a>2 <fis a>4 <fis a> | <a b>2 <gis b> | <gis b>2~\> <gis b>4. r8\! |
  cis'4(\mp b a) gis | fis2 fis | b4( a) gis2 | a2 <gis b> |
  <fis a>2. <fis a>4 | b4( a) gis( b) | a2. a4 | a2( gis4.) r8 |
  cis'4(\mf b a) gis | fis2 fis | b4( a) gis2 | a2 <gis b> |
  <fis a>2. <fis a>4 | b4( a) gis( b) | a2. a4 | <gis b>1~\> | <gis b>4\! r r cis'4\p |
  <fis a>2 <fis a>2~ | <fis a>2 r4 <fis a>4 | <e gis>2 <e gis>2~ | <e gis>2 r4 <e gis>4\mp | <e g!>2 <e g>2 |
  r4 <e g!>4 <g b>4 <g b>4 | <fis b>2 <fis b>2 |
  r4 b4(\mp\< d') <b fis'>4 | <b fis'>2\f <b d'>2 | <a cis'>2\> <a cis'>4.\! r8 | a4. a8 gis4 a4 |
  a2 a4. r8 | a2(\p\> gis2) | <fis ais>1\! |
}

basMus = {
  fis2.\mp fis4 | d2 d | b,2. b,4 | cis2 cis |
  <fis, cis>2.\< fis4 | b,2 b,\! | e2. e4 | cis2~\> cis4. r8\! |
  fis2.\mp fis4 | d2 <d a>2 | <b, a>2. <b, b>4 | <cis gis>2\< <cis gis>8\! r8 cis4\mf |
  <fis, cis>2\< <fis, cis>8\! r8 fis4 | b,2 b,4 b, | e2 e | cis2~\> cis4. r8\! |
  <a, e>2.\mp <a, e>4 | <a, fis>2 <a, fis> | <gis, e>2. <gis, e>4 | <a, e>2 cis |
  <fis, cis>2. <fis, cis>4 | cis2 cis | d2. d4 | e2~ e4. r8 |
  <a, e>2.\mf <a, e>4 | <a, fis>2 <a, fis> | <gis, e>2. <gis, e>4 | <a, e>2 cis |
  <fis, cis>2. <fis, cis>4 | cis2 cis | d2. d4 | cis1~\> | cis4\! r r cis4\p |
  <fis, cis>2 <fis, cis>2~ | <fis, cis>2 r4 <fis, cis>4 | <e, cis>2 <e, cis>2~ | <e, cis>2 r4 <e, cis>4\mp | <e, b,>2 <e, b,>2 |
  r4 <e, b,>4 <e, b,> <e, b,> | <d, b,>2 <d, b,>2 |
  r4 <e g>2\mp\< <d fis>4 | <cis gis>2\f <cis gis>2 | <fis, cis>2\> <fis, cis>4.\! r8 | e4. e8 e4 e4 |
  d2 d4. r8 | <b, fis>1\p\> | <fis, cis>1\! |
}

% Traits de prolongation « __ » : seulement là où la voix tient la syllabe
parolesS = \lyricmode {
  A -- ve ve -- rum cor -- pus na -- tum
  ex Ma -- ri -- a Vir -- gi -- ne: __
  Ve -- re pas -- sum, im -- mo -- la -- tum
  in cru -- ce, in cru -- ce pro ho -- mi -- ne: __
  Cu -- jus la -- tus per -- fo -- ra -- tum
  un -- da flu -- xit __ san -- gui -- ne: __
  Es -- to no -- bis prae -- gu -- sta -- tum
  mor -- tis in ex -- a -- mi -- ne. __
  O dul -- cis, __ O pi -- e, __ O Je -- su,
  Fi -- li Ma -- ri -- ae,
  mi -- se -- re -- re no -- bis,
  mi -- se -- re -- re no -- bis.
  A -- men.
}

parolesA = \lyricmode {
  A -- ve ve -- rum cor -- pus na -- tum
  ex Ma -- ri -- a Vir -- gi -- ne: __
  Ve -- re __ pas -- sum, im -- mo -- la -- tum
  in cru -- ce, in cru -- ce pro ho -- mi -- ne: __
  Cu -- jus la -- tus per -- fo -- ra -- tum __
  un -- da flu -- xit san -- gui -- ne: __
  Es -- to no -- bis prae -- gu -- sta -- tum __
  mor -- tis in ex -- a -- mi -- ne. __
  O dul -- cis, __ O pi -- e, __ O Je -- su,
  Fi -- li Ma -- ri -- ae,
  mi -- se -- re -- re no -- bis,
  mi -- se -- re -- re no -- bis.
  A -- men.
}

parolesT = \lyricmode {
  A -- ve ve -- rum cor -- pus na -- tum
  ex Ma -- ri -- a Vir -- gi -- ne: __
  Ve -- re pas -- sum, __ im -- mo -- la -- tum
  in cru -- ce, in cru -- ce pro ho -- mi -- ne: __
  Cu -- jus la -- tus per -- fo -- ra -- tum
  un -- da flu -- xit __ san -- gui -- ne: __
  Es -- to no -- bis prae -- gu -- sta -- tum
  mor -- tis in __ ex -- a -- mi -- ne. __
  O dul -- cis, __ O pi -- e, __ O Je -- su,
  Fi -- li Ma -- ri -- ae,
  mi -- se -- re -- re no -- bis,
  mi -- se -- re -- re no -- bis.
  A -- men.
}

parolesB = \lyricmode {
  A -- ve ve -- rum cor -- pus na -- tum
  ex Ma -- ri -- a Vir -- gi -- ne: __
  Ve -- re pas -- sum, im -- mo -- la -- tum
  in cru -- ce, in cru -- ce pro ho -- mi -- ne: __
  Cu -- jus la -- tus per -- fo -- ra -- tum
  un -- da flu -- xit san -- gui -- ne: __
  Es -- to no -- bis prae -- gu -- sta -- tum
  mor -- tis in ex -- a -- mi -- ne. __
  O dul -- cis, __ O pi -- e, __ O Je -- su,
  Fi -- li Ma -- ri -- ae,
  mi -- se -- re -- re no -- bis,
  mi -- se -- re -- re no -- bis.
  A -- men.
}

\score {
  \new ChoirStaff <<
    \new Staff \with { instrumentName = "Soprano" shortInstrumentName = "S" } <<
      \global
      \new Voice = "sop" \with \voiceAttrs "S" { \sopMus }
    >>
    \new Lyrics \lyricsto "sop" \parolesS
    \new Staff \with { instrumentName = "Alto" shortInstrumentName = "A" } <<
      \global
      \new Voice = "alto" \with \voiceAttrs "A" { \altoMus }
    >>
    \new Lyrics \lyricsto "alto" \parolesA
    \new Staff \with { instrumentName = "Ténor" shortInstrumentName = "T" } <<
      \global \clef "treble_8"
      \new Voice = "ten" \with \voiceAttrs "T" { \tenMus }
    >>
    \new Lyrics \lyricsto "ten" \parolesT
    \new Staff \with { instrumentName = "Basse" shortInstrumentName = "B" } <<
      \global \clef bass
      \new Voice = "bas" \with \voiceAttrs "B" { \basMus }
    >>
    \new Lyrics \lyricsto "bas" \parolesB
  >>
  \layout {
    \chorusLayout
    indent = 16\mm
    short-indent = 7\mm
    \context { \Lyrics \override LyricText.font-size = #0 }
  }
}
