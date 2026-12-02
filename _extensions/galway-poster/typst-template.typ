// =============================================================================
//  University of Galway poster template (Typst)
//  ---------------------------------------------------------------------------
//  Students normally do NOT need to edit this file. Everything you are likely
//  to change (title, authors, logo, columns, font size, colours) is set in the
//  YAML header at the top of your .qmd file.
// =============================================================================

// ---- University of Galway colour palette ------------------------------------
// Primary and secondary colours from the University of Galway brand guidelines.
#let galway = (
  maroon:     rgb("#a80050"),  // Galway Maroon (primary)
  deep:       rgb("#84003d"),  // Galway Deep Maroon (primary)
  magenta:    rgb("#e6007e"),  // Galway Magenta (primary)
  aqua:       rgb("#00b1ba"),
  ocean:      rgb("#0080a3"),
  green:      rgb("#00bf6f"),
  lime:       rgb("#c5e86c"),
  orange:     rgb("#f58e2f"),
  rose:       rgb("#e30044"),
  yellow:     rgb("#ffc72b"),
  orchid:     rgb("#c4299b"),
  lavender:   rgb("#e66eb2"),
  violet:     rgb("#753abd"),
  ash:        rgb("#5e514d"),
  stone:      rgb("#94795d"),
  sandstone:  rgb("#c4c0b7"),
)

// ---- Highlight box (used by ::: {.keybox} in the .qmd) ----------------------
#let keybox(title: none, colour: galway.magenta, body) = block(
  width: 100%,
  fill: colour.lighten(92%),
  stroke: (left: 0.35em + colour),
  inset: (x: 0.9em, y: 0.75em),
  radius: (right: 0.4em),
  breakable: false,
)[
  #if title != none {
    block(below: 0.6em, text(weight: "bold", fill: galway.deep, size: 1.1em)[#title])
  }
  #body
]

// ---- AI declaration (used by ::: {.ai-declaration} in the .qmd) -------------
// Small text, placed at the bottom-left of the poster by poster.lua.
#let aideclaration(title: [Declaration of generative AI use], width: 48%, body) = block(
  width: width,
  breakable: false,
)[
  #set text(size: 0.62em, fill: galway.ash)
  #set par(leading: 0.45em, spacing: 0.55em, justify: false)
  #set list(marker: [–], indent: 0.2em, body-indent: 0.4em, spacing: 0.35em)
  #line(length: 100%, stroke: 0.06em + galway.sandstone)
  #v(-0.3em)
  #text(weight: "bold", fill: galway.deep)[#title]

  #body
]

// ---- The poster layout ------------------------------------------------------
#let poster(
  title: none,
  subtitle: none,
  authors: (),
  logo: none,
  logo-width: 15cm,
  footer: none,
  contact: none,
  paper: "a1",
  flipped: false,
  margin: 2.5cm,
  font: "Inter",
  fontsize: 24pt,
  title-size: 2.6em,
  header-colour: galway.maroon,
  accent-colour: galway.magenta,
  heading-colour: galway.deep,
  doc,
) = {

  // -- Page ------------------------------------------------------------------
  let footer-height = 3 * fontsize
  set page(
    paper: paper,
    flipped: flipped,
    margin: (x: margin, top: margin, bottom: footer-height + 0.8 * margin),
    numbering: none,
    header: none,
    footer: none,
    // Full-width coloured footer band, drawn behind the page
    background: place(bottom, block(
      width: 100%, height: footer-height, fill: galway.deep,
      inset: (x: margin),
    )[
      #set text(font: font, fill: white, size: 0.8 * fontsize)
      #set align(horizon)
      #footer #h(1fr) #contact
    ]),
  )

  // -- Text and paragraphs ---------------------------------------------------
  set text(font: font, size: fontsize, lang: "en", region: "ie", fill: rgb("#1d1d1b"))
  set par(justify: false, leading: 0.6em, spacing: 0.9em)
  set list(indent: 0.4em, body-indent: 0.5em, marker: text(fill: accent-colour)[●])
  set enum(indent: 0.4em, body-indent: 0.5em)
  show link: set text(fill: galway.ocean)

  // Equations: slightly larger, coloured equation numbers
  show math.equation.where(block: true): set block(above: 0.9em, below: 0.9em)

  // -- Headings --------------------------------------------------------------
  // In the .qmd:  ## Section  -> coloured section heading with a gradient rule
  //               ### Sub-heading -> smaller coloured heading
  // (Quarto shifts levels by one for Typst, so ## arrives here as level 1.)
  show heading: set text(fill: heading-colour)
  show heading.where(level: 1): it => block(width: 100%, above: 1.2em, below: 0.7em, breakable: false)[
    #text(size: 1.45em, weight: "bold")[#it.body]
    #v(-0.45em)
    #box(width: 100%, height: 0.22em, fill: gradient.linear(accent-colour, header-colour, galway.deep))
  ]
  show heading.where(level: 2): it => block(above: 1em, below: 0.55em)[
    #text(size: 1.15em, weight: "bold", fill: header-colour)[#it.body]
  ]
  show heading.where(level: 3): it => block(above: 0.9em, below: 0.45em)[
    #text(size: 1em, weight: "bold", fill: galway.ash)[#it.body]
  ]

  // -- Figures, tables and captions -----------------------------------------
  show figure: set block(above: 1em, below: 1.1em)
  show figure.caption: it => {
    set text(size: 0.82em, fill: galway.ash)
    set par(justify: false)
    [#text(weight: "bold", fill: heading-colour)[#it.supplement #context it.counter.display(it.numbering)]#it.separator#it.body]
  }
  // Tables: light horizontal rules only (gt/gtsummary add their own header rules)
  set table(stroke: (x, y) => (bottom: 0.04em + galway.sandstone), inset: (x: 0.45em, y: 0.3em))

  // -- Footnotes -------------------------------------------------------------
  set footnote.entry(separator: line(length: 20%, stroke: 0.08em + galway.sandstone), gap: 0.4em)
  show footnote.entry: set text(size: 0.72em, fill: galway.ash)

  // -- Header band -----------------------------------------------------------
  // Collect unique affiliations and number them
  let affs = ()
  for a in authors {
    if a.at("affiliation", default: none) != none and a.affiliation != [] and not affs.contains(a.affiliation) {
      affs.push(a.affiliation)
    }
  }
  let multi = affs.len() > 1

  block(
    width: 100%,
    fill: header-colour,
    outset: (x: margin, top: margin),
    inset: (top: 0.2em, bottom: 1.2em),
    below: 0pt,
  )[
    #set text(fill: white)
    #grid(
      columns: if logo != none { (1fr, auto) } else { (1fr,) },
      column-gutter: 2cm,
      align: (left + horizon, right + horizon),
      [
        #if title != none {
          block(below: 0.95em, {
            set par(leading: 0.3em)
            text(size: title-size, weight: "bold")[#title]
          })
        }
        #if subtitle != none {
          block(below: 0.9em, text(size: 1.45em, weight: "regular")[#subtitle])
        }
        #if authors.len() > 0 {
          text(size: 1.15em, weight: "semibold")[
            #authors.map(a => {
              let idx = affs.position(x => x == a.at("affiliation", default: none))
              [#a.name#if multi and idx != none { super[#(idx + 1)] }]
            }).join(", ")
          ]
        }
        #if affs.len() > 0 {
          block(above: 0.45em, text(size: 0.9em)[
            #affs.enumerate().map(((i, x)) => [#if multi { super[#(i + 1)] }#x]).join(linebreak())
          ])
        }
      ],
      ..if logo != none {(
        box(fill: white, inset: 0.6cm, radius: 0.4cm)[#image(logo, width: logo-width)],
      )},
    )
  ]
  // Thin magenta accent stripe under the header
  block(width: 100%, height: 0.35em, fill: accent-colour, outset: (x: margin), above: 0pt, below: 1.6em)

  doc
}
