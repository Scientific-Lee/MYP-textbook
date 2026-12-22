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
    + "font-weight:700;font-size:1.2em;margin-right:0.1em"), n) })
  html.elem("mtext", attrs: (style: "display:inline-block;width:1.1em;height:1.1em;vertical-align:middle;font-size:1.2em;"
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
  html.elem("span", attrs: (style: "white-space:nowrap"), {
    marker
    for (i, s) in segs.enumerate() {
      let r = _ch(s, scope: scope, ..args)
      if i < segs.len() - 1 {
        html.elem("span", attrs: (style: "display:inline-block;min-width:" + str(calc.round(colw.at(i) * 1.04 + 0.5, digits: 3)) + "em"), r)
      } else { r }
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
  } else { _ch(f, scope: scope, ..args) }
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
#let drawn(body, w: 16cm) = context if _web() {
  _el("div", class: "drawn", _frame(block(width: w, body)))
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
// Centred in print and on the web (HTML export ignores align): #centred(ch("2H2O -> 2H2 + O2"))
#let centred(body) = context if _web() { _el("div", class: "centred", body) } else { align(center, body) }

#let ext    = pill(color: purple)[EXTENSION]
#let crit-a = pill(color: blue)[Criterion A]
#let crit-b = pill(color: yellow.darken(15%))[Criterion B]
#let crit-c = pill(color: orange)[Criterion C]
#let crit-d = pill(color: green.darken(10%))[Criterion D]

// Key word: bold in the text and listed in the chapter glossary.
#let kw(term, meaning) = {
  [#metadata((term: term, meaning: meaning))<kw>]
  strong(term)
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

#let checkpoint(title: [Check your understanding], body) = context if _web() {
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
