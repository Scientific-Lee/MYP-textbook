// Plan (Grade 8, 2026-27): Properties of giant ionic compounds
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Properties of giant ionic compounds])

#inquiry[Why does salt melt only at 801 °C, and why does it conduct electricity only when it is melted or dissolved?]

#objectives(
  [Describe the structure of a giant ionic lattice],
  [Explain why ionic compounds have high melting points],
  [Explain why ionic compounds conduct electricity only when molten or dissolved],
  [Explain why ionic crystals are brittle],
)

= The giant ionic lattice

In an ionic compound, millions of positive and negative ions are packed in a *regular, repeating pattern* in *all directions*. Every ion is strongly attracted to the oppositely charged ions around it.

#diagram(caption: [Part of the lattice of sodium chloride. The small ions are #ch("Na+") and the large ions are #ch("Cl-").],
  alt: "A grid of balls, 6 across and 4 down. Small blue balls marked plus alternate with larger green balls marked minus, in every row and column.")[
  #ionic-lattice(6, 4)
]

#keydef(term: [giant ionic lattice], definition: [
  A #kw([giant ionic lattice], [a regular arrangement of a huge number of positive and negative ions, repeating in all directions]) is a regular arrangement of a huge number of oppositely charged ions, repeating in all directions. There are no separate molecules.
])

The #ch("Cl-") ions are bigger than the #ch("Na+") ions, because they have an extra shell of electrons (2,8,8 compared with 2,8). For how the ions form, see #see("atoms-bonding/ionic-bonding")[Ionic bonding].

= High melting points

#figure(
  table(columns: (auto, auto, auto, auto, auto), align: center + horizon,
    table.header[*Substance*][sodium chloride][potassium bromide][sodium fluoride][magnesium oxide],
    [*Formula*], ch("NaCl"), ch("KBr"), ch("NaF"), ch("MgO"),
    [*Melting point (°C)*], [801], [734], [993], [2852],
  ),
  caption: [Ionic compounds are all solids at room temperature.])

There are strong electrostatic attractions between the oppositely charged ions, in all directions. A lot of energy is needed to overcome them, so the melting point is high.

#keydef(idea: [The bigger the charges on the ions, the stronger the attraction, and the higher the melting point. #ch("Mg^2+") and #ch("O^2-") have double the charges of #ch("Na+") and #ch("Cl-"), so magnesium oxide melts at a much higher temperature.])

= Conducting electricity

To conduct electricity, a substance must have *charged particles that are free to move*.

#diagram(caption: [In a solid the ions are held in place. When it is molten or dissolved, they can move.],
  alt: "Left, labelled solid: a regular grid of positive and negative ions. Right, labelled molten or dissolved: the same ions spread out at random.")[
  #grid(columns: 2, column-gutter: 2cm, align: center + bottom, row-gutter: 0.4em,
    ionic-lattice(4, 3, sp: 0.8cm), free-ions(),
    [*solid*: ions fixed], [*molten or dissolved*: ions free to move])
]

#figure(
  table(columns: (auto, auto, 1fr), align: (left + horizon, center + horizon, left + horizon),
    table.header[*Sodium chloride*][*Conducts?*][*Why*],
    [solid], [no], [The ions are held in fixed positions in the lattice. They cannot move.],
    [molten (melted)], [yes], [The ions are free to move and carry the charge.],
    [dissolved in water], [yes], [The ions are free to move through the solution and carry the charge.],
  ),
  caption: [When does an ionic compound conduct?])

#misconception[
  "Molten salt conducts because its electrons can move." This is wrong. The charge is carried by moving *ions*. In an ionic compound, the electrons stay with the negative ions.
]

Passing electricity through a molten or dissolved ionic compound splits it up. This is #see("atoms-bonding/electrolysis")[electrolysis].

= Brittle crystals

If you hit an ionic crystal, it shatters. A force pushes one layer of ions along by one ion. Now ions with the *same* charge are next to each other. They repel, and the crystal splits apart.

#diagram(caption: [When a layer of ions shifts, like charges line up and repel.],
  alt: "Left, labelled before: two rows of alternating positive and negative ions, so each ion is above an oppositely charged ion. Right, labelled after a layer shifts: the bottom row has moved along by one ion, so each ion is above an ion with the same charge.")[
  #grid(columns: 3, column-gutter: 0.8cm, align: center + horizon, row-gutter: 0.4em,
    ionic-lattice(5, 2, sp: 0.85cm), text(size: 1.6em)[→], ionic-lattice(5, 2, sp: 0.85cm, shift: (0, 1)),
    [before], [], [after a layer shifts])
]

= Check your understanding

#checkpoint[
  #q(answer: [There are strong electrostatic attractions between the oppositely charged ions in all directions throughout the lattice. A lot of energy is needed to overcome them, so the melting point is high.])[
    Potassium bromide melts at 734 °C. *Explain* why ionic compounds have high melting points.
    #lines(4)
  ]

  #q(answer: [
    + no
    + In the solid, the ions are held in fixed positions in the lattice, so they cannot move and carry the charge.
    + Dissolve it in water, or melt it. The ions are then free to move.
  ])[
    Copper(II) chloride is an ionic compound.
    + *State* whether solid copper(II) chloride conducts electricity.
    + *Explain* your answer.
    + *Suggest* two ways to make copper(II) chloride conduct.
    #lines(5)
  ]

  #q(answer: [
    + A and E.
    + A: high melting point (714 °C); does not conduct as a solid but conducts when molten and when dissolved. So it has ions that are fixed in the solid and free to move in a liquid.
    + B conducts as a solid. Solid ionic compounds cannot conduct, because their ions are fixed, so B must be a metal.
  ])[
    #figure(
      table(columns: (auto, auto, auto, auto, auto), align: center + horizon,
        table.header[*Substance*][*Melting point (°C)*][*Conducts when solid?*][*Conducts when molten?*][*Dissolves in water?*],
        [A], [714], [no], [yes], [yes, and conducts],
        [B], [1085], [yes], [yes], [no],
        [C], [−23], [no], [no], [no],
        [D], [1710], [no], [no], [no],
        [E], [2613], [no], [yes], [no],
      ),
      caption: [Properties of five substances.])
    + *Identify* the substances that are ionic.
    + *Choose* one of them, and give two pieces of evidence from the table.
    + Substance B conducts when it is solid. *Explain* why this shows that B is not ionic.
    #lines(7)
  ]
]
