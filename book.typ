// The book build: website and PDF from one tree. Needs the official Typst compiler (see build.ps1).
#import "@preview/haita:0.4.0": book, new-hamber, chapter
#import "textbook_template.typ": _print, _credit

// A unit is a folder of lessons: chapters/<folder>/<lesson>.typ. In the website the unit is a heading
// in the sidebar and each lesson is a page; in the PDF the unit gets a title page.
//   ..unit("Particles and matter", "matter", ("solids", "density"))
// The lesson's number within its unit is stored for the website's heading numbers (see chapter-page).
// It is also put in front of the lesson's title where Haita lists it (sidebar, previous/next buttons):
// Haita keeps that title in a state named after the page path, so the number is added after the
// chapter's own title has been recorded. The page's own heading is not changed; the browser tab shows it.
#let unit(title, folder, lessons) = (heading(level: 1, title),) + lessons.enumerate().map(((i, name)) => chapter(
  folder + "/" + name, content: {
    counter("tb-lesson-web").update(i + 1)
    include ("chapters/" + folder + "/" + name + ".typ")
    state(folder + "/" + name + " title state").update(t => if t == none { t } else {
      // plain text: Haita also uses this title in the browser tab, which cannot hold HTML
      [#(str(i + 1) + ". ")] + t
    })
  }))

// CSS that labels a previous/next button when it leads into another unit ("Next unit · Unit 3: Acids, ...").
// Haita links a lesson in the same unit as "lesson.html", and one in another unit as "../folder/lesson.html"
// (or "folder/lesson.html" from the home page), so each unit's folder picks out its buttons.
#let _unit-button-css(tree) = {
  let rules = ()
  let n = 0
  let name = none
  let done = ()
  for it in tree {
    if type(it) == content and it.func() == heading {
      n += 1
      name = if it.body.has("text") { it.body.text } else { "" }
    } else if type(it) == dictionary and it.at("kind", default: none) == "chapter" and it.path.len() == 2 and n > 0 {
      let folder = it.path.first()
      if folder not in done {
        done.push(folder)
        let label = "Unit " + str(n) + ": " + name.replace("\\", "\\\\").replace("\"", "\\\"")
        let has = "> a[href^=\"../" + folder + "/\"], > a[href^=\"" + folder + "/\"]"
        rules.push("#haita-main-content footer > div:not(.text-right):has(" + has + ")::before { content: \"Previous unit \\B7  " + label + "\"; }")
        rules.push("#haita-main-content footer > div.text-right:has(" + has + ")::before { content: \"Next unit \\B7  " + label + "\"; }")
      }
    }
  }
  rules.join("\n")
}

// Every file used by #sim (and its files:) goes into the website as sims/<file>, once.
#let _sim-assets() = context {
  let seen = ()
  for m in query(<tb-sim>) {
    for f in (m.value.file,) + m.value.files {
      if f not in seen {
        seen.push(f)
        asset("/sims/" + f, read("sims/" + f, encoding: none))
      }
    }
  }
}

#let textbook(
  title: "Textbook",
  authors: (),
  licence: link("https://creativecommons.org/licenses/by/4.0/")[CC BY 4.0],
  base-url: none,     // the address the site will be published at (only for link previews)
  tree: (),
) = book(
  title: title,
  authors: authors,
  base-url: base-url,
  lang: "en",
  tree: tree,
  paged-renderer: _print.with(licence: licence),
  html-renderer: (..args) => {
    _sim-assets()
    new-hamber.html-renderer(..args,
      extra-css: read("web.css") + "\n" + _unit-button-css(tree),
      extra-head-content: html.script(read("web.js")),   // collapsible sidebar units, simulation heights
      sidebar-image: html.div(class: "book-title", html.strong(title)),
      footer-content: [#_credit(authors, licence) · Built with #link("https://github.com/wensimehrp/haita")[Haita]],
    )
  },
)
