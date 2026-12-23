\version "2.24.4"
\include "chorale.ily"
\include "noel2026.ily"
#(set-global-staff-size 18)

\header {
  title = "Venez, approchons-nous"
  category = "COMMUNION"
  poet = "Texte et musique : A. Dumont"
}

global = {
  \key g \major
  \time 6/8
  \tempo 4 = 116
  \sectionLabel "REFRAIN"
  \partial 8 s8 | s2.*3 \break s2.*3 \break s2.*2 \bar "||" \break
  \sectionLabel "COUPLETS"
  \partial 4. s4. | s2.*2 \break s2.*2 \break s2.*2 \break s2.*2 \bar "|."
}

sopMus = {
  b8 | e'8. b16 e' fis' g'8 fis' g' | a' g' a' b'4 a'16 b' | c''8 b' a' g' fis' e' |
  fis'4.~ fis'4 b8 | e' dis' e'16 fis' g'8 g' fis'16 g' | a'8 g' a' b' g' a'16 b' |
  c''8 b' a' g' a' b' | a'16 g' fis'8 g' e'4. |
  b'4\rest g'16 a' | b'8 b' b' d'' c'' b' | a' a' fis' b'4 b'16 a' |
  g'8 g' g' e' e' fis'16 g' | a'8 g' e' fis'4 g'16 a' |
  b'8 b' b' d'' d'' c''16 b' | a'8 a' fis' b'4 b'16 a' |
  g'8 g' g' e'4 fis'16 g' | a'8 a' fis' b'4. |
}
altoMus = {
  b8 | b8. b16 b b e'8 d' e' | fis' e' fis' g'4 fis'16 g' | e'8 g' fis' e' b e' |
  e'8( b cis' dis'4) b8 | b b b16 b e'8 e' d'!16 e' | fis'8 e' fis' g' g' fis'16 g' |
  e'8 g' fis' e' fis' g' | e'16 e' e'8 dis' b4. |
  s4 b16 c' | d'!8 d' d' g' g' g' | cis' dis' e' dis'4 g'16 fis' |
  fis'8 e' e' e' e' e'16 e' | e'8 e' cis' dis'4 b16 c'! |
  d'!8 d' d' g' g' g'16 g' | cis'8 dis' e' dis'4 g'16 fis' |
  fis'8 e' e' e'4 e'16 e' | e'8 cis' e' dis'4. |
}
tenMus = {
  b8 | g8. fis16 g a c'8 c' c' | a a d' d'4 c'16 b | a8 b c' b a g |
  fis8( a g fis4) a8 | g fis g16 a c'8 c' c'16 c' | a8 a d' d' b c'16 b |
  a8 b c' b b e'16( d') | cis' b a8 b g4. |
  d4\rest g16 g | g8 g g g a b | fis fis fis fis4 b16 b |
  b8 b d' d' c' c'16 b | a8 b g fis4 g16 g |
  g8 g g g g a16 b | fis8 fis fis fis4 b16 b |
  b8 b d' d'( c') c'16 b | a8 a a fis4. |
}
basMus = {
  b,8 | e8. e16 e e c8 c c | d d d g,4 g,16 g, | a,8 a, a, e e e |
  b,4.~ b,4 b,8 | e e e16 d! c8 c c16 c | d8 d d g, g, g,16 g, |
  a,8 a, a, e e e | a,16 a, b,8 b, e4. |
  s4 g,16 g, | g,8 g, g, b, a, g, | fis, fis, cis b,4 b,16 b, |
  e8 e e c! c c16 c | fis8 g e b,4 g,16 g, |
  g,8 g, g, b, b, a,16 g, | fis,8 fis, cis b,4 b,16 b, |
  e8 e e c!4 c16 c | fis8 fis e b,4. |
}

accords = {
  s8 \ch "Mim" 4. \ch "Do" 4. \ch "Ré" 4. \ch "Sol" 4. \ch "Lam" 4. \ch "Mim" 4.
  \ch "Si4 – 3" 2. \ch "Mim" 4. \ch "Do" 4. \ch "Ré" 4. \ch "Sol" 4.
  \ch "Lam" 4. \ch "Mim" 4. \ch "La" 8 \ch "Si4 – 3" 4 \ch "Mim" 4.
  s4. \ch "Sol" 2. \ch "Fa♯m" 4. \ch "Si" 4.
  \ch "Mim" 4. \ch "Do" 4. \ch "La" 4. \ch "Si" 4.
  \ch "Sol" 2. \ch "Fa♯m" 4. \ch "Si" 4.
  \ch "Mim" 4. \ch "Do" 4. \ch "La" 4. \ch "Si" 4.
}

refrain = \lyricmode {
  Ve -- "nez !" Ap -- pro -- chons -- nous de la Ta -- ble du Christ, Il nous
  li -- vre son corps et son sang, __ Il se fait nour -- ri -- tu -- re, Pain de
  Vie é -- ter -- nel -- le, nous fait boire à la cou -- pe des No -- ces de l’A -- "gneau !"
}
coupletA = \lyricmode {
  \refrain
  \set stanza = "1."
  La Sa -- ges -- se de Dieu a pré -- pa -- ré son vin, elle a
  dres -- sé la ta -- ble, elle in -- vi -- te les "saints :" "« Ve" -- nez
  boire à la cou -- "pe !" Ve -- nez man -- ger le "pain !" Soy -- ez
  la joie de Dieu, ac -- cou -- rez au fes -- "tin ! »"
}
coupletB = \lyricmode {
  \repeat unfold 48 \skip 1
  \set stanza = "2."
  Par le pain et le vin re -- çus en com -- mu -- nion, voi -- ci
  le sa -- cri -- fi -- ce qui nous rend à la Vie. Le sang
  de l’Al -- li -- an -- ce jail -- lit du cœur de Dieu, quand le
  Ver -- be fait chair s’offre à nous sur la Croix.
}
coupletC = \lyricmode {
  \repeat unfold 48 \skip 1
  \set stanza = "3."
  Dieu est no -- tre ber -- ger, nous ne man -- quons de rien, sur des
  prés d’her -- be fraî -- che, Il nous fait re -- po -- ser. Il res --
  tau -- re notre â -- me, Il nous gar -- de du mal, quand Il
  dres -- se pour nous la Ta -- ble du Sa -- lut.
}

\score {
  <<
    \new ChordNames \accords
    \new ChoirStaff <<
      \new Staff <<
        \global
        \new Voice = "sop" \with \voiceAttrs "S" { \voiceOne \sopMus }
        \new Voice = "alto" \with \voiceAttrs "A" { \voiceTwo \altoMus }
      >>
      \new Lyrics \lyricsto "sop" \coupletA
      \new Lyrics \with \italicVerse \lyricsto "sop" \coupletB
      \new Lyrics \lyricsto "sop" \coupletC
      \new Staff <<
        \global \clef bass
        \new Voice = "ten" \with \voiceAttrs "T" { \voiceOne \tenMus }
        \new Voice = "bas" \with \voiceAttrs "B" { \voiceTwo \basMus }
      >>
    >>
  >>
  \layout { \chorusLayout \context { \Score \override NonMusicalPaperColumn.line-break-permission = ##f } }
}

strophe = #(define-scheme-function (n a b c d) (string? string? string? string? string?)
  #{ \markup \fontsize #-0.5 \line { \bold #n \column { \line { #a } \line { #b } \line { #c } \line { #d } \vspace #0.6 } } #})

\markup \fill-line {
  \column {
    \strophe "4." "Au cours des premiers temps, lorsque le juste, Abel," "Offrit le sacrifice, signe du don parfait," "Par la main de son frère, son sang fut répandu," "Comme un cri d’innocent préfigurant Jésus."
    \strophe "6." "Dieu entendit la voix de son peuple en douleur" "Il envoya Moïse libérer ses enfants." "Ils mangèrent la Pâque, le bâton à la main," "Et la manne au désert comme un pain quotidien."
    \strophe "8." "Réjouis-toi, Sion ! Chante Jérusalem." "Reçois le sacrifice qui te donne la paix !" "Dieu te comble de grâce, Il vient te visiter" "Afin de rassembler tes enfants dispersés."
  }
  \column {
    \strophe "5." "Lorsque Melchisedeq accueillit Abraham," "Lui le roi et grand-prêtre, adorant le Très-Haut," "Annonça l’Alliance par le pain et le vin :" "Il bénit Abraham et fut signe du Christ."
    \strophe "7." "Restant le seul témoin au cœur brûlant pour Dieu," "Élie fut le prophète de feu et de douceur." "C’est grâce au pain des anges qu’il put gravir l’Horeb" "Et découvrir son Dieu dans un souffle d’amour."
    \strophe "9." "Rayonne et resplendis, Église du Seigneur," "Car Il est ta Lumière, Dieu L’a ressuscité !" "Que tout genou fléchisse au nom de Jésus Christ !" "Il nous rend à la Vie par son Eucharistie !"
  }
}
