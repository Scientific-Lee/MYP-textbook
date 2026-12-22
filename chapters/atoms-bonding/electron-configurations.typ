// Plan (Grade 8, 2026-27): Electronic configurations of atoms and ions
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Electronic configurations of atoms and ions])

#inquiry[How are the electrons arranged in an atom, and why do ions have the charges they do?]

#objectives(
  [Write the electronic configuration of the first 20 elements],
  [Link the configuration of an atom to its group and period],
  [Write the electronic configuration of an ion, and explain why it has that charge],
)

= Filling the shells

Electrons fill the shells from the inside out. For the first 20 elements:

#keydef(idea: [
  #table(columns: (auto, auto, auto, auto), align: center + horizon, stroke: none, inset: 0.35em,
    [*Shell*], [1st], [2nd], [3rd],
    [*Holds up to*], [2], [8], [8],
  )
  Number of electrons in an atom = atomic number.
])

The #kw([electronic configuration], [the number of electrons in each shell of an atom or ion, e.g. 2,8,1]) of an atom lists the number of electrons in each shell, from the inside out.

#example(title: [oxygen])[
  #table(columns: (1fr, auto), align: horizon, stroke: none, inset: 0pt, column-gutter: 1.5em,
    table(columns: (auto, 1fr), align: left + horizon, stroke: none, inset: 0.35em,
      [*Step 1.* Find the number of electrons.], [atomic number 8, so 8 electrons],
      [*Step 2.* Fill the 1st shell.], [2 electrons (6 left)],
      [*Step 3.* Fill the 2nd shell.], [6 electrons],
      [*Configuration*], [*2,6*],
    ),
    drawn(shell-diagram("O", (2, 6)), w: 2.8cm))
]

#figure(
  table(columns: (auto, auto, auto, auto, auto, auto), align: center + horizon,
    table.header[*Element*][*Electrons*][*Configuration*][*Element*][*Electrons*][*Configuration*],
    [hydrogen], [1], [1], [sodium], [11], [2,8,1],
    [helium], [2], [2], [silicon], [14], [2,8,4],
    [lithium], [3], [2,1], [chlorine], [17], [2,8,7],
    [carbon], [6], [2,4], [argon], [18], [2,8,8],
    [neon], [10], [2,8], [potassium], [19], [2,8,8,1],
    [fluorine], [9], [2,7], [calcium], [20], [2,8,8,2],
  ),
  caption: [Electronic configurations of some of the first 20 elements.])

= Configurations and the periodic table

#figure(
  table(columns: (auto, 1fr), align: left + horizon,
    table.header[*The configuration tells you*][*Example: sodium, 2,8,1*],
    [*group*: the number of electrons in the outer shell (Groups 1 and 2, then 13 to 17 by the last digit)], [1 outer electron → Group 1],
    [*period*: the number of shells], [3 shells → Period 3],
  ),
  caption: [Reading the group and period from the configuration.])

The noble gases (Group 18) have *full outer shells*: helium 2, neon 2,8, argon 2,8,8. This makes them very unreactive.

= Configurations of ions

Atoms lose or gain electrons to get a full outer shell, like a noble gas. For how ions form, see #see("atoms-bonding/formation-of-ions")[Formation of ions].

#figure(
  table(columns: (auto, auto, auto, auto), align: center + horizon,
    table.header[*Atom*][*What happens*][*Ion*][*Same as*],
    [sodium 2,8,1], [loses 1 electron], [#ch("Na+") 2,8], [neon],
    [magnesium 2,8,2], [loses 2 electrons], [#ch("Mg^2+") 2,8], [neon],
    [chlorine 2,8,7], [gains 1 electron], [#ch("Cl-") 2,8,8], [argon],
    [oxygen 2,6], [gains 2 electrons], [#ch("O^2-") 2,8], [neon],
  ),
  caption: [Ions have the same electronic configuration as a noble gas.])

#example(title: [the configuration of an ion])[
  #table(columns: (auto, 1fr), align: left + horizon, stroke: none, inset: 0.35em,
    [*Step 1.* Count the electrons in the *ion*.], [#ch("K+"): 19 protons, 19 − 1 = 18 electrons],
    [*Step 2.* Fill the shells.], [*2,8,8* (the same as argon)],
  )
]

#diagram(caption: [A sodium atom loses its outer electron to become a sodium ion with a full outer shell.],
  alt: "Left: a sodium atom with shells of 2, 8 and 1 electrons. An arrow points right. Right: a sodium ion in square brackets with a 1 plus charge, with shells of 2 and 8 electrons.")[
  #grid(columns: 3, column-gutter: 1cm, align: horizon,
    shell-diagram("Na", (2, 8, 1), size: 3cm),
    text(size: 1.8em)[→],
    ion-brackets(shell-diagram("Na", (2, 8), size: 2.4cm), "+"))
]

= Why a sodium ion has a 1+ charge, not 2+

Sodium (2,8,1) loses *one* electron to reach a full outer shell, 2,8. To lose a second electron, it would have to break into that full shell. This takes far more energy, so it does not happen.

#keydef(idea: [Metals lose their outer electrons, so the charge on the ion = the number of outer electrons. Non-metals gain electrons to fill the outer shell, so the charge = 8 − the number of outer electrons.])

= Check your understanding

#checkpoint[
  #q(answer: [
    + silicon 2,8,4
    + argon 2,8,8
    + calcium 2,8,8,2
  ])[
    *Write* the electronic configuration of each atom.
    + silicon (atomic number 14)
    + argon (18)
    + calcium (20)
    #lines(3)
  ]

  #q(answer: [
    + 13 electrons: aluminium. 3 outer electrons → Group 13; 3 shells → Period 3.
    + 7 electrons: nitrogen. 5 outer electrons → Group 15; 2 shells → Period 2.
  ])[
    *Identify* each element, and *state* its group and period.
    + 2,8,3
    + 2,5
    #lines(4)
  ]

  #q(answer: [
    + Phosphorus is 2,8,5. It gains 3 electrons to fill its outer shell, so it forms #ch("P^3-"), 2,8,8.
    + Argon.
    + Losing 5 electrons would take much more energy than gaining 3, so phosphorus gains 3 electrons.
  ])[
    Phosphorus has the atomic number 15.
    + *Deduce* the charge on a phosphide ion and *write* its electronic configuration.
    + *State* which noble gas has the same configuration.
    + *Suggest* why phosphorus gains electrons rather than losing them.
    #hint[Count how many electrons phosphorus would need to lose, and how many it would need to gain.]
    #lines(6)
  ]
]
