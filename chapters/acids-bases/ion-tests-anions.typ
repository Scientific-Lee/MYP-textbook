// Plan (Grade 9, 2026-27): Ion tests 2: anions - CO3 2- (acid + limewater), halides (AgNO3), SO4 2- (BaCl2) + identifying unknown salts (no remembering required)
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Ion tests: anions])

#inquiry[How can we find out which negative ion is in an unknown salt?]

#objectives(
  [Describe the tests for carbonate, halide and sulfate ions],
  [Explain why the solution is acidified first in the halide and sulfate tests],
  [Identify an unknown salt from the results of cation and anion tests],
)

You do not need to remember the results on this page. Use the tables as a reference card.

= Carbonate ions

Add *dilute acid* to the salt. A carbonate #kw([effervesces], [fizzes: bubbles of gas are produced]) and gives off carbon dioxide, which turns *limewater cloudy*.

#centred(ch("CO3^2- + 2H+ -> H2O + CO2"))

This is the reaction of an acid with a carbonate. See #see("acids-bases/acids-with-metals-and-carbonates")[Acids with metals and carbonates].

= Halide ions

The halide ions are chloride, bromide and iodide. Dissolve the salt in water, add *dilute nitric acid*, then add *silver nitrate solution*. A precipitate of a silver halide forms.

#figure(
  table(columns: (auto, auto, auto, 1fr), align: (left + horizon, center + horizon, left + horizon, left + horizon),
    table.header[*Ion*][*Formula*][*Precipitate*][*Ionic equation*],
    [chloride], ch("Cl-"), [white], ch("Ag+(aq) #to + Cl-(aq) #to -> AgCl(s)"),
    [bromide], ch("Br-"), [cream], ch("Ag+(aq) #to + Br-(aq) #to -> AgBr(s)"),
    [iodide], ch("I-"), [yellow], ch("Ag+(aq) #to + I-(aq) #to -> AgI(s)"),
  ),
  caption: [Precipitates with silver nitrate solution.])

= Sulfate ions

Dissolve the salt in water, add *dilute hydrochloric acid*, then add *barium chloride solution*. A sulfate gives a *white* precipitate of barium sulfate.

#centred(ch("Ba^2+(aq) + SO4^2-(aq) -> BaSO4(s)"))

= Why add acid first?

#keydef(idea: [Carbonate ions also make precipitates with silver ions and barium ions. The acid is added first to *remove any carbonate ions* (as carbon dioxide), so that a precipitate can only come from the ion you are testing for.])

#figure(
  table(columns: (auto, auto, 1fr), align: (left + horizon, left + horizon, left + horizon),
    table.header[*Test for*][*Acid to add*][*Why not another acid?*],
    [halide ions], [nitric acid], [Hydrochloric acid contains chloride ions, which would give a white precipitate with silver nitrate.],
    [sulfate ions], [hydrochloric acid], [Sulfuric acid contains sulfate ions, which would give a white precipitate with barium chloride.],
  ),
  caption: [Choosing the acid.])

= Identifying an unknown salt

A salt has a positive ion and a negative ion. Test for each one: the cation tests are in #see("acids-bases/ion-tests-cations")[Ion tests: cations].

#example(title: [an unknown blue salt])[
  #table(columns: (1fr, auto), align: left + horizon,
    table.header[*Result*][*Tells you*],
    [green-blue flame], [#ch("Cu^2+")],
    [blue precipitate with sodium hydroxide solution], [#ch("Cu^2+")],
    [no effervescence with dilute acid], [not a carbonate],
    [no precipitate with nitric acid and silver nitrate], [not a halide],
    [white precipitate with hydrochloric acid and barium chloride], [#ch("SO4^2-")],
  )
  The salt is *copper(II) sulfate*, #ch("CuSO4").
]

= Check your understanding

#checkpoint[
  #q(answer: [
    + bromide, #ch("Br-")
    + sulfate, #ch("SO4^2-")
    + carbonate, #ch("CO3^2-")
  ])[
    *Identify* the negative ion in each salt.
    + A cream precipitate forms with nitric acid and silver nitrate.
    + A white precipitate forms with hydrochloric acid and barium chloride.
    + The salt effervesces with dilute acid, and the gas turns limewater cloudy.
    #lines(3)
  ]

  #q(answer: [The nitric acid removes any carbonate ions, which would also give a precipitate with silver nitrate. Hydrochloric acid cannot be used, because its chloride ions would give a white precipitate of silver chloride, even if the salt had no chloride.])[
    *Explain* why dilute nitric acid is added before silver nitrate in the test for halide ions, and why hydrochloric acid is not used instead.
    #lines(4)
  ]

  #q(answer: [
    + sodium bromide, #ch("NaBr"). The yellow-orange flame shows #ch("Na+")\; no effervescence rules out carbonate; the cream precipitate shows #ch("Br-").
    + #ch("Ag+(aq) + Br-(aq) -> AgBr(s)")
  ])[
    A white solid gives a yellow-orange flame. It does not effervesce with dilute acid. Its solution gives a cream precipitate with nitric acid and silver nitrate.
    + *Identify* the salt. *Explain* how each result helps.
    + *Write* the ionic equation for the reaction with silver nitrate.
    #lines(5)
  ]
]
