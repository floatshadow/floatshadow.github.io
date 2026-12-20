// Compile diagrams in one shot:
//   typst compile images/blog/three-valued-stable-models/diagrams.typ images/blog/three-valued-stable-models/diagram-{p}.svg
//
// Page 1: Fix(Γ_{P_0}^2) ≅ 2^{a,b,c} and Fix(Γ_{P_1}^2) ≅ N_5 with involution Γ_P

#set page(width: auto, height: auto, margin: 12pt, fill: white)
#set text(font: ("New Computer Modern", "Libertinus Serif"), size: 10pt, fill: rgb("#1f2937"))

#let ink     = rgb("#1f2937")
#let muted   = rgb("#4b5563")
#let edge    = rgb("#9ca3af")
#let cblue   = rgb("#1d4ed8")
#let cbluebg = rgb("#eff6ff")
#let cteal   = rgb("#0f766e")
#let ctealbg = rgb("#f0fdfa")
#let cred    = rgb("#b91c1c")
#let credbg  = rgb("#fef2f2")

#let nodebox(content, stroke-col: cblue, fill-col: cbluebg, txt-col: cblue) = box(
  fill: fill-col,
  stroke: 0.75pt + stroke-col,
  radius: 3pt,
  inset: (x: 5pt, y: 3pt),
  text(fill: txt-col, size: 9.5pt, content)
)

#let at-center(x, y, body) = place(
  top + left,
  dx: x,
  dy: y,
  context {
    let s = measure(body)
    move(dx: -s.width / 2, dy: -s.height / 2, body)
  }
)

#let hline(x1, y1, x2, y2, col: edge, w: 0.7pt, dash: none) = place(
  top + left,
  line(start: (x1, y1), end: (x2, y2), stroke: (paint: col, thickness: w, dash: dash))
)

#let arrowhead(x, y, ang, col: cblue, sz: 4.2pt) = {
  let a1 = ang + 152deg
  let a2 = ang - 152deg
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

#let qarrow(p0, pc, p1, col: cblue, both: true, w: 0.8pt) = {
  place(
    top + left,
    curve(
      stroke: (paint: col, thickness: w, dash: (3pt, 2.2pt)),
      curve.move(p0),
      curve.quad(pc, p1),
    )
  )
  let dx1 = (p1.at(0) - pc.at(0)).pt()
  let dy1 = (p1.at(1) - pc.at(1)).pt()
  arrowhead(p1.at(0), p1.at(1), calc.atan2(dx1, dy1), col: col)
  if both {
    let dx0 = (p0.at(0) - pc.at(0)).pt()
    let dy0 = (p0.at(1) - pc.at(1)).pt()
    arrowhead(p0.at(0), p0.at(1), calc.atan2(dx0, dy0), col: col)
  }
}

#let carrow(p0, c1, c2, p1, col: cblue, both: true, w: 0.8pt) = {
  place(
    top + left,
    curve(
      stroke: (paint: col, thickness: w, dash: (3pt, 2.2pt)),
      curve.move(p0),
      curve.cubic(c1, c2, p1),
    )
  )
  let dx1 = (p1.at(0) - c2.at(0)).pt()
  let dy1 = (p1.at(1) - c2.at(1)).pt()
  arrowhead(p1.at(0), p1.at(1), calc.atan2(dx1, dy1), col: col)
  if both {
    let dx0 = (p0.at(0) - c1.at(0)).pt()
    let dy0 = (p0.at(1) - c1.at(1)).pt()
    arrowhead(p0.at(0), p0.at(1), calc.atan2(dx0, dy0), col: col)
  }
}

#let legend-item(formula, label, stroke-col: cblue, fill-col: cbluebg, txt-col: cblue) = grid(
  columns: (auto, auto),
  column-gutter: 4.5pt,
  align: horizon,
  box(
    fill: fill-col,
    stroke: 0.7pt + stroke-col,
    radius: 2.5pt,
    inset: (x: 4.5pt, y: 2.5pt),
    text(fill: txt-col, size: 7.5pt, formula)
  ),
  text(fill: muted, size: 7.8pt, label),
)

// === Page 1: Fix(Γ_{P_0}^2) & Fix(Γ_{P_1}^2) ===
#box(width: 492pt, height: 244pt)[
  // Vertical coordinates (y increases downward)
  #let y3 = 16pt
  #let y2 = 64pt
  #let y1 = 116pt
  #let y0 = 160pt
  #let cap_y = 194pt
  #let leg_y = 228pt

  // ==================== Subfigure (a): Fix(Gamma_{P_0}^2) ====================
  #let ox = 124pt

  #let p_abc = (ox,        y3)
  #let p_ac  = (ox - 62pt, y2)
  #let p_bc  = (ox,        y2)
  #let p_ab  = (ox + 62pt, y2)
  #let p_a   = (ox - 62pt, y1)
  #let p_b   = (ox,        y1)
  #let p_c   = (ox + 62pt, y1)
  #let p_e   = (ox,        y0)

  // Hasse edges
  #hline(p_e.at(0), p_e.at(1), p_a.at(0), p_a.at(1))
  #hline(p_e.at(0), p_e.at(1), p_b.at(0), p_b.at(1))
  #hline(p_e.at(0), p_e.at(1), p_c.at(0), p_c.at(1))
  #hline(p_a.at(0), p_a.at(1), p_ac.at(0), p_ac.at(1))
  #hline(p_a.at(0), p_a.at(1), p_ab.at(0), p_ab.at(1))
  #hline(p_b.at(0), p_b.at(1), p_bc.at(0), p_bc.at(1))
  #hline(p_b.at(0), p_b.at(1), p_ab.at(0), p_ab.at(1))
  #hline(p_c.at(0), p_c.at(1), p_ac.at(0), p_ac.at(1))
  #hline(p_c.at(0), p_c.at(1), p_bc.at(0), p_bc.at(1))
  #hline(p_ac.at(0), p_ac.at(1), p_abc.at(0), p_abc.at(1))
  #hline(p_bc.at(0), p_bc.at(1), p_abc.at(0), p_abc.at(1))
  #hline(p_ab.at(0), p_ab.at(1), p_abc.at(0), p_abc.at(1))

  // Involution curves Gamma_{P_0}
  #carrow((p_e.at(0) - 11pt, p_e.at(1)), (ox - 122pt, y0 - 4pt), (ox - 122pt, y3 + 4pt), (p_abc.at(0) - 21pt, p_abc.at(1)), col: cblue)
  #at-center(ox - 112pt, (y0 + y3) / 2, text(fill: cblue, size: 8pt)[$Gamma_(P_0)$])

  #qarrow((p_a.at(0) - 11pt, p_a.at(1) - 8pt), (p_a.at(0) - 24pt, (y1 + y2) / 2), (p_ac.at(0) - 14pt, p_ac.at(1) + 8pt), col: cblue)
  #qarrow((p_b.at(0) + 11pt, p_b.at(1) - 8pt), (p_b.at(0) + 21pt, (y1 + y2) / 2), (p_bc.at(0) + 14pt, p_bc.at(1) + 8pt), col: cblue)
  #qarrow((p_c.at(0) + 13pt, p_c.at(1) - 5pt), (p_c.at(0) + 33pt, (y1 + y2) / 2), (p_ab.at(0) + 17pt, p_ab.at(1) + 5pt), col: cred)
  #at-center(p_c.at(0) + 38pt, (y1 + y2) / 2, text(fill: cred, size: 8pt)[$Gamma_(P_0)$])

  // Nodes Subfigure (a)
  #at-center(p_abc.at(0), p_abc.at(1), nodebox([$\{a,b,c\}$], stroke-col: muted, fill-col: white, txt-col: muted))
  #at-center(p_ac.at(0),  p_ac.at(1),  nodebox([$\{a,c\}$], stroke-col: muted, fill-col: white, txt-col: muted))
  #at-center(p_bc.at(0),  p_bc.at(1),  nodebox([$\{b,c\}$], stroke-col: muted, fill-col: white, txt-col: muted))
  #at-center(p_ab.at(0),  p_ab.at(1),  nodebox([$\{a,b\}$], stroke-col: cred, fill-col: credbg, txt-col: cred))
  #at-center(p_a.at(0),   p_a.at(1),   nodebox([$\{a\}$], stroke-col: cblue, fill-col: cbluebg, txt-col: cblue))
  #at-center(p_b.at(0),   p_b.at(1),   nodebox([$\{b\}$], stroke-col: cblue, fill-col: cbluebg, txt-col: cblue))
  #at-center(p_c.at(0),   p_c.at(1),   nodebox([$\{c\}$], stroke-col: cred, fill-col: credbg, txt-col: cred))
  #at-center(p_e.at(0),   p_e.at(1),   nodebox([$emptyset$], stroke-col: cblue, fill-col: cbluebg, txt-col: cblue))

  // Tags Subfigure (a)
  #at-center(p_e.at(0),         p_e.at(1) + 15pt, text(fill: cblue, size: 7.5pt)[WFM])
  #at-center(p_a.at(0) - 4pt,   p_a.at(1) + 15pt, text(fill: cblue, size: 7.5pt)[reg])
  #at-center(p_b.at(0) + 19pt,  p_b.at(1) + 13pt, text(fill: cblue, size: 7.5pt)[reg])
  #at-center(p_ab.at(0) + 33pt, p_ab.at(1) - 10pt, text(fill: cred, size: 7.5pt)[incomp.])

  // Subfigure (a) bottom title
  #at-center(ox, cap_y, text(fill: muted, size: 9.5pt)[(a) $"Fix"(Gamma_(P_0)^2) tilde.equiv 2^{a,b,c}$])

  // ==================== Subfigure (b): Fix(Gamma_{P_1}^2) ====================
  #let qx = 368pt

  #let q_abc = (qx,        y3)
  #let q_bc  = (qx - 48pt, y2)
  #let q_b   = (qx - 48pt, y1)
  #let q_ac  = (qx + 54pt, (y2 + y1) / 2)
  #let q_e   = (qx,        y0)

  // Subtle horizontal symmetry midline
  #hline(qx - 86pt, (y2 + y1) / 2, qx + 32pt, (y2 + y1) / 2, col: rgb("#d1d5db"), w: 0.65pt, dash: (1.5pt, 2.5pt))

  // Hasse edges Subfigure (b)
  #hline(q_e.at(0),  q_e.at(1),  q_b.at(0),   q_b.at(1))
  #hline(q_b.at(0),  q_b.at(1),  q_bc.at(0),  q_bc.at(1))
  #hline(q_bc.at(0), q_bc.at(1), q_abc.at(0), q_abc.at(1))
  #hline(q_e.at(0),  q_e.at(1),  q_ac.at(0),  q_ac.at(1))
  #hline(q_ac.at(0), q_ac.at(1), q_abc.at(0), q_abc.at(1))

  // Involution curves Gamma_{P_1}
  #carrow((q_e.at(0) - 11pt, q_e.at(1)), (qx - 108pt, y0 - 4pt), (qx - 108pt, y3 + 4pt), (q_abc.at(0) - 21pt, q_abc.at(1)), col: cblue)
  #at-center(qx - 98pt, (y0 + y3) / 2, text(fill: cblue, size: 8pt)[$Gamma_(P_1)$])

  #qarrow((q_b.at(0) + 12pt, q_b.at(1) - 8pt), (q_b.at(0) + 26pt, (y1 + y2) / 2), (q_bc.at(0) + 15pt, q_bc.at(1) + 8pt), col: cblue)

  // Self-loop on {a, c}
  #carrow((q_ac.at(0) + 17pt, q_ac.at(1) - 4pt), (q_ac.at(0) + 46pt, q_ac.at(1) - 18pt), (q_ac.at(0) + 46pt, q_ac.at(1) + 18pt), (q_ac.at(0) + 17pt, q_ac.at(1) + 4pt), col: cteal, both: false)
  #at-center(q_ac.at(0) + 50pt, q_ac.at(1), text(fill: cteal, size: 8pt)[$Gamma_(P_1)$])

  // Nodes Subfigure (b)
  #at-center(q_abc.at(0), q_abc.at(1), nodebox([$\{a,b,c\}$], stroke-col: muted, fill-col: white, txt-col: muted))
  #at-center(q_bc.at(0),  q_bc.at(1),  nodebox([$\{b,c\}$], stroke-col: muted, fill-col: white, txt-col: muted))
  #at-center(q_b.at(0),   q_b.at(1),   nodebox([$\{b\}$], stroke-col: cblue, fill-col: cbluebg, txt-col: cblue))
  #at-center(q_ac.at(0),  q_ac.at(1),  nodebox([$\{a,c\}$], stroke-col: cteal, fill-col: ctealbg, txt-col: cteal))
  #at-center(q_e.at(0),   q_e.at(1),   nodebox([$emptyset$], stroke-col: cblue, fill-col: cbluebg, txt-col: cblue))

  // Tags Subfigure (b)
  #at-center(q_e.at(0),         q_e.at(1) + 15pt,  text(fill: cblue, size: 7.5pt)[WFM])
  #at-center(q_b.at(0) - 12pt,  q_b.at(1) + 15pt,  text(fill: cblue, size: 7.5pt)[reg])
  #at-center(q_ac.at(0) + 32pt, q_ac.at(1) + 21pt, text(fill: cteal, size: 7.5pt)[2SM / L-st / reg])

  // Subfigure (b) bottom title
  #at-center(qx + 5pt, cap_y, text(fill: muted, size: 9.5pt)[(b) $"Fix"(Gamma_(P_1)^2) tilde.equiv N_5$])

  // ==================== Shared Legend ====================
  #hline(24pt, 212pt, 468pt, 212pt, col: rgb("#e5e7eb"), w: 0.6pt)
  #at-center(246pt, leg_y, grid(
    columns: (auto, auto, auto, auto),
    column-gutter: 14pt,
    align: horizon,
    legend-item([$I subset.neq Gamma_P (I)$], [3SM (partial)], stroke-col: cblue, fill-col: cbluebg, txt-col: cblue),
    legend-item([$I = Gamma_P (I)$], [2SM (total)], stroke-col: cteal, fill-col: ctealbg, txt-col: cteal),
    legend-item([$Gamma_P (I) subset.neq I$], [overdefined], stroke-col: muted, fill-col: white, txt-col: muted),
    legend-item([$I parallel Gamma_P (I)$], [incomparable], stroke-col: cred, fill-col: credbg, txt-col: cred),
  ))
]
