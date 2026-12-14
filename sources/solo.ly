\version "2.24.4"
\include "chorale.ily"
#(set-global-staff-size 18)

\header {
  title = "Solo Dios basta !"
  subtitle = "Dieu seul suffit — À la gloire du Dieu d’Amour"
  poet = "Texte : d’après une prière de sainte Thérèse d’Avila"
  composer = "Musique : J.-B. du Jonchay"
  copyright = "© J.-B. du Jonchay — Tous droits réservés · Chorale Scouts de Lyon"
}

global = {
  \key e \minor
  \time 12/8
  \tempo "Tout doux, intérieur" 4. = 52
  s1.*2 \break
  s1.*2 \bar ".|:"
  \sectionLabel "Dieu seul suffit" s1.*2 \bar ":|."
}

sopMus = \fixed c' {
  b4.\mp\< c'8 b g a4.\! e4\pp fis8 | g4.( a4 b8) fis2. |
  \slurDashed b4\mp( b8) \slurSolid c'8\< b g a4.\! e4\pp fis8 | g4.( fis8 e d) e2. |
  g2.->\mf g2.-> | fis2.-> e2.-> |
}

altoMus = \fixed c' {
  e2.\mp e2.\pp | e2. d2. |
  e2.\mp e2.\pp | e4. d4. e2. |
  e2.\mf d2. | d2. b,2. |
}

tenMus = \fixed c {
  b2.\mp cis'2.\pp | c'2. b2. |
  b2.\mp cis'2.\pp | c'4. b4. b2. |
  c'2.\mf b2. | a2. g2. |
}

basMus = \fixed c {
  e2.\mp a,2.\pp | c2. b,2. |
  e2.\mp a,2.\pp | c4. b,4. e2. |
  c2.\mf g,2. | d2. e2. |
}

accords = {
  \ch "Mim" 2. \ch "La" 2. | \ch "Do" 2. \ch "Sim" 2. |
  \ch "Mim" 2. \ch "La" 2. | \ch "Do" 4. \ch "Sim" 4. \ch "Mim" 2. |
  \ch "Do" 2. \ch "Sol" 2. | \ch "Ré" 2. \ch "Mim" 2. |
}

sing = { \set ignoreMelismata = ##t }
unsing = { \unset ignoreMelismata }

% « Ô mon âme » et « Dieu seul suffit » sont communs aux trois couplets (ligne du milieu, comme sur l’original)
sopLyrA = \lyricmode {
  \set stanza = "1." Que rien ne te trouble, _ _ _ _
  \set stanza = "1." \sing Que rien ne \unsing t’é -- pou -- vante,
}
sopLyrB = \lyricmode {
  \set stanza = "2." Dieu ne chan -- ge pas,
  \unset stanza Ô mon â -- me;
  \set stanza = "2." \sing la pa -- tience \unsing ob -- tient tout,
  \unset stanza Ô mon â -- me.
  Dieu seul su -- ffit.
}
sopLyrC = \lyricmode {
  \set stanza = "3." Qui pos -- sè -- de Dieu, _ _ _ _
  \set stanza = "3." Ne __ man -- que de rien,
}

vocalise = \lyricmode { O __ _ _ _ _ _ _ _ _ _ _ _ _ }

\score {
  <<
    \new ChordNames \accords
    \new ChoirStaff <<
      \new Staff \with { instrumentName = "Soprano" shortInstrumentName = "S" } <<
        \global
        \new Voice = "sop" \with \voiceAttrs "S" { \sopMus }
      >>
      \new Lyrics \lyricsto "sop" \sopLyrA
      \new Lyrics \with \italicVerse \lyricsto "sop" \sopLyrB
      \new Lyrics \lyricsto "sop" \sopLyrC
      \new Staff \with { instrumentName = "Alto" shortInstrumentName = "A" } <<
        \global
        \new Voice = "alto" \with \voiceAttrs "A" { \altoMus }
      >>
      \new Lyrics \lyricsto "alto" \vocalise
      \new Staff \with { instrumentName = "Ténor" shortInstrumentName = "T" } <<
        \global \clef "treble_8"
        \new Voice = "ten" \with \voiceAttrs "T" { \tenMus }
      >>
      \new Lyrics \lyricsto "ten" \vocalise
      \new Staff \with { instrumentName = "Basse" shortInstrumentName = "B" } <<
        \global \clef bass
        \new Voice = "bas" \with \voiceAttrs "B" { \basMus }
      >>
      \new Lyrics \lyricsto "bas" \vocalise
    >>
  >>
  \layout {
    \chorusLayout
    indent = 16\mm
    short-indent = 7\mm
    \context { \Lyrics \override LyricText.font-size = #0 }
  }
}
