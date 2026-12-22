// Plan (Grade 8, 2026-27): Covalent bonding
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Covalent bonding])

#inquiry[How do non-metal atoms bond when neither of them gives electrons away?]

#objectives(
  [Describe a covalent bond as a shared pair of electrons],
  [Predict how many covalent bonds an atom makes from its outer electrons],
  [Draw dot-and-cross diagrams and displayed formulas of simple molecules, including double and triple bonds],
)

= Sharing electrons

When two *non-metal* atoms bond, neither atom gives electrons away. Instead, they *share* them. By sharing, each atom ends up with a full outer shell.

#keydef(term: [covalent bond], definition: [
  A #kw([covalent bond], [a shared pair of electrons between two non-metal atoms]) is a shared pair of electrons between two non-metal atoms.
])

Electrons in the outer shell that are *not* shared are called #kw([lone pairs], [pairs of outer electrons that are not shared in a bond]).

The number of bonds an atom makes is the number of electrons it *needs* to fill its outer shell.

#figure(
  table(columns: (auto, auto, auto, auto, auto, auto), align: center + horizon,
    table.header[*Atom*][H][C][N][O][Cl],
    [*Group*], [1], [14], [15], [16], [17],
    [*Outer electrons*], [1], [4], [5], [6], [7],
    [*Bonds it makes*], [1], [4], [3], [2], [1],
  ),
  caption: [How many covalent bonds each atom makes. Hydrogen's shell is full with 2 electrons.])

= Dot-and-cross diagrams

A dot-and-cross diagram shows the *outer shells* only. The shells overlap where the electrons are shared, and the shared pair sits in the overlap. A #kw([displayed formula], [a drawing of a molecule that shows each covalent bond as a line]) shows each bond as a line.

#example(title: [chlorine, #ch("Cl2")])[
  #table(columns: (auto, 1fr), column-gutter: 1.5em, align: horizon, stroke: none, inset: 0pt,
    dotcross("Cl2"),
    [
      Each Cl atom shares *1* electron, so there is *1* covalent bond. \
      Each Cl now has *8* outer electrons, including *3* lone pairs. \
      Displayed formula: *Cl–Cl*
    ])
]

#figure(
  table(columns: (auto, 1fr, auto), align: (left + horizon, center + horizon, center + horizon),
    table.header[*Molecule*][*Dot-and-cross diagram*][*Displayed formula*],
    [hydrogen, #ch("H2")], dotcross("H2"), displayed(("H", "—", "H")),
    [hydrogen chloride, #ch("HCl")], dotcross("HCl"), displayed(("H", "—", "Cl")),
    [water, #ch("H2O")], dotcross("H2O"), displayed(("H", "—", "O"), ("", "", "|"), ("", "", "H")),
    [ammonia, #ch("NH3")], dotcross("NH3"), displayed(("H", "—", "N", "—", "H"), ("", "", "|", "", ""), ("", "", "H", "", "")),
    [methane, #ch("CH4")], dotcross("CH4"), displayed(("", "", "H", "", ""), ("", "", "|", "", ""), ("H", "—", "C", "—", "H"), ("", "", "|", "", ""), ("", "", "H", "", "")),
  ),
  caption: [Simple molecules with single bonds. Every H has 2 outer electrons; every other atom has 8.])

#keydef(idea: [To check a dot-and-cross diagram, count the electrons around each atom: 2 for hydrogen, 8 for every other atom.])

= Double and triple bonds

Sometimes two atoms share *more than one* pair.

- Two shared pairs make a #kw([double bond], [two shared pairs of electrons between the same two atoms]), drawn as =.
- Three shared pairs make a #kw([triple bond], [three shared pairs of electrons between the same two atoms]), drawn as ≡.

#figure(
  table(columns: (auto, 1fr, auto), align: (left + horizon, center + horizon, center + horizon),
    table.header[*Molecule*][*Dot-and-cross diagram*][*Displayed formula*],
    [oxygen, #ch("O2")], dotcross("O2"), displayed(("O", "=", "O")),
    [carbon dioxide, #ch("CO2")], dotcross("CO2"), displayed(("O", "=", "C", "=", "O")),
    [nitrogen, #ch("N2")], dotcross("N2"), displayed(("N", "≡", "N")),
  ),
  caption: [Molecules with double and triple bonds.])

Some covalent substances are small molecules like these, and some are giant networks of atoms. See #see("atoms-bonding/covalent-structures")[Molecular and giant covalent structures].

= Check your understanding

#checkpoint[
  #q(answer: [
    + 2. Oxygen has 6 outer electrons and needs 2 more to have 8.
    + 3. Nitrogen has 5 outer electrons and needs 3 more.
  ])[
    *State* how many covalent bonds each atom makes, and *explain* why.
    + oxygen
    + nitrogen
    #lines(4)
  ]

  #q(answer: [Three N–H bonds (each a shared pair: one electron from N and one from H) and one lone pair on N. N has 8 outer electrons; each H has 2.])[
    *Describe* the dot-and-cross diagram of ammonia, #ch("NH3"). Say how many shared pairs and how many lone pairs there are, and how many outer electrons each atom has.
    #lines(4)
  ]

  #q(answer: [Each C atom shares two pairs with the other C atom (a C=C double bond) and one pair with each of its 2 H atoms. There are no lone pairs. Each C has 8 outer electrons and each H has 2.])[
    Ethene has the formula #ch("C2H4"). The two carbon atoms are joined to each other, and each carbon is also joined to two hydrogen atoms. *Deduce* the bonding in ethene, and *describe* its dot-and-cross diagram.
    #hint[Carbon makes 4 bonds. Count how many bonds each carbon has used on its hydrogen atoms.]
    #lines(6)
  ]
]
