// Plan (Grade 9, 2026-27): Investigating the calcium content of an eggshell (back titration) - may need 1.5 lessons
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Eggshell back titration])

#inquiry[How can we measure a substance that will not dissolve in water?]

#objectives(
  [Explain what happens to the moles and the concentration when a solution is diluted or an aliquot is taken],
  [Describe how a back titration works],
  [Calculate the percentage of calcium carbonate in an eggshell from back titration results],
  [Evaluate the effect of errors on the result],
)

= Dilution and aliquots

#figure(
  table(columns: (auto, auto, auto, auto), align: (left + horizon, center + horizon, center + horizon, center + horizon),
    table.header[][*Moles, $n$*][*Volume, $V$*][*Concentration, $c$*],
    [*Dilution*: add water], [stay the same], [bigger], [smaller],
    [*Aliquot*: take an exact sample], [a fraction of the total], [a fraction of the total], [stays the same],
  ),
  caption: [What changes when we add water or take a sample.])

#keydef(term: [aliquot], definition: [
  An #kw([aliquot], [an exact volume of a solution taken with a pipette]) is an exact volume of a solution taken with a pipette. It is the same solution, so it has the same concentration, but only a fraction of the moles:
  $ n_"aliquot" = n_"flask" times V_"aliquot" / V_"flask" $
])

#example(title: [moles in an aliquot])[
  A 250 cm³ flask contains 0.0400 mol of sodium chloride. A 25.0 cm³ aliquot is taken.
  $ n_"aliquot" = 0.0400 times 25.0 / 250 = 0.00400 "mol" $
  The concentration is the same in both: $0.0400 / 0.250 = 0.160 med "mol/dm"^3$.
]

= The idea of a back titration

Eggshell is mostly calcium carbonate, #ch("CaCO3"). It does not dissolve in water, so we cannot titrate it directly. Instead:

#figure(
  table(columns: (auto, 1fr), align: left + horizon,
    table.header[*Step*][*What happens*],
    [1], [React the eggshell with a *known* amount of hydrochloric acid, in *excess*. \ #ch("CaCO3(s) + 2HCl(aq) -> CaCl2(aq) + H2O(l) + CO2(g)")],
    [2], [Titrate the acid that is *left over* with sodium hydroxide. \ #ch("HCl(aq) + NaOH(aq) -> NaCl(aq) + H2O(l)")],
    [3], [Acid that reacted with the eggshell = acid at the start − acid left over],
  ),
  caption: [A back titration.])

The acid must be in excess, so that *all* the calcium carbonate reacts and some acid is left over to titrate.

= Method

#figure(
  table(columns: (auto, 1fr), align: (center + horizon, left + horizon),
    table.header[][*Step*],
    [1], [Crush a dry eggshell to a fine powder. Weigh *0.4–0.5 g* of it into a beaker.],
    [2], [Use a pipette to add exactly *20.0 cm³ of 1.00 mol/dm³ HCl*. Add it slowly: it #kw([effervesces], [fizzes: bubbles of gas are produced]).],
    [3], [Swirl until there are no more bubbles (5–10 minutes).],
    [4], [Pour everything into a *200 cm³ volumetric flask*. Rinse the beaker and funnel with distilled water into the flask.],
    [5], [Make up to the line with distilled water. Stopper the flask and turn it upside down about 10 times.],
    [6], [Pipette a *20.0 cm³ aliquot* into a conical flask. Add methyl orange.],
    [7], [Titrate with *0.100 mol/dm³ NaOH* until the first lasting orange colour. Repeat to get concordant titres (see #see("acids-bases/titration")[Titration]).],
  ),
  caption: [Finding the calcium carbonate in an eggshell.])

#safety[Wear goggles. Hydrochloric acid and sodium hydroxide irritate the eyes and skin.]

Methyl orange is used, not phenolphthalein. Some #ch("CO2") dissolves to make a weak acid; methyl orange changes colour at about pH 4, before the NaOH reacts with that weak acid.

= Calculating the result

#example(title: [back titration])[
  Mass of eggshell 0.45 g. Mean titre 11.60 cm³ of 0.100 mol/dm³ NaOH. #ch("M_r") of #ch("CaCO3") = 100.1.

  #table(columns: (auto, 1fr), align: left + horizon, inset: 0.5em,
    [*1.* HCl left in the aliquot], [$n("NaOH") = 0.100 times 0.01160 = 0.001160 "mol"$. Ratio 1 : 1, so $n("HCl") = 0.001160 "mol"$],
    [*2.* HCl left in the flask], [$0.001160 times 200 / 20.0 = 0.01160 "mol"$],
    [*3.* HCl that reacted], [start: $1.00 times 0.0200 = 0.0200 "mol"$. Reacted: $0.0200 - 0.01160 = 0.00840 "mol"$],
    [*4.* #ch("CaCO3")], [ratio 1 : 2, so $n = 0.00840 / 2 = 0.00420 "mol"$. Mass $= 0.00420 times 100.1 = 0.420 "g"$],
    [*5.* Percentage], [$0.420 / 0.45 times 100 = 93.4 %$],
  )
]

= Evaluating the result

#figure(
  table(columns: (1fr, auto, auto, 1.2fr), align: (left + horizon, center + horizon, center + horizon, left + horizon),
    table.header[*Mistake*][*Titre*][*% #ch("CaCO3")*][*Why*],
    [The burette was rinsed with water, but not with NaOH.], [bigger], [lower], [The NaOH is diluted, so more is needed. More acid seems left over, so less seems to have reacted.],
    [Some acid sprayed out of the beaker while it effervesced.], [smaller], [higher], [Less acid is left over, so more seems to have reacted.],
    [The eggshell was still damp when it was weighed.], [same], [lower], [The same #ch("CaCO3") reacts, but the mass includes water, so the percentage is too low.],
  ),
  caption: [How some mistakes change the result.])

= Check your understanding

#checkpoint[
  #q(answer: [So that all the calcium carbonate reacts, and some acid is left over to titrate. If the acid ran out, some calcium carbonate would not react and we could not measure it.])[
    *Explain* why the hydrochloric acid must be in excess.
    #lines(3)
  ]

  #q(answer: [
    + $1.00 times 0.0200 = 0.0200 "mol"$
    + $0.0200 / 2 = 0.0100 "mol"$ of #ch("CaCO3"), so $0.0100 times 100.1 = 1.00 "g"$
    + 0.4–0.5 g is much less than 1.00 g, so the acid is in excess and plenty is left over to titrate.
  ])[
    + *Calculate* the amount of HCl in 20.0 cm³ of 1.00 mol/dm³ acid.
    + *Calculate* the largest mass of #ch("CaCO3") that this acid could react with.
    + *Explain* why the method uses only 0.4–0.5 g of eggshell.
    #lines(5)
  ]

  #q(answer: [
    + $n("NaOH") = 0.100 times 0.00940 = 0.000940 "mol"$, so 0.000940 mol of HCl in the aliquot. In the flask: $0.000940 times 250 / 25.0 = 0.00940 "mol"$.
    + start: $1.00 times 0.0250 = 0.0250 "mol"$. Reacted: $0.0250 - 0.00940 = 0.0156 "mol"$.
    + $n("CaCO"_3) = 0.0156 / 2 = 0.00780 "mol"$; mass $= 0.00780 times 100 = 0.780 "g"$; $0.780 / 1.00 times 100 = 78.0 %$.
  ])[
    An antacid tablet (1.00 g) contains calcium carbonate. It was added to 25.0 cm³ of 1.00 mol/dm³ HCl (an excess). When the effervescence stopped, the mixture was made up to 250 cm³. A 25.0 cm³ aliquot was titrated with 0.100 mol/dm³ NaOH. The mean titre was 9.40 cm³. #ch("M_r") of #ch("CaCO3") = 100.
    + *Calculate* the moles of HCl left over in the aliquot, then in the whole flask.
    + *Calculate* the moles of HCl that reacted with the tablet.
    + *Calculate* the percentage by mass of calcium carbonate in the tablet.
    #lines(8)
  ]
]
