\version "2.24.4"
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
  \sectionLabel "STROPHE 1"
  \time 14/8 s8*14 \bar "'"
  \time 16/8 s8*16 \bar "|" \break
  \time 16/8 s8*16 \bar "'"
  \time 18/8 s8*18 \bar "||" \break
  \sectionLabel "STROPHE 2"
  \time 15/8 s8*15 \bar "'"
  \time 16/8 s8*16 \bar "|" \break
  \time 15/8 s8*15 \bar "'"
  \time 13/8 s8*13 \bar "||" \break
  \sectionLabel "STROPHE 3"
  \time 12/8 s8*12 \bar "'"
  \time 12/8 s8*12 \bar "|" \break
  \time 12/8 s8*12 \bar "'"
  \time 17/8 s8*17 \bar "|."
}

sopMus = { ees'4 f'8 g'4 f'8 | g'4. b'4\rest ees'8 | c''4. c''4 bes'8 | bes'4. bes' | }
altoMus = { bes4 d'8 ees'4 d'8 | ees'4. s4 ees'8 | ees'4. ees'4 d'8 | g'4. g' | }
tenMus = { g4 bes8 bes4 bes8 | bes4. d4\rest bes8 | aes4. aes4 aes8 | bes4. bes | }
basMus = { ees4 bes,8 ees4 bes,8 | ees4. s4 g8 | aes4. f4 f8 | ees4. ees | }

% Strophes : mélodie à l'unisson, orgue à la main droite et à la main gauche
melMus = { s2.*4 \autoBeamOff
  bes'8 bes'8 bes'8 bes'8 bes'8 bes'8 g'4 g'8 g'8 ees'4. r8 |
  aes'8 aes'8 aes'8 aes'8 aes'8 aes'8 aes'8 g'4 g'8 g'8 g'8 f'4. r8 |
  ees'8 ees'8 ees'8 ees'8 ees'8 ees'8 ees'8 ees'8 f'4 f'8 f'8 g'4. r8 |
  g'8 g'8 g'8 g'8 g'8 g'8 g'8 aes'4 aes'8 aes'8 aes'8 bes'4. r4. |
  bes'8 bes'8 bes'8 bes'8 bes'8 bes'8 bes'8 g'4 g'8 g'8 ees'4. r8 |
  aes'8 aes'8 aes'8 aes'8 aes'8 aes'8 aes'8 g'4 g'8 g'8 g'8 f'4. r8 |
  ees'8 ees'8 ees'8 ees'8 ees'8 ees'8 ees'8 f'4 f'8 f'8 g'4. r8 |
  g'8 g'8 g'8 aes'4 aes'8 aes'8 bes'4. r4. |
  bes'8 bes'8 bes'8 bes'8 g'4 g'8 g'8 ees'4. r8 |
  aes'8 aes'8 aes'8 g'4 g'8 g'8 g'8 f'4. r8 |
  ees'8 ees'8 ees'8 f'4 f'8 f'8 f'8 g'4. r8 |
  g'8 g'8 g'8 g'8 g'8 g'8 g'8 aes'4 aes'8 aes'8 bes'4. r4. |
}
orgD = { s2.*4
  <g' bes'>\breve*6/16 <ees' g'>1*4/8 ees'4*4/2 |
  <c' aes'>\breve*7/16 <ees' g'>1*5/8 <d' f'>4*4/2 |
  <c' ees'>\breve*8/16 <d' f'>1*4/8 <ees' g'>4*4/2 |
  <ees' g'>\breve*7/16 <f' aes'>1*5/8 <f' bes'>4*6/2 |
  <g' bes'>\breve*7/16 <ees' g'>1*4/8 ees'4*4/2 |
  <c' aes'>\breve*7/16 <ees' g'>1*5/8 <d' f'>4*4/2 |
  <c' ees'>\breve*7/16 <d' f'>1*4/8 <ees' g'>4*4/2 |
  <ees' g'>\breve*3/16 <f' aes'>1*4/8 <f' bes'>4*6/2 |
  <g' bes'>\breve*4/16 <ees' g'>1*4/8 ees'4*4/2 |
  <c' aes'>\breve*3/16 <ees' g'>1*5/8 <d' f'>4*4/2 |
  <c' ees'>\breve*3/16 <d' f'>1*5/8 <ees' g'>4*4/2 |
  <ees' g'>\breve*7/16 <f' aes'>1*4/8 <f' bes'>4*6/2 |
}
orgG = { s2.*4
  <ees ees'>\breve*6/16 <ees bes>1*4/8 <g bes>4*4/2 |
  <f aes>\breve*7/16 <ees bes>1*5/8 <bes, bes>4*4/2 |
  <c g>\breve*8/16 <bes, bes>1*4/8 <ees bes>4*4/2 |
  <c c'>\breve*7/16 <f c'>1*5/8 <bes d'>4*6/2 |
  <ees ees'>\breve*7/16 <ees bes>1*4/8 <g bes>4*4/2 |
  <f aes>\breve*7/16 <ees bes>1*5/8 <bes, bes>4*4/2 |
  <c g>\breve*7/16 <bes, bes>1*4/8 <ees bes>4*4/2 |
  <c c'>\breve*3/16 <f c'>1*4/8 <bes d'>4*6/2 |
  <ees ees'>\breve*4/16 <ees bes>1*4/8 <g bes>4*4/2 |
  <f aes>\breve*3/16 <ees bes>1*5/8 <bes, bes>4*4/2 |
  <c g>\breve*3/16 <bes, bes>1*5/8 <ees bes>4*4/2 |
  <c c'>\breve*7/16 <f c'>1*4/8 <bes d'>4*6/2 |
}

accords = {
  \ch "Mi♭" 4 \ch "Si♭" 8 \ch "Mi♭" 4 \ch "Si♭" 8 \ch "Mi♭" 2. \ch "La♭" 4. \ch "Fam" 4 \ch "Si♭" 8 \ch "Mi♭" 2.
  \ch "Mi♭" 8*6
  s8*4
  s8*4
  \ch "Fam" 8*7
  \ch "Mi♭" 8*5
  \ch "Si♭" 8*4
  \ch "Dom" 8*8
  \ch "Si♭" 8*4
  \ch "Mi♭" 8*4
  \ch "Dom" 8*7
  \ch "Fam" 8*5
  \ch "Si♭" 8*6
  \ch "Mi♭" 8*7
  s8*4
  s8*4
  \ch "Fam" 8*7
  \ch "Mi♭" 8*5
  \ch "Si♭" 8*4
  \ch "Dom" 8*7
  \ch "Si♭" 8*4
  \ch "Mi♭" 8*4
  \ch "Dom" 8*3
  \ch "Fam" 8*4
  \ch "Si♭" 8*6
  \ch "Mi♭" 8*4
  s8*4
  s8*4
  \ch "Fam" 8*3
  \ch "Mi♭" 8*5
  \ch "Si♭" 8*4
  \ch "Dom" 8*3
  \ch "Si♭" 8*5
  \ch "Mi♭" 8*4
  \ch "Dom" 8*7
  \ch "Fam" 8*4
  \ch "Si♭" 8*6
}

refrain = \lyricmode { Ton a -- mour, Sei -- gneur, sans fin je le chan -- "te !" }
strophes = \lyricmode {
  \set stanza = "1."
  L’a -- mour du Sei -- gneur, sans fin je le "chante ;"
  ta fi -- dé -- li -- té, je l’an -- non -- ce d’â -- ge~en âge.
  \set stanza = "1."
  Je le "dis :" C’est un a -- mour bâ -- ti pour tou -- "jours ;"
  ta fi -- dé -- li -- té est plus sta -- ble que les cieux.
  \set stanza = "2."
  Heu -- reux le peu -- ple qui con -- naît l’o -- va -- "tion !"
  Sei -- gneur, il mar -- che~à la lu -- miè -- re de ta "face ;"
  \set stanza = "2."
  tout le jour, à ton nom il dan -- se de joie,
  fier de ton jus -- te pou -- voir.
  \set stanza = "3."
  Tu es no -- tre for -- ce~é -- cla -- "tante ;"
  ta grâ -- ce~ac -- croît no -- tre vi -- gueur.
  \set stanza = "3."
  Oui, no -- tre roi est au Sei -- "gneur ;"
  no -- tre bou -- cli -- er, au Dieu saint d’Is -- ra -- ël.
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
