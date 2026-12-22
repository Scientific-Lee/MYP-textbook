// Plan (Grade 8, 2026-27): Isotopes
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Isotopes])

#inquiry[Are all the atoms of one element exactly the same?]

#objectives(
  [Define an isotope],
  [Find the numbers of protons, neutrons and electrons in different isotopes of an element],
  [Explain why the isotopes of an element react in the same way],
)

= What is an isotope?

Every atom of an element has the *same number of protons*. That is what makes it that element. But the number of *neutrons* can be different.

#keydef(term: [isotope], definition: [
  #kw([Isotopes], [atoms of the same element with the same number of protons but different numbers of neutrons]) are atoms of the same element with the *same number of protons* but *different numbers of neutrons*.
])

Carbon has two common isotopes. Both have 6 protons, so both are carbon. Carbon-14 has two more neutrons, so it is heavier.

#figure(
  table(columns: (auto, auto, auto, auto, auto), align: center + horizon,
    table.header[*Isotope*][*Symbol*][*Protons*][*Neutrons*][*Electrons*],
    [carbon-12], ch("^12_6 C"), [6], [6], [6],
    [carbon-14], ch("^14_6 C"), [6], [8], [6],
  ),
  caption: [The two common isotopes of carbon.])

To find the numbers of each particle from the symbol, see #see("atoms-bonding/structure-of-the-atom")[Structure of the atom].

= Naming isotopes

An isotope is named by its element and its *mass number*: carbon-14 has a mass number of 14. Both of these mean the same atom:

#centred(table(columns: (auto, auto), align: center + horizon, stroke: none,
  [*carbon-14*], ch("^14_6 C"),
))

#figure(
  table(columns: (auto, auto, auto, auto, auto), align: center + horizon,
    table.header[*Isotope*][*Symbol*][*Protons*][*Neutrons*][*Electrons*],
    [oxygen-16], ch("^16_8 O"), [8], [8], [8],
    [sodium-23], ch("^23_11 Na"), [11], [12], [11],
    [chlorine-35], ch("^35_17 Cl"), [17], [18], [17],
    [chlorine-37], ch("^37_17 Cl"), [17], [20], [17],
    [uranium-235], ch("^235_92 U"), [92], [143], [92],
    [uranium-238], ch("^238_92 U"), [92], [146], [92],
  ),
  caption: [Some isotopes. Isotopes of the same element differ only in their number of neutrons.])

= Same chemistry, different mass

Chemical reactions depend on the *electrons*. Isotopes of an element have the same number of electrons, arranged in the same way, so they *react in exactly the same way*.

Isotopes differ only in *mass*. Some isotopes also have an unstable nucleus, so they are *radioactive*. Carbon-14 is radioactive; scientists use it to find the age of old bones and wood.

#keydef(idea: [Isotopes of an element have the same chemical reactions, because they have the same electrons. They have different masses, because they have different numbers of neutrons.])

Because most elements are a mixture of isotopes, the mass on the periodic table is an average. See #see("atoms-bonding/relative-atomic-mass")[Relative atomic mass].

= Check your understanding

#checkpoint[
  #q(answer: [
    + lithium-7: 3 protons, 4 neutrons, 3 electrons; symbol #ch("^7_3 Li")
    + iron-56: 26 protons, 30 neutrons, 26 electrons; symbol #ch("^56_26 Fe")
  ])[
    *Write* the symbol of each isotope, with its mass number and atomic number. *State* the numbers of protons, neutrons and electrons.
    + lithium-7 (lithium has 3 protons)
    + iron-56 (iron has 26 protons)
    #lines(4)
  ]

  #q(answer: [Chlorine-35 and chlorine-37 both have 17 protons and 17 electrons, arranged 2,8,7. Reactions depend on the electrons, so both isotopes react in the same way. They differ only in their number of neutrons (18 and 20), which changes their mass.])[
    Chlorine-35 and chlorine-37 react with sodium in exactly the same way. *Explain* why.
    #lines(4)
  ]

  #q(answer: [
    + It has 17 protons, so it is chlorine. It has 17 + 20 = 37 particles in the nucleus, so it is chlorine-37.
    + It has 18 electrons, one more than it has protons, so its charge is 1−. It is a chloride ion, #ch("^37_17 Cl-").
  ])[
    A particle has 17 protons, 20 neutrons and 18 electrons.
    + *Identify* the isotope.
    + The particle is not an atom. *Deduce* its charge and *write* its symbol.
    #hint[Compare the number of electrons with the number of protons. See #see("atoms-bonding/formation-of-ions")[Formation of ions].]
    #lines(5)
  ]
]
