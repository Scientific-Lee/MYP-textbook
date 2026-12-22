// Plan (Grade 9, 2026-27): Reaction writing practice: word → balanced symbol equations, state symbols, simple ionic equations (builds on G8 balancing)
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Writing equations for reactions])

#inquiry[How can we write a reaction so that it shows exactly what happens to every atom?]

#objectives(
  [Turn a word equation into a balanced symbol equation],
  [Add state symbols to an equation],
  [Write a simple ionic equation by leaving out the spectator ions],
)

= From words to symbols

#keydef(idea: [
  + Write the *word equation*.
  + Write the *formula* of every substance.
  + *Balance* the equation.
  + Add *state symbols*.
])

To write the formula of an ionic compound, balance the charges on its ions. See #see("atoms-bonding/ionic-bonding")[Ionic bonding] and #see("atoms-bonding/polyatomic-ions")[Polyatomic ions]. You also need the formulas of the three common acids: #ch("HCl"), #ch("H2SO4") and #ch("HNO3").

= Balancing equations

Atoms are not made or destroyed in a reaction, so there must be the same number of each atom on both sides.

- Change only the *big numbers in front* of a formula.
- Never change the small numbers inside a formula: that would make a different substance.
- A polyatomic ion that stays the same on both sides, such as #ch("SO4"), can be counted as one unit.

#example(title: [sodium oxide + hydrochloric acid])[
  #table(columns: (auto, 1fr), align: left + horizon, stroke: none, inset: 0.35em,
    [*Word equation*], [sodium oxide + hydrochloric acid → sodium chloride + water],
    [*Formulas*], ch("Na2O + HCl -> NaCl + H2O"),
    [*Balanced*], ch("Na2O + 2HCl -> 2NaCl + H2O"),
  )

  Count the atoms in a table to check:

  #table(columns: (auto, auto, auto), align: center + horizon,
    table.header[*Atom*][*Left*][*Right*],
    [Na], [2], [2],
    [O], [1], [1],
    [H], [2], [2],
    [Cl], [2], [2],
  )
]

= State symbols

#figure(
  table(columns: (auto, auto, 1fr), align: (center + horizon, left + horizon, left + horizon),
    table.header[*Symbol*][*Meaning*][*Examples*],
    [(s)], [solid], [metals, metal oxides, carbonates, precipitates],
    [(l)], [liquid], [water, #ch("H2O(l)")],
    [(g)], [gas], [hydrogen, carbon dioxide, oxygen],
    [(aq)], [aqueous: dissolved in water], [acids, alkalis, soluble salts],
  ),
  caption: [State symbols.])

#example(title: [with state symbols])[
  #centred(ch("CaCO3(s) + 2HCl(aq) -> CaCl2(aq) + H2O(l) + CO2(g)"))
]

Whether a salt is (aq) or (s) depends on whether it dissolves. See #see("acids-bases/insoluble-salts")[Insoluble salts].

= Ionic equations

An ionic equation shows only the particles that really react.

#keydef(idea: [
  + Split every *(aq) ionic substance* into its ions. Leave solids, liquids, gases and covalent molecules as they are.
  + Cross out the #see("acids-bases/neutralisation-and-salts")[spectator ions]: the ions that are the same on both sides.
  + Write what is left.
])

#example(title: [magnesium + hydrochloric acid])[
  #table(columns: (auto, 1fr), align: left + horizon, inset: 0.5em,
    [*Symbol equation*], ch("Mg(s) + 2HCl(aq) -> MgCl2(aq) + H2(g)"),
    [*Split the (aq) ions*], ch("Mg(s) + 2H+(aq) + 2Cl-(aq) -> Mg^2+(aq) + 2Cl-(aq) + H2(g)"),
    [*Spectator ions*], [#ch("Cl-")],
    [*Ionic equation*], ch("Mg(s) + 2H+(aq) -> Mg^2+(aq) + H2(g)"),
  )
]

= Check your understanding

#checkpoint[
  #q(answer: [
    + #ch("2KOH + H2SO4 -> K2SO4 + 2H2O")
    + #ch("ZnCO3 + 2HNO3 -> Zn(NO3)2 + H2O + CO2")
    + #ch("CuO + 2HCl -> CuCl2 + H2O")
  ])[
    *Balance* each equation.
    + #ch("KOH + H2SO4 -> K2SO4 + H2O")
    + #ch("ZnCO3 + HNO3 -> Zn(NO3)2 + H2O + CO2")
    + #ch("CuO + HCl -> CuCl2 + H2O")
    #lines(4)
  ]

  #q(answer: [#ch("Li2O(s) + 2HNO3(aq) -> 2LiNO3(aq) + H2O(l)")])[
    Lithium oxide reacts with nitric acid to make lithium nitrate and water. *Write* a balanced symbol equation, with state symbols. Lithium is in Group 1.
    #lines(3)
  ]

  #q(answer: [
    + aluminium is #ch("Al^3+") and sulfate is #ch("SO4^2-"), so aluminium sulfate is #ch("Al2(SO4)3").
    + #ch("2Al(s) + 3H2SO4(aq) -> Al2(SO4)3(aq) + 3H2(g)")
    + #ch("2Al(s) + 6H+(aq) -> 2Al^3+(aq) + 3H2(g)")
  ])[
    Aluminium reacts with dilute sulfuric acid to make aluminium sulfate solution and hydrogen.
    + *Deduce* the formula of aluminium sulfate.
    + *Write* a balanced symbol equation, with state symbols.
    + *Write* the ionic equation.
    #hint[Balance the sulfate ions first, then the hydrogen, then the aluminium.]
    #lines(6)
  ]
]
