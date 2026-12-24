# MYP Science textbook

One set of Typst files gives a website and a print PDF. Built with [haita](https://typst.app/universe/package/haita/) 0.4.0.

| File | What it is |
|---|---|
| `main.typ` | The book: the list of chapters |
| `preview.typ` | Editor preview of a chapter in the print layout |
| `book.typ` | The website and PDF build (the only file that loads haita) |
| `chapters/` | One folder per unit, one file per lesson (`matter/density.typ` shows every component) |
| `textbook_template.typ` | Components and the PDF layout |
| `molecules.typ` | `skel` and `disp` structures, copied from worksheet spec 8.1 (its angle and size rules apply) |
| `dotcross.typ` | Dot-and-cross diagrams: `dotcross("H2O")` or `covd(..)` |
| `figures.typ` | Shared drawings: `atom-diagram()` (hydrogen atom, `with-electron: false` for H⁺), `particle`, `charge` |
| `graphs.typ` | `scatter-graph`, `line-graph`, `blank-graph`, `fit-values` |
| `web.css` | Web styles for the components |
| `web.js` | Collapsible units in the website's sidebar |
| `build.ps1` | Builds everything into `output/` |
| `ws.typ` | Copy of `Worksheet template/ws.typ` (for `#to` and `mcq`). Copy it again after changing the worksheet template |
| `.github/workflows/pages.yml` | Builds and publishes the website on GitHub after each push |

## Setup (once)

The website needs the Typst compiler itself, version 0.15 or later: `winget install Typst.Typst`.
The compiler inside the VS Code Tinymist extension cannot build it (no `bundle` format).

## Build

    .\build.ps1

- `output\site\index.html`: the website, to check before you push.
- `output\textbook.pdf`: print version, answers at the end of each chapter.
- `output\textbook (answers).pdf`: answers in red under each question.

While writing: `.\watch.ps1` rebuilds the website on every save. Open http://127.0.0.1:3000 in a browser; it reloads by itself.

In VS Code, preview `preview.typ`, not `main.typ` (the editor cannot build the book). To keep it showing while you edit a chapter, run "Typst Preview: Pin this file" or "Tinymist: Pin main file" on `preview.typ`.

## Publish

Commit and push in VS Code (Source Control: write a message, Commit, Sync Changes). GitHub then builds the website and publishes it in about two minutes. Progress and errors are in the repository's Actions tab on github.com.

- Only the website is published. The PDFs (`*.pdf`, `output/`) never leave this computer.
- GitHub uses Typst 0.15.1. After `winget upgrade Typst.Typst`, change `TYPST_VERSION` in `.github/workflows/pages.yml` to match.
- Images and fonts must be inside this folder: GitHub only has this folder.

## New chapter

1. Copy `chapters/matter/density.typ` into the unit's folder (a new folder for a new unit), change the title and content.
2. Add the lesson's file name (no `.typ`) to its unit in `main.typ`: `..unit("Matter and particles", "matter", ("density", "pressure"))`. A new unit is a new `..unit(...)` line.
3. The website shows the unit as a heading in the sidebar with its lessons below. The PDF gives it a title page, restarts lesson, section and figure numbers in each unit, and shows unit and lesson in the page header.

## Graphs

```typst
#diagram(caption: [Mass against volume], alt: "...")[
  #scatter-graph(x: ("Volume", "cm³"), y: ("Mass", "g"),
    (10, 20, 30, 40), (27, 55, 80, 109), fit: "line", y-intercept: 0)
]
```

- Data: two arrays (x, then y), or `series: ((x: .., y: .., label: [A]), ..)`.
- `fit:` is `"line"`, `"curve"` (a polynomial; `degree: 2` unless you change it) or `"exponential"`. Pin it with `x-intercept:` and/or `y-intercept:`.
- `level-after: 60` makes any fit flat beyond x = 60; a curve eases into it, a line turns a corner. `level-at: 60` (exponential only) sets the y value it approaches; 0 gives a decay to zero.
- `equation: true` shows the fit equation (hidden by default). `anomalies: (3,)` circles points and leaves them out of the fit; counting starts at 0.
- `xerr:`, `yerr:` error bars. `line-graph` also takes `smooth: true`.
- `blank-graph` takes the same data to set its scales; only the answers version plots it. `scales: false` leaves the axes unnumbered.
- `size:` `"small"`, `"medium"`, `"large"` or `(width, height)`. Also `xlim`, `ylim`, `xstep`, `ystep`, `origin: false`, and any `lq.diagram` option.
- `fit-values(x, y, ..)` returns `gradient`, `intercept`, `coefficients` and `f` for text and answers.

## Simulations and interactive elements

```typst
#sim("ph-scale.html", caption: [...], alt: "what it shows, for screen readers")
```

- Each simulation is a web page in `sims/` (HTML + JavaScript). On the website it runs inside the page; in the PDF it becomes a QR code that opens it on a phone.
- Extra files it loads (a 3D model, an image, a shared script) go in `sims/` too and are listed: `#sim("molecule.html", files: ("water.glb",))`.
- To fit its frame without a scroll bar, a simulation sends its height: `parent.postMessage({ simHeight: document.body.getBoundingClientRect().height }, "*")` (see `sims/ph-scale.html`).
- `site-url` in `textbook_template.typ` is the published address used for the QR codes.

## Footnotes

```typst
The titres are concordant#note[Within 0.10 cm#super[3] of each other.], so take the mean.
```

- On the website a small number shows the note on rollover, or on a tap on a phone (tap elsewhere to close). In print it is a normal footnote at the bottom of the page.
- Put it straight after the word, with no space. Not straight after a power: in print, a note 1 after cm#super[3] looks like a power of 31. Numbers start again in each lesson.
- A note is one paragraph of text, maths or formulas. Do not use it in headings, `#diagram` or `#drawn`.

Key words, `#kw([titre], [the volume of solution added])`, show their meaning in the same way on the website, and are listed in the lesson's glossary.

## Arrows between steps

```typst
#step-arrows(table(columns: (auto, 1fr), stroke: none,
  [*Step 1.*], $n = 4.0 / 40 = #step-out("n", "0.10") "mol"$,
  [*Step 2.*], $c = #step-in("n", "0.10") / 0.500 = 0.20 med "mol/dm"^3$))
```

- `step-out` (the answer) gets a highlight box, and an arrow in the same colour goes from it to `step-in` (where it is used again) with the same name. The number the arrow points to takes its colour; the one in the box keeps the normal text colour. The numbers stay selectable text.
- An arrow can also start at a number in the question: put the question inside `#step-arrows[...]` with the table and write the number as `$#step-out("c", "0.10")$`. See the worked example in `chapters/acids-bases/strong-and-weak-acids.typ`.
- For a word instead of a number, write `#step-word("p", "diprotic")` in the question. If its arrow would cross another one, write `#step-in("p", "2", from: "right")`: it goes over the top of the word, around the right end of the question, and down to the number.
- On the website each box and arrow fades in when the reader scrolls to that line. In print they are always shown. A worked example (`#example`) with arrows gets a Replay button in its top right corner by itself.
- The arrow goes around the equations. By default it goes around the left and points down at the number: use this for the top of a fraction. For the bottom of a fraction write `#step-in("V", "0.500", from: "bottom")`: it goes around the right and points up. See the worked example in `chapters/acids-bases/ph-and-concentration.typ`.
- `hop-arrow([0.10], [×10 dilution])` is a table cell with a curved, labelled arrow from its number to the one in the next cell. Make the columns equally wide and aligned left. `bend: "down"` curves the arrow underneath; `color: 1` makes it orange. See the dilution table in the same chapter.

## Bold part of a word

`*mono*-?protic` gives **mono**protic. Typst does not let a star between two letters end the bold (`*mono*protic` is an error), so put `-?` there. The template removes it, so nothing is added to the page and the word does not split.

## Rules

- `#skel`, `#disp`, `#covd` and `#dotcross` work anywhere without `#diagram`, but each sits on its own line. In a sentence use `#chem("CH3CH2OH")`.
- Headings are plain text: no maths, formulas or pills (haita writes web headings as text).
- `=` is a section and `==` a sub-section. The chapter title comes from `chapter-page`.
- Drawings (cetz, `place`, `grid`, worksheet question types) go inside `#diagram[...]` or `#drawn[...]`, or they vanish from the web page.
- Only publish pictures and text you made or have the licence for. The book is marked CC BY 4.0.
