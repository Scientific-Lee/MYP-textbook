// Plan (Grade 8, 2026-27): Molecular covalent vs network/giant covalent structures in carbon (allotropes of carbon) structures only, no properties yet
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Molecular and giant covalent structures])

#inquiry[How can the same element, carbon, form both a diamond and the "lead" in a pencil?]

#objectives(
  [Tell the difference between a molecular covalent and a giant covalent structure],
  [Describe the structures of diamond, graphite, graphene and buckminsterfullerene],
  [Classify a substance as ionic, molecular covalent or giant covalent],
)

= Molecular or giant?

Covalent bonds (see #see("atoms-bonding/covalent-bonding")[Covalent bonding]) can make two kinds of structure.

#figure(
  table(columns: (1fr, 1fr), align: left + top,
    table.header[*Molecular covalent*][*Giant covalent*],
    [Small molecules, each with a *fixed number* of atoms.], [A huge number of atoms joined by covalent bonds in a *network that keeps going*.],
    [The structure *ends*: there are separate molecules.], [There are *no separate molecules*.],
    [The formula gives the atoms in one molecule: #ch("H2O"), #ch("CO2").], [The formula gives only the *ratio* of atoms: #ch("SiO2").],
  ),
  caption: [Two kinds of covalent structure.])

#keydef(term: [giant covalent structure], definition: [
  A #kw([giant covalent structure], [a huge network of atoms joined by covalent bonds, which keeps going in every direction]) is a huge network of atoms joined by covalent bonds, which keeps going. A #kw([molecular covalent], [made of separate small molecules, each with a fixed number of atoms]) substance is made of separate small molecules.
])

= Allotropes of carbon

Pure carbon exists in several different structures.

#keydef(term: [allotropes], definition: [
  #kw([Allotropes], [different structural forms of the same element]) are different structural forms of the same element.
])

#figure(
  table(columns: (auto, auto, 1fr, auto), align: (left + horizon, center + horizon, left + horizon, center + horizon),
    table.header[*Allotrope*][*Bonds per C atom*][*Shape*][*Giant or molecular?*],
    [diamond], [4], [a 3D network], [giant],
    [graphite], [3], [flat layers of hexagons, stacked on top of each other], [giant],
    [graphene], [3], [one layer of hexagons, one atom thick], [giant],
    [buckminsterfullerene, #ch("C60")], [3], [a hollow ball of 60 atoms], [molecular],
  ),
  caption: [The allotropes of carbon.])

== Diamond

Every carbon atom is bonded to *four* others. Each of those is bonded to four more, and so on in every direction.

#diagram(caption: [In diamond each carbon atom is bonded to four others (solid lines), which bond to more atoms (dashed lines).],
  alt: "A central carbon atom with four bonds to four other carbon atoms around it. Each outer atom has two dashed lines leading away to more atoms.")[
  #diamond-unit()
]

== Graphite and graphene

Each carbon atom is bonded to *three* others, making flat sheets of hexagons. One sheet on its own is *graphene*. In *graphite*, many sheets are stacked on top of each other. Carbon has four outer electrons, so in these structures each atom has one electron that is not in a bond.

#diagram(caption: [Left: a layer of hexagons (graphene). Right: graphite, layers stacked on top of each other (seen from the side).],
  alt: "Left: a flat sheet of joined hexagons with a dot at every corner. Right: three horizontal rows of dots joined by lines, one above another, representing layers seen edge on.")[
  #grid(columns: 2, column-gutter: 1.5cm, align: center + horizon,
    hex-sheet(cols: 4, rows: 3), graphite-layers())
]

== Buckminsterfullerene

Sixty carbon atoms join into a hollow ball, like a football. The ball closes up, so the structure *ends*: #ch("C60") is a *molecule*.

= Why carbon can make giant structures

A chlorine atom makes only *one* bond. Once two chlorine atoms have shared a pair, both have full outer shells, and the molecule stops at #ch("Cl2").

A carbon atom can make *four* bonds. Each carbon can join to more carbon atoms, and each of those to more, so the network can keep growing.

#keydef(idea: [An atom that makes 3 or 4 bonds can build a network that never ends. An atom that makes only 1 bond can only make small molecules.])

= Ionic, molecular or giant?

#figure(
  table(columns: (auto, 1fr), align: left + horizon,
    table.header[*Ask*][*Then*],
    [Does it contain a metal and a non-metal?], [yes → *ionic*],
    [Is it made only of non-metals?], [yes → *covalent*. Then ask: does the structure end?],
    [Does it end, with a fixed number of atoms?], [yes → *molecular covalent*],
    [Does the network keep going?], [yes → *giant covalent*],
  ),
  caption: [Deciding the type of structure.])

#ext Silicon dioxide (sand), #ch("SiO2"), is giant covalent. Each Si atom is bonded to 4 O atoms, and each O atom to 2 Si atoms.

= Check your understanding

#checkpoint[
  #q(answer: [They are different structural forms of the same element, carbon: the atoms are bonded in different arrangements.])[
    Diamond and graphite are both pure carbon. *Explain* why they are called allotropes.
    #lines(3)
  ]

  #q(answer: [
    + ionic
    + molecular covalent
    + giant covalent
    + molecular covalent
    + ionic
  ])[
    *Classify* each substance as ionic, molecular covalent or giant covalent.
    + magnesium oxide, #ch("MgO")
    + methane, #ch("CH4")
    + silicon carbide, #ch("SiC"): every atom bonded to 4 others in a network
    + sulfur, #ch("S8"): rings of 8 atoms
    + calcium fluoride, #ch("CaF2")
    #lines(5)
  ]

  #q(answer: [#ch("C60") has a fixed number of atoms (60) that close up into a ball, so the structure ends: it is a molecule. In diamond, the bonding never closes off; every atom bonds to four more, so the network keeps going and the crystal can be any size.])[
    #ch("C60") and diamond are both pure carbon. *Explain* why #ch("C60") is molecular but diamond is a giant structure.
    #lines(5)
  ]
]
