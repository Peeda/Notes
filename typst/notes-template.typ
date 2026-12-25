// Standalone notes template in the style of the vault's PDF build
// (_build/template.typ): New Computer Modern, the same page and spacing,
// headings that step down by level, and an amsart-like title block.
// Headings are unnumbered; results are numbered through the whole document.
//
//   #import "notes-template.typ": *
//   #show: notes.with(
//     title: [High-Dimensional Probability],
//     kicker: [Notes on],              // italic line above the title, or none
//     by: [by Roman Vershynin],        // small-caps line under the title
//     author: [Name], date: [Fall 2026],
//   )
//
//   #definition(title: [Gaussians])[...] <gaussian>   // title is optional
//   #proof[...]                                       // @gaussian refers back

#import "@preview/ctheorems:1.1.3": thmplain, thmproof, thmrules

// Theorem environments in the style of the vault's PDFs (_build/envs.typ;
// copied, since `typst compile` can't import from outside this folder): the
// label in a pale box in its kind's hue, then "(Title)." and the statement,
// italic for theorems, propositions and lemmas. One counter for all of them.
#let result(name, accent, italic: false) = {
  let env = thmplain("theorem", name, base: none,
    inset: 0em, padding: (top: 0.8em, bottom: 0.8em),
    titlefmt: x => box(fill: accent.lighten(87%), radius: 1.5pt,
      inset: (x: 0.3em), outset: (y: 0.22em),
      text(fill: accent.darken(10%), strong(x))),
    namefmt: x => [(#x).],
    separator: h(0.55em),
    bodyfmt: if italic { emph } else { x => x })
  (title: none, body) => if title == none { env(body) } else { env(title, body) }
}
#let theorem = result("Theorem", rgb("#2f4f80"), italic: true)
#let proposition = result("Proposition", rgb("#2f4f80"), italic: true)
#let lemma = result("Lemma", rgb("#5a4a85"), italic: true)
#let definition = result("Definition", rgb("#2e6b5e"))
#let proof = thmproof("proof", "Proof", inset: 0em,
  padding: (top: 0.3em, bottom: 0.8em), separator: [.#h(0.5em)])

// centered: italic kicker, bold capitals, small caps, then an italic line
#let title-block(kicker: none, title, by: none, line: none) = align(center, {
  set par(first-line-indent: 0em)
  if kicker != none { emph(kicker); linebreak(); v(0.2em) }
  block(text(size: 13pt, weight: "bold", hyphenate: false, upper(title)))
  if by != none { v(0.3em); smallcaps(by) }
  if line != none { v(0.4em); emph(line) }
})

#let notes(
  title: none,
  kicker: none,
  by: none,
  author: none,
  date: none,
  doc,
) = {
  show: thmrules.with(qed-symbol: math.equation(sym.square.stroked))
  show ref: set text(fill: rgb("#2f4f80"))
  set document(title: title) if title != none
  set page(paper: "us-letter", margin: 1in, numbering: "1",
    // the italic title at the top of every page after the first
    header: context {
      if counter(page).get().first() > 1 and title != none {
        set text(size: 9pt, fill: luma(110))
        emph(title)
      }
    })
  set text(size: 11pt, font: "New Computer Modern")
  set par(justify: true, first-line-indent: 1.2em, leading: 0.75em, spacing: 1.35em)
  // LaTeX's itemize markers (New Computer Modern has no ‣)
  set list(marker: ([•], [–], [∗]), spacing: 0.85em)
  set enum(spacing: 0.85em)

  // headings step down by level: bold 14pt, 12.5pt, 11pt, then italic
  show heading: set text(size: 11pt)
  show heading.where(level: 1): set text(size: 14pt)
  show heading.where(level: 1): set block(above: 2em, below: 1.1em)
  show heading.where(level: 2): set text(size: 12.5pt)
  show heading.where(level: 2): set block(above: 1.8em, below: 0.9em)
  show heading.where(level: 3): set block(above: 1.5em, below: 0.8em)
  show heading.where(level: 4): set text(weight: "regular", style: "italic")

  if title != none {
    let parts = (author, date).filter(x => x != none)
    title-block(kicker: kicker, title, by: by,
      line: if parts.len() > 0 { parts.join[ · ] })
    v(2em)
  }

  doc
}
