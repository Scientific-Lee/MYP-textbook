// Plan (Grade 9, 2026-27): pH and concentration: recap of concentration from G8, pH as a log scale (serial dilution of 0.1 mol/dm3 HCl, measured with UI/pH meter)
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [pH and concentration])

#inquiry[What does the pH number tell us about an acid?]

#objectives(
  [Calculate the concentration of a solution in mol/dm³],
  [Describe the pH scale and how pH is measured],
  [Explain that each tenfold dilution of a strong acid raises its pH by 1],
  [Calculate pH from the concentration of #ch("H+") ions, and the reverse],
)

= Concentration

#keydef(term: [concentration], definition: [
  #kw([Concentration], [how much substance is dissolved in each dm³ of solution]) is how much substance is dissolved in each dm³ of solution.
  #formula-arrows(($c$, [concentration (mol/dm#super[3])]), ($n$, [amount (mol)]), ($V$, [volume (dm#super[3])]))
])

#misconception[
  It is very easy to accidentally *forget to convert cm³ into dm³* when calculating concentration. 
  
  To change cm³ into dm³, *divide by 1000*: 250 cm³ = 0.250 dm³. Always check the units of volume#note[Remember that 1 cm³ = 1 ml, and 1 dm³ = 1000 ml = 1 litre.] before using the formula $c = n / V$.
]

#example(title: [concentration from mass])[
  4.0 g of sodium hydroxide (#ch("M_r") = 40) is dissolved to make 500 cm³ of solution. Calculate the concentration.

  #step-arrows(table(columns: (auto, 1fr), align: left + horizon, stroke: none, inset: 0.35em,
    [*Step 1.* Mass into moles#note[Use $n = m / M_r = "mass in grams" / "relative formula mass"$. To find #ch("M_r"), add up the relative atomic masses of all the atoms in the formula. For #ch("NaOH"): 23 + 16 + 1 = 40.]], $n = m / M_r = 4.0 / 40 = #step-out("n", "0.10") "mol"$,
    [*Step 2.* Volume into dm³], $V = 500 / 1000 = #step-out("V", "0.500") med "dm"^3$,
    [*Step 3.* Use $c = n / V$], $c = #step-in("n", "0.10") / #step-in("V", "0.500", from: "bottom") = 0.20 med "mol/dm"^3$,
  ))
]

= The pH scale

#keydef(idea: [
  #diagram(caption: [The pH scale, with the colours of universal indicator.],
    alt: "A bar of 15 coloured boxes numbered 0 to 14. The colours run from red at 0, through orange and yellow, to green at 7, then blue and dark purple at 14. Labels below: more acidic on the left, neutral in the middle, more alkaline on the right.")[
    #ph-scale()
  ]

  #table(columns: (auto, auto, auto), align: center, stroke: none, inset: 0.35em,
    [*pH below 7*: acidic], [*pH 7*: neutral], [*pH above 7*: alkaline])
  The *lower* the pH, the *more* #ch("H+") ions#note[For what acids and #ch("H+") ions are, see #see("acids-bases/what-is-an-acid")[What is an acid? What is a base?].] there are in each dm³ of solution.
])

 You can measure pH with *universal indicator*, which changes colour, or with a *pH meter*, which gives a more precise number.

 
= pH is a log scale

#keydef(idea: [Each time an acid is made *10 times more dilute*, its pH goes *up by 1*. So an acid at pH 1 has 10 times more #ch("H+") ions than one at pH 2, and 100 times more than one at pH 3.])

== Logarithms
Logarithms are used to make very large or very small numbers easier to work with. The pH scale is a *logarithmic scale*.

Another way of thinking about it is that log takes a number and tells you how many times you need to multiply 10 to get that number. 

For example, $log(100) = 2$ because $10^2 = 100$. 

The pH is the negative of the log of the #ch("H+") concentration.

== Effect of dilution on pH

#kw([Dilution],[adding water to a solution to reduce its concentration by increasing the volume]) means adding water to a solution to increase the volume. 

Because the moles#note([i.e the number of]) of #ch("H+") ions stays the same, but the volume increases, the concentration of #ch("H+") ions decreases.#note([If moles $n$ stay the same, $n=c dot v$ states that $c$ and $v$ are inversely proportional.])

When you dilute an acid, the number of #ch("H+") ions in each dm³ decreases, so the pH goes up.

#practical(title: [diluting an acid by $times$$10$])[
  Start with 0.10 mol/dm³ hydrochloric acid. Take *1 cm³* of it and add *9 cm³* of water: the acid is now 10 times more dilute#note[The volume has increased by a factor of 10, from 1 cm³ to 10 cm³.].
  
  Repeat with each new solution, and measure the pH of each one.
]

#figure(
  table(columns: (auto,) + (2.9cm,) * 4, align: left + horizon, stroke: (x: none, y: 0.5pt + gray), inset: (x: 0.4em, y: 0.4em),
    table.header[*Tube*][1][2][3][4],
    [*Concentration of HCl (mol/dm³)*], hop-arrow([0.10], [×10 dilution]), [0.010], [0.0010], [0.00010],
    [*pH*], hop-arrow([1], [+1], bend: "down", color: 1), [2], [3], [4],
  ),
  caption: [Each tube is 10 times more dilute than the one before.])
#misconception[
  Adding water to an acid never makes it alkaline. The pH gets closer and closer to 7, but water cannot take #ch("H+") ions away. Only a base can do that.
]

#sim("ph-scale.html",
  caption: [Move the slider, or dilute the solution ten times at a time. Watch how the #ch("H+") concentration changes with each step of pH.],
  alt: "pH simulation: a slider from pH 0 to 14 changes the colour of universal indicator in a beaker and shows the concentration of H+ ions, compared with pure water.")

= Calculating pH

#keydef(idea: [
  #table(columns: (1fr, 1fr), align: center + horizon, stroke: none, inset: 0.4em,
    [*From #ch("[H+]") to pH*], [*From pH to #ch("[H+]")*],
    $"pH" = -log["H"^+]$, $["H"^+] = 10^(-"pH")$,
  )
  #ch("[H+]") means the *concentration of #ch("H+") ions* in mol/dm³. For hydrochloric acid, it is the same as the concentration of the acid#note[For acids that release more than one #ch("H+"), or only some of their #ch("H+"), see #see("acids-bases/strong-and-weak-acids")[Strong and weak acids].].
])

On a calculator, use the *log* key#note[For $10^x$, use *SHIFT log* (or *2nd log*).]. Do not forget the minus sign.

#figure(
  table(columns: (auto, auto, 1fr), align: (left + horizon, left + horizon, left + horizon),
    table.header[*Example*][*Given*][*Working*],
    [whole number pH], [#ch("[H+]") = 0.010 mol/dm³], $"pH" = -log(0.010) = 2$,
    [pH not a whole number], [0.0050 mol/dm³ HCl], $"pH" = -log(0.0050) = 2.3$,
    [from pH to #ch("[H+]")], [pH = 3], $["H"^+] = 10^(-3) = 0.0010 med "mol/dm"^3$,
  ),
  caption: [Worked examples. Give a pH to 1 decimal place.])

= Check your understanding

#checkpoint[
  #q(answer: [$n = 2.0 / 40 = 0.050 "mol"$; $V = 250 / 1000 = 0.250 med "dm"^3$; $c = 0.050 / 0.250 = 0.20 med "mol/dm"^3$])[
    2.0 g of sodium hydroxide (#ch("M_r") = 40) is dissolved to make 250 cm³ of solution. *Calculate* the concentration.
    #lines(4)
  ]

  #q(answer: [
    + $"pH" = -log(0.0020) = 2.7$
    + $["H"^+] = 10^(-5) = 0.000010 med "mol/dm"^3$ ($1.0 times 10^(-5)$)
  ])[
    + *Calculate* the pH of 0.0020 mol/dm³ hydrochloric acid.
    + A solution has a pH of 5. *Calculate* #ch("[H+]").
    #lines(4)
  ]

  #q(answer: [Stomach acid: $["H"^+] = 10^(-1.5) = 0.032 med "mol/dm"^3$. Lemon juice: $["H"^+] = 10^(-2.5) = 0.0032 med "mol/dm"^3$. $0.032 / 0.0032 = 10$, so stomach acid has 10 times more #ch("H+") ions per dm³. (The pH differs by 1, so the #ch("[H+]") differs by a factor of 10.)])[
    Stomach acid has a pH of about 1.5. Lemon juice has a pH of about 2.5. *Calculate* how many times more #ch("H+") ions per dm³ stomach acid has. *Show* your working.
    #lines(5)
  ]
]
