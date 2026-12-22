// ===== WORKSHEET COMPONENTS (one import for every worksheet) =====
// Built from Worksheet spec.md section 5 and qtypes.typ (section 10A). If a component must change,
// change the spec first, then this file (spec R-FILE-8). Copy this file into each lesson folder and write:
//   #import "ws.typ": *
// Put that line AFTER  #import "template.typ": *  so that these definitions are the ones used.
// The version is chosen when compiling: --input version=student | supported | answers
//
// CHANGE AN ELEMENT: edit its code here and save. Worksheet Builder redraws its picture and reads its settings again.
// ADD AN ELEMENT: write a new #let in this file and save. It appears in Worksheet Builder under "My elements".
// Comments directly above the #let can say more (all of them can be left out):
//   Label: Safety note                   the name in the grid
//   Group: Boxes and frames              the part of the grid it goes in
//   Example: safety[Wear goggles.]       what is inserted, and what the picture shows
//   any other line                       the description
// Start a name with _ to keep a helper out of the grid.

#import "@preview/chemformula:0.1.1": ch

#let V   = sys.inputs.at("version", default: "student")
#let SUP = V == "supported"
#let ANS = V == "answers"
#let ansred = red.darken(20%)

// ---- spec 5.1 Key-idea box (explanation box) ----
#let keybox(title: none, color: blue, body) = block(
  width: 100%, breakable: false,
  fill: color.lighten(92%), stroke: 0.8pt + color.lighten(35%), radius: 7pt,
  inset: (x: 1em, y: 0.85em), above: 0.9em, below: 0.9em,
  { set enum(full: false, numbering: "1.a.i.", body-indent: 0.5em)   // a list in here is steps, not questions
    if title != none [#text(weight: "bold", title) \ ]; body })

// ---- spec 5.2 Gaps (inline answer boxes) ----
#let boxgrey = luma(205)
// inline gap in a sentence or table; a = the answer, shown in red in the answer key
// (place, not align: the answer must not move the box, so the gap sits the same in every version)
#let gl(w: 4em, a: none) = box(width: w, height: 1.9em, baseline: 33%, fill: white,
  stroke: 0.6pt + boxgrey, radius: 2.5pt,
  if ANS and a != none { place(center + horizon, text(fill: red.darken(20%), weight: "bold", a)) })
// Label: Small gap with an answer
// Group: Gaps and answer boxes
// small lowered gap for a subscript number in a formula (e.g. Li☐SO4)
// Example: sg(a: [2])
#let sg(a: none) = box(width: 0.9em, height: 1.05em, baseline: 45%, stroke: 0.6pt + boxgrey, radius: 2pt,
  if ANS and a != none { place(center + horizon, text(size: 0.75em, fill: red.darken(20%), weight: "bold", a)) })
#let sgl = sg()   // the same gap without an answer
// gap inside maths: inside a fraction, a bracket or an exponent; padded so it clears the fraction bar
#let mg(w, a: none) = box(inset: (y: 2pt), box(width: w, height: 1.1em, stroke: 0.6pt + boxgrey, radius: 2pt, baseline: 25%,
  if ANS and a != none { place(center + horizon, text(size: 0.85em, fill: red.darken(20%), weight: "bold", a)) }))
// short gap for a table cell
#let tb(w: 5em) = box(width: w, height: 1.35em, baseline: 25%, stroke: 0.6pt + boxgrey, radius: 2.5pt)

// ---- spec 5.3 Answer boxes ----
// stretches to fill the space left on the page; weight shares the space between several boxes on one page
#let abox(weight: 1, body: none) = block(width: 100%,
  height: if SUP and body != none { auto } else { weight * 1fr },
  above: 0.6em, below: 0.4em, stroke: 0.6pt + boxgrey, radius: 4pt,
  inset: (x: 1em, y: 0.8em), breakable: false, if body != none { body })
// fixed height (h in em, e.g. 3.4em)
#let fixbox(h, body: none) = block(width: 100%,
  height: if SUP and body != none { auto } else { h },
  above: 0.6em, below: 0.4em, stroke: 0.6pt + boxgrey, radius: 4pt,
  inset: (x: 1em, y: 0.8em), breakable: false, if body != none { body })
// calculation box: working space with "answer = ____ unit" in the bottom-right corner
#let calcbox(h, unit) = block(width: 100%, height: h, breakable: false, above: 0.6em, below: 0.4em,
  stroke: 0.6pt + boxgrey, radius: 4pt, inset: 0.6em,
  align(right + bottom, [answer = #gl(w: 4.5em) #unit]))
#let lines(n) = if not ANS { block(breakable: false, above: 0.4em, below: 0.6em,
  for i in range(n) { v(1.7em); line(length: 100%, stroke: 0.4pt + gray) }) }

// ---- spec 5.4 Questions ----
// numbered question: bold "N." in a 1.7em column, text wraps under the text, not under the number
// #q[Question] counts by itself. #q(n: 7)[Question] (or the older #q[7][Question]) sets the number, and the next ones count on from it.
#let _q-count = counter("ws-question")
#let _q-number(n) = {
  let typed = if type(n) == content and n.has("text") { n.text } else if type(n) in (int, str) { str(n) } else { "" }
  if n == auto { _q-count.step(); context _q-count.display() }
  else { if typed.match(regex("^\d+$")) != none { _q-count.update(int(typed)) }; [#n] }
}
#let _part(level, n) = [#strong(numbering(if level == 1 { "a." } else { "i." }, n))#h(0.5em)]   // + gives a. b., and + inside it i. ii.
// PLAIN LISTS AS QUESTIONS. Put  #show: questions  in the sheet after its #set lines. Then no #q is needed:
// + at the margin is the next question (1. 2. 3., also after an answer box), + inside it is a part (a. b.), and + inside that is i. ii.
#let questions(body) = {
  set enum(full: true, indent: 0pt, body-indent: 0pt, numbering: (..n) => if n.pos().len() > 1 { _part(n.pos().len() - 1, n.pos().last()) }
    else { box(width: 1.7em, align(left)[#metadata("q")<ws-q>*#_q-number(auto).*]) })
  show enum: it => block(above: 1.1em, below: 0.6em, sticky: true, it)   // a question stays with its answer box
  show math.equation.where(block: true): set math.equation(supplement: [ws-block])
  body
}
// Label: Set the next question number
// Group: Boxes and frames
// The next question gets this number, and the others count on from it. Needed only when the count must jump.
// Example: next-question(7)
#let next-question(n) = _q-count.update(n - 1)
// Label: Numbered steps
// Group: Boxes and frames
// Method steps 1. 2. 3. that are not questions. They start at 1 and do not change the question numbers.
// Example: steps[+ Measure the mass.]
#let steps(body) = { set enum(full: false, numbering: "1.a.i.", body-indent: 0.5em); show enum: set block(sticky: false); body }

// The older way: a question as a function. It shares its count with the plain lists.
#let q(n: auto, ..old, body) = block(above: 1.1em, below: 0.3em, breakable: false, sticky: true,
  grid(columns: (1.7em, 1fr), [#metadata("q")<ws-q>*#_q-number(old.pos().at(0, default: n)).*], {   // the label tells #to where a question starts
    show math.equation.where(block: true): set math.equation(supplement: [ws-block])   // tells #to it is in a $ ... $ block
    set enum(full: true, body-indent: 0pt, numbering: (..n) => _part(n.pos().len(), n.pos().last()))
    body
  }))

// the gap that #to makes in a line of text or inline maths
#let _to-text = [#metadata("to")<ws-to>] + context {
  let before = query(selector(<ws-to>).before(here()))
  if before.len() == 0 { return h(0.5em) }
  let me = before.last().location()
  // the markers of each question, split again where the column or the page changes
  let runs = ((),)
  for m in query(selector(<ws-to>).or(<ws-q>)) {
    let l = m.location()
    if m.value == "q" { runs.push(()); continue }
    let last = runs.last().at(-1, default: none)
    if last != none and (last.page() != l.page() or l.position().y < last.position().y - 1pt) { runs.push(()) }
    runs.last().push(l)
  }
  let run = runs.find(r => me in r)
  // the 1st markers of all lines share one position, the 2nd markers the next one, and so on
  let same-line(a, b) = calc.abs((a.position().y - b.position().y).pt()) < 1
  let nth(l) = run.filter(o => same-line(o, l) and o.position().x < l.position().x).len()
  let x = calc.max(..run.filter(o => nth(o) == nth(me)).map(o => o.position().x))
  h(x - me.position().x + 0.5em)
}

// Label: Aligned answer boxes
// Group: Gaps and answer boxes
// Write #to before each box: all boxes after a #to in the same question line up. Each part must fit on one line.
// Example: [*a.* Mass #to #gl() g \ *b.* Change in volume #to #gl() cm#super[3]]
// It also works in maths, $Q #to = m c Delta T$, and in formulas, #chem("2Mg + O2 #to -> 2MgO").
#let to = context if math.equation.supplement == [ws-block] { $&$.body } else { _to-text }

// formulas and equations in the standard maths font (R-CHEM-1); #to and the gaps can be used inside them
#let chem = ch.with(scope: (ch: ch, to: to, gl: gl, mg: mg, sg: sg, sgl: sgl))

// ---- spec 5.5 Pills (one standard for word banks, tags and labels) ----
// STANDARD PILL. The vertical padding is an OUTSET: it is painted but takes no layout space, so the
// word sits exactly on the text baseline (an inline pill lines up with the words around it), the line
// spacing does not change, and every pill has the same height whatever letters or formulas it holds.
#let pill(color: blue, size: 1em, width: auto, body) = box(
  width: width,
  fill: color.lighten(90%), stroke: 0.8pt + color, radius: 1em,
  inset: (x: 0.55em, y: 0pt),
  outset: (top: 0.32em, bottom: 0.4em),   // bottom a little deeper: room for descenders and subscripts
  align(center, text(size: size, weight: "semibold", top-edge: "cap-height", bottom-edge: "baseline", {
    show math.equation: set text(weight: "bold")   // chem() formulas match the semibold words
    body
  })),
)

// Tags and labels: the same pill with smaller text
#let ext    = pill(color: purple, size: 0.8em)[EXTENSION]
#let hard   = pill(color: red, size: 0.8em)[CHALLENGE]
#let crit-a = pill(color: blue, size: 0.9em)[Criterion A]
#let crit-b = pill(color: yellow.darken(15%), size: 0.9em)[Criterion B]
#let crit-c = pill(color: orange, size: 0.9em)[Criterion C]
#let crit-d = pill(color: green.darken(10%), size: 0.9em)[Criterion D]

// ---- spec 5.6 Word bank ----
// The number of columns shrinks automatically so that the widest word always fits in its pill
#let wordbank(cols: auto, color: blue, note: [some words are not needed], ..words) = block(
  width: 100%, inset: (x: 0.7em, y: 0.75em), radius: 6pt, breakable: false, above: 0.8em, below: 0.9em,
  fill: color.lighten(95%), stroke: (paint: color.lighten(40%), dash: "dashed", thickness: 0.6pt),
  layout(size => {
    let ws = words.pos()
    let gut = 0.8em.to-absolute()
    let widest = calc.max(..ws.map(w => measure(pill(w)).width)) + 0.6em.to-absolute()   // + 0.3em clear each side
    let fit = calc.max(1, calc.floor((size.width + gut) / (widest + gut)))
    let n = calc.min(if cols == auto { 6 } else { cols }, fit, ws.len())
    stack(spacing: 1.05em,   // 0.32em pill outset + about 0.7em clear space under the title
      [#text(size: 0.85em, weight: "semibold", fill: color.darken(20%))[Word bank] #h(0.5em) #text(size: 0.8em, fill: gray.darken(20%))[(#note)]],
      grid(columns: (1fr,) * n, column-gutter: 0.8em, row-gutter: 1.3em,   // 0.72em of outsets + about 0.6em clear
        ..ws.map(w => pill(color: color, width: 100%, w))),
    )
    v(0.4em)   // the last row's bottom outset
  }),
)

// ---- spec 5.7 Hints and sentence frames ----
#let hint(t) = if SUP { text(size: 0.9em, style: "italic", fill: luma(70))[Hint: #t] }
#let frame(body) = { set par(leading: 1.1em); text(style: "italic", fill: luma(70))[Sentence frame: #body] }

// ---- spec 5.8 Inquiry question, exit ticket, starter ----
#let inquiry(t) = block(width: 100%, inset: 0.9em, radius: 4pt, stroke: 1pt + orange,
  fill: orange.lighten(92%), above: 0.6em, below: 0.8em)[*Inquiry question:* #t]
#let exitbox(body) = block(width: 100%, inset: 0.9em, radius: 4pt, stroke: 1pt + orange,
  fill: orange.lighten(92%), above: 1.6em, breakable: false)[*Exit ticket.* #body]

// ===== QUESTION TYPES (spec 10A.1, from qtypes.typ) =====
#let letters = "ABCDEFGHIJKL"

// ---- tick box (one size everywhere) ----
// a drawn tick (the ✓ character comes out like a "V" in IBM Plex Sans)
#let tick-mark(size: 0.9em, col: ansred) = box(width: size, height: size, {
  place(line(start: (5%, 55%), end: (38%, 90%), stroke: (paint: col, thickness: 1.4pt, cap: "round")))
  place(line(start: (38%, 90%), end: (95%, 8%), stroke: (paint: col, thickness: 1.4pt, cap: "round")))
})
#let tickbox(on: false) = box(width: 1.3em, height: 1.3em, baseline: 25%, stroke: 0.8pt + black, radius: 1.5pt,
  if on { place(center + horizon, tick-mark()) })

// ---- MULTIPLE CHOICE: lettered options, tick box on the right, equal-height boxes ----
// ok: tuple of correct indices (0 = A); cols: 2 normally, 1 for long options, 4 for one-word options or pictures
#let mcq(cols: 2, ok: (), ..opts) = block(breakable: false, above: 0.6em, below: 0.9em, layout(size => {
  let cell-w = (size.width - 0.8em.to-absolute() * (cols - 1)) / cols
  let rows = opts.pos().enumerate().map(((i, o)) => grid(columns: (auto, 1fr, auto), column-gutter: 0.5em, align: horizon,
    text(weight: "bold")[#letters.at(i)], o, tickbox(on: ANS and ok.contains(i))))
  let tallest = calc.max(..rows.map(r => measure(block(width: cell-w - 1.2em.to-absolute(), r)).height))
  grid(columns: (1fr,) * cols, column-gutter: 0.8em, row-gutter: 0.55em,
    ..rows.map(r => box(width: 100%, height: tallest + 1.1em, stroke: (paint: gray.transparentize(50%), dash: "dotted"),
      radius: 3pt, inset: (x: 0.6em, y: 0.55em), align(horizon, r))))
}))

// ---- TICK THE TRUE STATEMENTS (any number may be true) ----
#let ticklist(ok: (), ..stmts) = block(breakable: false, above: 0.6em, below: 0.9em, table(
  columns: (1fr, auto), inset: (x: 0.7em, y: 0.65em), align: (left + horizon, center + horizon),
  stroke: (x, y) => (bottom: 0.5pt + gray.lighten(30%), top: if y == 0 { 0.5pt + gray.lighten(30%) }),
  ..stmts.pos().enumerate().map(((i, s)) => (s, tickbox(on: ANS and ok.contains(i)))).flatten()))

// ---- TRUE / FALSE with correction (the teacher's own format) ----
// rows: ((claim, true?, correction-or-evidence), ...)
#let tftable(rows, rh: 3.2em) = block(breakable: false, above: 0.6em, below: 0.9em, table(
  columns: (1.3fr, auto, 1.5fr), inset: 0.6em, stroke: 0.5pt + gray, align: (left + horizon, center + horizon, left + horizon),
  table.header([*Claim*], [*True or false?*], [*If false, correct it. If true, give evidence.*]),
  ..rows.map(((c, t, e)) => (c,
    if ANS { text(fill: ansred, weight: "bold")[#if t [True] else [False]] } else [True #h(0.6em) / #h(0.6em) False],
    box(height: rh, width: 100%, if ANS { align(horizon, text(fill: ansred, size: 0.92em, e)) }))).flatten()))

// ---- CIRCLE THE CORRECT WORD ----
#let circ(ok, ..opts) = opts.pos().enumerate().map(((i, o)) => {
  let hit = ANS and i == ok
  box(inset: (x: 4pt, y: 2pt), outset: (y: 1pt), radius: 1em, stroke: if hit { 1.2pt + red } else { none },
    text(weight: "bold", fill: if hit { ansred } else { black }, o))
}).join([#h(0.5em)/#h(0.5em)])

// ---- MATCHING by letters: numbered items left, lettered options right, letter gap after each item ----
// key: the correct letter for each item, e.g. ("C", "A", "D")
#let match-letters(items, options, key, note: [Write the letter. One option is not needed.]) = block(breakable: false, above: 0.6em, below: 0.9em, {
  text(size: 0.85em, fill: gray.darken(30%), style: "italic", note)
  v(0.2em)
  grid(columns: (1fr, 1.3fr), column-gutter: 1.6em, row-gutter: 0.9em, align: horizon,
    ..range(calc.max(items.len(), options.len())).map(i => (
      if i < items.len() { grid(columns: (1.6em, 1fr, auto), align: horizon, [*#(i + 1).*], items.at(i), gl(w: 2.2em, a: key.at(i))) } else [],
      if i < options.len() { grid(columns: (1.6em, 1fr), align: horizon, [*#letters.at(i)*], options.at(i)) } else [],
    )).flatten())
})

// ---- MATCHING by lines: dots to join, for up to 5 pairs ----
#let match-lines(lhs, rhs, key: none) = {
  let item(t) = box(inset: 0.5em, radius: 4pt, stroke: 0.6pt + gray, t)
  let dot = text(size: 1.3em)[●]
  let rows = lhs.len()
  block(breakable: false, above: 0.6em, below: 0.9em, align(center, grid(
    columns: (auto, auto, 9em, auto, auto), column-gutter: 0.4em, row-gutter: 1.3em,
    align: (right + horizon, horizon, horizon, horizon, left + horizon),
    ..range(rows).map(i => (item(lhs.at(i)), dot,
      if ANS and key != none { align(center, text(fill: ansred, weight: "bold", size: 0.9em)[→ #rhs.at(key.at(i))]) } else [],
      dot, item(rhs.at(i)))).flatten())))
}

// ---- SORT / CLASSIFY: items as rows, a tick column per category ----
#let sorttable(cats, items, key) = block(breakable: false, above: 0.6em, below: 0.9em, table(
  columns: (2.2fr,) + (1fr,) * cats.len(), rows: (auto,) + (2.1em,) * items.len(), inset: 0.55em, stroke: 0.5pt + gray,
  align: (x, y) => if x == 0 { left + horizon } else { center + horizon },
  table.header([], ..cats.map(c => [*#c*])),
  ..items.enumerate().map(((i, it)) => (it, ..range(cats.len()).map(j => if ANS and key.at(i) == j { tick-mark() } else []))).flatten()))

// ---- ORDER THE STEPS: scrambled lettered steps, boxes for the order ----
#let sequence(steps, key) = block(breakable: false, above: 0.6em, below: 0.9em, {
  grid(columns: (1.6em, 1fr), row-gutter: 0.6em, ..steps.enumerate().map(((i, s)) => ([*#letters.at(i)*], s)).flatten())
  v(0.6em)
  let n = steps.len()
  let lab(t) = text(size: 0.8em, fill: gray.darken(30%), t)
  align(center, grid(columns: n * 2 - 1, column-gutter: 0.4em, row-gutter: 0.3em, align: center + horizon,
    ..range(n).map(i => (gl(w: 2.2em, a: key.at(i)),) + if i < n - 1 { (sym.arrow,) } else { () }).flatten(),
    ..range(n * 2 - 1).map(i => if i == 0 { lab[first] } else if i == n * 2 - 2 { lab[last] } else [])))
})
