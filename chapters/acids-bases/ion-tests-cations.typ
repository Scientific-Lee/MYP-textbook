// Plan (Grade 9, 2026-27): Ion tests 1: cations - flame tests, NaOH precipitate colours (Cu2+, Fe2+, Fe3+, Ca2+), NH4+ test (no remembering required, build reference card)
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Ion tests: cations])

#inquiry[How can we find out which metal ion is in an unknown salt?]

#objectives(
  [Use flame tests to identify some metal ions],
  [Use sodium hydroxide solution to identify some metal ions from the colour of the precipitate],
  [Describe the test for the ammonium ion],
)

You do not need to remember the results on this page. Use the tables as a reference card when you test an unknown salt.

= Flame tests

#practical(title: [flame test])[
  + Dip a clean nichrome wire loop in dilute hydrochloric acid, then hold it in a hot (blue) Bunsen flame until there is no colour.
  + Dip the loop in the solid salt, and hold it at the edge of the flame.
  + Record the colour of the flame.
]

#figure(
  table(columns: (auto, auto, auto), align: (left + horizon, center + horizon, left + horizon),
    table.header[*Metal ion*][*Formula*][*Flame colour*],
    [lithium], ch("Li+"), [red],
    [sodium], ch("Na+"), [yellow-orange],
    [potassium], ch("K+"), [lilac],
    [calcium], ch("Ca^2+"), [orange-red],
    [copper(II)], ch("Cu^2+"), [green-blue],
  ),
  caption: [Flame test colours.])

Each metal gives its own colour because its electrons jump between shells with different gaps. See Bohr's model in #see("atoms-bonding/historical-models")[Historical models of the atom].

#safety[Wear goggles. Use only a small amount of solid. Let the wire cool before you touch it.]

= Testing with sodium hydroxide

Dissolve the salt in water and add a few drops of *sodium hydroxide solution*. Many metal hydroxides are insoluble, so a coloured #see("acids-bases/insoluble-salts")[precipitate] forms.

#figure(
  table(columns: (auto, auto, auto, 1fr), align: (left + horizon, center + horizon, left + horizon, left + horizon),
    table.header[*Metal ion*][*Formula*][*Precipitate*][*Ionic equation*],
    [copper(II)], ch("Cu^2+"), [blue], ch("Cu^2+(aq) #to + 2OH-(aq) #to -> Cu(OH)2(s)"),
    [iron(II)], ch("Fe^2+"), [green, turns orange-brown on standing], ch("Fe^2+(aq) #to + 2OH-(aq) #to -> Fe(OH)2(s)"),
    [iron(III)], ch("Fe^3+"), [orange-brown], ch("Fe^3+(aq) #to + 3OH-(aq) #to -> Fe(OH)3(s)"),
    [calcium], ch("Ca^2+"), [white; does not dissolve in excess NaOH], ch("Ca^2+(aq) #to + 2OH-(aq) #to -> Ca(OH)2(s)"),
  ),
  caption: [Precipitates with sodium hydroxide solution.])

#keydef(idea: [The number of #ch("OH-") ions in each equation matches the charge on the metal ion. To write these formulas, see #see("atoms-bonding/polyatomic-ions")[Polyatomic ions].])

An iron(II) precipitate turns orange-brown because oxygen in the air changes the #ch("Fe^2+") into #ch("Fe^3+").

= Testing for the ammonium ion

Add sodium hydroxide solution to the salt and *warm* it gently. If the salt contains ammonium ions, *ammonia* gas is given off.

#figure(
  table(columns: (auto, 1fr), align: left + horizon,
    table.header[*Test*][*Positive result*],
    [warm with NaOH(aq); hold damp red litmus paper at the mouth of the tube], [the litmus paper turns *blue* (ammonia is alkaline)],
  ),
  caption: [The test for the ammonium ion, #ch("NH4+").])

#centred(ch("NH4+(aq) + OH-(aq) -> NH3(g) + H2O(l)"))

To identify the other half of a salt, see #see("acids-bases/ion-tests-anions")[Ion tests: anions].

= Check your understanding

#checkpoint[
  #q(answer: [Calcium, #ch("Ca^2+"). The orange-red flame and the white precipitate that does not dissolve in excess NaOH both point to calcium.])[
    A salt gives an orange-red flame. With sodium hydroxide solution it gives a white precipitate that does not dissolve in excess. *Identify* the metal ion.
    #lines(3)
  ]

  #q(answer: [
    + iron(II), #ch("Fe^2+")
    + Oxygen in the air changes the iron(II) into iron(III), which gives an orange-brown precipitate.
  ])[
    Sodium hydroxide solution is added to a solution of an unknown salt. A green precipitate forms, which slowly turns orange-brown.
    + *Identify* the metal ion.
    + *Suggest* why the colour changes.
    #lines(4)
  ]

  #q(answer: [
    + Flame test: copper(II) chloride gives a green-blue flame; iron(III) chloride does not. NaOH test: copper(II) gives a blue precipitate; iron(III) gives an orange-brown precipitate.
    + #ch("Fe^3+(aq) + 3OH-(aq) -> Fe(OH)3(s)")
    + The NaOH test, because each ion gives a clear, different colour. In the flame test, iron(III) is not in the reference table, so the result only tells you "not copper".
  ])[
    A student has two unlabelled solutions: copper(II) chloride and iron(III) chloride.
    + *Describe* two different tests that could tell them apart, and the result of each test for each solution.
    + *Write* the ionic equation for the reaction of iron(III) ions with hydroxide ions.
    + *Suggest* which test is better, and *justify* your choice.
    #lines(7)
  ]
]
