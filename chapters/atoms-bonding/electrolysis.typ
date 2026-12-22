// Plan (Grade 8, 2026-27): Electrolysis EXPR
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Electrolysis])

#inquiry[How can electricity split a compound into its elements?]

#objectives(
  [Describe electrolysis and name the parts of an electrolysis cell],
  [Predict the products of electrolysis of a molten ionic compound],
  [Predict the products of electrolysis of some solutions],
  [Plan an investigation into what affects the rate of electrolysis #crit-b],
)

= What is electrolysis?

#keydef(term: [electrolysis], definition: [
  #kw([Electrolysis], [using electricity to split an ionic compound into simpler substances]) uses electricity to split an ionic compound into simpler substances.
])

- The compound must be *molten* or *dissolved in water*, so that its ions can move. This liquid is the #kw([electrolyte], [the molten or dissolved ionic compound that is split up in electrolysis]).
- Two #kw([electrodes], [the solid conductors that carry the current into and out of the electrolyte]) dip into the electrolyte. The #kw([anode], [the positive electrode]) is joined to the + side of the power supply, and the #kw([cathode], [the negative electrode]) to the − side.

#diagram(caption: [An electrolysis cell.],
  alt: "A beaker of electrolyte with two electrodes dipping into it, joined by wires to a power supply. The left electrode is the anode, positive; the right is the cathode, negative. A positive ion has an arrow pointing towards the cathode and a negative ion has an arrow pointing towards the anode.")[
  #electrolysis-cell()
]

#keydef(idea: [Opposite charges attract. *Positive ions* move to the *cathode* (−). *Negative ions* move to the *anode* (+). At the electrodes, the ions turn back into atoms or molecules.])

Why must the compound be melted or dissolved? In a solid, the ions are held in place and cannot move. See #see("atoms-bonding/giant-ionic-compounds")[Properties of giant ionic compounds].

= Molten compounds

A molten compound contains only two kinds of ion. The metal forms at the cathode and the non-metal at the anode.

#example(title: [molten sodium chloride, #ch("NaCl")])[
  #table(columns: (auto, 1fr), align: left + horizon, stroke: none, inset: 0.35em,
    [*Ions*], [#ch("Na+") and #ch("Cl-")],
    [*At the cathode (−)*], [#ch("Na+") ions are attracted, and *sodium* metal forms.],
    [*At the anode (+)*], [#ch("Cl-") ions are attracted, and *chlorine* gas forms.],
  )
]

#figure(
  table(columns: (auto, auto, auto, auto), align: (left + horizon, center + horizon, center + horizon, center + horizon),
    table.header[*Molten compound*][*Ions*][*Product at the cathode (−)*][*Product at the anode (+)*],
    [lead(II) bromide, #ch("PbBr2")], [#ch("Pb^2+"), #ch("Br-")], [lead], [bromine],
    [potassium iodide, #ch("KI")], [#ch("K+"), #ch("I-")], [potassium], [iodine],
    [aluminium oxide, #ch("Al2O3")], [#ch("Al^3+"), #ch("O^2-")], [aluminium], [oxygen],
  ),
  caption: [Products of the electrolysis of some molten compounds.])

= Solutions

A solution also contains *water*, which can be split too.

- At the cathode: if the metal is *very reactive* (such as sodium or potassium), *hydrogen* forms instead of the metal. A less reactive metal, such as copper, forms the metal.
- At the anode: with *carbonate* or *sulfate* ions, *oxygen* forms.

So when sodium carbonate solution is electrolysed, it is the *water* that splits:

#centred(ch("2H2O(l) -> 2H2(g) + O2(g)"))

This makes *twice* as much hydrogen as oxygen.

#diagram(caption: [Collecting the gases from sodium carbonate solution. The tube above the cathode collects twice as much gas.],
  alt: "A plastic cup of solution with two graphite electrodes coming up through its base. Each electrode has an upturned test tube over it. The tube over the anode on the left has a small amount of gas at the top; the tube over the cathode on the right has about twice as much. Wires join the electrodes to a battery under the cup.")[
  #gas-collection()
]

To test which gas is which, see the gas tests in #see("acids-bases/acids-with-metals-and-carbonates")[Acids with metals and carbonates].

= Investigating the rate of electrolysis

The *rate of electrolysis* is how fast the products are made, for example the volume of hydrogen made each minute. It depends on the *current*: the more charge that flows each second, the faster the ions are turned into atoms at the electrodes.

#figure(
  table(columns: (auto, auto, 1fr), align: (left + horizon, center + horizon, left + horizon),
    table.header[*Change*][*Effect on the rate*][*Why*],
    [higher voltage], [faster], [A bigger push on the charge, so a bigger current flows.],
    [electrodes deeper in the solution], [faster], [More electrode surface, so more ions can react at the same time.],
    [electrodes further apart], [slower], [The ions must travel further through the solution, so a smaller current flows.],
    [warmer solution], [faster], [The ions move faster, so a bigger current flows.],
  ),
  caption: [Some things that change the rate of electrolysis.])

#practical(title: [plan an investigation #crit-b])[
  Choose *one* change from the table as your independent variable.
  - Measure the volume of hydrogen collected in a fixed time (the dependent variable).
  - Keep everything else the same (the control variables), such as the solution, its concentration and the time.
  - Repeat each measurement, and test at least five values of your independent variable.
]

#safety[Use a low voltage (9 V battery). Wear goggles. Keep any flame away from the hydrogen until you test it.]

= Check your understanding

#checkpoint[
  #q(answer: [
    + cathode: zinc; anode: chlorine
    + cathode: calcium; anode: bromine
  ])[
    *Predict* the product at each electrode when these molten compounds are electrolysed.
    + zinc chloride, #ch("ZnCl2")
    + calcium bromide, #ch("CaBr2")
    #lines(3)
  ]

  #q(answer: [Pure water has very few ions. Sodium carbonate dissolves to form #ch("Na+") and #ch("CO3^2-") ions, which can move and carry charge, so a current can flow.])[
    Pure water conducts electricity very badly. *Suggest* why sodium carbonate is added to the water before it is electrolysed.
    #lines(4)
  ]

  #q(answer: [
    + Copper forms (a pink-brown coating). Copper is less reactive than hydrogen, so copper ions turn into copper atoms instead of hydrogen forming.
    + Oxygen, because the solution contains sulfate ions.
    + The volume of oxygen is half the volume of hydrogen from the same water, so it would be about 3 cm³.
  ])[
    + Copper(II) sulfate solution is electrolysed. *Predict* what forms at the cathode, and *explain* your answer.
    + *Predict* what forms at the anode.
    + In a different experiment, sodium carbonate solution makes 6 cm³ of hydrogen. *Estimate* the volume of oxygen made at the same time.
    #lines(6)
  ]
]
