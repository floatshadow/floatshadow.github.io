// Compile all diagrams in one shot:
//   typst compile images/blog/simple-essence-of-automatic-differentiation/diagrams.typ images/blog/simple-essence-of-automatic-differentiation/diagram-{p}.svg
//
// Page 1: cosSinProd primal-derivative computation sharing (matching Elliott 2018, Slide 14)
// Page 2: add in reverse-mode AD (D_{Dual_{(->+)}}): (a) dual function vs (b) dual vector at 1.0 (Slides 34-35)

#set page(width: auto, height: auto, margin: 12pt, fill: white)
#set text(font: ("New Computer Modern", "Libertinus Serif", "Noto Serif CJK SC"), size: 9.5pt, fill: rgb("#1f2937"))

#let ink      = rgb("#1f2937")
#let muted    = rgb("#4b5563")
#let slate    = rgb("#64748b")
#let slatebg  = rgb("#f8fafc")
#let cblue    = rgb("#1d4ed8")
#let cbluebg  = rgb("#eff6ff")
#let cteal    = rgb("#0f766e")
#let ctealbg  = rgb("#f0fdfa")
#let border   = rgb("#cbd5e1")

#let at-center(x, y, body) = place(
  top + left,
  dx: x,
  dy: y,
  context {
    let s = measure(body)
    move(dx: -s.width / 2, dy: -s.height / 2, body)
  }
)

#let opnode(x, y, w, h, label, stroke-col: ink, fill-col: slatebg, txt-col: ink) = at-center(
  x, y,
  box(
    width: w,
    height: h,
    fill: fill-col,
    stroke: 0.85pt + stroke-col,
    radius: 5pt,
    align(center + horizon, text(fill: txt-col, size: 9.2pt, label))
  )
)

#let arrowhead(x, y, ang, col: ink, sz: 4.4pt) = {
  let a1 = ang + 154deg
  let a2 = ang - 154deg
  place(
    top + left,
    polygon(
      fill: col,
      (x, y),
      (x + sz * calc.cos(a1), y + sz * calc.sin(a1)),
      (x + sz * calc.cos(a2), y + sz * calc.sin(a2)),
    )
  )
}

#let sarrow(p0, p1, col: ink, w: 0.85pt, halo: false) = {
  if halo {
    place(top + left, line(start: p0, end: p1, stroke: (paint: white, thickness: w + 2.4pt)))
  }
  place(top + left, line(start: p0, end: p1, stroke: (paint: col, thickness: w)))
  let dx = (p1.at(0) - p0.at(0)).pt()
  let dy = (p1.at(1) - p0.at(1)).pt()
  arrowhead(p1.at(0), p1.at(1), calc.atan2(dx, dy), col: col)
}

#let carrow(p0, c1, c2, p1, col: ink, w: 0.85pt, halo: false, halo-col: white) = {
  if halo {
    place(
      top + left,
      curve(
        stroke: (paint: halo-col, thickness: w + 2.4pt),
        curve.move(p0),
        curve.cubic(c1, c2, p1),
      )
    )
  }
  place(
    top + left,
    curve(
      stroke: (paint: col, thickness: w),
      curve.move(p0),
      curve.cubic(c1, c2, p1),
    )
  )
  let dx = (p1.at(0) - c2.at(0)).pt()
  let dy = (p1.at(1) - c2.at(1)).pt()
  arrowhead(p1.at(0), p1.at(1), calc.atan2(dx, dy), col: col)
}

#let dotpt(x, y, col: ink) = place(
  top + left,
  dx: x - 1.8pt,
  dy: y - 1.8pt,
  circle(radius: 1.8pt, fill: col)
)

#let legend-line(col, label) = grid(
  columns: (auto, auto),
  column-gutter: 5pt,
  align: horizon,
  line(length: 14pt, stroke: 1.1pt + col),
  text(fill: muted, size: 8pt, label),
)

// ============================================================================
// Page 1: cosSinProd primal-derivative computation sharing
// ============================================================================
#box(width: 526pt, height: 266pt)[
  // --- Derivative closure container box ---
  #place(
    top + left,
    dx: 10pt,
    dy: 98pt,
    rect(
      width: 422pt,
      height: 130pt,
      radius: 6pt,
      fill: ctealbg,
      stroke: (paint: cteal, thickness: 0.9pt, dash: (4pt, 2.5pt)),
    )
  )
  #place(
    top + left,
    dx: 102pt,
    dy: 103pt,
    text(fill: cteal, size: 8pt, weight: "semibold")[导数线性映射闭包 $lambda (italic("dx"), italic("dy"))$]
  )

  // --- Coordinates ---
  // Primal row
  #let in_p   = (42pt,  46pt)   // w=38, h=34 -> right x=61, ports y=38 (x), y=54 (y)
  #let mul_p  = (122pt, 46pt)   // w=32, h=28 -> left x=106, right x=138
  #let cos_p  = (274pt, 28pt)   // w=36, h=24 -> left x=256, right x=292
  #let sin_p  = (202pt, 66pt)   // w=36, h=24 -> left x=184, right x=220
  #let out_p  = (484pt, 66pt)   // w=56, h=58 -> left x=456, ports y=46 (cos z), y=66 (sin z), y=86 (f')

  // Derivative closure nodes
  #let in_d   = (42pt,  172pt)  // w=38, h=34 -> right x=61, ports y=164 (dx), y=180 (dy)
  #let mul_d1 = (122pt, 142pt)  // w=32, h=26 -> left x=106, right x=138 (y * dx)
  #let mul_d2 = (122pt, 198pt)  // w=32, h=26 -> left x=106, right x=138 (x * dy)
  #let add_d  = (188pt, 170pt)  // w=30, h=26 -> left x=173, right x=203 (dz)
  #let mul_ds = (274pt, 142pt)  // w=32, h=26 -> left x=258, right x=290 (s * dz)
  #let neg_d  = (344pt, 142pt)  // w=44, h=24 -> left x=322, right x=366 (negate)
  #let mul_dc = (344pt, 198pt)  // w=32, h=26 -> left x=328, right x=360 (c * dz)
  #let out_d  = (404pt, 170pt)  // w=34, h=38 -> left x=387, ports y=160, y=180

  // --- Primal wires (ink) ---
  // x, y -> primal mul
  #sarrow((61pt, 39pt), (106pt, 39pt), col: ink)
  #sarrow((61pt, 53pt), (106pt, 53pt), col: ink)
  #at-center(70pt, 32pt, text(fill: ink, size: 8pt)[$x$])
  #at-center(70pt, 60pt, text(fill: ink, size: 8pt)[$y$])

  // z -> cos and sin
  #dotpt(154pt, 46pt, col: ink)
  #place(top + left, line(start: (138pt, 46pt), end: (154pt, 46pt), stroke: 0.85pt + ink))
  #at-center(148pt, 38pt, text(fill: ink, size: 8pt)[$z$])
  #carrow((154pt, 46pt), (178pt, 46pt), (218pt, 28pt), (256pt, 28pt), col: ink)
  #carrow((154pt, 46pt), (166pt, 46pt), (170pt, 66pt), (184pt, 66pt), col: ink)

  // cos -> Out port 1; sin -> Out port 2
  #carrow((292pt, 28pt), (382pt, 28pt), (416pt, 47pt), (456pt, 47pt), col: ink)
  #at-center(370pt, 21pt, text(fill: ink, size: 8pt)[$c = cos z$])
  #sarrow((220pt, 66pt), (456pt, 66pt), col: ink)
  #at-center(370pt, 59pt, text(fill: ink, size: 8pt)[$s = sin z$])

  // --- Shared primal -> derivative wires (blue) ---
  // y -> mul_d1 (top port)
  #dotpt(86pt, 53pt, col: cblue)
  #carrow((86pt, 53pt), (86pt, 108pt), (90pt, 136pt), (106pt, 136pt), col: cblue)
  #at-center(96pt, 118pt, text(fill: cblue, size: 7.8pt)[$y$])

  // x -> mul_d2 (bottom port)
  #dotpt(76pt, 39pt, col: cblue)
  #carrow((76pt, 39pt), (76pt, 118pt), (76pt, 204pt), (106pt, 204pt), col: cblue, halo: true)
  #at-center(83pt, 210pt, text(fill: cblue, size: 7.8pt)[$x$])

  // s = sin z -> mul_ds (top port)
  #dotpt(236pt, 66pt, col: cblue)
  #carrow((236pt, 66pt), (236pt, 116pt), (242pt, 136pt), (258pt, 136pt), col: cblue)
  #at-center(249pt, 118pt, text(fill: cblue, size: 7.8pt)[$s$])

  // --- Derivative internal wires (teal) ---
  // dx -> mul_d1 (bottom port), dy -> mul_d2 (top port)
  #carrow((61pt, 164pt), (88pt, 164pt), (90pt, 148pt), (106pt, 148pt), col: cteal, halo: true, halo-col: ctealbg)
  #carrow((61pt, 180pt), (88pt, 180pt), (90pt, 192pt), (106pt, 192pt), col: cteal, halo: true, halo-col: ctealbg)
  #at-center(69pt, 156pt, text(fill: cteal, size: 7.6pt)[$italic("dx")$])
  #at-center(69pt, 188pt, text(fill: cteal, size: 7.6pt)[$italic("dy")$])

  // mul_d1, mul_d2 -> add_d
  #carrow((138pt, 142pt), (154pt, 142pt), (156pt, 164pt), (173pt, 164pt), col: cteal)
  #carrow((138pt, 198pt), (154pt, 198pt), (156pt, 176pt), (173pt, 176pt), col: cteal)

  // add_d (dz) -> mul_ds (bottom port) & mul_dc (bottom port)
  #dotpt(220pt, 170pt, col: cteal)
  #place(top + left, line(start: (203pt, 170pt), end: (220pt, 170pt), stroke: 0.85pt + cteal))
  #at-center(214pt, 162pt, text(fill: cteal, size: 7.8pt)[$italic("dz")$])
  #carrow((220pt, 170pt), (238pt, 170pt), (242pt, 148pt), (258pt, 148pt), col: cteal)
  #carrow((220pt, 170pt), (244pt, 170pt), (274pt, 204pt), (328pt, 204pt), col: cteal)

  // mul_ds -> negate -> out_d (top port)
  #sarrow((290pt, 142pt), (322pt, 142pt), col: cteal)
  #carrow((366pt, 142pt), (376pt, 142pt), (376pt, 160pt), (387pt, 160pt), col: cteal)

  // c = cos z -> mul_dc (top port), with crisp bridge over sin and s*dz wires
  #dotpt(306pt, 28pt, col: cblue)
  #carrow((306pt, 28pt), (306pt, 118pt), (306pt, 192pt), (328pt, 192pt), col: cblue, halo: true)
  #at-center(318pt, 168pt, text(fill: cblue, size: 7.8pt)[$c$])

  // mul_dc -> out_d (bottom port)
  #carrow((360pt, 198pt), (374pt, 198pt), (374pt, 180pt), (387pt, 180pt), col: cteal)

  // Closure box -> outer Out port 3
  #carrow((432pt, 152pt), (446pt, 152pt), (442pt, 85pt), (456pt, 85pt), col: cteal)
  #at-center(449pt, 128pt, text(fill: cteal, size: 7.8pt)[$f'$])

  // --- Draw nodes on top of wires ---
  #opnode(in_p.at(0),   in_p.at(1),   38pt, 34pt, [In], stroke-col: ink, fill-col: white)
  #opnode(mul_p.at(0),  mul_p.at(1),  32pt, 28pt, [$times$], stroke-col: ink, fill-col: slatebg)
  #opnode(cos_p.at(0),  cos_p.at(1),  36pt, 24pt, [$cos$], stroke-col: ink, fill-col: slatebg)
  #opnode(sin_p.at(0),  sin_p.at(1),  36pt, 24pt, [$sin$], stroke-col: ink, fill-col: slatebg)

  // Outer Out node with 3 labeled slots
  #at-center(
    out_p.at(0), out_p.at(1),
    box(
      width: 56pt,
      height: 58pt,
      fill: white,
      stroke: 0.85pt + ink,
      radius: 5pt,
      stack(
        dir: ttb,
        box(width: 100%, height: 19pt, align(center + horizon, text(size: 8pt, fill: ink)[$cos z$])),
        line(length: 100%, stroke: 0.5pt + border),
        box(width: 100%, height: 19pt, align(center + horizon, text(size: 8pt, fill: ink)[$sin z$])),
        line(length: 100%, stroke: 0.5pt + border),
        box(width: 100%, height: 19pt, align(center + horizon, text(size: 8pt, fill: cteal)[导数 $f'$])),
      )
    )
  )

  #opnode(in_d.at(0),   in_d.at(1),   38pt, 34pt, [In], stroke-col: cteal, fill-col: white, txt-col: cteal)
  #opnode(mul_d1.at(0), mul_d1.at(1), 32pt, 26pt, [$times$], stroke-col: cteal, fill-col: white, txt-col: cteal)
  #opnode(mul_d2.at(0), mul_d2.at(1), 32pt, 26pt, [$times$], stroke-col: cteal, fill-col: white, txt-col: cteal)
  #opnode(add_d.at(0),  add_d.at(1),  30pt, 26pt, [$+$], stroke-col: cteal, fill-col: white, txt-col: cteal)
  #opnode(mul_ds.at(0), mul_ds.at(1), 32pt, 26pt, [$times$], stroke-col: cteal, fill-col: white, txt-col: cteal)
  #opnode(neg_d.at(0),  neg_d.at(1),  44pt, 24pt, [negate], stroke-col: cteal, fill-col: white, txt-col: cteal)
  #opnode(mul_dc.at(0), mul_dc.at(1), 32pt, 26pt, [$times$], stroke-col: cteal, fill-col: white, txt-col: cteal)
  #opnode(out_d.at(0),  out_d.at(1),  34pt, 38pt, [Out], stroke-col: cteal, fill-col: white, txt-col: cteal)

  // --- Shared legend ---
  #place(top + left, line(start: (20pt, 240pt), end: (506pt, 240pt), stroke: 0.5pt + rgb("#e5e7eb")))
  #at-center(263pt, 254pt, grid(
    columns: (auto, auto, auto),
    column-gutter: 22pt,
    align: horizon,
    legend-line(ink, [原值（primal）路径]),
    legend-line(cblue, [跨闭包共享的原值数据（$x, y, s, c$）]),
    legend-line(cteal, [导数线性映射内部计算]),
  ))
]

#pagebreak()

// ============================================================================
// Page 2: add in reverse-mode AD (dual function vs dual vector at 1.0)
// ============================================================================
#box(width: 516pt, height: 176pt)[
  // ==================== Subfigure (a): Dual function ====================
  // Closure box
  #place(
    top + left,
    dx: 12pt,
    dy: 74pt,
    rect(
      width: 148pt,
      height: 68pt,
      radius: 6pt,
      fill: ctealbg,
      stroke: (paint: cteal, thickness: 0.9pt, dash: (4pt, 2.5pt)),
    )
  )
  #place(
    top + left,
    dx: 18pt,
    dy: 79pt,
    text(fill: cteal, size: 7.8pt, weight: "semibold")[对偶函数 $lambda italic("ds") -> (italic("ds"), italic("ds"))$]
  )

  // Primal path (a)
  #sarrow((52pt, 28pt), (96pt, 28pt), col: ink)
  #sarrow((52pt, 42pt), (96pt, 42pt), col: ink)
  #at-center(62pt, 21pt, text(fill: ink, size: 7.8pt)[$x$])
  #at-center(62pt, 49pt, text(fill: ink, size: 7.8pt)[$y$])
  #carrow((128pt, 35pt), (160pt, 35pt), (164pt, 62pt), (186pt, 62pt), col: ink)
  #at-center(156pt, 27pt, text(fill: ink, size: 7.8pt)[$x + y$])

  // Dual closure internal wires (a): ds fans out to (ds, ds)
  #dotpt(76pt, 114pt, col: cteal)
  #place(top + left, line(start: (58pt, 114pt), end: (76pt, 114pt), stroke: 0.85pt + cteal))
  #at-center(68pt, 106pt, text(fill: cteal, size: 7.6pt)[$italic("ds")$])
  #carrow((76pt, 114pt), (90pt, 114pt), (92pt, 104pt), (112pt, 104pt), col: cteal)
  #carrow((76pt, 114pt), (90pt, 114pt), (92pt, 124pt), (112pt, 124pt), col: cteal)

  // Closure -> outer Out bottom port
  #carrow((160pt, 108pt), (174pt, 108pt), (170pt, 86pt), (186pt, 86pt), col: cteal)

  // Nodes (a)
  #opnode(35pt,  35pt,  34pt, 30pt, [In], stroke-col: ink, fill-col: white)
  #opnode(112pt, 35pt,  32pt, 28pt, [$+$], stroke-col: ink, fill-col: slatebg)
  #opnode(41pt,  114pt, 34pt, 26pt, [In], stroke-col: cteal, fill-col: white, txt-col: cteal)
  #opnode(130pt, 114pt, 36pt, 34pt, [Out], stroke-col: cteal, fill-col: white, txt-col: cteal)
  #at-center(
    214pt, 74pt,
    box(
      width: 56pt,
      height: 48pt,
      fill: white,
      stroke: 0.85pt + ink,
      radius: 5pt,
      stack(
        dir: ttb,
        box(width: 100%, height: 23.5pt, align(center + horizon, text(size: 8pt, fill: ink)[$x + y$])),
        line(length: 100%, stroke: 0.5pt + border),
        box(width: 100%, height: 23.5pt, align(center + horizon, text(size: 8pt, fill: cteal)[对偶函数])),
      )
    )
  )

  #at-center(122pt, 162pt, text(fill: muted, size: 9pt)[(a) 反向模式对偶函数（闭包未求值）])

  // Subtle vertical divider
  #place(top + left, line(start: (264pt, 12pt), end: (264pt, 166pt), stroke: (paint: rgb("#e5e7eb"), thickness: 0.7pt, dash: (2.5pt, 2.5pt))))

  // ==================== Subfigure (b): Dual vector at 1.0 ====================
  #let ox = 276pt

  // Primal path (b)
  #sarrow((ox + 42pt, 28pt), (ox + 88pt, 28pt), col: ink)
  #sarrow((ox + 42pt, 42pt), (ox + 88pt, 42pt), col: ink)
  #at-center(ox + 52pt, 21pt, text(fill: ink, size: 7.8pt)[$x$])
  #at-center(ox + 52pt, 49pt, text(fill: ink, size: 7.8pt)[$y$])
  #carrow((ox + 120pt, 35pt), (ox + 150pt, 35pt), (ox + 152pt, 54pt), (ox + 170pt, 54pt), col: ink)
  #at-center(ox + 146pt, 27pt, text(fill: ink, size: 7.8pt)[$x + y$])

  // Constant 1.0 fanning out directly to gradient slots
  #dotpt(ox + 136pt, 108pt, col: cblue)
  #place(top + left, line(start: (ox + 122pt, 108pt), end: (ox + 136pt, 108pt), stroke: 0.85pt + cblue))
  #carrow((ox + 136pt, 108pt), (ox + 154pt, 108pt), (ox + 152pt, 76pt), (ox + 170pt, 76pt), col: cblue)
  #carrow((ox + 136pt, 108pt), (ox + 154pt, 108pt), (ox + 152pt, 98pt), (ox + 170pt, 98pt), col: cblue)

  // Nodes (b)
  #opnode(ox + 25pt,  35pt,  34pt, 30pt, [In], stroke-col: ink, fill-col: white)
  #opnode(ox + 104pt, 35pt,  32pt, 28pt, [$+$], stroke-col: ink, fill-col: slatebg)
  #opnode(ox + 104pt, 108pt, 36pt, 26pt, [$1.0$], stroke-col: cblue, fill-col: cbluebg, txt-col: cblue)
  #at-center(
    ox + 198pt, 76pt,
    box(
      width: 56pt,
      height: 66pt,
      fill: white,
      stroke: 0.85pt + ink,
      radius: 5pt,
      stack(
        dir: ttb,
        box(width: 100%, height: 21.5pt, align(center + horizon, text(size: 8pt, fill: ink)[$x + y$])),
        line(length: 100%, stroke: 0.5pt + border),
        box(width: 100%, height: 21.5pt, align(center + horizon, text(size: 8pt, fill: cblue)[$partial_x = 1.0$])),
        line(length: 100%, stroke: 0.5pt + border),
        box(width: 100%, height: 21.5pt, align(center + horizon, text(size: 8pt, fill: cblue)[$partial_y = 1.0$])),
      )
    )
  )

  #at-center(ox + 114pt, 162pt, text(fill: muted, size: 9pt)[(b) 传入 $1.0$ 消去闭包，直接输出对偶向量（梯度）])
]
