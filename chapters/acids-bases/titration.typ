// Plan (Grade 9, 2026-27): Titration revisited: recap of G8 technique and concordant results, titration method to make a pure Na/K salt + calculations warm-up
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Titration])

#inquiry[How can we find the exact concentration of an acid or an alkali, and make a pure salt from an alkali?]

#objectives(
  [Describe how to carry out a titration and choose an indicator],
  [Identify concordant titres and calculate a mean titre],
  [Describe how to make a pure, dry salt from an acid and an alkali],
  [Calculate an unknown concentration from titration results],
)

= Titration

In a #kw([titration], [adding one solution from a burette to another until they have exactly reacted]), we add an acid from a *burette* to an alkali in a *conical flask* (or the other way round), until the two have *exactly* reacted.

#diagram(caption: [Titration apparatus.],
  alt: "A burette held in a clamp on a stand, with a tap at the bottom. Below it is a conical flask containing pink solution, standing on a white tile. Labels: burette (acid), tap, conical flask, alkali plus indicator, white tile.")[
  #titration-setup()
]

#keydef(term: [end point and titre], definition: [
  The #kw([end point], [the point in a titration when the indicator changes colour, because the acid and alkali have exactly reacted]) is the moment the indicator changes colour: there is exactly enough acid to neutralise the alkali. The volume added from the burette is the #kw([titre], [the volume of solution added from the burette to reach the end point]).
])

#figure(
  table(columns: (auto, auto, auto, auto), align: (left + horizon, center + horizon, center + horizon, center + horizon),
    table.header[*Indicator*][*In alkali*][*In acid*][*At the end point*],
    [phenolphthalein], [pink], [colourless], [the pink just disappears],
    [methyl orange], [yellow], [red], [orange],
  ),
  caption: [Indicators for titrations. Universal indicator is not used: it changes colour gradually, so there is no sharp end point.])

#figure(
  table(columns: (auto, 1fr, auto), align: (center + horizon, left + horizon, left + horizon),
    table.header[][*Step*][*Why?*],
    [1], [Use a pipette to put exactly 25.0 cm³ of alkali into a conical flask. Add a few drops of indicator.], [an exact, known volume],
    [2], [Fill the burette with acid. Read the volume at the *bottom of the meniscus*.], [the initial reading],
    [3], [Add the acid, swirling the flask, until the indicator changes colour.], [swirling mixes the solutions],
    [4], [Near the end point, add the acid *drop by drop*.], [so you do not overshoot],
    [5], [Read the burette again. Titre = final reading − initial reading.], [],
    [6], [Repeat until you have *concordant* titres.], [to check the results are reliable],
  ),
  caption: [How to do a titration. A white tile under the flask makes the colour change easier to see.])

= Concordant results

- The first, quick run is the *rough titre*. It tells you roughly where the end point is. It is *not* used in the mean.
- #kw([Concordant], [titres within 0.10 cm³ of each other]) titres are within *0.10 cm³* of each other.
- The *mean titre* is the average of the concordant titres only.

#example(title: [finding the mean titre])[
  #table(columns: (auto, auto, auto, auto, auto), align: center + horizon,
    table.header[][*Rough*][*Run 1*][*Run 2*][*Run 3*],
    [*Final reading (cm³)*], [22.50], [44.20], [21.90], [43.75],
    [*Initial reading (cm³)*], [0.00], [22.50], [0.00], [21.90],
    [*Titre (cm³)*], [22.50], [21.70], [21.90], [21.85],
  )
  Run 2 and run 3 are within 0.10 cm³, so they are concordant. Run 1 is not.
  $ "mean titre" = (21.90 + 21.85) / 2 = 21.88 med "cm"^3 $
]

= Making a pure salt from an alkali

Sodium, potassium and ammonium salts are made from an alkali. The extra alkali would dissolve, so you cannot add it in excess and filter (see #see("acids-bases/making-a-soluble-salt")[Making a soluble salt]). Instead, you use exactly the right amounts.

+ Do a titration with an indicator to find the volume of acid that exactly neutralises 25.0 cm³ of alkali.
+ Repeat it with the *same volumes*, but *without the indicator*, so that the salt is pure.
+ Evaporate some of the water and leave the solution to crystallise.

= Titration calculations

#keydef(idea: [
  + Write the *balanced equation*. Under each substance, make rows for $V$ (dm³), $c$ (mol/dm³) and $n$ (mol).
  + Change every volume to dm³.
  + Find $n$ for the substance you know both $V$ and $c$ for: $n = c times V$.
  + Use the *ratio* from the equation to find $n$ for the other substance.
  + Find what is missing: $c = n / V$.
])

#example(title: [a 1 : 1 reaction])[
  25.0 cm³ of sodium hydroxide was titrated with 0.150 mol/dm³ nitric acid. The mean titre was 20.80 cm³. Calculate the concentration of the sodium hydroxide.

  #table(columns: (auto, 1fr, 1fr), align: (left + horizon, center + horizon, center + horizon),
    table.header[][#ch("HNO3")][#ch("NaOH")],
    [$V$ (dm³)], [0.02080], [0.0250],
    [$c$ (mol/dm³)], [0.150], [*0.125*],
    [$n$ (mol)], [0.150 × 0.02080 = 0.00312], [0.00312 (ratio 1 : 1)],
  )
  #ch("NaOH + HNO3 -> NaNO3 + H2O"). $c("NaOH") = 0.00312 / 0.0250 = 0.125 med "mol/dm"^3$
]

#example(title: [a 2 : 1 reaction])[
  20.0 cm³ of sulfuric acid was titrated with 0.150 mol/dm³ sodium hydroxide. The mean titre was 18.60 cm³. Calculate the concentration of the sulfuric acid.

  #table(columns: (auto, 1fr, 1fr), align: (left + horizon, center + horizon, center + horizon),
    table.header[][#ch("NaOH")][#ch("H2SO4")],
    [$V$ (dm³)], [0.01860], [0.0200],
    [$c$ (mol/dm³)], [0.150], [*0.0698*],
    [$n$ (mol)], [0.150 × 0.01860 = 0.00279], [$0.00279 / 2 = 0.001395$],
  )
  #ch("2NaOH + H2SO4 -> Na2SO4 + 2H2O"): 2 mol of NaOH react with 1 mol of #ch("H2SO4"). $c("H"_2"SO"_4) = 0.001395 / 0.0200 = 0.0698 med "mol/dm"^3$
]

= Check your understanding

#checkpoint[
  #q(answer: [
    + 21.40 and 21.30 (within 0.10 cm³). 21.75 is not concordant, and 22.00 is the rough titre.
    + $(21.40 + 21.30) / 2 = 21.35 med "cm"^3$
  ])[
    A student recorded these titres: rough 22.00 cm³, then 21.40, 21.75 and 21.30 cm³.
    + *Identify* the concordant titres.
    + *Calculate* the mean titre.
    #lines(3)
  ]

  #q(answer: [#ch("LiOH + HCl -> LiCl + H2O"). $n("HCl") = 0.200 times 0.01750 = 0.00350 "mol"$. Ratio 1 : 1, so $n("LiOH") = 0.00350 "mol"$. $c = 0.00350 / 0.0250 = 0.140 med "mol/dm"^3$])[
    25.0 cm³ of lithium hydroxide was titrated with 0.200 mol/dm³ hydrochloric acid. The mean titre was 17.50 cm³. *Calculate* the concentration of the lithium hydroxide.
    #lines(5)
  ]

  #q(answer: [#ch("Ca(OH)2 + 2HCl -> CaCl2 + 2H2O"). $n("HCl") = 0.0500 times 0.01920 = 0.000960 "mol"$. One #ch("Ca(OH)2") reacts with two HCl, so $n("Ca(OH)"_2) = 0.000960 / 2 = 0.000480 "mol"$. $c = 0.000480 / 0.0250 = 0.0192 med "mol/dm"^3$])[
    Limewater is calcium hydroxide solution, #ch("Ca(OH)2"). 25.0 cm³ of limewater was titrated with 0.0500 mol/dm³ hydrochloric acid. The mean titre was 19.20 cm³. *Calculate* the concentration of the limewater.
    #hint[One #ch("Ca(OH)2") has two #ch("OH-") ions. How many HCl does it need?]
    #lines(6)
  ]
]
