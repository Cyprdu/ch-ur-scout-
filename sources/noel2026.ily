% Partitions de la messe de Noël 2026 (page cachée noel2026) : pied de page sans mention de la chorale
\paper {
  oddFooterMarkup = \markup \if \on-last-page \fill-line { \fontsize #-3 \italic \fromproperty #'header:copyright }
  evenFooterMarkup = \oddFooterMarkup
}
