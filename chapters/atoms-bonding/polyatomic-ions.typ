// Plan (Grade 8, 2026-27): Polyatomic ions
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Polyatomic ions])

#inquiry[How can a group of atoms carry an electric charge?]

#objectives(
  [Describe a polyatomic ion and recall the common ones],
  [Count the electrons in a polyatomic ion and draw its dot-and-cross diagram],
  [Write the formulas of compounds that contain polyatomic ions],
)

= What is a polyatomic ion?

#keydef(term: [polyatomic ion], definition: [
  A #kw([polyatomic ion], [a group of atoms joined by covalent bonds, with an overall charge]) is a group of atoms joined by *covalent bonds*, with an *overall charge*.
])

In sodium hydroxide, #ch("NaOH"), the bond *inside* the hydroxide ion, #ch("OH-"), is covalent. The bonding *between* the #ch("Na+") and #ch("OH-") ions is ionic. For the two kinds of bond, see #see("atoms-bonding/ionic-bonding")[Ionic bonding] and #see("atoms-bonding/covalent-bonding")[Covalent bonding].

#figure(
  table(columns: (auto, auto, auto), align: (left + horizon, center + horizon, center + horizon),
    table.header[*Name*][*Formula*][*Charge*],
    [hydroxide], ch("OH-"), [1−],
    [nitrate], ch("NO3-"), [1−],
    [hydrogencarbonate], ch("HCO3-"), [1−],
    [sulfate], ch("SO4^2-"), [2−],
    [carbonate], ch("CO3^2-"), [2−],
    [ammonium], ch("NH4+"), [1+],
  ),
  caption: [Common polyatomic ions. You need to know these.])

= Counting the electrons

To draw a polyatomic ion, first count its outer electrons.

#keydef(idea: [
  + *Count:* add up the outer electrons of every atom. *Add* 1 for each − charge; *take away* 1 for each + charge.
  + *Skeleton:* put the central atom in the middle (never H). Join each outer atom to it with a single bond.
  + *Fill the outer atoms:* add lone pairs until each outer atom has 8 (H has 2).
  + *Check the centre:* if the central atom has fewer than 8, move a lone pair from an outer O to make a *double bond*.
  + *Draw it:* square brackets round the whole ion, with the charge at the top right.
])

#figure(
  table(columns: (auto, auto, auto, auto, auto), align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
    table.header[*Ion*][*Charge*][*Outer electrons in the atoms*][*Add or take away*][*Total*],
    [hydroxide, #ch("OH-")], [1−], [6 + 1 = 7], [add 1], [8],
    [ammonium, #ch("NH4+")], [1+], [5 + 4 × 1 = 9], [take away 1], [8],
    [carbonate, #ch("CO3^2-")], [2−], [4 + 3 × 6 = 22], [add 2], [24],
    [nitrate, #ch("NO3-")], [1−], [5 + 3 × 6 = 23], [add 1], [24],
    [sulfate, #ch("SO4^2-")], [2−], [6 + 4 × 6 = 30], [add 2], [32],
  ),
  caption: [Counting the outer electrons in some polyatomic ions.])

A + charge means the ion has *lost* an electron, so there is one fewer electron to draw.

= Drawing the ions

In these diagrams, the central atom's electrons are crosses (×), the outer atoms' electrons are dots (●), and the extra electrons from the charge are squares (■).

#figure(
  table(columns: (1fr, 1fr), align: center + horizon,
    table.header[*Hydroxide, #ch("OH-")*][*Ammonium, #ch("NH4+")*],
    ion-dotcross("OH"), ion-dotcross("NH4"),
    [*Carbonate, #ch("CO3^2-")*], [*Sulfate, #ch("SO4^2-")*],
    ion-dotcross("CO3"), ion-dotcross("SO4"),
  ),
  caption: [Dot-and-cross diagrams of four polyatomic ions. In ammonium, nitrogen has 5 electrons but only 4 are drawn: the missing one is the + charge.])

Carbonate has one C=O double bond; it can be on any of the three O atoms. In sulfate, S already has 8 electrons with single bonds, so no double bond is needed.

= Formulas with polyatomic ions

A polyatomic ion stays together as *one unit*. If you need *more than one* of it, put it in *brackets*.

#figure(
  table(columns: (auto, auto, auto, auto), align: (left + horizon, center + horizon, center + horizon, center + horizon),
    table.header[*Compound*][*Ions*][*Charges balance*][*Formula*],
    [sodium hydroxide], [#ch("Na+"), #ch("OH-")], [(+1) + (−1) = 0], ch("NaOH"),
    [magnesium hydroxide], [#ch("Mg^2+"), #ch("OH-")], [(+2) + 2 × (−1) = 0], ch("Mg(OH)2"),
    [lithium carbonate], [#ch("Li+"), #ch("CO3^2-")], [2 × (+1) + (−2) = 0], ch("Li2CO3"),
    [ammonium sulfate], [#ch("NH4+"), #ch("SO4^2-")], [2 × (+1) + (−2) = 0], ch("(NH4)2SO4"),
  ),
  caption: [Use brackets when you need more than one polyatomic ion.])

#misconception[
  #ch("MgOH2") is wrong: it would mean one O and two H. The brackets in #ch("Mg(OH)2") show that there are two whole hydroxide ions.
]

You will use these ions again for acids, bases and salts. See #see("acids-bases/neutralisation-and-salts")[Neutralisation and naming salts].

= Check your understanding

#checkpoint[
  #q(answer: [
    + #ch("Al(OH)3")
    + #ch("Ca(NO3)2")
    + #ch("(NH4)2CO3")
  ])[
    *Write* the formula of each compound.
    + aluminium hydroxide
    + calcium nitrate
    + ammonium carbonate
    #lines(3)
  ]

  #q(answer: [Covalent: inside the sulfate ion, between the S and O atoms (shared pairs). Ionic: the electrostatic attraction between the #ch("Ca^2+") ions and the #ch("SO4^2-") ions.])[
    Calcium sulfate, #ch("CaSO4"), contains both covalent and ionic bonding. *State* where each type of bonding is.
    #lines(4)
  ]

  #q(answer: [
    + Three #ch("NH4+") ions have a total charge of +3, so the phosphate ion must be 3−: #ch("PO4^3-").
    + 5 + 4 × 6 = 29, add 3 for the charge: 32 electrons.
  ])[
    Ammonium phosphate has the formula #ch("(NH4)3PO4").
    + *Deduce* the charge on the phosphate ion and *write* its formula.
    + Phosphorus has 5 outer electrons. *Calculate* the total number of outer electrons in the phosphate ion.
    #lines(5)
  ]
]
