// Plan (Grade 8, 2026-27): Relative atomic mass calculations
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Relative atomic mass])

#inquiry[Why is the mass of chlorine on the periodic table 35.5, when no atom has half a neutron?]

#objectives(
  [Define relative atomic mass],
  [Calculate the relative atomic mass of an element from the masses and abundances of its isotopes],
  [Work backwards from a relative atomic mass to the abundance of each isotope #ext],
)

= Relative atomic mass

Most elements are a mixture of #see("atoms-bonding/isotopes")[isotopes]. A sample of chlorine contains chlorine-35 atoms and chlorine-37 atoms, always in the same proportions.

The mass on the periodic table is the *average* mass of the atoms, taking into account how common each isotope is.

#keydef(term: [relative atomic mass, #ch("A_r")], definition: [
  The #kw([relative atomic mass], [the average mass of the atoms of an element, taking into account the abundance of each isotope]) (#ch("A_r")) of an element is the average mass of its atoms, taking into account how common each isotope is. \
  The #kw([abundance], [how common an isotope is, as a percentage of all the atoms of the element]) of an isotope is how common it is, as a percentage of all the atoms.
])

Relative atomic mass has *no units*: it compares masses with each other.

= Calculating relative atomic mass

$ A_r = ("mass"_1 times %_1 + "mass"_2 times %_2) / 100 $

Use the mass number of each isotope as its mass. If there are three isotopes, add a third term to the top.

#example(title: [chlorine])[
  Chlorine is 75% chlorine-35 and 25% chlorine-37.

  #table(columns: (auto, auto, auto, auto), align: center + horizon,
    table.header[*Isotope*][*Mass*][*Abundance (%)*][*Mass × abundance*],
    [chlorine-35], [35], [75], [2625],
    [chlorine-37], [37], [25], [925],
    table.cell(colspan: 3, align: right)[*Total*], [*3550*],
  )

  $ A_r = 3550 / 100 = 35.5 $
]

The answer is closer to 35 than to 37, because there is much more chlorine-35. This is a good check: the #ch("A_r") is always closest to the mass of the most common isotope.

#misconception[
  Do not just take the average of the two masses: $(35 + 37) / 2 = 36$ is wrong, because the two isotopes are not equally common.
]

= Working backwards

#ext If you know the #ch("A_r") and the masses of two isotopes, you can find their abundances. Call the abundance of the first isotope $x$. The second is then $100 - x$.

#example(title: [boron, #ch("A_r") = 10.8])[
  Boron is a mixture of boron-10 and boron-11. Let $x$ be the percentage of boron-10.

  #table(columns: (auto, 1fr), align: (left + horizon, left + horizon), stroke: none, inset: 0.35em,
    [*Set up*], $(10x + 11(100 - x)) / 100 = 10.8$,
    [*Multiply by 100*], $10x + 1100 - 11x = 1080$,
    [*Solve*], $x = 20$,
  )

  Boron is *20% boron-10* and *80% boron-11*.
]

= Check your understanding

#checkpoint[
  #q(answer: [$A_r = (63 times 69 + 65 times 31) / 100 = (4347 + 2015) / 100 = 63.6$])[
    Copper is 69% copper-63 and 31% copper-65. *Calculate* the relative atomic mass of copper. Give your answer to 1 decimal place.
    #lines(4)
  ]

  #q(answer: [$A_r = (24 times 79 + 25 times 10 + 26 times 11) / 100 = (1896 + 250 + 286) / 100 = 24.3$])[
    Magnesium has three isotopes: magnesium-24 (79%), magnesium-25 (10%) and magnesium-26 (11%). *Calculate* the relative atomic mass of magnesium.
    #lines(4)
  ]

  #q(answer: [
    Let $x$ be the percentage of gallium-69. \
    $(69x + 71(100 - x)) / 100 = 69.8$ \
    $69x + 7100 - 71x = 6980$, so $2x = 120$ and $x = 60$. \
    Gallium is 60% gallium-69 and 40% gallium-71.
  ])[
    Gallium has a relative atomic mass of 69.8. It is a mixture of gallium-69 and gallium-71. *Calculate* the percentage of each isotope.
    #hint[Call the percentage of gallium-69 $x$. Then the percentage of gallium-71 is $100 - x$.]
    #lines(6)
  ]
]
