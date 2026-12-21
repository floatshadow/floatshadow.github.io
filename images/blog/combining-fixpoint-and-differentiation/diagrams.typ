// Compile all commutative diagrams in one shot:
//   typst compile images/blog/combining-fixpoint-and-differentiation/diagrams.typ images/blog/combining-fixpoint-and-differentiation/diagram-{p}.svg
//
// Page 1: Tangent bundle functor T(f) pairing universal property & chain rule functoriality
// Page 2: Differential-fixpoint rule and tangent-fixpoint rule commuting paths

#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

#set page(width: auto, height: auto, margin: 14pt, fill: white)
#set text(font: ("New Computer Modern", "Libertinus Serif", "Noto Serif CJK SC"), size: 10.5pt, fill: rgb("#1f2937"))

#let ink     = rgb("#1f2937")
#let muted   = rgb("#4b5563")
#let cblue   = rgb("#1d4ed8")
#let cteal   = rgb("#0f766e")
#let DD      = $bold(upright(D))$
#let TT      = $bold(upright(T))$
#let TA      = $bold(upright(T))A$
#let TX      = $bold(upright(T))X$
#let fix     = math.upright(math.bold("fix"))

// === Page 1: Tangent bundle functor T(f) & Functoriality ===
#grid(
  columns: 2,
  column-gutter: 42pt,
  align: center + bottom,
  [
    #diagram(
      spacing: (44pt, 32pt),
      node((1, 0), $A times A$),
      node((0, 0), $A$),
      node((0, 1), $B$),
      node((1, 1), $B times B$),
      node((2, 1), $B$),
      edge((1, 0), (0, 0), "->", label: $pi_1$, label-side: right),
      edge((0, 0), (0, 1), "->", label: $f$, label-side: right),
      edge((1, 0), (1, 1), "-->", stroke: cblue, label: text(fill: cblue)[$exists! thin TT(f)$], label-side: right),
      edge((1, 0), (2, 1), "->", label: $DD[f]$, label-side: left),
      edge((1, 1), (0, 1), "->", label: $pi_1$, label-side: left),
      edge((1, 1), (2, 1), "->", label: $pi_2$, label-side: right),
    )
    #v(10pt)
    #text(size: 9.5pt, fill: muted)[(a) 由泛性质定义 $TT(f) = chevron.l f compose pi_1, DD[f] chevron.r$]
  ],
  [
    #diagram(
      spacing: (42pt, 34pt),
      node((0, 0), $A times A$),
      node((1, 0), $B times B$),
      node((2, 0), $C times C$),
      node((2, 1), $C$),
      edge((0, 0), (1, 0), "->", stroke: cblue, label: text(fill: cblue)[$TT(f)$], label-side: left),
      edge((1, 0), (2, 0), "->", stroke: cblue, label: text(fill: cblue)[$TT(g)$], label-side: left),
      edge((0, 0), (2, 0), "->", bend: 30deg, stroke: cteal, label: text(fill: cteal)[$TT(g compose f)$], label-side: left),
      edge((2, 0), (2, 1), "->", label: $pi_2$, label-side: left),
      edge((1, 0), (2, 1), "->", label: $DD[g]$, label-side: left, label-pos: 0.45),
      edge((0, 0), (2, 1), "->", bend: -18deg, label: $DD[g compose f]$, label-side: right, label-pos: 0.52),
    )
    #v(10pt)
    #text(size: 9.5pt, fill: muted)[(b) 函子复合 $TT(g compose f) = TT(g) compose TT(f)$ 与链式法则]
  ],
)

#pagebreak()

// === Page 2: Differential-fixpoint rule & Tangent-fixpoint rule ===
#diagram(
  spacing: (40pt, 36pt),
  node((0, 0), [$f$ \ #text(size: 8.5pt, fill: muted)[$: A times X -> X$]]),
  node((1, 0), [$fix_A^X (f)$ \ #text(size: 8.5pt, fill: muted)[$: A -> X$]]),
  node((2, 0), [$TT(fix_A^X (f))$ \ #text(size: 8.5pt, fill: muted)[$: TA -> TX$]]),
  node((0, 1), [$TT(f)$ \ #text(size: 8.5pt, fill: muted)[$: TT(A times X) -> TX$]]),
  node((1, 1), [$TT(f) compose c$ \ #text(size: 8.5pt, fill: muted)[$: TA times TX -> TX$]]),
  node((2, 1), [$fix_(TA)^(TX)(TT(f) compose c)$ \ #text(size: 8.5pt, fill: muted)[$: TA -> TX$]]),
  node((3, 0.5), align(center)[
    $DD lr([fix_A^X (f)])$ \
    $= pi_2 compose fix_(TA)^(TX)(TT(f) compose c)$ \
    #text(size: 8.5pt, fill: muted)[$: TA -> X$ (differential-fixpoint rule)]
  ]),
  // Top route: fix then T
  edge((0, 0), (1, 0), "->", stroke: cblue, label: text(fill: cblue)[$fix_A^X$], label-side: left),
  edge((1, 0), (2, 0), "->", stroke: cblue, label: text(fill: cblue)[$TT$], label-side: left),
  // Bottom route: T, swap c, then fix
  edge((0, 0), (0, 1), "->", stroke: cteal, label: text(fill: cteal)[$TT$], label-side: right),
  edge((0, 1), (1, 1), "->", stroke: cteal, label: text(fill: cteal)[$(-) compose c$], label-side: right),
  edge((1, 1), (2, 1), "->", stroke: cteal, label: text(fill: cteal)[$fix_(TA)^(TX)$], label-side: right),
  // Equality between T(fix(f)) and fix(T(f) o c)
  edge((2, 0), (2, 1), "-", stroke: (paint: muted, dash: "dashed"), label: text(size: 8.5pt, fill: muted)[$=$ (tangent-fixpoint rule)], label-side: right),
  // Post-compose with pi_2
  edge((2, 0), (3, 0.5), "->", stroke: cblue, label: text(fill: cblue)[$pi_2 compose (-)$], label-side: left, label-pos: 0.50, label-sep: 4pt),
  edge((2, 1), (3, 0.5), "->", stroke: cteal, label: text(fill: cteal)[$pi_2 compose (-)$], label-side: right, label-pos: 0.50, label-sep: 4pt),
)
