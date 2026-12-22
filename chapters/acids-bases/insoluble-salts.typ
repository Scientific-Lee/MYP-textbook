// Plan (Grade 9, 2026-27): Insoluble salts: solubility rules, precipitation, flowchart for choosing a salt-making method (make + filter a precipitate, e.g. CaCO3 or BaSO4)
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Insoluble salts])

#inquiry[How can we make a salt that does not dissolve in water?]

#objectives(
  [Use the solubility rules to decide whether a salt is soluble],
  [Describe how to make an insoluble salt by precipitation],
  [Choose the best method to make a given salt],
)

= Soluble or insoluble?

Some salts dissolve in water and some do not. You do not need to remember this table, but you need to be able to use it.

#figure(
  table(columns: (auto, auto, 1fr), align: (left + horizon, center + horizon, left + horizon),
    table.header[*Salts of …*][*Usually*][*Exceptions*],
    [sodium, potassium, ammonium], [soluble], [none],
    [nitrates], [soluble], [none],
    [chlorides, bromides, iodides], [soluble], [silver and lead(II) salts are insoluble],
    [sulfates], [soluble], [barium and lead(II) sulfate are insoluble; calcium sulfate dissolves only a little],
    [carbonates], [*insoluble*], [sodium, potassium and ammonium carbonate are soluble],
    [hydroxides], [*insoluble*], [sodium, potassium and ammonium hydroxide are soluble; calcium hydroxide dissolves a little],
  ),
  caption: [Solubility rules for salts in water.])

#example(title: [using the rules])[
  #table(columns: (auto, auto, 1fr), align: left + horizon, stroke: none, inset: 0.35em,
    [barium sulfate], [*insoluble*], [sulfates are soluble, but barium sulfate is an exception],
    [copper(II) nitrate], [*soluble*], [all nitrates are soluble],
    [calcium carbonate], [*insoluble*], [carbonates are insoluble, unless they are sodium, potassium or ammonium],
  )
]

= Precipitation

When two solutions are mixed, their ions can swap partners. If one of the new combinations is insoluble, it forms as a solid that makes the mixture cloudy.

#keydef(term: [precipitate], definition: [
  A #kw([precipitate], [an insoluble solid that forms when two solutions are mixed]) is an insoluble solid that forms when two solutions are mixed. The reaction is called #kw([precipitation], [a reaction in which two solutions form an insoluble solid]).
])

#figure(
  table(columns: (auto, 1fr), align: left + horizon,
    table.header[*Equation*][*Barium chloride + sodium sulfate*],
    [word], [barium chloride + sodium sulfate → barium sulfate + sodium chloride],
    [symbol], ch("BaCl2(aq) + Na2SO4(aq) -> BaSO4(s) + 2NaCl(aq)"),
    [ionic], ch("Ba^2+(aq) + SO4^2-(aq) -> BaSO4(s)"),
  ),
  caption: [The barium sulfate forms as a white precipitate. #ch("Na+") and #ch("Cl-") are spectator ions.])

The state symbol (s) shows the precipitate. For how to write ionic equations, see #see("acids-bases/writing-reaction-equations")[Writing equations for reactions].

= Making an insoluble salt

To make an insoluble salt, choose *two soluble salts*: one that contains the metal ion you need, and one that contains the anion you need.

#example(title: [making calcium carbonate])[
  #table(columns: (auto, 1fr), align: left + horizon, stroke: none, inset: 0.35em,
    [*Need*], [#ch("Ca^2+") ions and #ch("CO3^2-") ions],
    [*Choose*], [calcium chloride solution (soluble) and sodium carbonate solution (soluble)],
    [*Equation*], ch("CaCl2(aq) + Na2CO3(aq) -> CaCO3(s) + 2NaCl(aq)"),
  )
]

#figure(
  table(columns: (auto, 1fr, auto), align: (center + horizon, left + horizon, left + horizon),
    table.header[][*Step*][*Why?*],
    [1], [Mix the two solutions in a beaker and stir.], [the precipitate forms],
    [2], [*Filter* the mixture.], [the precipitate stays in the filter paper],
    [3], [*Wash* the solid with distilled water, still in the filter paper.], [to remove the soluble salt left on it],
    [4], [*Dry* the solid in a warm oven or on fresh filter paper.], [to remove the water],
  ),
  caption: [Making an insoluble salt by precipitation.])

#safety[Wear goggles. Barium compounds are harmful if swallowed: wash your hands at the end.]

= Choosing a method

#let node(body, h: 1.25) = box(width: 4.4cm, height: h * 1cm, inset: 0.35em, radius: 4pt, stroke: 0.8pt + accent, fill: accent.lighten(92%),
  align(center + horizon, text(size: 9pt, body)))
#let arr(x1, y1, x2, y2, lab) = {
  place(line(start: (x1 * 1cm, y1 * 1cm), end: (x2 * 1cm, y2 * 1cm), stroke: 1pt + luma(60)))
  let (dx, dy) = (x2 - x1, y2 - y1)
  let L = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / L, dy / L)
  place(polygon(fill: luma(60), (x2 * 1cm, y2 * 1cm),
    ((x2 - 0.25 * ux + 0.12 * uy) * 1cm, (y2 - 0.25 * uy - 0.12 * ux) * 1cm),
    ((x2 - 0.25 * ux - 0.12 * uy) * 1cm, (y2 - 0.25 * uy + 0.12 * ux) * 1cm)))
  place(dx: ((x1 + x2) / 2 + 0.2) * 1cm, dy: ((y1 + y2) / 2 - 0.2) * 1cm, text(size: 9pt, weight: "bold", lab))
}
#diagram(caption: [Choosing a method to make a salt.],
  alt: "A flowchart. First question: is the salt soluble in water? No leads to precipitation: mix two solutions, filter, wash and dry. Yes leads to a second question: is it a sodium, potassium or ammonium salt? Yes leads to titration: acid plus alkali, then crystallise. No leads to excess insoluble base: add a metal oxide, hydroxide or carbonate in excess, filter, then crystallise.")[
  #box(width: 15.4cm, height: 6.6cm, {
    place(dx: 7.3cm, dy: 0cm, node[*Is the salt soluble in water?*])
    place(dx: 0.2cm, dy: 2.6cm, node(h: 1.6)[*Precipitation* \ mix two solutions, filter, wash, dry])
    place(dx: 9.3cm, dy: 2.6cm, node[*Is it a sodium, potassium or ammonium salt?*])
    place(dx: 6.1cm, dy: 5.0cm, node(h: 1.6)[*Titration* \ acid + alkali, then crystallise])
    place(dx: 11.0cm, dy: 5.0cm, node(h: 1.6)[*Excess insoluble base* \ add base in excess, filter, crystallise])
    arr(8.6, 1.25, 3.4, 2.6, [no])
    arr(10.4, 1.25, 11.5, 2.6, [yes])
    arr(10.6, 3.85, 8.6, 5.0, [yes])
    arr(12.4, 3.85, 13.2, 5.0, [no])
  })
]

For the other two methods, see #see("acids-bases/titration")[Titration] and #see("acids-bases/making-a-soluble-salt")[Making a soluble salt].

= Check your understanding

#checkpoint[
  #q(answer: [
    + soluble
    + insoluble
    + soluble
    + insoluble
  ])[
    Use the solubility rules to decide whether each salt is soluble or insoluble in water.
    + potassium carbonate
    + silver chloride
    + magnesium sulfate
    + copper(II) carbonate
    #lines(4)
  ]

  #q(answer: [
    + Silver nitrate solution and sodium chloride solution (any soluble silver salt and any soluble chloride).
    + #ch("AgNO3(aq) + NaCl(aq) -> AgCl(s) + NaNO3(aq)")
    + #ch("Ag+(aq) + Cl-(aq) -> AgCl(s)")
  ])[
    Silver chloride, #ch("AgCl"), is insoluble.
    + *Suggest* two solutions you could mix to make silver chloride.
    + *Write* a balanced symbol equation, with state symbols.
    + *Write* the ionic equation.
    #hint[All nitrates are soluble, and so are all sodium salts.]
    #lines(5)
  ]

  #q(answer: [
    + Zinc sulfate is soluble and is not a sodium, potassium or ammonium salt: add excess zinc oxide (or zinc carbonate) to sulfuric acid, filter, crystallise. #ch("ZnO(s) + H2SO4(aq) -> ZnSO4(aq) + H2O(l)")
    + Potassium nitrate is soluble and is a potassium salt: titrate potassium hydroxide with nitric acid, then crystallise. #ch("KOH(aq) + HNO3(aq) -> KNO3(aq) + H2O(l)")
    + Lead(II) iodide is insoluble: precipitation, e.g. lead(II) nitrate solution + potassium iodide solution. #ch("Pb(NO3)2(aq) + 2KI(aq) -> PbI2(s) + 2KNO3(aq)")
  ])[
    *Choose* the best method to make each salt. For each one, *name* the reactants and *write* a balanced symbol equation, with state symbols.
    + zinc sulfate
    + potassium nitrate
    + lead(II) iodide
    #lines(8)
  ]
]
