// Compile all commutative diagrams in one shot:
//   typst compile images/blog/data-types-with-negation/diagrams.typ images/blog/data-types-with-negation/diagram-{p}.svg
//
// Page 1: Initial F-algebra & Final F-coalgebra
// Page 2: Initial F-algebra in Chu = (μF+, νF-)
// Page 3: Covariance of μ(F_/-) along information morphisms
// Page 4: Double category Chu 2-cells & companion obstruction

#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

#set page(width: auto, height: auto, margin: 14pt, fill: white)
#set text(size: 11pt, fill: rgb("#1f2937"))

#let blue = rgb("#1d4ed8")
#let red = rgb("#b91c1c")
#let gray = rgb("#4b5563")

// === Page 1: Initial F-algebra & Final F-coalgebra ===
#grid(
  columns: 2,
  column-gutter: 44pt,
  align: center + horizon,
  [
    #text(size: 9.5pt, fill: gray)[Initial $F$-algebra ($mu F$)]
    #v(6pt)
    #diagram(
      spacing: (38pt, 28pt),
      node((0,0), $F(mu F)$),
      node((1,0), $mu F$),
      node((0,1), $F(X)$),
      node((1,1), $X$),
      edge((0,0), (1,0), "->", label: $op("in")$, label-side: left),
      edge((0,0), (0,1), "-->", stroke: blue, label: text(fill: blue)[$F(h)$], label-side: right),
      edge((1,0), (1,1), "-->", stroke: blue, label: text(fill: blue)[$exists! h = op("fold")(alpha)$], label-side: left),
      edge((0,1), (1,1), "->", label: $alpha$, label-side: right),
    )
  ],
  [
    #text(size: 9.5pt, fill: gray)[Final $F$-coalgebra ($nu F$)]
    #v(6pt)
    #diagram(
      spacing: (38pt, 28pt),
      node((0,0), $X$),
      node((1,0), $F(X)$),
      node((0,1), $nu F$),
      node((1,1), $F(nu F)$),
      edge((0,0), (1,0), "->", label: $gamma$, label-side: left),
      edge((0,0), (0,1), "-->", stroke: red, label: text(fill: red)[$exists! k = op("unfold")(gamma)$], label-side: right),
      edge((1,0), (1,1), "-->", stroke: red, label: text(fill: red)[$F(k)$], label-side: left),
      edge((0,1), (1,1), "->", label: $op("out")$, label-side: right),
    )
  ],
)

#pagebreak()

// === Page 2: Initial F-algebra in Chu ===
#grid(
  columns: 2,
  column-gutter: 44pt,
  align: center + horizon,
  [
    #text(size: 9.5pt, fill: blue)[正向分量（$bold("Set")$ 中的 initial $F^+$-algebra）]
    #v(6pt)
    #diagram(
      spacing: (38pt, 28pt),
      node((0,0), $F^+(mu F^+)$),
      node((1,0), $mu F^+$),
      node((0,1), $F^+(X^+)$),
      node((1,1), $X^+$),
      edge((0,0), (1,0), "->", label: $op("in")^+$, label-side: left),
      edge((0,0), (0,1), "-->", stroke: blue, label: text(fill: blue)[$F^+(h^+)$], label-side: right),
      edge((1,0), (1,1), "-->", stroke: blue, label: text(fill: blue)[$exists! h^+$], label-side: left),
      edge((0,1), (1,1), "->", label: $alpha^+$, label-side: right),
    )
  ],
  [
    #text(size: 9.5pt, fill: red)[负向分量（经 $bold("Set")^(op("op"))$ 反转，为 final $F^-$-coalgebra）]
    #v(6pt)
    #diagram(
      spacing: (38pt, 28pt),
      node((0,0), $X^-$),
      node((1,0), $F^-(X^-)$),
      node((0,1), $nu F^-$),
      node((1,1), $F^-(nu F^-)$),
      edge((0,0), (1,0), "->", label: $alpha^-$, label-side: left),
      edge((0,0), (0,1), "-->", stroke: red, label: text(fill: red)[$exists! h^-$], label-side: right),
      edge((1,0), (1,1), "-->", stroke: red, label: text(fill: red)[$F^-(h^-)$], label-side: left),
      edge((0,1), (1,1), "->", label: $op("out")^-$, label-side: right),
    )
  ],
)

#pagebreak()

// === Page 3: Covariance of μ(F_/-) in Chu^i ===
#grid(
  columns: 2,
  column-gutter: 38pt,
  align: center + horizon,
  [
    #text(size: 9.5pt, fill: blue)[正向协变：由 $g^- : Y_1^- -> Y_2^-$ 诱导 $m : M_1 -> M_2$]
    #v(6pt)
    #diagram(
      spacing: (30pt, 30pt),
      node((0,0), $F^+(M_1, Y_1^-)$),
      node((2,0), $M_1$),
      node((0,1), $F^+(M_2, Y_1^-)$),
      node((1,1), $F^+(M_2, Y_2^-)$),
      node((2,1), $M_2$),
      edge((0,0), (2,0), "->", label: $op("in")_1$, label-side: left),
      edge((0,0), (0,1), "-->", stroke: blue, label: text(fill: blue)[$F^+(m, Y_1^-)$], label-side: right),
      edge((2,0), (2,1), "-->", stroke: blue, label: text(fill: blue)[$exists! m$], label-side: left),
      edge((0,1), (1,1), "->", label: $eta^+_(M_2)$, label-side: right),
      edge((1,1), (2,1), "->", label: $op("in")_2$, label-side: right),
    )
  ],
  [
    #text(size: 9.5pt, fill: red)[负向协变：由 $g^+ : Y_1^+ -> Y_2^+$ 诱导 $n : N_1 -> N_2$]
    #v(6pt)
    #diagram(
      spacing: (30pt, 30pt),
      node((0,0), $N_1$),
      node((1,0), $F^-(Y_1^+, N_1)$),
      node((2,0), $F^-(Y_2^+, N_1)$),
      node((0,1), $N_2$),
      node((2,1), $F^-(Y_2^+, N_2)$),
      edge((0,0), (1,0), "->", label: $op("out")_1$, label-side: left),
      edge((1,0), (2,0), "->", label: $eta^-_(N_1)$, label-side: left),
      edge((0,0), (0,1), "-->", stroke: red, label: text(fill: red)[$exists! n$], label-side: right),
      edge((2,0), (2,1), "-->", stroke: red, label: text(fill: red)[$F^-(Y_2^+, n)$], label-side: left),
      edge((0,1), (2,1), "->", label: $op("out")_2$, label-side: right),
    )
  ],
)

#pagebreak()

// === Page 4: Double category Chu 2-cells & companion obstruction ===
#set text(size: 10.5pt)
#stack(
  dir: ttb,
  spacing: 20pt,
  [
    #align(center)[#text(size: 9.5pt, weight: "semibold", fill: gray)[(a) 双范畴 $bb("C")bold("hu")$ 中的 2-cell 方块及其在 $bold("Set")$ 中的正负分量]]
    #v(3pt)
    #align(center)[#text(size: 8.5pt, fill: gray)[（#text(fill: blue)[蓝色水平双箭]：truth morphism；#text(fill: red)[红色垂直单箭]：information morphism）]]
    #v(8pt)
    #align(center)[
      #grid(
        columns: 3,
        column-gutter: 28pt,
        align: center + horizon,
        [
          #diagram(
            spacing: (32pt, 26pt),
            node((0,0), $A$),
            node((1,0), $B$),
            node((0,1), $C$),
            node((1,1), $D$),
            edge((0,0), (1,0), "=>", stroke: blue, label: text(fill: blue)[$f$], label-side: left),
            edge((0,1), (1,1), "=>", stroke: blue, label: text(fill: blue)[$g$], label-side: right),
            edge((0,0), (0,1), "->", stroke: red, label: text(fill: red)[$u$], label-side: right),
            edge((1,0), (1,1), "->", stroke: red, label: text(fill: red)[$v$], label-side: left),
          )
          #v(4pt)
          #text(size: 8.5pt, fill: gray)[$bb("C")bold("hu")$ 中的 2-cell]
        ],
        [
          #diagram(
            spacing: (32pt, 26pt),
            node((0,0), $A^+$),
            node((1,0), $B^+$),
            node((0,1), $C^+$),
            node((1,1), $D^+$),
            edge((0,0), (1,0), "->", stroke: blue, label: text(fill: blue)[$f^+$], label-side: left),
            edge((0,1), (1,1), "->", stroke: blue, label: text(fill: blue)[$g^+$], label-side: right),
            edge((0,0), (0,1), "->", stroke: red, label: text(fill: red)[$u^+$], label-side: right),
            edge((1,0), (1,1), "->", stroke: red, label: text(fill: red)[$v^+$], label-side: left),
          )
          #v(4pt)
          #text(size: 8.5pt, fill: gray)[正向：$g^+ compose u^+ = v^+ compose f^+$]
        ],
        [
          #diagram(
            spacing: (32pt, 26pt),
            node((0,0), $A^-$),
            node((1,0), $B^-$),
            node((0,1), $C^-$),
            node((1,1), $D^-$),
            edge((1,0), (0,0), "->", stroke: blue, label: text(fill: blue)[$f^-$], label-side: right),
            edge((1,1), (0,1), "->", stroke: blue, label: text(fill: blue)[$g^-$], label-side: left),
            edge((0,0), (0,1), "->", stroke: red, label: text(fill: red)[$u^-$], label-side: right),
            edge((1,0), (1,1), "->", stroke: red, label: text(fill: red)[$v^-$], label-side: left),
          )
          #v(4pt)
          #text(size: 8.5pt, fill: gray)[负向：$u^- compose f^- = g^- compose v^-$]
        ],
      )
    ]
  ],
  line(length: 100%, stroke: 0.5pt + rgb("#e5e7eb")),
  [
    #align(center)[#text(size: 9.5pt, weight: "semibold", fill: gray)[(b) 垂直态射 $u : A stretch(=>)^i C$ 的水平 companion $c : A => C$ 与 conjoint $d : C => A$]]
    #v(8pt)
    #align(center)[
      #grid(
        columns: 2,
        column-gutter: 44pt,
        row-gutter: 18pt,
        align: center + horizon,
        [
          #diagram(
            spacing: (36pt, 24pt),
            node((0,0), $A$),
            node((1,0), $A$),
            node((0,1), $A$),
            node((1,1), $C$),
            edge((0,0), (1,0), "=>", stroke: blue, label: text(fill: blue)[$op("id")_A$], label-side: left),
            edge((0,1), (1,1), "=>", stroke: blue, label: text(fill: blue)[$c$], label-side: right),
            edge((0,0), (0,1), "->", stroke: red, label: text(fill: red)[$op("id")_A$], label-side: right),
            edge((1,0), (1,1), "->", stroke: red, label: text(fill: red)[$u$], label-side: left),
          )
          #v(4pt)
          #text(size: 8.5pt, fill: gray)[Companion 单位（$bb("C")bold("hu")$：$c^+ = u^+$，$c^- compose u^- = op("id")_(A^-)$）]
        ],
        [
          #diagram(
            spacing: (36pt, 24pt),
            node((0,0), $A$),
            node((1,0), $C$),
            node((0,1), $C$),
            node((1,1), $C$),
            edge((0,0), (1,0), "=>", stroke: blue, label: text(fill: blue)[$c$], label-side: left),
            edge((0,1), (1,1), "=>", stroke: blue, label: text(fill: blue)[$op("id")_C$], label-side: right),
            edge((0,0), (0,1), "->", stroke: red, label: text(fill: red)[$u$], label-side: right),
            edge((1,0), (1,1), "->", stroke: red, label: text(fill: red)[$op("id")_C$], label-side: left),
          )
          #v(4pt)
          #text(size: 8.5pt, fill: gray)[Companion 余单位（$bb("C")bold("hu")$：$u^+ = c^+$，$u^- compose c^- = op("id")_(C^-)$）]
        ],
        [
          #diagram(
            spacing: (36pt, 24pt),
            node((0,0), $A$),
            node((1,0), $A$),
            node((0,1), $C$),
            node((1,1), $A$),
            edge((0,0), (1,0), "=>", stroke: blue, label: text(fill: blue)[$op("id")_A$], label-side: left),
            edge((0,1), (1,1), "=>", stroke: blue, label: text(fill: blue)[$d$], label-side: right),
            edge((0,0), (0,1), "->", stroke: red, label: text(fill: red)[$u$], label-side: right),
            edge((1,0), (1,1), "->", stroke: red, label: text(fill: red)[$op("id")_A$], label-side: left),
          )
          #v(4pt)
          #text(size: 8.5pt, fill: gray)[Conjoint 单位（$bb("C")bold("hu")$：$d^+ compose u^+ = op("id")_(A^+)$，$u^- = d^-$）]
        ],
        [
          #diagram(
            spacing: (36pt, 24pt),
            node((0,0), $C$),
            node((1,0), $A$),
            node((0,1), $C$),
            node((1,1), $C$),
            edge((0,0), (1,0), "=>", stroke: blue, label: text(fill: blue)[$d$], label-side: left),
            edge((0,1), (1,1), "=>", stroke: blue, label: text(fill: blue)[$op("id")_C$], label-side: right),
            edge((0,0), (0,1), "->", stroke: red, label: text(fill: red)[$op("id")_C$], label-side: right),
            edge((1,0), (1,1), "->", stroke: red, label: text(fill: red)[$u$], label-side: left),
          )
          #v(4pt)
          #text(size: 8.5pt, fill: gray)[Conjoint 余单位（$bb("C")bold("hu")$：$u^+ compose d^+ = op("id")_(C^+)$，$d^- = u^-$）]
        ],
      )
    ]
  ],
)
