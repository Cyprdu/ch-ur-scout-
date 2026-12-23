\version "2.24.4"
\include "chorale.ily"
\include "noel2026.ily"
#(set-global-staff-size 18)

\header {
  title = "C’est par ta grâce"
  category = "MÉDITATION ET CONFIANCE"
  number = "N° 18-06"
  poet = "Paroles et musique : Chants de l’Emmanuel (L. Pavageau)"
  copyright = "© 2010, Éditions de l’Emmanuel, 89 boulevard Auguste-Blanqui, 75013 Paris"
}

global = {
  \key g \major
  \time 4/4
  \tempo 2 = 64
  \sectionLabel "COUPLETS"
  s1*4 \break s1*4 \break s1*4 \break s1*4 \bar "||" \break
  \sectionLabel "REFRAIN"
  s1*4 \break s1*4 \break s1*4 \break s1*4 \bar "|."
}

cplMus = {
  g'4 g' fis' e'8 fis'~ | fis' d'~ d'2 d'4 | e'4 d' c' d'8 d'~ | d'1 |
  e'4 e' d' c'8 b~ | b d'~ d'2 d'4 | e'4 e' d' e'8 fis'~ | fis'1 |
  g'4 g' fis' e'8 fis'~ | fis' d'~ d'2 d'4 | e'4 d' c' d'8 d'~ | d'1 |
  e'4 g' g' fis'8 g'~ | g' d'~ d'2 d'4 | e'4 d' d' g'8 a'~ | a'1 |
}
soloMus = {
  s1*16
  g'4. a'8~ a'4 b' | fis'2. fis'8 fis' | g'4 fis' e' d' | d' g'8 g'~ g'2 |
  g'4. a'8~ a'4 b' | b'2. b'8 b' | c''4 b' a' g'8 a'~ | a'1 |
  g'4. a'8~ a'4 b' | fis'2. r8 fis' | g'4 fis' e' d' | d' g'8 g'~ g'2 |
  e'4 fis' g' a' | c'' b'8 b'~ b'4 r8 g' | a'4 g'8 g'~ g'4 fis' | g'1 |
}
sopMus = {
  s1*16
  R1 | b'4. c'' d''4 | d''2 c''4. c''8 | c''4 b' b' a' |
  a'4 b'8 b'~ b'2 | b'4. b' a'4 | a'4( g') a'4. g'8 | g'4 fis' g' a' |
  b'1 | b'4. c'' d''4 | d''2 c''4. c''8 | c''4 b'8 b'~ b'2 |
  e'4 fis' g' a' | c'' b'8 b'~ b'4 r8 g' | a'4 g'8 g'~ g'4 fis' | g'1 |
}
altoMus = {
  s1*16
  s1 | fis'4. fis' a'4 | g'2 g'4. g'8 | g'4 g' g' g' |
  g'4 g'8 g'~ g'2 | fis'4. fis' d'4 | e'2 e'4. e'8 | e'4 d' e' fis' |
  g'1 | fis'4. fis' a'4 | g'2 g'4. g'8 | g'4 g'8 g'~ g'2 |
  e'4 e' e' e' | a' g'8 g'~ g'4 s8 d' | e'4 e'8 e'~ e'4 d' | d'1 |
}
tenMus = {
  s1*16
  R1 | d'4. d' d'4 | e'2 e'4. e'8 | d'4 d' d' d' |
  e'4 e'8 e'~ e'2 | d'4. d' d'4 | c'4( b) c'4. a8 | a4 a a a |
  g1 | d'4. d' d'4 | e'2 e'4. e'8 | d'4 d'8 d'~ d'2 |
  c'4 a b c' | d' d'8 d'~ d'4 r8 d' | c'4 c'8 c'~ c'4 c' | c'2( b) |
}
basMus = {
  s1*16
  s1 | b,4. b, b,4 | c2 c4. c8 | g4 g fis fis |
  e4 e8 e~ e2 | b,4. b, b,4 | a,2 a,4. a,8 | d4 d d d |
  g1 | b,4. b, b,4 | c2 c4. c8 | g4 g8 g~ g2 |
  a4 a a a | g g8 g~ g4 s8 b, | c4 c8 d~ d4 d | g1 |
}

accords = {
  \ch "Mim" 2. \ch "Sim" 4 s1 \ch "Do" 1 \ch "Sol4 – 3" 1
  \ch "Lam" 2. \ch "Sol/Si" 4 s1 \ch "Do" 2. \ch "Ré" 4 s1
  \ch "Mim" 2. \ch "Sim" 4 s1 \ch "Do" 1 \ch "Sol4 – 3" 1
  \ch "Lam" 2. \ch "Sol/Si" 4 s1 \ch "Do" 2. \ch "Ré" 4 s1
  \ch "Sol" 1 \ch "Sim" 1 \ch "Do" 1 \ch "Sol" 2 \ch "Sol/Fa♯" 2
  \ch "Mim" 1 \ch "Sim" 1 \ch "Lam" 1 \ch "Ré4 – 3" 1
  \ch "Sol" 1 \ch "Sim" 1 \ch "Do" 1 \ch "Sol" 1
  \ch "Lam" 1 \ch "Sol" 1 \ch "Do" 4. \ch "Ré4 – 3" 4. s4 \ch "Sol" 1
}

coupletA = \lyricmode {
  \set stanza = "1."
  Tout mon ê -- tre cher -- che, __ d’où vien -- dra le se -- "cours ?" __
  \set stanza = "1."
  Mon se -- cours est en Dieu, __ qui a cré -- é les cieux. __
  \set stanza = "1."
  De tou -- te dé -- tres -- se, __ il vient me li -- bé -- rer, __
  \set stanza = "1."
  Lui le Dieu fi -- dè -- le __ de toute é -- ter -- ni -- té. __
}
coupletB = \lyricmode {
  \set stanza = "2."
  Tu con -- nais mes crain -- tes, __ tu con -- nais mes pen -- sées. __
  \set stanza = "2."
  A -- vant que je nais -- se __ tu m’a -- vais ap -- pe -- lé __
  \set stanza = "2."
  Tou -- jours tu par -- don -- nes, __ d’un a -- mour in -- fi -- ni. __
  \set stanza = "2."
  Ta mi -- sé -- ri -- cor -- de __ est un che -- min de vie. __
}
refrainSolo = \lyricmode {
  C’est par ta grâ -- ce, que je peux m’ap -- pro -- cher de toi,
  C’est par ta grâ -- ce, que je suis ra -- che -- té.
  Tu fais de moi, u -- ne nou -- vel -- le cré -- a -- tion,
  de la mort tu m’as sau -- vé par ta ré -- sur -- rec -- tion.
}
refrainChoeur = \lyricmode {
  C’est par ta grâ -- ce, que je peux m’ap -- pro -- cher de toi,
  c’est par ta grâ -- ce que je suis ra -- che -- té.
  Tu fais de moi u -- ne cré -- a -- tion,
  de la mort tu m’as sau -- vé par ta ré -- sur -- rec -- tion.
}

\score {
  <<
    \new ChordNames \accords
    \new Staff <<
      \global
      \new Voice = "cpl" \with \voiceAttrs "Cpl" { \cplMus }
      \new Voice = "solo" \with \voiceAttrs "Solo" { \soloMus }
    >>
    \new Lyrics \lyricsto "cpl" \coupletA
    \new Lyrics \with \italicVerse \lyricsto "cpl" \coupletB
    \new Lyrics \lyricsto "solo" \refrainSolo
    \new ChoirStaff <<
      \new Staff \with { \RemoveAllEmptyStaves } <<
        \global
        \new Voice = "sop" \with \voiceAttrs "S" { \voiceOne \sopMus }
        \new Voice = "alto" \with \voiceAttrs "A" { \voiceTwo \altoMus }
      >>
      \new Lyrics \lyricsto "sop" \refrainChoeur
      \new Staff \with { \RemoveAllEmptyStaves } <<
        \global \clef bass
        \new Voice = "ten" \with \voiceAttrs "T" { \voiceOne \tenMus }
        \new Voice = "bas" \with \voiceAttrs "B" { \voiceTwo \basMus }
      >>
    >>
  >>
  \layout { \chorusLayout \context { \Score \override NonMusicalPaperColumn.line-break-permission = ##f } }
}
