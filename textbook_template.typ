// ===== SCIENCE TEXTBOOK TEMPLATE (one source -> website and print PDF, built with haita) =====
// main.typ:       (imports book.typ) #textbook(title: [...], tree: (chapter("density", content: include "chapters/density.typ"),))
// a chapter file: #import "../textbook_template.typ": *
//                 #show: chapter-page.with(title: [Density])
//
// Colours, type and boxes follow "Worksheet template/Worksheet spec.md" (sections 3-5).
//
// THE ONE RULE FOR THE WEB: HTML export drops page layout (place, grid, rect, cetz drawings).
// Text, headings, lists, tables, maths and images come through. Wrap anything drawn in #diagram[...]
// or #drawn[...] so it is exported as an SVG picture.

// haita is loaded only by book.typ, so that chapters can be previewed in the editor
#import "@preview/chemformula:0.1.1": ch as _ch
#import "ws.typ": to as _ws-to   // a copy of Worksheet template/ws.typ, so that the folder builds on its own (GitHub)

// #to: the worksheet's alignment gap. Put it before each arrow or + so that they line up between
// lines, e.g. ch("HCl #to -> H+(aq) #to + Cl-"). It works in PDF only (it measures positions), so on
// the web it is a plain space. Keep the cells that use it left-aligned.
#let to = context if "target" in dictionary(std) and std.target() == "html" { h(0.5em) } else { _ws-to }

// Charges are drawn circled: H+ -> H with a circled plus, Cl- -> circled minus,
// Fe^3+ -> "3" next to a circled plus. Set to false for plain + and - signs.
#let circled-charges = true
// Print: a ring clear of a bold sign, drawn with lines so the weight is steady at any size.
// Web: the bold unicode glyph, because a drawn box would be exported as a block-level frame
// and break the line. A leading magnitude (Fe^3+) goes inside the same item, so no gap opens.
#let _charge-item(n, sign, force-print: false) = context if "target" in dictionary(std) and std.target() == "html" and not force-print {
  // Same ring and bold sign as print. SVG cannot sit inside MathML (it is dropped), so the ring
  // is an inline-styled MathML <mtext> with a round border.
  // The whole ring and sign is one vector picture used as a mask over a background of the text colour: it
  // stays crisp at any size and zoom, and follows the text colour. (Thin gradient bars lost pixels at small
  // sizes.) The text is kept, pushed out of sight, for copy and paste. The number and the ring are the same
  // height and sit on the same middle line (vertical-align: middle) so that they stay level.
  let plus = if sign == "+" { "<rect x='10' y='5.5' width='2' height='11'/>" } else { "" }
  let svg = ("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 22 22'><circle cx='11' cy='11' r='10.2' fill='none' "
    + "stroke='black' stroke-width='1.4'/><rect x='5.5' y='10' width='11' height='2'/>" + plus + "</svg>")
  let mask = "url(\"data:image/svg+xml;utf8," + svg + "\") center/100% 100% no-repeat"
  (if n != "" { html.elem("mtext", attrs: (style: "display:inline-block;height:1.1em;line-height:1.1em;vertical-align:middle;"
    + "font-weight:700;font-size:1em;margin-right:0.1em"), n) })
  html.elem("mtext", attrs: (style: "display:inline-block;width:1.1em;height:1.1em;vertical-align:middle;font-size:1em;"
    + "overflow:hidden;text-indent:-100em;white-space:nowrap;margin-left:0.05em;background:currentColor;"
    + "-webkit-mask:" + mask + ";mask:" + mask), if sign == "+" { "+" } else { sym.minus })
} else {
  let d = 1.1em
  let c = text.fill   // strokes follow the surrounding text colour
  let ring = box(width: d, height: d, {
    place(circle(width: d, stroke: 0.06em + c))
    place(center + horizon, line(length: 0.5em, stroke: 0.12em + c))
    if sign == "+" { place(center + horizon, line(length: 0.5em, angle: 90deg, stroke: 0.12em + c)) }
  })
  // the magnitude is bold and sized to the ring, centred on the same horizontal line
  let num = if n != "" {
    box(height: d, align(horizon, text(size: 1.15em, weight: "bold", top-edge: "cap-height", bottom-edge: "baseline", n)))
  }
  box(baseline: 0.1em, height: d, stack(dir: ltr, spacing: 0.1em, ..(if num != none { (num,) } else { () }), ring))
}
// one scope entry per distinct charge in the formula: zzp / zzm, then the magnitude (zzp3)
#let _circ(n, s) = "^($" + "zz" + (if s == "+" { "p" } else { "m" }) + n + "$)"
#let _circle-charges(s) = {
  let s = s.replace(regex("\^(\d*)([+-])"), m => _circ(m.captures.at(0), m.captures.at(1)))
  s.replace(regex("([A-Za-z0-9\)\]])([+-])(\s|$|[\)\]\;\@\"_])"),
    m => m.captures.at(0) + _circ("", m.captures.at(1)) + m.captures.at(2))
}
// force-print: the print-style items, used only to measure widths on the web (HTML elements have no size)
#let _charge-scope(s, force-print: false) = {
  let sc = (:)
  for m in s.matches(regex("zz([pm])(\d*)")) {
    sc.insert(m.text, _charge-item(m.captures.at(1), if m.captures.at(0) == "p" { "+" } else { "-" }, force-print: force-print))
  }
  sc
}

// Web version of #to. The browser cannot measure positions, so each line is cut at its #to marks, the
// pieces are measured here, and every piece sits in an inline box as wide as the widest piece in the same
// column. The lines of one run (between headings) share their columns, as the PDF does. Widths come from
// Typst's own fonts, so a browser that sets the maths slightly wider can leave a pixel or two of drift.
#let _web-aligned(segs, scope, mscope, args) = context {
  let size = text.size
  let widths = segs.map(s => measure(_ch(s, scope: mscope, ..args)).width / size)
  let marker = [#metadata(widths)<tb-to-row>]
  let ahead = query(selector(<tb-to-row>).after(here()))
  let colw = widths
  if ahead.len() > 0 {
    let me = ahead.first().location()
    let runs = ((),)
    for it in query(selector(<tb-to-row>).or(heading)) {
      if it.func() == heading { runs.push(()) } else { runs.last().push(it) }
    }
    let run = runs.find(r => r.any(m => m.location() == me))
    if run != none {
      colw = range(segs.len()).map(i => calc.max(..run.map(m => m.value.at(i, default: 0))))
    }
  }
  html.elem("span", attrs: (class: "ch-line", style: "white-space:nowrap"), {
    marker
    let piece(i) = {
      let r = _ch(segs.at(i), scope: scope, ..args)
      if i < segs.len() - 1 {
        html.elem("span", attrs: (style: "display:inline-block;min-width:" + str(calc.round(colw.at(i) * 1.04 + 0.5, digits: 3)) + "em"), r)
      } else { r }
    }
    // the two sides of the arrow, so that a table too wide for a phone can break the line there (web.js, web.css)
    let arrow = segs.position(s => s.starts-with("->") or s.starts-with("<=>"))
    if arrow in (none, 0) { range(segs.len()).map(piece).join() } else {
      html.elem("span", attrs: (class: "ch-side"), range(arrow).map(piece).join())
      html.elem("span", attrs: (class: "ch-side"), range(arrow, segs.len()).map(piece).join())
    }
  })
}
// State symbols (aq) (s) (l) (g): chemformula 0.1.1 sets (aq) as an italic maths variable
// (a subscript after a charge) and errors on H+(aq). Quoting makes them upright text on the baseline.
// After a subscript digit (CO2(g)) the digit and the state share one subscript, so the state does not
// nest a level lower under the digit.
#let _states(s) = s.replace(regex("(?:([A-Za-z\)\]])(\d+))?\s*\((aq|s|l|g)\)"), m => {
  let (pre, digits, state) = m.captures
  let q = "\"(" + state + ")\""
  if digits == none { "_(" + q + ")" } else { pre + "_(" + digits + q + ")" }
})
// A formula as plain Unicode text (H₂O, H⁺, SO₄²⁻). Headings use it: Haita makes web headings, the
// sidebar and the page list from plain text only, and it cannot read maths.
#let _subs = ("0": "₀", "1": "₁", "2": "₂", "3": "₃", "4": "₄", "5": "₅", "6": "₆", "7": "₇", "8": "₈", "9": "₉")
#let _sups = ("0": "⁰", "1": "¹", "2": "²", "3": "³", "4": "⁴", "5": "⁵", "6": "⁶", "7": "⁷", "8": "⁸", "9": "⁹", "+": "⁺", "-": "⁻")
#let _map(txt, table) = txt.clusters().map(c => table.at(c, default: c)).join()
#let _unicode(f) = {
  let u = f.replace(regex("#to\\s*"), "").replace("<=>", "⇌").replace("->", "→")
  u = u.replace(regex("\\^(\\d*[+-])"), m => _map(m.captures.at(0), _sups))
  u = u.replace(regex("([A-Za-z\\)\\]])(\\d+)"), m => m.captures.at(0) + _map(m.captures.at(1), _subs))
  u.replace(regex("([A-Za-z0-9\\)\\]₀-₉])([+-])(\\s|$|\\()"), m => m.captures.at(0) + _map(m.captures.at(1), _sups) + m.captures.at(2))
}
// Web: a bracket in MathML is a stretchy <mo>, which the browser grows to the height of a subscript next to
// it and pads with space ( Al2 ( SO4 ) 3 ). Brackets that are plain text do not stretch, so on the web they
// are written as quoted text, with a number after a closing bracket kept as a subscript. Run on a formula
// after _states: quoted text and the _( ) and ^( ) groups are left alone.
#let _text-brackets(f) = f.replace(regex("\"[^\"]*\"|[_^]\\((?:\"[^\"]*\"|[^)\"])*\\)|\\)\\d+|[()]"), m => {
  let t = m.text
  if t.starts-with("\"") or t.starts-with("_") or t.starts-with("^") { t }
  else if t.starts-with(")") and t.len() > 1 { "\")\"_(" + t.slice(1) + ")" }
  else { "\"" + t + "\"" }
})
#let _ch-render(formula, scope: (:), web-brackets: false, ..args) = if type(formula) != str { _ch(formula, scope: scope, ..args) } else {
  let f = _states(formula)
  if web-brackets { f = _text-brackets(f) }
  let user-scope = scope
  let mscope = scope
  if circled-charges {
    // a state after a charge goes on its own empty base, so it follows the charge instead of
    // stacking under it (which pushes it out to the side on ions like SO4^2-)
    f = _circle-charges(f).replace(regex("(\$\))_\(\""), m => m.captures.at(0) + "\"\"_(\"")
    scope = _charge-scope(f) + scope
    mscope = _charge-scope(f, force-print: true) + mscope
  }
  if f.contains("#to") {
    // after #to, maths no longer treats a + as a binary sign and drops the gap after it, so a + that
    // follows #to is set as plain text with its own gap
    f = f.replace(regex("#to\s*\+\s*"), "#to zzplus ")
    let plus = (zzplus: [+#h(0.3em)])
    // #to is the worksheet's gap itself (PDF), not a context wrapped around it, or the maths spacing
    // after a following + is lost. On the web the line is cut at each #to instead (see _web-aligned).
    context if "target" in dictionary(std) and std.target() == "html" {
      _web-aligned(f.split(regex("\s*#to\s*")), plus + scope, plus + mscope, args)
    } else {
      _ch(f, scope: (to: _ws-to) + plus + scope, ..args)
    }
  } else {
    // web: a browser cannot break a line inside maths, so an equation is cut in two at its arrow (.ch-eq in web.css)
    let cut = f.position(regex("\s(->|<=>)"))
    if cut == none { _ch(f, scope: scope, ..args) } else {
      context if "target" in dictionary(std) and std.target() == "html" {
        html.elem("span", attrs: (class: "ch-eq"), { _ch(f.slice(0, cut), scope: scope, ..args); [ ]; _ch(f.slice(cut).trim(), scope: scope, ..args) })
      } else { _ch(f, scope: scope, ..args) }
    }
  }
}
// The formula, plus its plain-text form carried alongside as metadata (invisible) for headings to find.
#let ch(formula, scope: (:), ..args) = if type(formula) == str {
  [#metadata((chem: _unicode(formula)))] + if formula.contains("(") {
    context if "target" in dictionary(std) and std.target() == "html" { _ch-render(formula, scope: scope, web-brackets: true, ..args) } else { _ch-render(formula, scope: scope, ..args) }
  } else { _ch-render(formula, scope: scope, ..args) }
} else { _ch-render(formula, scope: scope, ..args) }
#let chem = ch
#let V   = sys.inputs.at("version", default: "student")   // student | supported | answers
#let SUP = V == "supported"
#let ANS = V == "answers"

#let accent  = rgb("#1f4e79")
#let ansred  = red.darken(20%)

// target() only exists when the html feature is on; an editor preview has it off
#let _web() = "target" in dictionary(std) and std.target() == "html"
// the plain text of some content (for sorting key words)
#let to-string(it) = if type(it) == str { it } else if type(it) != content { str(it) } else if it.has("text") {
  to-string(it.text) } else if it.has("children") { it.children.map(to-string).join() } else if it.has("body") {
  to-string(it.body) } else if it.has("child") { to-string(it.child) } else if it == [ ] { " " } else { "" }
// the plain text of a heading's content, formulas written by #ch as Unicode
#let _plain(it) = {
  if type(it) == str { it }
  else if type(it) != content { str(it) }
  else if it.func() == metadata { if type(it.value) == dictionary and "chem" in it.value { it.value.chem } else { "" } }
  else if it.func() == math.equation { "" }
  else if it.has("text") { it.text }
  else if it.has("children") { it.children.map(_plain).join("") }
  else if it.has("body") { _plain(it.body) }
  else if it == [ ] { " " }
  else { "" }
}
#let _el(tag, class: none, ..attrs, body) = {
  let a = attrs.named()
  if class != none { a.insert("class", class) }
  html.elem(tag, attrs: a, body)
}

// ---------------------------------------------------------------- drawn content
// html.frame does not inherit the print styles, so set the drawing's font here
#let _frame(body) = html.frame({ set text(font: "IBM Plex Sans", size: 10.5pt); set par(justify: false); body })
// Anything that uses layout or drawing. In the web page it becomes an SVG of width w.
// alt: describes the drawing for screen readers on the web.
#let drawn(body, w: 16cm, alt: none) = context if _web() {
  if alt == none { _el("div", class: "drawn", _frame(block(width: w, body))) }
  else { _el("div", class: "drawn", role: "img", aria-label: alt, _frame(block(width: w, body))) }
} else { body }

// Numbered figure for drawings. Photos can go in a normal #figure(image(..)).
// alt: describes the picture for screen readers on the web.
#let diagram(body, caption: none, alt: "") = figure(kind: image, caption: caption,
  context if _web() {
    _el("div", class: "drawn", role: "img", aria-label: alt, _frame(body))
  } else { body })

// ---------------------------------------------------------------- structures and dot-and-cross
// These wrap themselves for the web, so they also work in tables and answers without #diagram.
// Each sits on its own line; in a sentence write the condensed formula with #chem("CH3CH2OH").
#import "molecules.typ" as _mol
#import "molecules.typ": F, S, D, B, up, dn, CX, bracketed
#import "dotcross.typ" as _dc
#import "figures.typ": *      // charge, particle, atom-diagram
// #formula-arrows(($c$, [concentration]), ($n$, [amount]), ($V$, [volume])): the formula c = n / V with an arrow
// from a label to each symbol. Do not put it in #drawn or #diagram: on the web it is live text and maths.
#import "figures.typ" as _fig
#let formula-arrows(subject, top, bottom, ..args) = context if _web() {
  let arrow(dir) = _el("span", class: "fa-arrow fa-" + dir, aria-hidden: "true", [])
  let label(it) = _el("span", class: "fa-label", it)
  _el("div", class: "formula-arrows", {
    label(subject.at(1))
    arrow("right")
    _el("span", class: "fa-formula", $#subject.at(0).body = #math.frac(top.at(0).body, bottom.at(0).body)$)
    _el("span", class: "fa-parts", for part in (top, bottom) { _el("span", { arrow("left"); label(part.at(1)) }) })
  })
} else { _fig.formula-arrows(subject, top, bottom, ..args) }
#let _struct(body) = context if _web() { _el("div", class: "struct", _frame(body)) } else { body }
#let skel(..args) = _struct(_mol.skel(..args))          // skeletal formula from SMILES
#let disp(..args) = _struct(_mol.disp(..args))          // displayed formula (alchemist)
#let covd(..args) = _struct(_dc.covd(..args))           // dot-and-cross, any molecule
#let dotcross(..args) = _struct(_dc.dotcross(..args))   // dot-and-cross presets: "H2O", "CO2", ...
#import "iond.typ" as _iond
#let ion-dotcross(name, ..args) = _struct(_iond.idraw(name, ..args))   // polyatomic ions: "OH", "NH4", "CO3", "NO3", "SO4", "HCO3"
#let displayed(..rows) = _struct(disp-grid(..rows))   // displayed formula: #displayed(("H", "—", "Cl"))

// ---------------------------------------------------------------- links to other lessons
// #see("acids-bases/titration")[Titration]: the path is the unit folder and the lesson's file name.
// It links on the web and in the book PDF. When a chapter is previewed on its own, the text is shown in italics.
#let see(path, body) = context {
  let lbl = label("page:/" + path)
  if query(lbl).len() > 0 { link(lbl, body) } else { emph(body) }
}

// ---------------------------------------------------------------- graphs (see graphs.typ)
#import "graphs.typ" as _gr
#import "graphs.typ": fit-values
#let scatter-graph(..args) = _struct(_gr.scatter-graph(..args))
#let line-graph(..args)    = _struct(_gr.line-graph(..args))
#let blank-graph(..args)   = _struct(_gr.blank-graph(..args))

// ---------------------------------------------------------------- simulations
// #sim("ph-scale.html", caption: [...], alt: "...")
// A web page from the sims/ folder, live in the website. book.typ copies the file (and any extra
// files: listed in files:, such as a 3D model) into the website's sims/ folder.
// Print: a box with a QR code that opens the simulation on a phone.
#import "@preview/tiaoma:0.3.0": qrcode as _qr
#let site-url = "https://scientific-lee.github.io/MYP-textbook/"   // the published website
#let sim(file, caption: none, alt: "", height: 420, files: ()) = {
  [#metadata((file: file, files: files))<tb-sim>]
  figure(kind: "sim", supplement: [Simulation], caption: caption, context if _web() {
    _el("div", class: "sim", {
      // pages are one folder down (acids-bases/titration.html), the simulations are in sims/
      html.elem("iframe", attrs: (src: "../sims/" + file, title: alt, loading: "lazy",
        style: "height:" + str(height) + "px", allowfullscreen: ""))
      _el("a", class: "sim-open", href: "../sims/" + file, target: "_blank")[Open full screen ↗]
    })
  } else {
    let url = site-url + "sims/" + file
    block(width: 100%, inset: 0.8em, radius: 4pt, stroke: 1pt + accent, breakable: false,
      grid(columns: (2.4cm, 1fr), gutter: 1em, align: horizon,
        _qr(url, width: 2.4cm),
        align(left)[*Interactive simulation.* Scan the code, or open the website version of this page, to try it. \
         #text(size: 0.85em, fill: luma(90), url)]))
  })
}

// ---------------------------------------------------------------- boxes
// label: none gives a box with no title bar. breakable: false keeps a short box on one page.
// fold: on the web the box becomes a <details> that the reader can open and close (the title is the
// clickable bar). open: sets whether it starts open. Print is never folded.
#let _box(kind, label, title, color, body, breakable: false, fold: false, open: true) = context if _web() and fold and label != none {
  _el(
    "details", class: "box " + kind, ..if open { (open: "") },
    {
      _el("summary", class: "box-title", { label; if title != none [: #title] })
      body
    })
} else if _web() {
  _el("aside", class: "box " + kind, {
    if label != none { _el("p", class: "box-title", { label; if title != none [: #title] }) }
    body
  })
} else {
  block(width: 100%, breakable: breakable, above: 1em, below: 1em,
    fill: color.lighten(92%), stroke: 0.8pt + color.lighten(35%), radius: 7pt,
    inset: (x: 1em, y: 0.85em), {
      if label != none {
        block(below: 0.7em, sticky: true, text(weight: "bold", fill: color.darken(30%), { label; if title != none [: #title] }))
      }
      body
    })
}

// The box for a definition and/or a key idea. Write whichever you need, by name:
//   #keydef(term: [density], definition: [the mass in each unit of volume])
//   #keydef(idea: [Acids donate H+ ions.])
//   #keydef(term: [acid], definition: [...], idea: [...])   // both: definition, a thin rule, then the key idea
// term is the word being defined (shown after "Definition:"). The box is headed "Definition" if there is
// a definition, otherwise "Key idea".
#let keydef(term: none, definition: none, idea: none) = {
  let both = definition != none and idea != none
  _box("definition", if definition != none [Definition] else [Key idea], if definition != none { term } else { none }, teal, {
    if definition != none { definition }
    if both {
      context if _web() { _el("hr", []) } else { v(0.2em); line(length: 100%, stroke: 0.6pt + teal.lighten(45%)); v(0.2em) }
      context if _web() { _el("p", { strong[Key idea:]; [ ]; idea }) } else { text(weight: "bold", fill: teal.darken(30%))[Key idea: ]; idea }
    } else if idea != none { idea }
  })
}
// DEPRECATED: use #keydef. These two old boxes remain only so that old chapters still compile.
#let keyidea(title: none, body)       = keydef(idea: body)
#let definition(term, body)           = keydef(term: term, definition: body)
#let example(title: none, body)       =_box("example", [Worked example], title, purple, body)
#let misconception(title: none, body) = _box("misconception", [Common mistake], title, orange, body)
#let practical(title: none, body)     = _box("practical", [Try it], title, green, body)
// A general-purpose coloured box for anything that is not one of the kinds above: a worked-through
// reaction, a side story. Optional title; colour defaults to grey-blue. It stays on one page; for one longer
// than a page, write #aside(breakable: true)[...].
// On the web an aside with a title folds: click the title to open or close it. open: true starts it
// open; fold: false turns folding off. In print it is always shown in full.
#let aside(title: none, color: rgb("#6b7785"), breakable: false, fold: true, open: false, body) = {
  _box("aside", title, none, color, body, breakable: breakable, fold: fold, open: open)
}
#let safety(body)                     = _box("safety", [Safety], none, yellow.darken(30%), body)
#let objectives(..items)              = _box("objectives", [By the end of this chapter you can], none, accent, list(..items.pos()))

#let inquiry(body) = context if _web() {
  _el("p", class: "inquiry", { strong[Inquiry question:]; [ ]; body })
} else {
  block(width: 100%, inset: 0.9em, radius: 4pt, stroke: 1pt + orange, fill: orange.lighten(92%),
    above: 0.6em, below: 1em)[*Inquiry question:* #body]
}

// ---------------------------------------------------------------- arrows between the steps of a calculation
// Shows where an answer is used again. The numbers stay live text: the highlight box on the answer and the arrow
// are a layer drawn beneath the text. The arrow goes around the equations, not through them.
//   #step-arrows(table(..., $n = 4.0 / 40 = #step-out("n", "0.10") "mol"$, ..., $c = #step-in("n", "0.10") / 0.500$))
// step-out: the answer; step-in: where it is used (same name). from: "top" goes around the left and points down
// (use it for the top of a fraction); "bottom" goes around the right and points up (the bottom of a fraction).
#let step-colors = (rgb("#1f6fb5"), rgb("#c65d00"), rgb("#2e7d32"))
#let _step-pt(kind, name, ..more) = [#metadata((kind: kind, name: name, ..more.named()))<tb-step>]
// the number an arrow points to, in the colour of the arrow (print): the first answer in the block gets the first colour, and so on
#let _step-colored(name, number) = context {
  let starts = query(selector(<tb-step-start>).before(here()))
  if starts.len() == 0 { return number }
  let outs = query(selector(<tb-step>).after(starts.last().location()).before(here())).filter(m => m.value.kind == "out")
  let i = outs.position(m => m.value.name == name)
  if i == none { number } else { text(fill: step-colors.at(calc.rem(i, step-colors.len())), number) }
}
#let step-out(name, number) = context if _web() {
  html.elem("mrow", attrs: (class: "step-out", data-step: name), number)
} else { h(0.55em); _step-pt("out", name, size: measure(number)); number; h(0.5em) }   // room for the box
// a word in a sentence that an arrow starts from, outside maths
#let step-word(name, word) = context if _web() { _el("span", class: "step-out", data-step: name, word) } else {
  h(0.25em); $#_step-pt("out", name, size: measure(word))$; word; h(0.25em)   // in maths the position is that of the baseline
}
#let step-in(name, number, from: "top") = context if _web() {
  html.elem("mrow", attrs: (class: "step-in", data-step: name, data-from: from), number)
} else { _step-pt("in", name, size: measure(number), from: from); _step-colored(name, number) }
// a line through the points with rounded corners (print)
#let _round-path(pts, r, stroke) = {
  let toward(a, b) = {   // the point at distance r from a on the way to b (at most half way)
    let (dx, dy) = ((b.at(0) - a.at(0)).pt(), (b.at(1) - a.at(1)).pt())
    let len = calc.max(calc.sqrt(dx * dx + dy * dy), 0.01)
    let k = calc.min(r.pt(), len / 2) / len
    (a.at(0) + dx * k * 1pt, a.at(1) + dy * k * 1pt)
  }
  curve(stroke: stroke, curve.move(pts.first()),
    ..for i in range(1, pts.len() - 1) {
      (curve.line(toward(pts.at(i), pts.at(i - 1))), curve.quad(pts.at(i), toward(pts.at(i), pts.at(i + 1))))
    },
    curve.line(pts.last()))
}
#let step-arrows(body) = context if _web() { _el("div", class: "step-arrows", body) } else {
  block(width: 100%, {
    place(top + left, [#metadata(none)<tb-step-start>])
    place(top + right, [#metadata(none)<tb-step-right>])
    // the boxes and arrows come first, so that they lie beneath the text
    context {
      let start = query(selector(<tb-step-start>).before(here())).last().location()
      let ends = query(selector(<tb-step-end>).after(start))
      if ends.len() == 0 { return }
      let o = start.position()
      let right = query(selector(<tb-step-right>).after(start)).first().location().position().x - o.x
      let pts = query(selector(<tb-step>).after(start).before(ends.first().location())).map(m => {
        let p = m.location().position()
        m.value + (x: p.x - o.x, y: p.y - o.y)
      })
      let em = text.size
      place(top + left, {
        for (i, a) in pts.filter(p => p.kind == "out").enumerate() {
          let c = step-colors.at(calc.rem(i, step-colors.len()))
          let (px, py) = (0.26 * em, 0.3 * em)
          place(top + left, dx: a.x - px, dy: a.y - a.size.height - py,
            rect(width: a.size.width + 2 * px, height: a.size.height + 2 * py, radius: 0.2 * em,
              stroke: 0.9pt + c, fill: c.transparentize(82%)))
          let own = pts.slice(0, pts.position(p => p == a)).filter(p => p.kind == "eq").at(-1, default: a)
          for b in pts.filter(p => p.kind == "in" and p.name == a.name) {
            let (x, y, tx) = (a.x + a.size.width / 2, a.y + py, b.x + b.size.width / 2)
            // the equations in the same column that lie below the answer, down to the line it is used in
            let below = pts.filter(p => p.kind == "eq" and p.x > own.x - em and p.y > a.y + em and p.y < b.y + em)
            let y1 = a.y + 1.55 * em
            let head = 0.45 * em
            let shared = pts.any(p => p.kind == "in" and p.from == "right" and calc.abs((p.y - b.y).pt()) < 3)
            let (line, tip, dir) = if b.from == "right" {   // over the top of the word and around the right end of the question
              let side = right - 0.1 * em
              let top = a.y - a.size.height - py
              let tip = b.y - b.size.height - 0.2 * em
              let y2 = tip - 0.7 * em
              (((x, top), (x, top - 0.5 * em), (side, top - 0.5 * em), (side, y2), (tx, y2), (tx, tip - head * 0.8)), tip, -1)
            } else if b.from == "bottom" {
              let side = calc.max(x, ..below.map(p => p.x + p.width)) + 0.7 * em
              let tip = b.y + 0.2 * em
              let y2 = tip + 0.95 * em
              (((x, y), (x, y1), (side, y1), (side, y2), (tx, y2), (tx, tip + head * 0.8)), tip, 1)
            } else {
              let tip = b.y - b.size.height - 0.2 * em
              let y2 = tip - (if shared { 1.15 } else { 0.85 }) * em
              let mid = below.filter(p => p.y < b.y - em)
              if mid.len() == 0 { (((x, y), (x, y2), (tx, y2), (tx, tip - head * 0.8)), tip, -1) } else {
                let side = calc.min(..mid.map(p => p.x)) - 0.45 * em
                (((x, y), (x, y1), (side, y1), (side, y2), (tx, y2), (tx, tip - head * 0.8)), tip, -1)
              }
            }
            place(top + left, _round-path(line, 0.45 * em, 0.9pt + c))
            place(top + left, curve(fill: c, curve.move((tx, tip)), curve.line((tx - head * 0.4, tip + dir * head)),
              curve.line((tx + head * 0.4, tip + dir * head)), curve.close()))
          }
        }
      })
    }
    context {   // room for an arrow over the first line
      let start = query(selector(<tb-step-start>).before(here())).last().location()
      let ends = query(selector(<tb-step-end>).after(start))
      if ends.len() > 0 and query(selector(<tb-step>).after(start).before(ends.first().location())).any(m => m.value.at("from", default: "") == "right") { v(0.7em) }
    }
    {
      set table(row-gutter: 0.9em)   // room for the arrows between the lines
      show table: set block(above: 1.6em)   // and for one from a number in the question
      show math.equation.where(block: false): it => context _step-pt("eq", none, width: measure(it).width) + it
      body
    }
    [#metadata(none)<tb-step-end>]
    context {   // room for an arrow under the last line
      let start = query(selector(<tb-step-start>).before(here())).last().location()
      let pts = query(selector(<tb-step>).after(start).before(here())).map(m => m.value)
      if pts.any(p => p.kind == "in" and p.from == "bottom") { v(0.9em) }
    }
  })
}
// A table cell with a curved, labelled arrow from its number to the number in the next cell:
//   hop-arrow([0.10], [x10 dilution]), [0.010]
// The arrow fills the rest of the cell, so align these columns left and make them equally wide.
// bend: "up" curves over the top with the label above it, "down" underneath with the label below.
// color: 0 blue, 1 orange, 2 green, as in #step-arrows.
#let hop-arrow(number, label, bend: "up", color: 0) = context if _web() {
  // the line stretches to the width of the cell; the head keeps its shape
  let arrow = _el("span", class: "hop-arc", {
    _el("svg", class: "hop-line", viewBox: "0 0 100 20", preserveAspectRatio: "none", aria-hidden: "true",
      _el("path", d: "M0 20Q48 -8 100 16.5", vector-effect: "non-scaling-stroke", []))
    _el("svg", class: "hop-head", viewBox: "0 0 9 9", aria-hidden: "true", _el("path", d: "M9 9L1.34 8.27L4.54 2.73z", []))
  })
  let words = _el("span", label)
  _el("span", class: "hop-cell", {
    _el("span", number)
    _el("span", class: "hop hop-" + bend, style: "--c:var(--s" + str(color) + ")", if bend == "up" { words + arrow } else { arrow + words })
  })
} else {
  let c = step-colors.at(color)
  let mid = 11.3pt   // the middle of the cell, level with the middle of the numbers: both ends of the arrow are here
  let y(v) = if bend == "up" { mid - v } else { mid + v }   // v: distance from the middle, on the side it bends to
  let words = text(size: 0.8em, fill: c, label)
  grid(columns: (auto, 1fr), column-gutter: 0.3em, align: horizon, number, layout(size => {
    let w = size.width
    let tall = measure(words).height
    box(width: w, height: 2 * mid, {
      place(top + left, curve(stroke: 0.9pt + c, curve.move((0pt, y(0pt))), curve.quad((w * 0.48, y(11.5pt)), (w - 4pt, y(1.9pt)))))
      place(top + left, curve(fill: c, curve.move((w, y(0pt))), curve.line((w - 5.5pt, y(0.2pt))), curve.line((w - 3.8pt, y(4pt))), curve.close()))
      place(top + center, dy: if bend == "up" { y(8pt) - tall } else { y(8pt) }, words)
    })
  }))
}
// ---------------------------------------------------------------- inline
// Do not put a pill, maths or a chemical formula in a heading: haita writes web headings as plain text.
#let pill(color: blue, body) = context if _web() {
  _el("span", class: "pill", style: "--c:" + color.to-hex(), body)
} else {
  box(fill: color.lighten(90%), stroke: 0.8pt + color, radius: 1em, inset: (x: 0.55em),
    outset: (top: 0.32em, bottom: 0.4em),
    text(size: 0.85em, weight: "semibold", top-edge: "cap-height", bottom-edge: "baseline", body))
}
// Pills laid out in a grid of equal columns: #pill-grid(columns: 3, pill[...], pill[...], pill[...])
#let pill-grid(columns: 3, ..items) = context if _web() {
  _el("div", class: "pill-grid", style: "--cols:" + str(columns), for it in items.pos() { it })
} else {
  block(above: 0.8em, below: 0.4em, width: 100%,
    grid(columns: (1fr,) * columns, column-gutter: 0.6em, row-gutter: 1em, ..items.pos().map(it => align(center, it))))
}
// A footnote, straight after the word it belongs to: concordant#note[Within 0.10 cm3 of each other.]
// Web: a small number that shows the note on rollover, or on a tap (web.js, web.css). Print: a normal footnote.
// The note is text, maths or formulas in one paragraph. Not in headings, #diagram or #drawn.
#let _note-no = counter("tb-note")
#let note(body) = context if _web() {
  _note-no.step()
  context {
    let n = str(_note-no.get().first())
    _el("button", class: "note-mark", type: "button", popovertarget: "note-" + n, aria-label: "Footnote " + n, n)
    _el("span", class: "note-text", id: "note-" + n, popover: "auto", role: "note", body)
  }
} else { footnote(body) }
// Centred in print and on the web (HTML export ignores align): #centred(ch("2H2O -> 2H2 + O2"))
#let centred(body) = context if _web() { _el("div", class: "centred", body) } else { align(center, body) }

#let ext    = pill(color: purple)[EXTENSION]
#let crit-a = pill(color: blue)[Criterion A]
#let crit-b = pill(color: yellow.darken(15%))[Criterion B]
#let crit-c = pill(color: orange)[Criterion C]
#let crit-d = pill(color: green.darken(10%))[Criterion D]

// Key word: bold in the text and listed in the chapter glossary. On the web the meaning also shows on rollover
// or on a tap, like a #note (web.js).
#let _kw-no = counter("tb-kw")
#let kw(term, meaning) = {
  [#metadata((term: term, meaning: meaning))<kw>]
  context if _web() {
    _kw-no.step()
    context {
      let id = "kw-" + str(_kw-no.get().first())
      _el("strong", class: "kw", role: "button", tabindex: "0", data-note: id, aria-describedby: id, term)
      _el("span", class: "note-text", id: id, popover: "auto", role: "note", meaning)
    }
  } else { strong(term) }
}

#let hint(body) = if SUP { context if _web() { _el("p", class: "hint")[Hint: #body] }
  else { text(size: 0.9em, style: "italic", fill: luma(70))[Hint: #body] } }

// ---------------------------------------------------------------- questions
// #q(answer: [..])[question]
// Web: the answer folds open under the question.
// Print: answers are collected at the end of the chapter; version=answers shows them in red under each question.
#let _qn = counter("tb-question")
#let q(answer: none, body) = {
  set enum(numbering: "a.i.")   // lists inside a question are its parts
  // the answer's parts are lettered the same way, also where it is printed at the end of the chapter
  let answer = if answer != none { set enum(numbering: "a.i."); answer }
  _qn.step()
  context {
    let n = _qn.get().first()
    if _web() {
      _el("div", class: "q", {
        _el("span", class: "qn", str(n))
        _el("div", {
          body
          if answer != none { _el("details", { _el("summary")[Check your answer]; answer }) }
        })
      })
    } else {
      block(above: 1.1em, below: 0.6em, breakable: false, grid(columns: (1.7em, 1fr), [*#n.*], {
        body
        if answer != none and ANS { block(above: 0.6em, width: 100%, inset: 0.55em, fill: red.lighten(93%),
          stroke: (left: 2pt + red.darken(10%)), text(fill: ansred, size: 0.92em, answer)) }
      }))
      if answer != none { [#metadata((n: n, a: answer))<tb-answer>] }
    }
  }
}

#let checkpoint(title: [Questions], body) = context if _web() {
  _el("section", class: "checkpoint", { _el("p", class: "box-title", title); body })
} else {
  block(above: 1.4em, below: 0.6em, sticky: true, text(size: 11pt, weight: "bold", fill: accent, title))
  body
}

// writing lines, print only (nobody can write on the web page)
#let lines(n) = context if not _web() and not ANS {
  block(breakable: false, above: 0.4em, below: 0.6em,
    for i in range(n) { v(1.7em); line(length: 100%, stroke: 0.4pt + gray) })
}

// ---------------------------------------------------------------- chapter
// haita puts every chapter in one build, so answers and key words are looked up
// only between this chapter's start and here.
#let _in-chapter(lbl) = {
  let start = query(selector(<tb-chapter>).before(here())).last().location()
  query(selector(lbl).after(start).before(here()))
}

#let _answers() = context if not _web() and not ANS {
  let found = _in-chapter(<tb-answer>)
  if found.len() > 0 {
    heading(numbering: none, outlined: false)[Answers]
    set text(size: 9.5pt)
    for m in found {
      block(above: 0.8em, grid(columns: (1.7em, 1fr), [*#m.value.n.*], m.value.a))
    }
  }
}

#let _glossary() = context {
  let seen = (:)
  for m in _in-chapter(<kw>) { seen.insert(lower(to-string(m.value.term)), m.value) }
  if seen.len() > 0 {
    heading(numbering: none)[Glossary]
    for k in seen.keys().sorted() {
      let e = seen.at(k)
      terms(terms.item(e.term, e.meaning))
    }
  }
}

#let _chapter-no = counter("tb-chapter-number")

// numbered: false for a welcome page or an appendix
#let chapter-page(title: [Title], numbered: true, doc) = {
  set text(font: "IBM Plex Sans")    // also when a chapter file is previewed on its own
  show figure.caption: set text(0.9em, style: "italic", fill: black.transparentize(35%))   // italic and fainter
  // Fractions in a line of text are full height, as in a displayed equation. In print, Typst lets tall maths stick
  // out of its line, so an invisible strut beside it makes room and fractions in neighbouring rows do not touch.
  // (Do not use "set par" on inline maths for this: it ends the paragraph.)
  show "\u{ad}": none   // *mono*-?protic: the -? only lets the bold end inside a word
  show math.frac: it => math.display(it)
  show math.equation.where(block: false): it => if repr(it.body).contains("frac(") {
    // one on each side, because a long equation can wrap onto a second line
    let strut = context if not _web() { box(width: 0pt, height: 2.1em, baseline: 0.75em) }
    strut + it + strut
  } else { it }
  // each table is its own group for #to. Without this, in the one-page preview every table lines up with the others
  show table: it => [#metadata("q")<ws-q>] + it
  set heading(numbering: "1.1") if numbered
  set heading(numbering: none) if not numbered
  // Lesson number: in print it counts the lessons since the unit title page; on the web book.typ stores each
  // lesson's place in its unit, because every page is a separate document.
  let lesson-no() = if _web() { counter("tb-lesson-web").get().first() } else { _chapter-no.get().first() }
  // Web headings: Haita turns a heading into plain text and then lists it in the page contents, so a
  // formula in a heading would vanish and the number is not shown. Here the heading is rebuilt as plain text
  // with the number lesson.section in front and each #ch as Unicode (H₂O, H⁺). supplement marks the
  // rebuilt heading so that this rule does not run on it again.
  show heading: it => context if _web() and it.level <= 3 and it.supplement != [tb-flat] {
    let num = if it.numbering != none {
      str(lesson-no()) + "." + counter(heading).at(it.location()).map(str).join(".") + " "
    } else { "" }
    heading(level: it.level, numbering: none, outlined: it.outlined, supplement: [tb-flat], num + _plain(it.body))
  } else { it }
  set figure(numbering: n => context numbering("1.1", lesson-no(), n))
  if numbered { _chapter-no.step() }
  context if _web() { counter(heading).update(0) }   // every web page numbers its own sections from 1
  counter(figure.where(kind: image)).update(0)
  counter(figure.where(kind: table)).update(0)
  _qn.update(0)
  _note-no.update(0)
  _kw-no.update(0)
  counter(footnote).update(0)
  std.title(title)
  [#metadata(none)<tb-chapter>]
  doc
  _answers()
  _glossary()
}

// the licence line, with a copyright notice only when authors are given
#let _credit(authors, licence) = if authors.len() > 0 [© #datetime.today().year() #authors.join(", ") · #licence] else { licence }

// ---------------------------------------------------------------- print (PDF)
#let _unit-no = counter("tb-unit")
// A unit title page. The label lets the header, contents and chapter style tell it from a lesson.
#let _part(body) = {
  _unit-no.step()
  // lesson, section and figure numbers start again in each unit
  counter(heading).update(0)
  counter("tb-chapter-number").update(0)
  [#heading(level: 1, numbering: none, body) <tb-part>]
}

#let _flatten(tree) = tree.map(it => (it,) + _flatten(it.at("children", default: ()))).flatten()

#let _print(tree, title: "", authors: (), lang: "en", licence: none, continuous: false, ..args) = {
  set document(title: title, author: authors)
  set page(paper: "a4", margin: 1.5cm)
  // continuous: one tall page with no cover, contents, header or footer (editor preview only)
  set page(height: auto) if continuous
  set text(font: "IBM Plex Sans", size: 10.5pt, lang: "en", region: "GB")
  set par(justify: false, leading: 0.75em, spacing: 1em)
  set enum(numbering: "1.a.i.", spacing: 0.9em)
  set list(spacing: 0.9em)
  set table(stroke: 0.5pt + gray, inset: 0.6em)
  set table.cell(breakable: false)
  set heading(offset: 1, numbering: "1.1")
  show link: set text(fill: blue.darken(20%))
  show figure: set block(above: 1.4em, below: 1.4em)

  show heading.where(level: 1): it => if it.at("label", default: none) == <tb-part> {
    if not continuous { pagebreak(weak: true) }
    v(if continuous { 1.5em } else { 1fr })
    text(size: 11pt, weight: "semibold", fill: gray.darken(30%))[UNIT #context _unit-no.display()]
    v(0.3em)
    text(size: 30pt, weight: "bold", fill: accent, it.body)
    v(if continuous { 1em } else { 2fr })
  } else {
    if not continuous { pagebreak(weak: true) }
    block(below: 1.2em, sticky: true, {
      if it.numbering != none {
        text(size: 10pt, weight: "semibold", fill: gray.darken(30%))[LESSON #counter(heading).display()]
        v(-0.4em)
      }
      text(size: 24pt, weight: "bold", fill: accent, it.body)
    })
  }
  show heading.where(level: 2): it => block(above: 1.5em, below: 0.85em, width: 100%, sticky: true,
    stroke: (bottom: 1.2pt + accent.lighten(30%)), inset: (bottom: 0.35em),
    text(size: 13.5pt, weight: "bold", fill: accent,
      { if it.numbering != none { counter(heading).display(); h(0.6em) }; it.body }))
  show heading.where(level: 3): it => block(above: 1.2em, below: 0.6em, sticky: true,
    text(size: 11pt, weight: "bold", fill: accent.lighten(10%), it.body))
  show std.title: t => heading(level: 1, t.body)

  // cover and contents
  show outline.entry.where(level: 1): it => if it.element.at("label", default: none) == <tb-part> {
    v(0.9em, weak: true)
    strong(it)
  } else { it }
  if not continuous {
    v(1fr)
    text(size: 30pt, weight: "bold", fill: accent, title)
    v(1em)
    text(size: 14pt, authors.join(", "))
    v(2fr)
    text(size: 9pt)[#_credit(authors, licence)]

    pagebreak()
    outline(depth: 2)
  }

  set page(
    header: context {
      set text(0.85em, fill: gray.darken(30%))
      // the chapter that has started on or before this page
      // the unit and the lesson that have started on or before this page
      let hs = query(heading.where(level: 1)).filter(h => h.location().page() <= here().page())
      let unit = hs.filter(h => h.at("label", default: none) == <tb-part>).last(default: none)
      let lesson = hs.filter(h => h.at("label", default: none) != <tb-part>).last(default: none)
      // on a unit title page there is no lesson yet
      if hs.len() > 0 and hs.last().at("label", default: none) == <tb-part> { lesson = none }
      grid(columns: (1fr, 1fr), if unit != none { unit.body } else { title },
        align(right)[#if lesson != none { lesson.body }#if ANS [ (answers)]])
    },
    footer: context {
      set text(0.85em, fill: gray.darken(30%))
      align(right, counter(page).display())
    }) if not continuous

  for it in _flatten(tree) {
    // the page label lets #see link to a lesson in the PDF too
    if it.kind == "chapter" { if "page-label" in it [#metadata("page")#it.page-label]; it.content } else if it.content.func() == heading { _part(it.content.body) }
  }
}

// ---------------------------------------------------------------- editor preview
// Print layout for one or more chapters, without haita. Used by preview.typ.
#let print-preview(..chapters, title: "Preview", continuous: true) = _print(
  chapters.pos().map(c => (kind: "chapter", content: c)), title: title, continuous: continuous,
  licence: link("https://creativecommons.org/licenses/by/4.0/")[CC BY 4.0])
