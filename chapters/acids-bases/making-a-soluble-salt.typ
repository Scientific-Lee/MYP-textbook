// Plan (Grade 9, 2026-27): Making a soluble salt: excess insoluble base method, filter, crystallise (making copper sulphate, microscale RSC water bath method)
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Making a soluble salt])

#inquiry[How can we make a pure, dry salt from a base that does not dissolve?]

#objectives(
  [Explain why an insoluble base reacts with an acid, rather than dissolving],
  [Describe how to make a pure, dry sample of a soluble salt from an insoluble base],
  [Explain why the base is added in excess],
)

= React, not dissolve

Copper(II) oxide is a black solid. It is *insoluble*: it does not dissolve in water, and it does not dissolve in acid either. Instead, it *reacts* with the acid.

#figure(
  table(columns: (auto, 1fr), align: left + horizon,
    table.header[*Equation*][*Copper(II) oxide + sulfuric acid*],
    [word], [copper(II) oxide + sulfuric acid → copper(II) sulfate + water],
    [symbol], ch("CuO(s) + H2SO4(aq) -> CuSO4(aq) + H2O(l)"),
  ),
  caption: [Making copper(II) sulfate.])

The product, copper(II) sulfate, is *soluble*, so the solution turns *blue*. The black solid "disappears" because it is used up in the reaction, not because it dissolves.

#keydef(term: [soluble and insoluble], definition: [
  A #kw([soluble], [able to dissolve in water]) substance dissolves in water. An #kw([insoluble], [not able to dissolve in water]) substance does not.
])

= The method

#figure(
  table(columns: (auto, 1fr, auto), align: (center + horizon, left + horizon, left + horizon),
    table.header[][*Step*][*Why?*],
    [1], [Measure 5 cm³ of dilute sulfuric acid into a test tube.], [to know how much acid you have],
    [2], [Stand the test tube in a hot water bath for 3 minutes.], [to make it react faster],
    [3], [Add a small spatula of copper(II) oxide. Stir until the black solid disappears.], [the copper(II) oxide reacts],
    [4], [Keep adding copper(II) oxide until some black solid is left over.], [to use up all the acid],
    [5], [*Filter* the warm mixture.], [to remove the extra copper(II) oxide],
    [6], [Pour the blue filtrate into an evaporating basin. Warm it over a beaker of hot water for 10 minutes.], [to evaporate some of the water],
    [7], [Leave it in a warm place for a few days to *crystallise*.], [slow evaporation makes bigger crystals],
  ),
  caption: [Making copper(II) sulfate crystals.])

#safety[Wear goggles. Sulfuric acid and copper(II) sulfate irritate the eyes and skin. Copper compounds are harmful: do not pour them down the sink. Use hot water baths, not a flame.]

#figure(
  table(columns: (auto, 1fr), align: left + horizon,
    table.header[*Word*][*Meaning*],
    [#kw([excess], [more than is needed to react with all of the other reactant])], [more than is needed to react with all of the other reactant],
    [#kw([residue], [the solid left in the filter paper])], [the solid left in the filter paper (here, the extra copper(II) oxide)],
    [#kw([filtrate], [the liquid that passes through the filter paper])], [the liquid that passes through the filter paper (here, copper(II) sulfate solution)],
    [#kw([crystallisation], [making crystals form by evaporating some of the water from a solution and letting it cool])], [making crystals form by evaporating some of the water and leaving the solution to cool],
  ),
  caption: [Key words for making a salt.])

= Why add the base in excess?

#keydef(idea: [Adding the base *in excess* makes sure that *all the acid is used up*. The extra base is insoluble, so it is easy to *filter* off. Only the salt and water are left in the filtrate, so the salt is *pure*.])

You can make many soluble salts this way. The base can be any insoluble metal oxide, hydroxide or carbonate. A metal also works, if it is reactive enough (see #see("acids-bases/acids-with-metals-and-carbonates")[Acids with metals and carbonates]).

This method does *not* work with an alkali, such as sodium hydroxide: the extra alkali dissolves, so it cannot be filtered off. For alkalis, see #see("acids-bases/titration")[Titration]. For salts that do not dissolve, see #see("acids-bases/insoluble-salts")[Insoluble salts].

= Check your understanding

#checkpoint[
  #q(answer: [The copper(II) oxide did not dissolve, because it is insoluble. It reacted with the acid to make copper(II) sulfate. Copper(II) sulfate is soluble, so it dissolved and the solution turned blue.])[
    A student says: "The copper(II) oxide dissolved in the acid." *Explain* why this is wrong. Use the words *react*, *insoluble* and *soluble*.
    #lines(4)
  ]

  #q(answer: [
    + Some black solid was left over and did not disappear, even after stirring.
    + to remove the extra copper(II) oxide, so that only copper(II) sulfate solution is left
  ])[
    + *State* how you know when the copper(II) oxide is in excess.
    + *Explain* why the mixture is filtered.
    #lines(4)
  ]

  #q(answer: [
    + $n = c times V = 1.0 times 0.005 = 0.0050 "mol"$
    + 1 mol of CuO reacts with 1 mol of #ch("H2SO4"), so 0.0050 mol of CuO reacts. mass = 0.0050 × 80 = 0.40 g.
    + 0.6 g is more than the 0.40 g that can react, so the copper(II) oxide is in excess: about 0.2 g of black solid is left over at the end of step 4.
  ])[
    The acid was 5 cm³ of 1.0 mol/dm³ sulfuric acid.
    + *Calculate* the amount of sulfuric acid in moles.
    + 1 mol of copper(II) oxide reacts with 1 mol of sulfuric acid. 1 mol of copper(II) oxide has a mass of 80 g. *Calculate* the mass of copper(II) oxide that reacts.
    + You are given 0.6 g of copper(II) oxide. *Predict* what you will see at the end of step 4.
    #hint[Change 5 cm³ into dm³ first. See #see("acids-bases/ph-and-concentration")[pH and concentration].]
    #lines(6)
  ]
]
