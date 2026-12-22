// Plan (Grade 9, 2026-27): Strong vs weak acids: full vs partial dissociation, strong ≠ concentrated (HCl vs ethanoic acid at same concentration: pH + fizz rate with Mg ribbon/marble chips), multiprotic acids
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Strong and weak acids])

#inquiry[Why can two acids with the same concentration have different pH values?]

#objectives(
  [Explain the difference between a strong acid and a weak acid],
  [Explain why "strong" does not mean the same as "concentrated"],
  [Calculate the pH of a strong acid that releases more than one #ch("H+")],
)

= Comparing two acids

Hydrochloric acid and ethanoic acid (the acid in vinegar) are tested at the *same concentration*, 0.10 mol/dm³.

#figure(
  table(columns: (auto, auto, auto), align: (left + horizon, center + horizon, center + horizon),
    table.header[*Acid (0.10 mol/dm³)*][*pH*][*Magnesium ribbon*],
    [hydrochloric acid, #ch("HCl")], [1], [fizzes fast],
    [ethanoic acid, #ch("CH3COOH")], [about 3], [fizzes slowly],
  ),
  caption: [Two acids at the same concentration.])

Ethanoic acid has a higher pH and reacts more slowly, so it must have fewer #ch("H+") ions. For what pH tells you, see #see("acids-bases/ph-and-concentration")[pH and concentration].

= Strong and weak acids

#diagram(caption: [Both beakers have the same concentration: 8 acid molecules. The strong acid has released every #ch("H+"); the weak acid has released only one.],
  alt: "Two beakers. The strong acid beaker contains 8 pairs of separate H plus and A minus ions. The weak acid beaker contains 7 whole acid molecules and only one H plus and A minus pair.")[
  #grid(columns: 2, column-gutter: 2cm, align: center + bottom,
    acid-beaker(n-split: 8, label: [strong acid]),
    acid-beaker(n-split: 1, n-intact: 7, label: [weak acid]))
  #v(0.4em)
  #text(size: 0.9em, acid-beaker-key)
]

#keydef(term: [strong and weak acids], definition: [
  A #kw([strong acid], [an acid that fully dissociates in water: every molecule releases its H+]) *fully dissociates* (splits up) in water: every molecule releases its #ch("H+"). \
  A #kw([weak acid], [an acid that only partially dissociates in water: only a few molecules release their H+ at any time]) only *partially dissociates*: only a few molecules release their #ch("H+") at any time.
])

#figure(
  table(columns: (auto, auto, 1fr), align: (left + horizon, left + horizon, left + horizon),
    table.header[][*Examples*][*In water*],
    [*strong*], [hydrochloric, sulfuric, nitric], ch("HCl(aq) #to -> H+(aq) #to + Cl-(aq)"),
    [*weak*], [ethanoic, citric, carbonic], ch("CH3COOH(aq) #to <=> H+(aq) #to + CH3COO-(aq)"),
  ),
  caption: [The arrow ⇌ means that the reaction goes both ways, so only some of the molecules are split up at any time.])

#keydef(idea: [At the same concentration, a weak acid has *fewer* #ch("H+") ions than a strong acid, so its pH is *higher* and it reacts more slowly.])

= Strong is not the same as concentrated

These are two different ideas:

#figure(
  table(columns: (auto, 1fr), align: left + horizon,
    table.header[*Word*][*It tells you*],
    [*strong* or *weak*], [*what fraction* of the acid molecules release their #ch("H+")],
    [*concentrated* or *dilute*], [*how many* acid molecules there are in each dm³],
  ),
  caption: [Strength and concentration.])

#diagram(caption: [C is a concentrated weak acid. D is a dilute strong acid. D has more #ch("H+") ions, so D has the lower pH.],
  alt: "Two beakers. Beaker C contains 6 whole acid molecules and 1 split into H plus and A minus. Beaker D contains only 3 molecules, all split into H plus and A minus.")[
  #grid(columns: 2, column-gutter: 2cm, align: center + bottom,
    acid-beaker(n-split: 1, n-intact: 6, w: 7em, h: 5em, label: [C: concentrated, weak]),
    acid-beaker(n-split: 3, w: 7em, h: 5em, label: [D: dilute, strong]))
]

#misconception[
  "A weak acid is a dilute acid." This is wrong. A weak acid can be concentrated (lots of molecules that mostly stay whole), and a strong acid can be dilute (few molecules that all split up).
]

= Multiprotic acids

Some acids can release *more than one* #ch("H+") from each molecule.

#figure(
  table(columns: (auto, auto, auto, auto), align: (left + horizon, center + horizon, center + horizon, left + horizon),
    table.header[*Acid*][*Formula*][*#ch("H+") per molecule*][*Name*],
    [hydrochloric acid], ch("HCl"), [1], [monoprotic],
    [nitric acid], ch("HNO3"), [1], [monoprotic],
    [sulfuric acid], ch("H2SO4"), [2], [diprotic],
    [phosphoric acid], ch("H3PO4"), [3], [triprotic],
  ),
  caption: [Count the H atoms written at the front of the formula.])

#keydef(idea: [For a *strong* acid, every #ch("H+") is released, so \
  #ch("[H+]") = concentration of acid × number of #ch("H+") per molecule. \
  This does *not* work for weak acids, because they do not release all their #ch("H+").])

#example(title: [the pH of sulfuric acid])[
  Sulfuric acid is a strong, diprotic acid. Calculate the pH of 0.10 mol/dm³ sulfuric acid.

  #table(columns: (auto, 1fr), align: left + horizon, stroke: none, inset: 0.35em,
    [*Step 1.* Find #ch("[H+]")], [#ch("[H+]") = 0.10 × 2 = 0.20 mol/dm³],
    [*Step 2.* Use $"pH" = -log["H"^+]$], $"pH" = -log(0.20) = 0.7$,
  )
  0.10 mol/dm³ hydrochloric acid has pH 1.0. Sulfuric acid has a lower pH at the same concentration, because each molecule releases two #ch("H+").
]

= Check your understanding

#checkpoint[
  #q(answer: [
    + A strong acid fully dissociates in water: every molecule releases its #ch("H+").
    + A weak acid only partially dissociates: only a few of its molecules release #ch("H+") at any time.
  ])[
    *Define*
    + a strong acid
    + a weak acid
    #lines(4)
  ]

  #q(answer: [#ch("[H+]") = 0.020 × 2 = 0.040 mol/dm³; $"pH" = -log(0.040) = 1.4$])[
    *Calculate* the pH of 0.020 mol/dm³ sulfuric acid. Sulfuric acid is a strong, diprotic acid.
    #lines(4)
  ]

  #q(answer: [
    + 0.10 × 3 = 0.30 mol/dm³
    + $["H"^+] = 10^(-2.0) = 0.010 "mol/dm"^3$
    + Citric acid is a weak acid: it releases only a small fraction of its #ch("H+"). 0.010 ÷ 0.30 ≈ 0.03, so only about 3% (about 1 in 30) of its #ch("H+") is released.
  ])[
    Citric acid is triprotic. A 0.10 mol/dm³ solution of citric acid has a pH of 2.0.
    + If citric acid were a strong acid, what would #ch("[H+]") be?
    + *Calculate* the real #ch("[H+]").
    + What does this tell you about citric acid? *Estimate* what fraction of its #ch("H+") is released.
    #hint[Use $["H"^+] = 10^(-"pH")$ for part b.]
    #lines(6)
  ]
]
