// Shared drawings, from the lesson files (G9 Unit 2 L1 common.typ). Put them inside #diagram[...] in a chapter.
// textbook_template.typ re-exports everything here.

// A charge sign at full size and raised, so it stays legible in print (worksheet spec R-CHEM-12)
#let charge(sym) = text(size: 1em, weight: "black", baseline: -0.32em, sym)

// A labelled particle: a coloured ball with white text inside
#let particle(r: 0.55em, fill: red, label) = box(width: 2*r, height: 2*r,
  circle(radius: r, fill: fill.lighten(10%), stroke: 0.8pt + fill.darken(30%),
    align(center + horizon, text(size: r * 1.05, fill: white, weight: "bold", label))))

// Hydrogen atom: one proton (p+) in the nucleus, one electron (e−) on a dashed orbit.
// with-electron: false draws the H+ ion, which is just the proton.
#let atom-diagram(with-electron: true, size: 7em) = box(width: size, height: size, {
  place(center + horizon, circle(radius: size * 0.42, stroke: (paint: gray, dash: "dashed", thickness: 0.8pt)))
  place(center + horizon, particle(r: size * 0.13, fill: red)[p#charge[+]])
  if with-electron { place(center + horizon, dx: size * 0.42, particle(r: size * 0.1, fill: blue)[e#charge[−]]) }
})

// The H+ ion: just the proton. The empty dotted circle is where the electron was, and an arrow
// points to it with the label "electron lost", all in `color` (orange, not red: red is for marking). The drawing is padded on the left so that the
// proton, not the whole drawing, sits in the middle of the page.
#let hydrogen-ion-diagram(size: 11em, label: [electron lost], color: rgb("#c65d00")) = {
  let c = size * 0.5                                 // the proton's position inside the atom
  let slot = c + size * 0.42                         // centre of the empty electron position
  let r = size * 0.1
  let tip = slot + r + 0.5em                         // the arrow stops just short of the slot
  let head = 0.7em
  let tail = tip + size * 0.38
  let right = tail + 0.4em + 6.5em - c               // how far the drawing reaches right of the proton
  let ox = right - c                                 // left padding that balances it
  box(width: 2 * right, height: size, {
    place(top + left, dx: ox + c - size * 0.42, dy: c - size * 0.42,
      circle(radius: size * 0.42, stroke: (paint: gray, dash: "dashed", thickness: 0.8pt)))
    place(top + left, dx: ox + c - size * 0.13, dy: c - size * 0.13,
      particle(r: size * 0.13, fill: red)[p#charge[+]])
    place(top + left, dx: ox + slot - r, dy: c - r,
      circle(radius: r, stroke: (paint: color, dash: "dotted", thickness: 1.1pt)))
    place(top + left, dx: ox + tip + head, dy: c - 0.5pt, line(length: tail - tip - head, stroke: 1pt + color))
    place(top + left, dx: ox + tip, dy: c - head * 0.45,
      polygon(fill: color, (0pt, head * 0.45), (head, 0pt), (head, head * 0.9)))
    place(top + left, dx: ox + tail + 0.4em, dy: c - 0.55em, text(size: 0.95em, fill: color, label))
  })
}

// A formula of the form a = b / c with an arrow from a label to each symbol. Each argument is (symbol, label).
//   #formula-arrows(($c$, [concentration]), ($n$, [amount]), ($V$, [volume]))
// This is the print version. textbook_template.typ adds a web version made of live text.
#let formula-arrows(subject, top, bottom, color: teal.darken(30%), size: 1.8em, length: 1.1cm) = {
  let head = 0.24cm
  let arrow(right) = box(width: length, height: head, {
    place(std.top + left, dx: if right { 0cm } else { head }, dy: head / 2, line(length: length - head, stroke: 1.1pt + color))
    place(std.top + left, dx: if right { length - head } else { 0cm },
      if right { polygon(fill: color, (0cm, 0cm), (head, head / 2), (0cm, head)) }
      else { polygon(fill: color, (head, 0cm), (0cm, head / 2), (head, head)) })
  })
  let sym(it) = text(size: size, it)
  let lab(it) = text(fill: color, it)
  align(center, grid(columns: 5, align: horizon, column-gutter: 0.2cm,
    lab(subject.at(1)), arrow(true), sym(subject.at(0)), sym($=$),
    // two rows of equal height, so the fraction line is level with the equals sign
    grid(columns: 3, rows: (0.95cm, 0.95cm), align: (center + horizon, horizon, left + horizon),
      inset: (x: 0.1cm),
      sym(top.at(0)), arrow(false), lab(top.at(1)),
      grid.hline(start: 0, end: 1, stroke: 0.9pt),
      sym(bottom.at(0)), arrow(false), lab(bottom.at(1)))))
}

// ---------------------------------------------------------------- acid donating H+ to water
#import "dotcross.typ": covd

// a circled charge, the same look as #ch (drawn here because figures.typ is loaded by the template)
#let _ring(sign, d: 1.1em) = context {
  let c = text.fill   // strokes follow the surrounding text colour
  box(width: d, height: d, baseline: 0.1em, {
    place(circle(width: d, stroke: 0.06em + c))
    place(center + horizon, line(length: 0.5em, stroke: 0.12em + c))
    if sign == "+" { place(center + horizon, line(length: 0.5em, angle: 90deg, stroke: 0.12em + c)) }
  })
}

// square brackets round a diagram, with the charge at the top right: "+", "-", "2+", "3-" ...
#let ion-brackets(body, charge-sign) = context {
  let s = str(charge-sign).replace("−", "-")
  let sign = if s.ends-with("+") { "+" } else { "-" }
  let mag = s.trim(sign, at: end)
  let sz = measure(body)
  let pad = 0.15cm
  let tick = 0.18cm
  let w = sz.width + 2 * pad
  let h = sz.height + 2 * pad
  let ink = 0.8pt + black
  // wide enough for the charge (ring 1.3 × 1.1em, plus the number), so a drawing on the web does not clip it
  move(dy: -pad, box(width: w + (if mag != "" { 2.4em } else { 1.7em }), height: h, {
    place(top + left, dx: pad, dy: pad, body)
    for (x, dir) in ((0pt, 1), (w, -1)) {
      place(top + left, line(start: (x, 0pt), end: (x, h), stroke: ink))
      place(top + left, line(start: (x, 0pt), end: (x + dir * tick, 0pt), stroke: ink))
      place(top + left, line(start: (x, h), end: (x + dir * tick, h), stroke: ink))
    }
    place(top + left, dx: w + 0.15em, dy: -0.35em, text(size: 1.3em, {
      if mag != "" { box(baseline: -0.05em, text(size: 0.8em, weight: "bold", mag)) }
      _ring(sign)
    }))
  }))
}

/// HCl + H2O -> Cl- + H3O+. The H that moves is boxed, and a curved arrow takes it from the HCl to the
/// left-hand lone pair on the oxygen of the water, where it forms the new (dative) bond.
#let _hcl-water-transfer(color) = {
  let (XR, HR) = (0.85, 0.55)
    let gap = 1.6cm
  let hcl = covd(("Cl", XR, (90, 180, 270), "o"), (("H", 0, 1, HR, (), "x"),), boxed: (0,), box-color: color)
  let h2o = covd(("O", XR, (90, 180), "o"), (("H", 0, 1, HR, (), "x"), ("H", 270, 1, HR, (), "x")))
  let chloride = ion-brackets(covd(("Cl", XR, (90, 180, 270, (0, "ox")), "o"), ()), "-")
  // the new O–H bond (on the left) is dative: both of its electrons (two dots) came from the oxygen
  let hydronium = ion-brackets(covd(("O", XR, (90,), "o"),
    (("H", 0, 1, HR, (), "x"), ("H", 180, 1, HR, (), "x", true), ("H", 270, 1, HR, (), "x")),
    boxed: (1,), box-color: color), "+")

  // all in cm, measured from the top left of the reactants box
  let hr = 1.3                                      // headroom above the molecules, in cm
  let w = 2.6                                       // width of one small molecule's drawing
  let g = w + 1.6                                   // where the water molecule starts
  let start = (2.0, hr + 0.66)                     // top of the boxed H in HCl
  let tip = (g + 0.02, hr + 0.93)                  // just left of the left lone pair on the oxygen
  let dir = (calc.cos(50deg), calc.sin(50deg))      // the arrow arrives heading down and to the right
  let head = 0.26
  let base = (tip.at(0) - dir.at(0) * head, tip.at(1) - dir.at(1) * head)
  let side = (-dir.at(1) * 0.11, dir.at(0) * 0.11)
  let corners = (tip, (base.at(0) + side.at(0), base.at(1) + side.at(1)), (base.at(0) - side.at(0), base.at(1) - side.at(1)))
  let (x0, y0) = (calc.min(..corners.map(p => p.at(0))), calc.min(..corners.map(p => p.at(1))))
  let reactants = box(width: (2 * w + 1.6) * 1cm, height: (hr + 2.6) * 1cm, {
    place(top + left, dy: hr * 1cm, hcl)
    place(top + left, dx: g * 1cm, dy: hr * 1cm, h2o)
    place(top + left, dx: (w + 0.8) * 1cm - 0.3em, dy: (hr + 1) * 1cm - 0.65em, text(size: 1.5em)[+])
    place(top + left, curve(stroke: 1.1pt + color,
      curve.move((start.at(0) * 1cm, start.at(1) * 1cm)),
      curve.cubic((start.at(0) * 1cm, (hr - 0.9) * 1cm),
        ((base.at(0) - dir.at(0) * 0.9) * 1cm, (base.at(1) - dir.at(1) * 0.9) * 1cm),
        (base.at(0) * 1cm, base.at(1) * 1cm))))
    place(top + left, dx: x0 * 1cm, dy: y0 * 1cm,
      polygon(fill: color, ..corners.map(p => ((p.at(0) - x0) * 1cm, (p.at(1) - y0) * 1cm))))
    place(top + left, dx: (start.at(0) + tip.at(0)) / 2 * 1cm - 2cm, dy: 0.62cm,
      box(width: 4cm, align(center, text(fill: color, size: 0.95em)[H#box(baseline: -0.4em, _ring("+", d: 0.85em)) transferred])))
  })
  let mid = (hr + 1) * 1cm - 0.55em
  grid(columns: 5, column-gutter: 0.5cm, align: top,
    reactants,
    pad(top: mid, text(size: 1.8em)[→]),
    // the cross left on the chloride ion is the electron that came from the hydrogen: ring it and label it
    pad(top: hr * 1cm, box({
      chloride
      let (cx, cy) = (1.98cm, 0.82cm)                 // where that cross is, measured from the top left of the ion
      place(top + left, dx: cx - 0.17cm, dy: cy - 0.17cm, circle(radius: 0.17cm, stroke: 1.1pt + color))
      place(top + left, dx: cx, dy: -0.5cm, line(length: 1.0cm, angle: 90deg, stroke: 1.1pt + color))
      place(top + left, dx: cx - 0.1cm, dy: 0.46cm, polygon(fill: color, (0pt, 0pt), (0.2cm, 0pt), (0.1cm, 0.2cm)))
      place(top + left, dx: cx - 2.2cm, dy: -0.95cm,
        box(width: 4.4cm, align(center, text(fill: color, size: 0.95em)[electron left behind])))
    })),
    pad(top: mid, text(size: 1.5em)[+]),
    pad(top: hr * 1cm, hydronium))
}

// The drawing is about 16 cm wide, so it is scaled down to fit the width it is given (the text column,
// or the inside of an #aside box). It is never scaled up.
#let hcl-water-transfer(color: rgb("#c65d00")) = layout(size => {
  let fig = _hcl-water-transfer(color)
  let w = measure(fig).width
  let avail = size.width.pt()
  if avail.is-infinite() or avail.is-nan() or size.width >= w { fig } else { scale(size.width / w * 100%, reflow: true, fig) }
})

// ---------------------------------------------------------------- Venn diagram: acids, bases, alkalis
#import "@preview/chemformula:0.1.1": ch as _venn-ch

/// Acids and bases as two separate sets, with the alkalis drawn wholly inside the bases (an alkali is a
/// soluble base). Put it inside #diagram[...]. The examples are plain formulas (no charges) so they draw
/// the same in print and on the web. Colours are blue (acids) and green (bases, alkalis), not red.
#let acid-base-venn(
  acid: rgb("#1f4e79"), base: rgb("#2e7d32"),
  acid-examples: ("HCl", "H2SO4"), base-examples: ("CuO", "Mg(OH)2"), alkali-examples: ("NaOH", "KOH"),
) = {
  // all in cm: (centre x, centre y, radius)
  let a = (2.6, 3.3, 2.6)
  let b = (9.1, 3.3, 3.3)
  let k = (10.4, 3.5, 1.65)
  let circ(c, fill, stroke) = place(top + left, dx: (c.at(0) - c.at(2)) * 1cm, dy: (c.at(1) - c.at(2)) * 1cm,
    circle(radius: c.at(2) * 1cm, fill: fill, stroke: stroke))
  let label(cx, cy, w, col, title, examples, size: 1em) = place(top + left,
    dx: (cx - w / 2) * 1cm, dy: (cy - 1) * 1cm,
    box(width: w * 1cm, height: 2cm, align(center + horizon, text(fill: col, size: size, {
      strong(title)
      linebreak()
      text(size: 0.9em, fill: black, examples.map(e => _venn-ch(e)).join([, ]))
    }))))
  box(width: (b.at(0) + b.at(2)) * 1cm, height: 6.6cm, {
    circ(a, acid.transparentize(82%), 1.2pt + acid)
    circ(b, base.transparentize(84%), 1.2pt + base)
    circ(k, base.transparentize(60%), 1.2pt + base.darken(25%))
    label(a.at(0), a.at(1), 3.6, acid, [Acids], acid-examples, size: 1.15em)
    label(b.at(0), 1.0, 3.2, base, [Bases], (), size: 1.15em)
    // the bases that are not alkalis sit in the left part of the bases circle
    label(7.3, 3.5, 2.3, base, [], base-examples)
    label(k.at(0), k.at(1), 2.6, base.darken(40%), [Alkalis], alkali-examples, size: 1.1em)
  })
}

// ---------------------------------------------------------------- shell (Bohr) diagrams
// One entry per shell, innermost first: a number (that many dots) or an array of "o" (dot) and "x" (cross),
// so that an ionic dot-and-cross diagram can show which atom each electron came from.
//   #shell-diagram("Na", (2, 8, 1))
//   #ion-brackets(shell-diagram("Cl", (e-dots(2), e-dots(8), e-dots(7) + e-crosses(1))), "-")
#let e-dots(n) = range(n).map(_ => "o")
#let e-crosses(n) = range(n).map(_ => "x")
#let _emark(x, y, mk) = if mk == "x" {
  let a = 2.6pt
  place(dx: x, dy: y, line(start: (-a, -a), end: (a, a), stroke: 1.1pt + red.darken(10%)))
  place(dx: x, dy: y, line(start: (-a, a), end: (a, -a), stroke: 1.1pt + red.darken(10%)))
} else {
  place(dx: x - 2.4pt, dy: y - 2.4pt, circle(radius: 2.4pt, fill: blue))
}
#let shell-diagram(sym, shells, size: 2.8cm) = box(width: size, height: size, {
  let n = shells.len()
  let c = size / 2
  let r0 = size * 0.13
  let step = (size / 2 - r0 - 3pt) / calc.max(n, 1)
  place(dx: c - r0, dy: c - r0, circle(radius: r0, fill: red.lighten(80%)))
  place(dx: c - r0, dy: c - r0, box(width: 2 * r0, height: 2 * r0, align(center + horizon, text(size: 8.5pt, weight: "bold", sym))))
  for (i, sh) in shells.enumerate() {
    let r = r0 + step * (i + 1)
    place(dx: c - r, dy: c - r, circle(radius: r, stroke: gray + 0.7pt))
    let marks = if type(sh) == int { e-dots(sh) } else { sh }
    let e = marks.len()
    for (j, mk) in marks.enumerate() {
      // one or two electrons sit top and bottom; more go in pairs at the right, top, left and bottom
      let ang = if e <= 2 { 90deg + j * 180deg } else { 90deg * calc.floor(j / 2) + (if calc.rem(j, 2) == 0 { -13deg } else { 13deg }) }
      _emark(c + r * calc.cos(ang), c - r * calc.sin(ang), mk)
    }
  }
})

// ---------------------------------------------------------------- giant ionic lattice (G8 L6)
// Small blue balls are positive ions, larger green balls negative ions.
// shift: how far each row is pushed sideways, in ions, e.g. (0, 1) slides the second row by one ion.
#let ion-ball(positive) = {
  let (r, fill, lab) = if positive { (0.32cm, rgb("#9ec5f0"), "+") } else { (0.46cm, rgb("#a9dfb0"), "−") }
  circle(radius: r, fill: fill, stroke: 0.6pt + gray.darken(30%), align(center + horizon, text(size: 11pt, weight: "bold", lab)))
}
#let ionic-lattice(cols, rows, sp: 0.95cm, shift: ()) = box(
  width: (cols + calc.max(0, ..shift)) * sp, height: rows * sp, {
  for j in range(rows) {
    let dx = shift.at(j, default: 0)
    for i in range(cols) {
      let positive = calc.rem(i + j, 2) == 0
      let r = if positive { 0.32cm } else { 0.46cm }
      place(dx: (i + dx) * sp + sp / 2 - r, dy: j * sp + sp / 2 - r, ion-ball(positive))
    }
  }
})
// ions spread out and free to move, as in a molten or dissolved ionic compound
#let free-ions() = box(width: 3.6cm, height: 2.6cm, {
  for (x, y, p) in ((0.2, 0.3, true), (1.5, 0.1, false), (2.7, 0.6, true), (0.6, 1.5, false), (1.9, 1.4, true), (2.8, 1.7, false), (1.1, 0.85, true)) {
    let r = if p { 0.32 } else { 0.46 }
    place(dx: x * 1cm, dy: y * 1cm, ion-ball(p))
  }
})

// ---------------------------------------------------------------- electrolysis (G8 L12)
#let _liq = rgb("#dcecf8")
#let _elc = luma(70)
#let _ln(x1, y1, x2, y2, s: 1pt + black) = place(line(start: (x1 * 1cm, y1 * 1cm), end: (x2 * 1cm, y2 * 1cm), stroke: s))
#let _at(x, y, body) = place(dx: x * 1cm, dy: y * 1cm, body)
#let _arrow(x1, y1, x2, y2, col: black) = {
  _ln(x1, y1, x2, y2, s: 1.1pt + col)
  let (dx, dy) = (x2 - x1, y2 - y1)
  let L = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / L, dy / L)
  let (h, w) = (0.22, 0.11)
  place(polygon(fill: col, stroke: none, (x2 * 1cm, y2 * 1cm),
    ((x2 - h * ux + w * uy) * 1cm, (y2 - h * uy - w * ux) * 1cm),
    ((x2 - h * ux - w * uy) * 1cm, (y2 - h * uy + w * ux) * 1cm)))
}
#let _cell-ion(x, y, sign, col) = _at(x - 0.21, y - 0.21, circle(radius: 0.21cm, fill: col.lighten(75%), stroke: 0.8pt + col,
  align(center + horizon, text(size: 9pt, weight: "bold", fill: col.darken(20%), sign))))
#let _batt(x1, y) = {
  _ln(x1, y - 0.45, x1, y + 0.45, s: 1.2pt + black)
  _ln(x1 + 0.35, y - 0.22, x1 + 0.35, y + 0.22, s: 3pt + black)
  _at(x1 - 0.3, y - 0.7, text(size: 10pt, weight: "bold")[+])
  _at(x1 + 0.4, y - 0.7, text(size: 10pt, weight: "bold")[−])
}
// An electrolysis cell with every part named
#let electrolysis-cell() = box(width: 10.6cm, height: 7.6cm, {
  place(polygon(fill: _liq, stroke: none, (1.5cm, 4.1cm), (8.5cm, 4.1cm), (8.5cm, 7.2cm), (1.5cm, 7.2cm)))
  _ln(1.5, 3.2, 1.5, 7.2, s: 1.4pt + black)
  _ln(8.5, 3.2, 8.5, 7.2, s: 1.4pt + black)
  _ln(1.5, 7.2, 8.5, 7.2, s: 1.4pt + black)
  _ln(1.5, 4.1, 8.5, 4.1, s: 0.6pt + blue.darken(20%))
  place(dx: 2.9cm, dy: 2.2cm, rect(width: 0.45cm, height: 4.0cm, fill: _elc, stroke: none))
  place(dx: 6.65cm, dy: 2.2cm, rect(width: 0.45cm, height: 4.0cm, fill: _elc, stroke: none))
  _ln(3.125, 2.2, 3.125, 1.0); _ln(3.125, 1.0, 4.8, 1.0)
  _ln(5.15, 1.0, 6.875, 1.0); _ln(6.875, 1.0, 6.875, 2.2)
  _batt(4.8, 1.0)
  _cell-ion(4.3, 5.0, [+], red); _arrow(4.6, 5.0, 5.6, 5.0, col: red.darken(10%))
  _cell-ion(5.6, 6.3, [−], blue); _arrow(5.3, 6.3, 4.3, 6.3, col: blue.darken(10%))
  let lab(x, y, t) = _at(x, y, text(size: 8.5pt, weight: "bold", t))
  lab(5.6, 0.1, [power supply])
  lab(0.2, 2.0, [anode (+)])
  lab(7.35, 2.0, [cathode (−)])
  lab(8.7, 4.6, [electrolyte])
  lab(3.25, 5.35, [positive ion])
  lab(6.2, 6.6, [negative ion])
})
// Collecting the gases: pencil-lead electrodes through the base of a cup, under upturned test tubes.
// gas-left / gas-right: height of gas at the top of each tube (cm)
#let gas-collection(gas-left: 0.6, gas-right: 1.3) = box(width: 11.6cm, height: 8.2cm, {
  let (ytop, ybot) = (1.3, 5.6)
  place(polygon(fill: _liq, stroke: none, (1.62cm, 2.0cm), (8.38cm, 2.0cm), (7.8cm, ybot * 1cm), (2.2cm, ybot * 1cm)))
  _ln(1.5, ytop, 2.2, ybot, s: 1.4pt); _ln(8.5, ytop, 7.8, ybot, s: 1.4pt); _ln(2.2, ybot, 7.8, ybot, s: 1.4pt)
  _ln(1.62, 2.0, 8.38, 2.0, s: 0.6pt + blue.darken(20%))
  for (xc, g, name) in ((3.6, gas-left, [anode (+)]), (6.4, gas-right, [cathode (−)])) {
    place(dx: (xc - 0.15) * 1cm, dy: 3.3cm, rect(width: 0.3cm, height: 3.3cm, fill: _elc, stroke: none))
    place(dx: (xc - 0.45) * 1cm, dy: (ybot - 0.18) * 1cm, rect(width: 0.9cm, height: 0.36cm, radius: 0.15cm, fill: yellow.lighten(40%), stroke: 0.5pt + yellow.darken(30%)))
    let (tw, ty, th) = (1.3, 0.55, 3.8)
    place(dx: (xc - tw / 2) * 1cm, dy: ty * 1cm, rect(width: tw * 1cm, height: th * 1cm, radius: (top-left: 0.65cm, top-right: 0.65cm), fill: _liq, stroke: none))
    if g > 0 {
      place(dx: (xc - tw / 2) * 1cm, dy: ty * 1cm, rect(width: tw * 1cm, height: (g + 0.3) * 1cm, radius: (top-left: 0.65cm, top-right: 0.65cm), fill: white, stroke: none))
      for b in ((-0.2, 1.0), (0.15, 0.55), (0.0, 0.25)) { _at(xc + b.at(0) - 0.07, 3.1 - b.at(1) - 0.07, circle(radius: 0.07cm, stroke: 0.5pt + gray.darken(20%))) }
    }
    place(dx: (xc - tw / 2) * 1cm, dy: ty * 1cm, rect(width: tw * 1cm, height: th * 1cm, radius: (top-left: 0.65cm, top-right: 0.65cm), fill: none, stroke: (left: 1.1pt, right: 1.1pt, top: 1.1pt)))
    _at(xc - 0.9, 7.75, box(width: 1.8cm, align(center, text(size: 8pt, name))))
  }
  _ln(3.6, 6.6, 3.6, 7.3); _ln(3.6, 7.3, 4.85, 7.3)
  _ln(5.2, 7.3, 6.4, 7.3); _ln(6.4, 7.3, 6.4, 6.6)
  _batt(4.85, 7.3)
  let lab(x, y, t) = _at(x, y, text(size: 8pt, t))
  lab(8.75, 0.5, [upturned test tube \ (full of solution \ at the start)])
  _ln(8.7, 0.95, 7.1, 1.3, s: 0.5pt)
  lab(8.9, 3.0, [electrolyte \ (solution)])
  _ln(8.85, 3.3, 7.8, 3.6, s: 0.5pt)
  lab(-0.1, 3.3, [graphite \ electrode])
  _ln(1.5, 3.7, 3.4, 4.0, s: 0.5pt)
})

// ---------------------------------------------------------------- strong and weak acids (G9 L3)
#let _hcol = rgb("#e4572e")
#let _acol = rgb("#2e86ab")
#let _ball(r, fill, label, tcol: white) = box(width: 2 * r, height: 2 * r, circle(radius: r, fill: fill, stroke: 0.5pt + fill.darken(30%),
  align(center + horizon, text(size: r * 1.05, weight: "bold", fill: tcol, label))))
#let acid-molecule = box(width: 1.55em, height: 1.1em, {
  place(left + horizon, _ball(0.55em, _acol)[A])
  place(right + horizon, _ball(0.33em, white, tcol: black)[H])
})
#let acid-hplus = _ball(0.42em, _hcol)[H#super[+]]
#let acid-aminus = _ball(0.55em, _acol.lighten(25%))[A#super[−]]
#let _spots = ((0.14, 0.23), (0.79, 0.21), (0.46, 0.80), (0.79, 0.78), (0.14, 0.82), (0.29, 0.52), (0.47, 0.24), (0.65, 0.50))
// n-split: molecules that have released their H+; n-intact: molecules still whole (8 in all at most)
#let acid-beaker(n-split: 0, n-intact: 0, w: 8em, h: 6em, label: none) = box(width: w, {
  box(width: w, height: h, stroke: (left: 1.2pt, right: 1.2pt, bottom: 1.2pt), radius: (bottom: 6pt), fill: aqua.lighten(88%), context {
    let k = 0
    for i in range(n-split) {
      let (x, y) = _spots.at(k); k += 1
      let cx = calc.max(1.05em.to-absolute(), calc.min((x * w).to-absolute(), (w - 1.55em).to-absolute())) // keep the pair inside the glass
      place(top + left, dx: cx - 0.9em, dy: y * h - 0.55em, acid-aminus)
      place(top + left, dx: cx + 0.55em, dy: y * h - 0.8em, acid-hplus)
    }
    for i in range(n-intact) {
      let (x, y) = _spots.at(k); k += 1
      place(top + left, dx: x * w - 0.75em, dy: y * h - 0.55em, acid-molecule)
    }
  })
  if label != none { align(center, text(weight: "bold", label)) }
})
#let acid-beaker-key = [#acid-molecule whole acid molecule #h(1.2em) #acid-hplus released H#super[+] ion #h(1.2em) #acid-aminus ion left behind (A#super[−])]

// ---------------------------------------------------------------- pH scale (G9 L2)
#let ph-scale(width: 20em) = box(width: width, {
  grid(columns: 15, ..range(15).map(i => box(width: width / 15, height: 1.5em,
    fill: color.map.turbo.at(int(255 * (14 - i) / 14)).lighten(15%),
    align(center + horizon, text(size: 0.8em, weight: "bold", fill: if i in (0, 1, 12, 13, 14) { white } else { black }, str(i))))))
  v(0.1em)
  grid(columns: (1fr, 1fr, 1fr), align: (left, center, right),
    text(size: 0.85em)[← more acidic], text(size: 0.85em)[neutral], text(size: 0.85em)[more alkaline →])
})

// ---------------------------------------------------------------- titration
#let titration-setup(burette: [burette (acid)], flask: [alkali + indicator]) = box(width: 10.4cm, height: 9.4cm, {
  let L(x1, y1, x2, y2, s: 0.6pt + black) = _ln(x1, y1, x2, y2, s: s)
  // stand, base and clamp
  place(dx: 0.3cm, dy: 8.9cm, rect(width: 5.6cm, height: 0.3cm, fill: luma(170), stroke: none))
  place(dx: 0.9cm, dy: 0.2cm, rect(width: 0.2cm, height: 8.7cm, fill: luma(170), stroke: none))
  place(dx: 1.1cm, dy: 1.5cm, rect(width: 2.3cm, height: 0.18cm, fill: luma(120), stroke: none))
  // burette with acid, scale marks, tap and tip
  let bx = 3.35
  place(dx: bx * 1cm, dy: 1.2cm, rect(width: 0.4cm, height: 4.3cm, fill: _liq, stroke: none))
  place(dx: bx * 1cm, dy: 0.2cm, rect(width: 0.4cm, height: 5.3cm, stroke: 0.9pt + black))
  for i in range(10) { L(bx, 0.6 + i * 0.45, bx + 0.15, 0.6 + i * 0.45, s: 0.4pt + luma(90)) }
  place(dx: (bx - 0.25) * 1cm, dy: 5.5cm, rect(width: 0.9cm, height: 0.16cm, fill: luma(80), stroke: none))
  place(dx: (bx + 0.12) * 1cm, dy: 5.66cm, rect(width: 0.16cm, height: 0.7cm, stroke: 0.7pt + black, fill: _liq))
  // conical flask with pink solution, on a white tile
  place(dx: 1.5cm, dy: 8.6cm, rect(width: 4.1cm, height: 0.3cm, fill: white, stroke: 0.6pt + black))
  place(polygon(fill: rgb("#f7c6dd"), stroke: none, (2.635cm, 7.6cm), (4.465cm, 7.6cm), (5.2cm, 8.6cm), (1.9cm, 8.6cm)))
  place(curve(stroke: 0.9pt + black, curve.move((3.15cm, 6.2cm)), curve.line((3.15cm, 6.9cm)), curve.line((1.9cm, 8.6cm)),
    curve.line((5.2cm, 8.6cm)), curve.line((3.95cm, 6.9cm)), curve.line((3.95cm, 6.2cm))))
  // labels
  let lab(y, tx, ty, t) = {
    _at(6.4, y - 0.25, text(size: 9pt, t))
    L(6.3, y, tx, ty)
  }
  lab(2.5, 3.8, 2.5, burette)
  lab(5.4, 4.3, 5.58, [tap])
  lab(6.6, 4.0, 7.0, [conical flask])
  lab(7.9, 4.6, 8.2, flask)
  lab(9.0, 5.6, 8.75, [white tile])
})

// ---------------------------------------------------------------- displayed formulas and carbon structures
// A displayed formula from rows of symbols and bonds: disp-grid(("H", "—", "O"), ("", "", "|"), ("", "", "H"))
#let disp-grid(..rows) = text(size: 12pt, weight: "bold", grid(columns: rows.pos().at(0).len(),
  column-gutter: 2pt, row-gutter: 3pt, align: center + horizon, ..rows.pos().flatten()))
// A flat sheet of hexagons: graphene, or one layer of graphite. Each corner is a carbon atom.
#let hex-sheet(cols: 4, rows: 3, a: 0.5cm) = {
  let w = calc.sqrt(3) * a
  let h = 1.5 * a
  box(width: (cols + 0.5) * w, height: (rows - 1) * h + 2 * a, {
    for r in range(rows) {
      for q in range(cols) {
        let cx = q * w + w / 2 + (if calc.rem(r, 2) == 1 { w / 2 } else { 0pt })
        let cy = r * h + a
        let pts = range(6).map(k => (cx + a * calc.cos(30deg + 60deg * k), cy + a * calc.sin(30deg + 60deg * k)))
        place(polygon(stroke: 1pt + luma(60), ..pts))
        for p in pts { place(dx: p.at(0) - 2.2pt, dy: p.at(1) - 2.2pt, circle(radius: 2.2pt, fill: luma(30))) }
      }
    }
  })
}
// Graphite seen from the side: layers of atoms, one above the other
#let graphite-layers(layers: 3, atoms: 9, sp: 0.55cm, gap: 0.8cm) = box(width: (atoms - 1) * sp + 0.6cm, height: (layers - 1) * gap + 0.4cm, {
  for l in range(layers) {
    let y = 0.2cm + l * gap
    let off = if calc.rem(l, 2) == 1 { sp / 2 } else { 0pt }
    place(line(start: (0.3cm - sp / 2 + off + sp / 2, y), end: (0.3cm + off + (atoms - 1) * sp - sp / 2 + sp / 2, y), stroke: 1pt + luma(60)))
    for i in range(atoms) { place(dx: 0.3cm + off + i * sp - 2.6pt, dy: y - 2.6pt, circle(radius: 2.6pt, fill: luma(30))) }
  }
})
// Diamond: every carbon atom bonded to four others, which are bonded to more in turn
#let diamond-unit() = box(width: 5cm, height: 4.4cm, {
  let at(x, y) = (x * 1cm, y * 1cm)
  let c = (2.5, 2.2)
  let outer = ((2.5, 0.6), (1.0, 2.9), (4.0, 2.9), (2.7, 3.9))
  let more = (((2.5, 0.6), ((1.6, 0.1), (3.4, 0.1))), ((1.0, 2.9), ((0.1, 2.3), (0.4, 3.8))), ((4.0, 2.9), ((4.9, 2.3), (4.6, 3.8))), ((2.7, 3.9), ((2.0, 4.35), (3.4, 4.35))))
  for (p, ends) in more { for e in ends { place(line(start: at(..p), end: at(..e), stroke: (paint: luma(120), thickness: 0.9pt, dash: "dashed"))) } }
  for p in outer { place(line(start: at(..c), end: at(..p), stroke: 1.4pt + luma(40))) }
  for p in outer { place(dx: p.at(0) * 1cm - 4pt, dy: p.at(1) * 1cm - 4pt, circle(radius: 4pt, fill: luma(90))) }
  place(dx: c.at(0) * 1cm - 5pt, dy: c.at(1) * 1cm - 5pt, circle(radius: 5pt, fill: luma(20)))
})
