// Adapted from ori 0.2.5 by OrangeX4 (MIT, see LICENSE-ori).
#import "@preview/theorion:0.6.0": cosmos
#import cosmos.fancy: corollary, definition, theorem

#let notes(
  title: "",
  author: "",
  semester: "",
  date: datetime.today(),
  cjk: "Songti SC",
  body,
) = {
  let latin = (name: "IBM Plex Serif", covers: "latin-in-cjk")
  let ink = rgb("#224e70")
  set document(title: title, author: author, date: date)
  set page(paper: "a4")
  set text(font: (latin, cjk), lang: "zh", region: "cn", size: 11pt)

  // 封面和目录不参与正文页码。
  align(center + top)[
    #v(20%)
    #text(22pt, weight: 500)[#title]
    #v(2em, weak: true)
    #author
  ]
  place(bottom + center, text(
    13pt,
    date.display("[year]年[month padding:none]月[day padding:none]日"),
  ))
  pagebreak()
  set text(size: 12pt)
  set heading(numbering: "1.1")
  {
    show heading: align.with(center)
    show heading: set block(below: 1.3em)
    set outline.entry(fill: repeat[ #text(fill: luma(65%))[.] ])
    show outline.entry.where(level: 1): set text(weight: "bold", fill: ink)
    show outline.entry.where(level: 1): set block(above: 1.8em)
    show outline.entry: set block(spacing: 1.2em)
    outline(depth: 2, indent: 2em)
  }
  pagebreak()
  counter(page).update(1)
  set page(
    margin: (x: 73pt, y: 57pt),
    numbering: "1",
    header: {
      set text(size: 10pt, fill: luma(30%))
      counter(footnote).update(0)
      grid(
        columns: (1fr, auto),
        semester, title,
      )
      v(0.4em)
      line(length: 100%, stroke: 0.5pt + luma(60%))
    },
  )
  set par(justify: true, leading: 0.78em, spacing: 1.15em)
  set list(indent: 6pt)
  set enum(indent: 6pt)
  set bibliography(style: "ieee")
  show emph: set text(font: (latin, "AR PL UKai"))
  show link: it => if type(it.dest) == str { text(fill: ink, it) } else { it }
  show figure.where(kind: table): set figure.caption(position: top)
  show heading: set block(above: 1.1em, below: 0.7em)
  show heading.where(level: 1): set text(size: 18pt)
  show heading.where(level: 2): set text(size: 15pt)
  show heading.where(level: 3): set text(size: 13pt)
  show figure.caption: set text(size: 10.5pt)
  show footnote.entry: set text(size: 9.5pt)

  set math.equation(numbering: "(1)")
  show math.equation: it => {
    set text(font: "New Computer Modern Math")
    show regex("\p{script=Han}"): set text(font: cjk)
    it
  }
  show footnote: set super(
    typographic: false,
    size: 0.7em,
    baseline: -0.45em,
  )

  show footnote.entry: entry => {
    let location = entry.note.location()
    box(
      align(right, super(
        typographic: false,
        size: 0.7em,
        baseline: -0.45em,
        counter(footnote).display(at: location, "1"),
      )),
    )
    h(0.2em)
    entry.note.body
  }

  // Typst 将 Maple Mono NF CN 的家族名识别为 Maple Mono NF。
  show raw.where(block: true): it => block(
    width: 100%,
    fill: luma(96%),
    inset: 0.7em,
    {
      set par(justify: false, leading: 0.55em)
      it
    },
  )
  show raw.where(block: false): it => box(fill: luma(96%), inset: (x: 2pt), it)
  show raw: set text(
    font: ((name: "JetBrains Mono", covers: "latin-in-cjk"), "Maple Mono NF"),
    size: 0.95em,
  )

  show quote: it => block(
    width: 100%,
    inset: (left: 12pt, y: 5pt),
    stroke: (left: 2pt + luma(70%)),
    text(fill: luma(35%))[#it.body],
  )

  // 定义与定理沿用 Theorion 的分节计数与交叉引用。
  show: cosmos.fancy.show-theorion
  cosmos.fancy.set-primary-border-color(rgb("#226354"))
  cosmos.fancy.set-primary-body-color(rgb("#f3f8f6"))
  cosmos.fancy.set-secondary-border-color(ink)
  cosmos.fancy.set-secondary-body-color(rgb("#f3f7fa"))
  cosmos.fancy.set-primary-symbol(none)
  cosmos.fancy.set-secondary-symbol(none)
  body
}
