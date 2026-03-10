// ── Helper functions (usable via ```{=typst} blocks) ────────────────────────

/// Mehrspaltige Teilaufgaben-Anzeige
/// cols: Anzahl Spalten (Standard 3)
/// breakable: Seitenumbruch innerhalb des Grids erlauben (Standard: true)
/// content: Array von Inhalten
#let teilaufgaben(cols: 3, gutter: 2em, breakable: true, ..content) = {
  block(
    breakable: breakable,
    width: 100%,
    grid(
      columns: range(cols).map(_ => 1fr),
      column-gutter: gutter,
      row-gutter: 1.2em,
      align: left + top,
      ..content,
    ),
  )
}

/// Gleichungssystem mit linker Klammer (Alternative zu cases)
#let lgs(..eqs) = {
  math.cases(..eqs)
}

// ── Main template ────────────────────────────────────────────────────────────

#let uebungsblatt(
  kurs: "Kursname",
  kurs-kuerzel: none,
  dozenten: "",
  semester: "",
  blatt-nr: 1,
  topic: none,
  doc,
) = {
  set page(
    paper: "a4",
    margin: (x: 2.5cm, top: 2cm, bottom: 2.5cm),
    numbering: "1",
    number-align: center,
    footer: context [
      #align(center)[
        #counter(page).display("1")
      ]
    ],
  )

  set text(font: "New Computer Modern", size: 11pt, lang: "de")
  set par(justify: true, leading: 0.65em)
  set math.equation(numbering: none)

  // ── Header ──────────────────────────────────────────────────────────────────
  grid(
    columns: (1fr, auto),
    align: (left + top, right + top),
    gutter: 1em,
    [
      #text(weight: "bold")[#kurs#if kurs-kuerzel != none [ (#kurs-kuerzel)]] \
      #dozenten \
      #semester
    ],
    // n|w FHNW logo (recreated)
    stack(
      dir: ltr,
      spacing: 5pt,
      box(
        fill: black,
        inset: (x: 5pt, y: 3pt),
        text(
          fill: white,
          weight: "bold",
          font: "New Computer Modern",
          size: 14pt,
        )[n#h(0pt)#text(weight: "regular")[|]#h(0pt)w],
      ),
      align(
        horizon,
        text(size: 7.5pt)[Fachhochschule\ Nordwestschweiz],
      ),
    ),
  )

  v(1.8em)

  // ── Title block ─────────────────────────────────────────────────────────────
  align(center)[
    #text(size: 22pt, weight: "bold")[Übungsblatt #blatt-nr]
    #if topic != none {
      [\ ]
      v(0.15em, weak: true)
      text(size: 13pt, weight: "bold")[#topic]
    }
  ]

  v(2.5em)

  // ── Heading styles ──────────────────────────────────────────────────────────
  set heading(numbering: none)

  // Level 1 → rarely used section
  show heading.where(level: 1): it => {
    v(1.5em, weak: true)
    text(size: 13pt, weight: "bold")[#it.body]
    v(0.4em, weak: true)
  }

  // Level 2 → Aufgabe heading: bold, body-size
  show heading.where(level: 2): it => {
    v(1.6em, weak: true)
    block(above: 0pt, below: 0.3em, text(size: 11pt, weight: "bold")[#it.body])
  }

  // Level 3 → sub-heading
  show heading.where(level: 3): it => {
    v(0.9em, weak: true)
    block(above: 0pt, below: 0.2em, text(size: 11pt, weight: "bold")[#it.body])
  }

  // ── Code blocks ─────────────────────────────────────────────────────────────
  show raw.where(block: true): it => {
    block(
      fill: luma(245),
      inset: (x: 10pt, y: 8pt),
      radius: 3pt,
      width: 100%,
      stroke: (left: 3pt + luma(180)),
      text(size: 9pt)[#it],
    )
  }

  doc
}
