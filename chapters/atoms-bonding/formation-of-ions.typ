// Plan (Grade 8, 2026-27): Formation of ions
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Formation of ions])

#inquiry[What happens to an atom when it gains or loses electrons?]

#objectives(
  [Define an ion and work out its charge from its numbers of protons and electrons],
  [State that metals form positive ions and non-metals form negative ions],
  [Use the periodic table to predict the charge on an ion, and name the ion],
)

= What is an ion?

An atom has the same number of protons and electrons, so it has no overall charge. If it *loses* or *gains* electrons, the charges no longer cancel. It becomes an *ion*.

#keydef(term: [ion], definition: [
  An #kw([ion], [an atom or group of atoms that has lost or gained electrons, so it has an overall charge]) is an atom (or group of atoms) that has lost or gained electrons, so it has an overall charge.
], idea: [charge = number of protons − number of electrons])

#figure(
  table(columns: (1fr, auto, 1fr), align: (center + horizon, center + horizon, center + horizon),
    table.header[*Loses electrons*][][*Gains electrons*],
    [more protons than electrons], [→], [more electrons than protons],
    [*positive ion*], [], [*negative ion*],
    [metals, e.g. #ch("Na+"), #ch("Mg^2+")], [], [non-metals, e.g. #ch("Cl-"), #ch("O^2-")],
  ),
  caption: [Metals lose electrons; non-metals gain them.])

#example(title: [a lithium ion])[
  A lithium atom has 3 protons and 3 electrons. It loses 1 electron.

  #table(columns: (auto, auto, auto, auto), align: center + horizon,
    table.header[][*Protons*][*Electrons*][*Charge*],
    [lithium atom, #ch("Li")], [3], [3], [3 − 3 = 0],
    [lithium ion, #ch("Li+")], [3], [2], [3 − 2 = +1],
  )
]

#figure(
  table(columns: (auto, auto, auto, auto, auto), align: center + horizon,
    table.header[*Ion*][*Name*][*Protons*][*Electrons*][*Charge*],
    ch("Na+"), [sodium ion], [11], [10], [1+],
    ch("Mg^2+"), [magnesium ion], [12], [10], [2+],
    ch("Al^3+"), [aluminium ion], [13], [10], [3+],
    ch("Cl-"), [chloride ion], [17], [18], [1−],
    ch("O^2-"), [oxide ion], [8], [10], [2−],
    ch("N^3-"), [nitride ion], [7], [10], [3−],
  ),
  caption: [Some common ions.])

= Why the protons never change

The number of protons decides which element an atom is. If a sodium atom lost a proton, it would no longer be sodium. In a chemical reaction, only the *electrons* move.

#misconception[
  A positive ion has *lost electrons*. It has not gained protons.
]

= Naming ions

- A *metal* ion keeps the name of the metal: #ch("Na+") is a *sodium* ion.
- A *non-metal* ion ends in *-ide*: chlorine becomes *chloride*, #ch("Cl-").

#figure(
  table(columns: (auto, auto, auto), align: (left + horizon, left + horizon, center + horizon),
    table.header[*Element*][*Ion name*][*Ion*],
    [fluorine], [fluoride], ch("F-"),
    [chlorine], [chloride], ch("Cl-"),
    [bromine], [bromide], ch("Br-"),
    [iodine], [iodide], ch("I-"),
    [oxygen], [oxide], ch("O^2-"),
    [sulfur], [sulfide], ch("S^2-"),
    [nitrogen], [nitride], ch("N^3-"),
  ),
  caption: [Non-metal ions end in -ide.])

= Charges from the periodic table

The group number tells you the charge on the ion. The reason is explained in #see("atoms-bonding/electron-configurations")[Electronic configurations of atoms and ions].

#figure(
  table(columns: (auto, auto, auto, auto, auto, auto), align: center + horizon,
    table.header[*Group*][*1*][*2*][*13*][*15*][*16*],
    [*Charge*], [1+], [2+], [3+], [3−], [2−],
    [*Example*], ch("Na+"), ch("Ca^2+"), ch("Al^3+"), ch("N^3-"), ch("O^2-"),
  ),
  caption: [The charge on an ion from its group. Group 17 ions are 1−, e.g. #ch("Cl-"). Groups 14 and 18 do not usually form ions.])

#keydef(idea: [Transition metals can form more than one ion, so the charge is given in Roman numerals in the name: iron(II) is #ch("Fe^2+"), iron(III) is #ch("Fe^3+") and copper(II) is #ch("Cu^2+").])

= Check your understanding

#checkpoint[
  #q(answer: [
    + #ch("Ba^2+"): 56 protons, 54 electrons
    + #ch("Br-"): 35 protons, 36 electrons
    + #ch("S^2-"): 16 protons, 18 electrons
  ])[
    *Calculate* the numbers of protons and electrons in each ion. Use a periodic table.
    + #ch("Ba^2+")
    + #ch("Br-")
    + #ch("S^2-")
    #lines(3)
  ]

  #q(answer: [
    + charge = 16 − 18 = 2−
    + Atomic number 16 is sulfur, so this is the sulfide ion, #ch("S^2-").
  ])[
    An ion has 16 protons and 18 electrons.
    + *Calculate* its charge.
    + *Identify* the ion and *write* its symbol.
    #lines(3)
  ]

  #q(answer: [
    + charge = 38 − 36 = 2+, so #ch("Sr^2+").
    + Group 2, because Group 2 metals lose 2 electrons to form 2+ ions.
    + If the number of protons changed, the atom would become a different element. Strontium is strontium because it has 38 protons.
  ])[
    An ion of strontium has 38 protons and 36 electrons.
    + *Write* the symbol of the ion, with its charge.
    + *Suggest* which group strontium is in. *Explain* your answer.
    + *Explain* why the number of protons did not change when the ion formed.
    #lines(6)
  ]
]
