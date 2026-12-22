// Plan (Grade 9, 2026-27): Neutralisation and naming salts: acid + metal oxide/hydroxide, ionic equation H+ + OH- → H2O, chloride/sulfate/nitrate (antacid context, naming card sort)
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Neutralisation and naming salts])

#inquiry[What happens to the acid's #ch("H+") ions when an acid reacts with a base?]

#objectives(
  [Describe neutralisation as the reaction of an acid with a base to form a salt and water],
  [Name the salt made from any acid and base],
  [Write the ionic equation for neutralisation and identify spectator ions],
)

= Neutralisation

A base *accepts* #ch("H+") ions from an acid (see #see("acids-bases/what-is-an-acid")[What is an acid? What is a base?]). This reaction is called neutralisation.

#keydef(term: [neutralisation], definition: [
  #kw([Neutralisation], [the reaction of an acid with a base to form a salt and water]) is the reaction of an acid with a base to form a salt and water.
  #centred[acid + base → salt + water]
], idea: [The acid's #ch("H+") is *replaced* by a metal ion to make a #kw([salt], [an ionic compound formed when the H+ of an acid is replaced by a metal ion (or ammonium ion)]).])

In a *perfect* neutralisation, the acid and the base are both used up, so the solution at the end is neutral: pH 7.

*Antacids.* Your stomach makes hydrochloric acid. Too much of it causes indigestion. Antacid tablets contain bases, such as magnesium hydroxide or calcium carbonate, which neutralise the extra acid.

= Naming salts

#keydef(idea: [*salt name* = *metal* (from the base) + *anion* (from the acid)])

#figure(
  table(columns: (auto, auto, auto, auto), align: (left + horizon, center + horizon, left + horizon, left + horizon),
    table.header[*Acid*][*Anion*][*Salt ends in*][*Example*],
    [hydrochloric acid, #ch("HCl")], ch("Cl-"), [*chloride*], [sodium chloride, #ch("NaCl")],
    [sulfuric acid, #ch("H2SO4")], ch("SO4^2-"), [*sulfate*], [copper(II) sulfate, #ch("CuSO4")],
    [nitric acid, #ch("HNO3")], ch("NO3-"), [*nitrate*], [potassium nitrate, #ch("KNO3")],
  ),
  caption: [The acid gives the second part of the salt's name.])

#example(title: [naming a salt])[
  Magnesium hydroxide reacts with nitric acid.

  #table(columns: (auto, auto, auto, auto, auto), align: center + horizon, stroke: none, inset: 0.35em,
    [metal (from the base)], [], [anion (from the acid)], [], [salt],
    [*magnesium*], [+], [*nitrate*], [=], [*magnesium nitrate*],
  )
]

To write the formula of a salt, balance the charges on its ions. See the aside "Working out the formula of an ionic compound" in #see("acids-bases/what-is-an-acid")[What is an acid? What is a base?], and #see("atoms-bonding/polyatomic-ions")[Polyatomic ions].

= Bases that make water

#figure(
  table(columns: (auto, 1fr), align: left + horizon,
    table.header[*Type of base*][*General word equation*],
    [metal hydroxide], [acid + metal hydroxide → salt + water],
    [metal oxide], [acid + metal oxide → salt + water],
    [metal carbonate], [acid + metal carbonate → salt + water + carbon dioxide],
  ),
  caption: [Three types of base. All three are neutralisation reactions.])

Acids also react with some metals, but a metal is not a base. See #see("acids-bases/acids-with-metals-and-carbonates")[Acids with metals and carbonates].

= Where does the water come from?

In each neutralisation, a particle in the base accepts #ch("H+") from the acid, and water forms.

#figure(
  table(columns: (auto, auto, 1fr), align: (left + horizon, left + horizon, left + horizon),
    table.header[*Type of base*][*Particle that accepts #ch("H+")*][*Ionic equation*],
    [metal hydroxide], [hydroxide ion, #ch("OH-")], ch("H+ #to + OH- #to -> H2O"),
    [metal oxide], [oxide ion, #ch("O^2-")], ch("2H+ #to + O^2- #to -> H2O"),
    [metal carbonate], [carbonate ion, #ch("CO3^2-")], ch("2H+ #to + CO3^2- #to -> H2O #to + CO2"),
  ),
  caption: [An oxide ion has a 2− charge, so it accepts two #ch("H+") ions. A hydroxide ion has a 1− charge, so it accepts one.])

= Spectator ions

In solution, acids, alkalis and salts are split up into ions. Some ions are there at the start *and* at the end, unchanged. They do not take part in the reaction.

#keydef(term: [spectator ion], definition: [
  A #kw([spectator ion], [an ion that is present in a reaction but does not change]) is an ion that is in the solution at the start and at the end, unchanged. Leaving them out gives the #kw([ionic equation], [an equation that shows only the particles that really react]): only the particles that really react.
])

#example(title: [sodium hydroxide + hydrochloric acid])[
  #table(columns: (auto, 1fr), align: left + horizon, inset: 0.5em,
    [*All the ions*], ch("Na+ + OH- + H+ + Cl- -> Na+ + Cl- + H2O"),
    [*Spectator ions*], [#ch("Na+") and #ch("Cl-"): the same on both sides],
    [*Ionic equation*], ch("H+ + OH- -> H2O"),
  )
]

#keydef(idea: [Every acid + alkali neutralisation has the same ionic equation: #ch("H+(aq) + OH-(aq) -> H2O(l)").])

= Insoluble bases

A metal oxide, such as magnesium oxide, is a *solid*. Its ions are held in a #see("atoms-bonding/giant-ionic-compounds")[giant ionic lattice], so they are not free in the solution. In the ionic equation, keep the whole formula of the solid, with (s).

#example(title: [magnesium oxide + hydrochloric acid])[
  #table(columns: (auto, 1fr), align: left + horizon, inset: 0.5em,
    [*All the particles*], ch("MgO(s) + 2H+(aq) + 2Cl-(aq) -> Mg^2+(aq) + 2Cl-(aq) + H2O(l)"),
    [*Spectator ions*], [#ch("Cl-") only],
    [*Ionic equation*], ch("MgO(s) + 2H+(aq) -> Mg^2+(aq) + H2O(l)"),
  )
]

#ch("Mg^2+") is *not* a spectator ion. It starts in the solid and ends in the solution, so it has changed.

#figure(
  table(columns: (auto, auto), align: (left + horizon, left + horizon),
    table.header[*Base*][*Ionic equation*],
    [alkali], ch("H+(aq) #to + OH-(aq) #to -> H2O(l)"),
    [metal oxide], ch("MgO(s) #to + 2H+(aq) #to -> Mg^2+(aq) #to + H2O(l)"),
    [insoluble hydroxide], ch("Mg(OH)2(s) #to + 2H+(aq) #to -> Mg^2+(aq) #to + 2H2O(l)"),
    [insoluble carbonate], ch("CaCO3(s) #to + 2H+(aq) #to -> Ca^2+(aq) #to + H2O(l) #to + CO2(g)"),
  ),
  caption: [Only an alkali gives #ch("H+ + OH- -> H2O"). A solid base stays whole in the ionic equation.])

= Check your understanding

#checkpoint[
  #q(answer: [
    + potassium sulfate
    + zinc chloride
    + copper(II) nitrate
    + calcium chloride
  ])[
    *Name* the salt made by each pair.
    + potassium hydroxide + sulfuric acid
    + zinc oxide + hydrochloric acid
    + copper(II) oxide + nitric acid
    + calcium carbonate + hydrochloric acid
    #lines(4)
  ]

  #q(answer: [
    + #ch("K+") and #ch("NO3-")
    + #ch("H+ + OH- -> H2O")
  ])[
    Potassium hydroxide reacts with nitric acid:
    #centred(ch("K+ + OH- + H+ + NO3- -> K+ + NO3- + H2O"))
    + *Identify* the spectator ions.
    + *Write* the ionic equation.
    #lines(3)
  ]

  #q(answer: [
    + #ch("CuO(s) + 2H+(aq) -> Cu^2+(aq) + H2O(l)")
    + #ch("SO4^2-")
    + At the start, the copper is in a solid, copper(II) oxide, not in the solution as #ch("Cu^2+") ions. The #ch("Cu^2+") ions are made in the reaction, so they are not spectators.
  ])[
    Solid copper(II) oxide reacts with sulfuric acid:
    #centred(ch("CuO(s) + 2H+(aq) + SO4^2-(aq) -> Cu^2+(aq) + SO4^2-(aq) + H2O(l)"))
    + *Write* the ionic equation.
    + *Identify* the spectator ion.
    + *Explain* why #ch("Cu^2+") is *not* a spectator ion, even though it is there at the end.
    #lines(6)
  ]
]
