// Structure helpers, copied from Worksheet spec.md section 8.1.2. textbook_template.typ wraps skel/disp for the web.
#import "@preview/typed-smiles:0.12.0": smiles
#import "@preview/alchemist:0.2.0" as al
#let mol-font = "IBM Plex Sans"

// ---- skeletal formulas ----
#let skel(s, ..args) = smiles(s, color: false, font: mol-font, ..args)

// ---- displayed formulas ----
// angle-increment 30deg, so angle: 3 = 90° (up), -3 = -90° (down), 0 = right, 6 = left, 2 = 60°, -2 = -60°, 1 = 30°, -1 = -30°
#let disp(body, sep: 26pt, margin: 0.12em) = {
  show math.equation: set text(font: mol-font)
  set text(font: mol-font)
  al.skeletize(config: (
      atom-sep: sep, angle-increment: 30deg, fragment-margin: margin,
      single: (stroke: 0.8pt + black),
      double: (gap: 0.22em, stroke: 0.8pt + black, offset: "center"),
      triple: (gap: 0.2em, stroke: 0.8pt + black),
      filled-cram: (stroke: none, fill: black, base-length: 0.7em),
      dashed-cram: (stroke: black + 0.06em, dash-gap: 0.22em, base-length: 0.7em, tip-length: 0.1em),
    ), body)
}
#let F = al.fragment
#let S = al.single
#let D = al.double
#let B = al.branch
#let up = 3
#let dn = -3
// an sp3 carbon with one substituent straight up and one straight down
#let CX(top: "H", bottom: "H") = { F("C"); B({ S(angle: up); F(top) }); B({ S(angle: dn); F(bottom) }) }

// ---- square brackets for a repeat unit, drawn through the continuation bonds ----
// (alchemist's own stretchy brackets need a maths font and come out tiny once the font is IBM Plex)
#let bracketed(left, right, half: 1.05, tick: 0.16, sub: text(style: "italic")[n]) = {
  import "@preview/cetz:0.5.2": draw
  draw.line((rel: (tick, half), to: left + ".50%"), (rel: (0, half), to: left + ".50%"),
    (rel: (0, -half), to: left + ".50%"), (rel: (tick, -half), to: left + ".50%"), stroke: 0.8pt + black)
  draw.line((rel: (-tick, half), to: right + ".50%"), (rel: (0, half), to: right + ".50%"),
    (rel: (0, -half), to: right + ".50%"), (rel: (-tick, -half), to: right + ".50%"), stroke: 0.8pt + black)
  if sub != none { draw.content((rel: (0.07, -half), to: right + ".50%"), anchor: "west", text(size: 0.9em, sub)) }
}
