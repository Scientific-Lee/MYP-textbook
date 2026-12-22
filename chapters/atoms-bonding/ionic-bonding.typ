// Plan (Grade 8, 2026-27): Ionic bonding
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Ionic bonding])

#inquiry[What holds the particles in sodium chloride together?]

#objectives(
  [Describe how an ionic bond forms between a metal and a non-metal],
  [Draw dot-and-cross diagrams to show the ions in an ionic compound],
  [Work out the formula and the name of an ionic compound from the charges on its ions],
)

= How an ionic bond forms

An ionic bond forms between a *metal* and a *non-metal*.

+ The metal atom *loses* its outer electron(s) and becomes a *positive ion*.
+ The non-metal atom *gains* those electron(s) and becomes a *negative ion*.
+ Both ions now have a *full outer shell*.
+ The oppositely charged ions *attract* each other strongly.

#keydef(term: [ionic bond], definition: [
  An #kw([ionic bond], [the strong electrostatic attraction between oppositely charged ions]) is the strong #kw([electrostatic attraction], [the force of attraction between opposite charges]) between oppositely charged ions.
])

For why metals lose electrons and non-metals gain them, see #see("atoms-bonding/electron-configurations")[Electronic configurations of atoms and ions].

= Dot-and-cross diagrams

A #kw([dot-and-cross diagram], [a diagram that shows the electrons of one atom as dots and of the other as crosses]) shows where each electron came from. The metal's electrons are crosses (×) and the non-metal's electrons are dots (•). Each ion is drawn in square brackets with its charge.

#diagram(caption: [Sodium gives one electron to chlorine. Both ions have a full outer shell.],
  alt: "Left: a sodium atom, 2,8,1, with its electrons as crosses, and a chlorine atom, 2,8,7, with its electrons as dots. An arrow points right. Right: a sodium ion in brackets with charge 1 plus, 2,8, and a chloride ion in brackets with charge 1 minus, 2,8,8, whose outer shell has seven dots and one cross.")[
  #grid(columns: 5, column-gutter: 0.5cm, align: center + horizon,
    shell-diagram("Na", (e-crosses(2), e-crosses(8), e-crosses(1)), size: 2.7cm),
    shell-diagram("Cl", (e-dots(2), e-dots(8), e-dots(7)), size: 2.7cm),
    text(size: 1.8em)[→],
    ion-brackets(shell-diagram("Na", (e-crosses(2), e-crosses(8)), size: 2.2cm), "+"),
    ion-brackets(shell-diagram("Cl", (e-dots(2), e-dots(8), e-dots(7) + e-crosses(1)), size: 2.7cm), "-"))
]

Magnesium has *two* outer electrons, so it gives two electrons to oxygen.

#diagram(caption: [Magnesium oxide: magnesium gives two electrons to oxygen.],
  alt: "A magnesium ion in brackets with charge 2 plus and shells of 2 and 8 crosses. An oxide ion in brackets with charge 2 minus and shells of 2 dots, then 6 dots and 2 crosses.")[
  #grid(columns: 2, column-gutter: 1.2cm, align: center + horizon,
    ion-brackets(shell-diagram("Mg", (e-crosses(2), e-crosses(8)), size: 2.2cm), "2+"),
    ion-brackets(shell-diagram("O", (e-dots(2), e-dots(6) + e-crosses(2)), size: 2.2cm), "2-"))
]

If you need more than one of an ion, write the number in front of the bracket: magnesium chloride is #ch("Mg^2+") with *2 ×* #ch("Cl-").

= Writing the formula

An ionic compound has no overall charge, so the positive and negative charges must *cancel out*.

#example(title: [calcium chloride])[
  #table(columns: (auto, 1fr), align: left + horizon, stroke: none, inset: 0.35em,
    [*Ions*], [#ch("Ca^2+") and #ch("Cl-")],
    [*Balance the charges*], [one #ch("Ca^2+") is +2, so it needs *two* #ch("Cl-"): (+2) + 2 × (−1) = 0],
    [*Formula*], [#ch("CaCl2") (the small 2 means two chloride ions)],
  )
]

*Naming:* the metal keeps its name, and the non-metal ends in *-ide*: calcium + chlorine → calcium #strong[chloride].

#figure(
  table(columns: (auto, auto, auto, auto, auto), align: center + horizon,
    table.header[*Compound*][*Positive ion*][*Negative ion*][*Ratio*][*Formula*],
    [sodium oxide], ch("Na+"), ch("O^2-"), [2 : 1], ch("Na2O"),
    [aluminium oxide], ch("Al^3+"), ch("O^2-"), [2 : 3], ch("Al2O3"),
    [potassium sulfide], ch("K+"), ch("S^2-"), [2 : 1], ch("K2S"),
    [calcium nitride], ch("Ca^2+"), ch("N^3-"), [3 : 2], ch("Ca3N2"),
  ),
  caption: [Formulas of some ionic compounds.])

To find the charges from the periodic table, see #see("atoms-bonding/formation-of-ions")[Formation of ions]. Compounds with ions such as hydroxide, #ch("OH-"), are covered in #see("atoms-bonding/polyatomic-ions")[Polyatomic ions].

= Check your understanding

#checkpoint[
  #q(answer: [Lithium (2,1) gives its 1 outer electron to fluorine (2,7). The lithium ion, #ch("Li+"), is 2 (crosses); the fluoride ion, #ch("F-"), is 2,8 (seven dots and one cross in the outer shell). Each ion is drawn in brackets with its charge. Formula: #ch("LiF").])[
    *Draw* a dot-and-cross diagram to show the ions in lithium fluoride. Lithium is 2,1 and fluorine is 2,7. *Write* the formula.
    #lines(8)
  ]

  #q(answer: [
    + #ch("Ba^2+") and #ch("I-"): #ch("BaI2")
    + #ch("Ga^3+") and #ch("Cl-"): #ch("GaCl3")
    + #ch("Li+") and #ch("N^3-"): #ch("Li3N")
  ])[
    Use a periodic table to find the charge on each ion. Then *write* the formula of each compound.
    + barium iodide
    + gallium chloride
    + lithium nitride
    #lines(3)
  ]

  #q(answer: [Three sulfate ions have a total charge of 3 × (−2) = −6. Two X ions must make +6, so each X ion is 3+. X is most likely in Group 13 (for example aluminium).])[
    Element X forms a compound with the formula #ch("X2(SO4)3"). The sulfate ion is #ch("SO4^2-"). *Deduce* the charge on the X ion, and *suggest* which group of the periodic table X is in.
    #hint[Find the total negative charge first.]
    #lines(5)
  ]
]
