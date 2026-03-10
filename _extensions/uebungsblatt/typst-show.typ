// Verbindet Quarto-Metadaten mit dem Übungsblatt-Template
#show: uebungsblatt.with(
$if(kurs)$
  kurs: [$kurs$],
$endif$
$if(kurs-kuerzel)$
  kurs-kuerzel: [$kurs-kuerzel$],
$endif$
$if(dozenten)$
  dozenten: [$dozenten$],
$endif$
$if(semester)$
  semester: [$semester$],
$endif$
$if(blatt-nr)$
  blatt-nr: $blatt-nr$,
$endif$
$if(topic)$
  topic: [$topic$],
$endif$
)
