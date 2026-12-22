// Covalent dot-and-cross diagrams with overlapping outer shells.
// centre: (sym, R (cm float), lp: array of angles (deg float), mk: "o"/"x")
// ligands: array of (sym, ang (deg), order, R, lp: angles, mk)
#let _mark(x, y, mk) = if mk == "x" {
  let a = 2.6pt
  place(dx: x * 1cm, dy: y * 1cm, line(start: (-a, -a), end: (a, a), stroke: 1.1pt + red.darken(10%)))
  place(dx: x * 1cm, dy: y * 1cm, line(start: (-a, a), end: (a, -a), stroke: 1.1pt + red.darken(10%)))
} else {
  place(dx: x * 1cm - 2.2pt, dy: y * 1cm - 2.2pt, circle(radius: 2.2pt, fill: blue))
}
// mk "ox" draws one dot and one cross (a pair made of one electron from each atom)
#let _pair(cx, cy, r, a, mk) = {
  let marks = if mk == "ox" { ("o", "x") } else { (mk, mk) }
  for (i, da) in (-12, 12).enumerate() {
    let t = (a + da) * 1deg
    _mark(cx + r * calc.cos(t), cy - r * calc.sin(t), marks.at(i))
  }
}
// a lone pair is an angle, or (angle, mk) to choose its marks
#let _lone(cx, cy, r, a, default-mk) = if type(a) == array { _pair(cx, cy, r, a.at(0), a.at(1)) } else { _pair(cx, cy, r, a, default-mk) }
// boxed: indexes (from 0) of ligand atoms to enclose in a coloured box, e.g. to follow one H through a reaction
#let covd(centre, ligands, empty: false, ov: 0.5, boxed: (), box-color: rgb("#c65d00")) = {
  let (csym, cR, clp, cmk) = centre
  // ligand centres
  let L = ligands.map(l => {
    // an optional 7th item, true, makes a dative bond: both shared electrons come from the centre atom
    let (sym, ang, order, R, lp, mk, ..rest) = l
    let d = cR + R - ov
    (sym: sym, ang: ang, order: order, R: R, lp: lp, mk: mk, dative: rest.at(0, default: false), x: d * calc.cos(ang * 1deg), y: -d * calc.sin(ang * 1deg))
  })
  let xs = (cR, -cR) + L.map(l => l.x + l.R) + L.map(l => l.x - l.R)
  let ys = (cR, -cR) + L.map(l => l.y + l.R) + L.map(l => l.y - l.R)
  let pad = 0.15
  let x0 = calc.min(..xs) - pad
  let y0 = calc.min(..ys) - pad
  let W = calc.max(..xs) + pad - x0
  let Hh = calc.max(..ys) + pad - y0
  box(width: W * 1cm, height: Hh * 1cm, {
    let ox = -x0
    let oy = -y0
    // circles
    place(dx: (ox - cR) * 1cm, dy: (oy - cR) * 1cm, circle(radius: cR * 1cm, stroke: 0.8pt + gray.darken(20%)))
    place(dx: (ox - 0.4) * 1cm, dy: (oy - 0.25) * 1cm, box(width: 0.8cm, height: 0.5cm, align(center + horizon, text(size: 10pt, weight: "bold", csym))))
    for (i, l) in L.enumerate() {
      place(dx: (ox + l.x - l.R) * 1cm, dy: (oy + l.y - l.R) * 1cm, circle(radius: l.R * 1cm, stroke: 0.8pt + gray.darken(20%)))
      if i in boxed {
        place(dx: (ox + l.x * 1.12 - 0.29) * 1cm, dy: (oy + l.y * 1.12 - 0.25) * 1cm,
          rect(width: 0.58cm, height: 0.5cm, radius: 3pt, fill: box-color.lighten(82%), stroke: 1.2pt + box-color))
      }
      place(dx: (ox + l.x * 1.12 - 0.4) * 1cm, dy: (oy + l.y * 1.12 - 0.25) * 1cm, box(width: 0.8cm, height: 0.5cm, align(center + horizon, text(size: 10pt, weight: "bold", l.sym))))
    }
    if not empty {
      for a in clp { _lone(ox, oy, cR, a, cmk) }
      for l in L {
        for a in l.lp { _lone(ox + l.x, oy + l.y, l.R, a, l.mk) }
        // shared pairs in the overlap
        let t = cR - ov / 2
        let ux = calc.cos(l.ang * 1deg)
        let uy = -calc.sin(l.ang * 1deg)
        let px = -uy
        let py = ux
        let n = 2 * l.order
        for i in range(n) {
          let p = (i - (n - 1) / 2) * 0.19
          let mk = if l.dative or calc.rem(i, 2) == 0 { cmk } else { l.mk }
          _mark(ox + t * ux + p * px, oy + t * uy + p * py, mk)
        }
      }
    }
  })
}
#let HR = 0.55
#let XR = 0.85
#let molecules = (
  Cl2: (("Cl", XR, (90, 180, 270), "o"), (("Cl", 0, 1, XR, (0, 90, 270), "x"),)),
  H2: (("H", HR, (), "o"), (("H", 0, 1, HR, (), "x"),)),
  HCl: (("Cl", XR, (90, 180, 270), "o"), (("H", 0, 1, HR, (), "x"),)),
  H2O: (("O", XR, (90, 180), "o"), (("H", 0, 1, HR, (), "x"), ("H", 270, 1, HR, (), "x"))),
  NH3: (("N", XR, (90,), "o"), (("H", 0, 1, HR, (), "x"), ("H", 180, 1, HR, (), "x"), ("H", 270, 1, HR, (), "x"))),
  CH4: (("C", XR, (), "o"), (("H", 0, 1, HR, (), "x"), ("H", 90, 1, HR, (), "x"), ("H", 180, 1, HR, (), "x"), ("H", 270, 1, HR, (), "x"))),
  O2: (("O", XR, (135, 225), "o"), (("O", 0, 2, XR, (45, 315), "x"),)),
  CO2: (("C", XR, (), "o"), (("O", 0, 2, XR, (45, 315), "x"), ("O", 180, 2, XR, (135, 225), "x"))),
  N2: (("N", XR, (180,), "o"), (("N", 0, 3, XR, (0,), "x"),)),
)
#let dotcross(name, empty: false) = { let (c, l) = molecules.at(name); covd(c, l, empty: empty) }
