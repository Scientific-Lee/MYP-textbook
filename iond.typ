// General dot-and-cross drawer for small molecules / polyatomic ions
// atoms: array of (sym, x, y, R) in cm (centre coordinates)
// bonds: array of (i, j, marks)  — marks: array of "x"/"o"/"s", length 2 per bond order
// lps:   array of (i, angle-deg, (m1, m2))  — lone pair on atom i at angle
// charge: none or content — draws square brackets + charge
#let _mk(x, y, mk) = if mk == "x" {
  let a = 2.6pt
  place(dx: x, dy: y, line(start: (-a, -a), end: (a, a), stroke: 1.1pt + red.darken(10%)))
  place(dx: x, dy: y, line(start: (-a, a), end: (a, -a), stroke: 1.1pt + red.darken(10%)))
} else if mk == "s" {
  place(dx: x - 2.4pt, dy: y - 2.4pt, rect(width: 4.8pt, height: 4.8pt, fill: green.darken(25%)))
} else {
  place(dx: x - 2.2pt, dy: y - 2.2pt, circle(radius: 2.2pt, fill: blue))
}
#let mdraw(atoms, bonds, lps, charge: none, empty: false, ov: 0.5) = {
  let xs = atoms.map(a => a.at(1) + a.at(3)) + atoms.map(a => a.at(1) - a.at(3))
  let ys = atoms.map(a => a.at(2) + a.at(3)) + atoms.map(a => a.at(2) - a.at(3))
  let pad = 0.15
  let bw = if charge == none { 0 } else { 0.35 }
  let cw = if charge == none { 0 } else { 0.75 }
  let x0 = calc.min(..xs) - pad - bw
  let y0 = calc.min(..ys) - pad - (if charge == none { 0 } else { 0.25 })
  let x1 = calc.max(..xs) + pad + bw
  let y1 = calc.max(..ys) + pad
  let W = x1 - x0 + cw
  let H = y1 - y0
  let P(x, y) = ((x - x0) * 1cm, (y - y0) * 1cm)
  box(width: W * 1cm, height: H * 1cm, {
    for a in atoms {
      let (s, x, y, R) = a
      let (px, py) = P(x, y)
      place(dx: px - R * 1cm, dy: py - R * 1cm, circle(radius: R * 1cm, stroke: 0.8pt + gray.darken(20%)))
      place(dx: px - 0.4cm, dy: py - 0.25cm, box(width: 0.8cm, height: 0.5cm, align(center + horizon, text(size: 10pt, weight: "bold", s))))
    }
    if not empty {
      for b in bonds {
        let (i, j, m) = b
        let (_, xa, ya, Ra) = atoms.at(i)
        let (_, xb, yb, Rb) = atoms.at(j)
        let d = calc.sqrt(calc.pow(xb - xa, 2) + calc.pow(yb - ya, 2))
        let ux = (xb - xa) / d
        let uy = (yb - ya) / d
        // midpoint of the overlap lens
        let t = (d + Ra - Rb) / 2
        let n = m.len()
        for k in range(n) {
          let p = (k - (n - 1) / 2) * 0.19
          let (px, py) = P(xa + t * ux - p * uy, ya + t * uy + p * ux)
          _mk(px, py, m.at(k))
        }
      }
      for l in lps {
        let (i, ang, m) = l
        let (_, x, y, R) = atoms.at(i)
        for (k, da) in (-12, 12).enumerate() {
          let th = (ang + da) * 1deg
          let (px, py) = P(x + R * calc.cos(th), y - R * calc.sin(th))
          _mk(px, py, m.at(k))
        }
      }
    }
    if charge != none {
      let st = 1.2pt + black
      let (lx, ty) = P(calc.min(..xs) - pad - bw + 0.05, calc.min(..ys) - pad)
      let (rx, by) = P(calc.max(..xs) + pad + bw - 0.05, calc.max(..ys) + pad)
      let lip = 0.18cm
      place(line(start: (lx + lip, ty), end: (lx, ty), stroke: st))
      place(line(start: (lx, ty), end: (lx, by), stroke: st))
      place(line(start: (lx, by), end: (lx + lip, by), stroke: st))
      place(line(start: (rx - lip, ty), end: (rx, ty), stroke: st))
      place(line(start: (rx, ty), end: (rx, by), stroke: st))
      place(line(start: (rx, by), end: (rx - lip, by), stroke: st))
      place(dx: rx + 0.08cm, dy: ty - 0.25cm, text(size: 13pt, weight: "bold", charge))
    }
  })
}
#let R_ = 1.15
#let Rh = 0.65
#let D_ = 2 * R_ - 0.5      // X–O distance
#let Dh = R_ + Rh - 0.32    // X–H distance
#let at(s, ang, d, R, ox: 0, oy: 0) = (s, ox + d * calc.cos(ang * 1deg), oy - d * calc.sin(ang * 1deg), R)

// ---- the ions (centre electrons = x, outer = o, extra from charge = s) ----
#let ions = (
  OH: (
    (("O", 0, 0, R_), at("H", 0, Dh, Rh)),
    ((0, 1, ("x", "o")),),
    ((0, 90, ("x", "x")), (0, 180, ("x", "x")), (0, 270, ("x", "s"))),
    [−],
  ),
  NH4: (
    (("N", 0, 0, R_), at("H", 0, Dh, Rh), at("H", 90, Dh, Rh), at("H", 180, Dh, Rh), at("H", 270, Dh, Rh)),
    ((0, 1, ("x", "o")), (0, 2, ("x", "o")), (0, 3, ("x", "o")), (0, 4, ("x", "o"))),
    (),
    [+],
  ),
  CO3: (
    (("C", 0, 0, R_), at("O", 90, D_, R_), at("O", 210, D_, R_), at("O", 330, D_, R_)),
    ((0, 1, ("x", "o", "x", "o")), (0, 2, ("x", "o")), (0, 3, ("x", "o"))),
    ((1, 40, ("o", "o")), (1, 140, ("o", "o")),
     (2, 210, ("o", "o")), (2, 130, ("o", "o")), (2, 290, ("o", "s")),
     (3, 330, ("o", "o")), (3, 50, ("o", "o")), (3, 250, ("o", "s"))),
    [2−],
  ),
  NO3: (
    (("N", 0, 0, R_), at("O", 90, D_, R_), at("O", 210, D_, R_), at("O", 330, D_, R_)),
    ((0, 1, ("x", "o", "x", "o")), (0, 2, ("x", "o")), (0, 3, ("x", "x"))),
    ((1, 40, ("o", "o")), (1, 140, ("o", "o")),
     (2, 210, ("o", "o")), (2, 130, ("o", "o")), (2, 290, ("o", "s")),
     (3, 330, ("o", "o")), (3, 50, ("o", "o")), (3, 250, ("o", "o"))),
    [−],
  ),
  SO4: (
    (("S", 0, 0, R_), at("O", 90, D_, R_), at("O", 0, D_, R_), at("O", 270, D_, R_), at("O", 180, D_, R_)),
    ((0, 1, ("x", "o")), (0, 2, ("x", "o")), (0, 3, ("x", "x")), (0, 4, ("x", "x"))),
    ((1, 90, ("o", "o")), (1, 10, ("o", "o")), (1, 170, ("o", "s")),
     (2, 0, ("o", "o")), (2, 80, ("o", "o")), (2, 280, ("o", "s")),
     (3, 270, ("o", "o")), (3, 350, ("o", "o")), (3, 190, ("o", "o")),
     (4, 180, ("o", "o")), (4, 100, ("o", "o")), (4, 260, ("o", "o"))),
    [2−],
  ),
  HCO3: {
    let o3 = at("O", 330, D_, R_)
    (
      (("C", 0, 0, R_), at("O", 90, D_, R_), at("O", 210, D_, R_), o3, at("H", 330, Dh, Rh, ox: o3.at(1), oy: o3.at(2))),
      ((0, 1, ("x", "o", "x", "o")), (0, 2, ("x", "o")), (0, 3, ("x", "o")), (3, 4, ("o", "o"))),
      ((1, 40, ("o", "o")), (1, 140, ("o", "o")),
       (2, 210, ("o", "o")), (2, 130, ("o", "o")), (2, 290, ("o", "s")),
       (3, 60, ("o", "o")), (3, 240, ("o", "o"))),
      [−],
    )
  },
)
#let idraw(name, empty: false, charge: true) = {
  let (a, b, l, c) = ions.at(name)
  mdraw(a, b, l, charge: if charge { c } else { none }, empty: empty)
}
