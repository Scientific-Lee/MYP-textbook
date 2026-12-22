// Plan (Grade 8, 2026-27): Structure of the atom (Bohr model)
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Structure of the atom])

#inquiry[What is inside an atom, and how do we know how many of each particle it has?]

#objectives(
  [State the charge, mass and position of a proton, a neutron and an electron],
  [Use the atomic number and mass number to find the numbers of protons, neutrons and electrons in an atom],
  [Describe the Bohr model: electrons in shells around a nucleus],
)

= The three subatomic particles

An atom is made of three smaller particles. The *protons* and *neutrons* are in the nucleus. The *electrons* are in shells around it. For how scientists worked this out, see #see("atoms-bonding/historical-models")[Historical models of the atom].

#figure(
  table(columns: (auto, auto, auto, 1fr), align: (left + horizon, center + horizon, center + horizon, left + horizon),
    table.header[*Particle*][*Relative charge*][*Relative mass*][*Where it is*],
    [proton], [+1], [1], [in the nucleus],
    [neutron], [0], [1], [in the nucleus],
    [electron], [−1], [about 0 (#sym.approx 1/1840)], [in shells around the nucleus],
  ),
  caption: [The three subatomic particles.])

The nucleus holds nearly all the mass of the atom, because protons and neutrons are about 1840 times heavier than electrons.

#keydef(idea: [An atom has *no overall charge*, because it has the same number of protons (+) as electrons (−).])

= Atomic number and mass number

Each element has its own symbol. Two numbers written next to the symbol tell you what is inside the atom:

#diagram(caption: [Reading the symbol of a sodium atom.],
  alt: "The symbol Na with 23 written at the top left and 11 at the bottom left. The 23 is labelled mass number: protons plus neutrons. The 11 is labelled atomic number: protons.")[
  #grid(columns: 2, column-gutter: 1.2em, align: horizon,
    text(size: 2.6em, ch("^23_11 Na")),
    [
      *top: mass number* = protons + neutrons \
      #v(1.4em)
      *bottom: atomic number* = protons
    ])
]

#keydef(term: [atomic number and mass number], definition: [
  The #kw([atomic number], [the number of protons in the nucleus of an atom]) is the number of protons. Every atom of an element has the same atomic number. \
  The #kw([mass number], [the total number of protons and neutrons in the nucleus of an atom]) is the number of protons + neutrons.
])

#figure(
  table(columns: (auto, 1fr), align: left + horizon,
    table.header[*To find the number of …*][*Use*],
    [protons], [atomic number],
    [electrons (in an atom)], [the same as the number of protons],
    [neutrons], [mass number − atomic number],
  ),
  caption: [Finding the particles in an atom.])

#example(title: [sodium, #ch("^23_11 Na")])[
  #table(columns: (auto, auto, auto), align: (left, left, left), stroke: none, inset: 0.3em,
    table.header[*Particle*][*Working*][*Number*],
    [protons], [atomic number], [*11*],
    [electrons], [same as protons], [*11*],
    [neutrons], [mass number − atomic number = 23 − 11], [*12*],
  )
]

= Electron shells: the Bohr model

Electrons are arranged in *shells* around the nucleus. For the first 20 elements:

#figure(
  table(columns: (auto, auto, auto, auto), align: center + horizon,
    table.header[*Shell*][*1st*][*2nd*][*3rd*],
    [*Most electrons it can hold*], [2], [8], [8],
  ),
  caption: [How many electrons fit in each shell (first 20 elements).])

The inner shells fill first. Sodium has 11 electrons: 2 in the first shell, 8 in the second and 1 in the third. We write this as *2,8,1*.

#diagram(caption: [The Bohr model of a sodium atom, 2,8,1.],
  alt: "A sodium atom drawn as a nucleus labelled Na with three circles around it. The first circle has 2 dots, the second 8 dots and the third 1 dot.")[
  #shell-diagram("Na", (2, 8, 1), size: 3.4cm)
]

You will learn how to work out the arrangement for any of the first 20 elements in #see("atoms-bonding/electron-configurations")[Electronic configurations of atoms and ions].

= Check your understanding

#checkpoint[
  #q(answer: [
    + 8 protons, 8 neutrons, 8 electrons
    + 13 protons, 14 neutrons, 13 electrons
    + 19 protons, 20 neutrons, 19 electrons
  ])[
    *Calculate* the number of protons, neutrons and electrons in each atom.
    + #ch("^16_8 O")
    + #ch("^27_13 Al")
    + #ch("^39_19 K")
    #lines(3)
  ]

  #q(answer: [A carbon atom has 6 protons (+6) and 6 electrons (−6). The charges cancel, so the atom has no overall charge.])[
    *Explain* why a carbon atom, #ch("^12_6 C"), has no overall charge.
    #lines(3)
  ]

  #q(answer: [
    + It has 26 electrons, so it has 26 protons. Atomic number 26 is iron, Fe.
    + mass number = 26 + 30 = 56, so the symbol is #ch("^56_26 Fe").
  ])[
    An atom has 26 electrons and 30 neutrons.
    + *Identify* the element. Use a periodic table.
    + *Write* its symbol, with its mass number and atomic number.
    #hint[In an atom, the number of electrons equals the number of protons.]
    #lines(4)
  ]
]
