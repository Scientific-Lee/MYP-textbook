// Plan (Grade 9, 2026-27): Reactions of acids with metals and carbonates + gas tests for H2 (squeaky pop) and CO2 (limewater) (small-scale reaction circus)
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Acids with metals and carbonates])

#inquiry[Which gas is made when an acid reacts, and is every acid reaction a neutralisation?]

#objectives(
  [Write equations for the reactions of acids with metals and with carbonates],
  [Describe the tests for hydrogen, carbon dioxide and oxygen],
  [Explain why acid + carbonate is a neutralisation but acid + metal is not],
)

= Acid + metal

#keydef(idea: [acid + metal → salt + hydrogen])

#figure(
  table(columns: (auto, 1fr), align: left + horizon,
    table.header[*Equation*][*Example: magnesium + hydrochloric acid*],
    [word], [magnesium + hydrochloric acid → magnesium chloride + hydrogen],
    [symbol], ch("Mg(s) + 2HCl(aq) -> MgCl2(aq) + H2(g)"),
  ),
  caption: [An acid reacting with a metal.])

You will see #kw([effervescence], [fizzing: bubbles of gas are produced]), the metal *disappearing*, and the tube getting *warm*.

Not every metal reacts. Copper is not reactive enough: nothing happens when copper is put in hydrochloric acid.

= Acid + metal carbonate

#keydef(idea: [acid + metal carbonate → salt + water + carbon dioxide])

#figure(
  table(columns: (auto, 1fr), align: left + horizon,
    table.header[*Equation*][*Example: sodium carbonate + hydrochloric acid*],
    [word], [sodium carbonate + hydrochloric acid → sodium chloride + water + carbon dioxide],
    [symbol], ch("Na2CO3(s) + 2HCl(aq) -> 2NaCl(aq) + H2O(l) + CO2(g)"),
  ),
  caption: [An acid reacting with a carbonate.])

Both reactions effervesce, so you cannot tell from the effervescence which gas is made. You need to test the gas.

= Testing the gases

#figure(
  table(columns: (auto, auto, 1fr), align: (left + horizon, left + horizon, left + horizon),
    table.header[*Gas*][*Test*][*Result*],
    [hydrogen], [hold a *lit* splint at the mouth of the tube], [burns with a *squeaky pop*],
    [carbon dioxide], [bubble the gas through *limewater*], [limewater turns *cloudy* (milky)],
    [oxygen], [put a *glowing* splint in the gas], [the splint *relights*],
  ),
  caption: [Tests for gases.])

#misconception[
  "The lit splint went out, so the gas is carbon dioxide." This is not a good conclusion. Many gases, such as nitrogen, put out a lit splint. The test that is *specific* to carbon dioxide is limewater.
]

#practical(title: [a reaction circus])[
  At each station, add a small piece of metal or a small spatula of carbonate to 3 cm³ of dilute acid in a test tube. Record what you see and feel, then test the gas.
]

#safety[Wear goggles. Add only a small amount of solid: the mixture can froth up out of the tube. Never put your thumb over a tube that is effervescing.]

= Neutralisation or not?

In a neutralisation, a *base accepts #ch("H+")* from the acid (see #see("acids-bases/neutralisation-and-salts")[Neutralisation and naming salts]).

#figure(
  table(columns: (1fr, 1fr), align: left + top,
    table.header[*Acid + carbonate*][*Acid + metal*],
    ch("CO3^2- + 2H+ -> H2O + CO2"), ch("Mg + 2H+ -> Mg^2+ + H2"),
    [The carbonate ion is a base: it accepts two #ch("H+") ions. So this *is* a neutralisation.],
    [A metal is *not* a base. Magnesium atoms *lose electrons* and become #ch("Mg^2+") ions. The #ch("H+") ions *gain* those electrons and become hydrogen gas. This is *not* a neutralisation.],
  ),
  caption: [The ionic equations show what really happens.])

#ext Acid + metal is a #kw([redox reaction], [a reaction in which electrons move from one particle to another]): electrons move from one particle to another. *OIL RIG*: #strong[O]xidation #strong[I]s #strong[L]oss of electrons; #strong[R]eduction #strong[I]s #strong[G]ain of electrons.

#table(columns: (auto, auto), align: left + horizon,
  table.header[*Half-equation*][*Type*],
  ch("Mg -> Mg^2+ + 2e-"), [oxidation (loss of electrons)],
  ch("2H+ + 2e- -> H2"), [reduction (gain of electrons)],
)

= Check your understanding

#checkpoint[
  #q(answer: [
    + zinc + sulfuric acid → zinc sulfate + hydrogen
    + calcium carbonate + nitric acid → calcium nitrate + water + carbon dioxide
    + iron + hydrochloric acid → iron chloride + hydrogen
  ])[
    *Complete* the word equations.
    + zinc + sulfuric acid →
    + calcium carbonate + nitric acid →
    + iron + hydrochloric acid →
    #lines(4)
  ]

  #q(answer: [Both reactions make a gas. Test the gas from each tube with a lit splint: hydrogen (from the metal) burns with a squeaky pop. Bubble the other gas through limewater: carbon dioxide (from the carbonate) turns it cloudy.])[
    Two test tubes of acid both effervesce. One contains a metal and one contains a carbonate. *Describe* how you could find out which is which.
    #lines(4)
  ]

  #q(answer: [
    + $n = 0.12 / 24 = 0.0050 "mol"$
    + #ch("Mg + 2HCl -> MgCl2 + H2"): 1 mol of Mg gives 1 mol of #ch("H2"), so 0.0050 mol.
    + Each Mg atom loses 2 electrons (#ch("Mg -> Mg^2+ + 2e-")), so 2 × 0.0050 = 0.010 mol of electrons.
  ])[
    0.12 g of magnesium reacts with excess hydrochloric acid. The relative atomic mass of Mg is 24.
    + *Calculate* the amount of magnesium in moles.
    + *Calculate* the amount of hydrogen gas made. Use the balanced equation.
    + *Calculate* the amount of electrons lost by the magnesium.
    #lines(6)
  ]
]
