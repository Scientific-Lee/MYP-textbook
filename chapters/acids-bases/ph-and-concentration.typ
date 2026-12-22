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
  $ c = n / V $
  #table(columns: (1fr, 1fr, 1fr), stroke: none, inset: 0.3em, align: center,
    [$c$ = concentration (mol/dm³)], [$n$ = amount (mol)], [$V$ = volume (dm³)])
])

Volumes are often measured in cm³. To change cm³ into dm³, *divide by 1000*: 250 cm³ = 0.250 dm³.

#example(title: [concentration from moles])[
  0.050 mol of sodium hydroxide is dissolved to make 250 cm³ of solution. Calculate the concentration.

  #table(columns: (auto, 1fr), align: left + horizon, stroke: none, inset: 0.35em,
    [*Step 1.* Volume into dm³], $V = 250 / 1000 = 0.250 "dm"^3$,
    [*Step 2.* Use $c = n / V$], $c = 0.050 / 0.250 = 0.20 "mol/dm"^3$,
  )
]

#example(title: [concentration from mass])[
  4.0 g of sodium hydroxide (#ch("M_r") = 40) is dissolved to make 500 cm³ of solution. Calculate the concentration.

  #table(columns: (auto, 1fr), align: left + horizon, stroke: none, inset: 0.35em,
    [*Step 1.* Mass into moles], $n = m / M_r = 4.0 / 40 = 0.10 "mol"$,
    [*Step 2.* Volume into dm³], $V = 500 / 1000 = 0.500 "dm"^3$,
    [*Step 3.* Use $c = n / V$], $c = 0.10 / 0.500 = 0.20 "mol/dm"^3$,
  )
]

= The pH scale

#diagram(caption: [The pH scale, with the colours of universal indicator.],
  alt: "A bar of 15 coloured boxes numbered 0 to 14. The colours run from red at 0, through orange and yellow, to green at 7, then blue and dark purple at 14. Labels below: more acidic on the left, neutral in the middle, more alkaline on the right.")[
  #ph-scale()
]

#keydef(idea: [
  #table(columns: (auto, auto, auto), align: center, stroke: none, inset: 0.35em,
    [*pH below 7*: acidic], [*pH 7*: neutral], [*pH above 7*: alkaline])
  The *lower* the pH, the *more* #ch("H+") ions there are in each dm³ of solution.
])

You can measure pH with *universal indicator*, which changes colour, or with a *pH meter*, which gives a more precise number. For what acids and #ch("H+") ions are, see #see("acids-bases/what-is-an-acid")[What is an acid? What is a base?].

= pH is a log scale

#practical(title: [diluting an acid])[
  Start with 0.10 mol/dm³ hydrochloric acid. Take *1 cm³* of it and add *9 cm³* of water: the acid is now 10 times more dilute. Repeat with each new solution, and measure the pH of each one.
]

#figure(
  table(columns: (auto, auto, auto, auto, auto), align: center + horizon,
    table.header[*Tube*][1][2][3][4],
    [*Concentration of HCl (mol/dm³)*], [0.10], [0.010], [0.0010], [0.00010],
    [*pH*], [1], [2], [3], [4],
  ),
  caption: [Each tube is 10 times more dilute than the one before.])

#keydef(idea: [Each time an acid is made *10 times more dilute*, its pH goes *up by 1*. So an acid at pH 1 has 10 times more #ch("H+") ions than one at pH 2, and 100 times more than one at pH 3.])

#misconception[
  Adding water to an acid never makes it alkaline. The pH gets closer and closer to 7, but water cannot take #ch("H+") ions away. Only a base can do that.
]

= Calculating pH

#keydef(idea: [
  #table(columns: (1fr, 1fr), align: center + horizon, stroke: none, inset: 0.4em,
    [*From #ch("[H+]") to pH*], [*From pH to #ch("[H+]")*],
    $"pH" = -log["H"^+]$, $["H"^+] = 10^(-"pH")$,
  )
  #ch("[H+]") means the *concentration of #ch("H+") ions* in mol/dm³. For hydrochloric acid, it is the same as the concentration of the acid.
])

On a calculator, use the *log* key. For $10^x$, use *SHIFT log* (or *2nd log*). Do not forget the minus sign.

#figure(
  table(columns: (auto, auto, 1fr), align: (left + horizon, left + horizon, left + horizon),
    table.header[*Example*][*Given*][*Working*],
    [whole number pH], [#ch("[H+]") = 0.010 mol/dm³], $"pH" = -log(0.010) = 2$,
    [pH not a whole number], [0.0050 mol/dm³ HCl], $"pH" = -log(0.0050) = 2.3$,
    [from pH to #ch("[H+]")], [pH = 3], $["H"^+] = 10^(-3) = 0.0010 "mol/dm"^3$,
  ),
  caption: [Worked examples. Give a pH to 1 decimal place.])

For acids that release more than one #ch("H+"), or only some of their #ch("H+"), see #see("acids-bases/strong-and-weak-acids")[Strong and weak acids].

= Check your understanding

#checkpoint[
  #q(answer: [$n = 2.0 / 40 = 0.050 "mol"$; $V = 250 / 1000 = 0.250 "dm"^3$; $c = 0.050 / 0.250 = 0.20 "mol/dm"^3$])[
    2.0 g of sodium hydroxide (#ch("M_r") = 40) is dissolved to make 250 cm³ of solution. *Calculate* the concentration.
    #lines(4)
  ]

  #q(answer: [
    + $"pH" = -log(0.0020) = 2.7$
    + $["H"^+] = 10^(-5) = 0.000010 "mol/dm"^3$ ($1.0 times 10^(-5)$)
  ])[
    + *Calculate* the pH of 0.0020 mol/dm³ hydrochloric acid.
    + A solution has a pH of 5. *Calculate* #ch("[H+]").
    #lines(4)
  ]

  #q(answer: [Stomach acid: $["H"^+] = 10^(-1.5) = 0.032 "mol/dm"^3$. Lemon juice: $["H"^+] = 10^(-2.5) = 0.0032 "mol/dm"^3$. $0.032 / 0.0032 = 10$, so stomach acid has 10 times more #ch("H+") ions per dm³. (The pH differs by 1, so the #ch("[H+]") differs by a factor of 10.)])[
    Stomach acid has a pH of about 1.5. Lemon juice has a pH of about 2.5. *Calculate* how many times more #ch("H+") ions per dm³ stomach acid has. *Show* your working.
    #lines(5)
  ]
]
