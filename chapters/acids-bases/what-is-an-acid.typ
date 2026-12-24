// Plan (Grade 9, 2026-27): What is an acid? Acids, bases, alkalis (alkali = soluble base), H+ donor/acceptor (red cabbage indicator on household substances)
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [What is an acid? What is a base?])

// Fill in every "…". Delete any component you do not need. Headings are plain text (no maths or formulas in them).

#inquiry[How can we define acids and bases using the Brønsted-Lowry theory?]

#objectives(
  [Define an acid as a proton donor and a base as a proton acceptor],
  [Understand what a #ch("H+") ion is and how it is formed],
  [Define an alkali as a soluble base (one that dissolves in water)],
)

= What is a hydrogen ion?

Consider a single hydrogen atom, #ch("^1_1 H"). It has one proton and one electron.

#diagram(caption: [A hydrogen atom, total charge #underline[zero]],
  alt: "A hydrogen atom. A proton labelled p+ sits in the centre. One electron labelled e- sits on a dashed circle around it.")[
  #atom-diagram(size: 11em)
]
Right now, the proton (#ch("p+")) has a charge of +1 and the electron (#ch("e-")) has a charge of -1, so the atom is neutral / zero charge overall. 


If it loses its electron, it becomes a #ch("H+") ion, which is just a single proton.

#diagram(caption: [A hydrogen ion, #ch("H+")],
  alt: "A hydrogen ion. A proton labelled p+ sits in the centre of a dashed circle. The place where the electron used to be is an empty dotted circle, and an arrow points to it from the label electron lost.")[
  #hydrogen-ion-diagram()
]


#keydef(term: [#ch("H+") ion], definition: [
  A #kw([#ch("H+") ion / hydrogen ion / proton], [A positively charged ion formed when a hydrogen atom loses its electron]) is a single proton. It is formed when a hydrogen atom loses its electron.
  
])

= What is an acid?

According to the Brønsted-Lowry theory, an acid is a substance that can donate a #ch("H+") ion to another substance. This means that an #kw([acid], [a substance that can donate a #ch("H+") ion]) is a #kw([proton donor], [a substance that can give away a #ch("H+") ion]). 

#keydef(idea: [Brønsted-Lowry acids are proton donors - they contain hydrogen atoms that can be donated as #ch("H+") ions.])

Acids will therefore #kw([dissociate], [to split up into ions]) (split up) in water to produce #ch("H+") ions:

// #to before each arrow and + lines them up between the rows (keep the equation cell left-aligned).
#table(
  columns: (0.8fr, 1.2fr), rows: (auto, 2.1em),
  inset: 0.55em, stroke: 0.5pt + gray, align: (center + horizon, left + horizon),
  table.header([*Name/formula of acid*], [*What happens in water*]),
  [Hydrochloric acid, #ch("HCl")], ch("HCl(aq) #to -> H+(aq) #to + Cl-(aq)"),
  [Nitric acid, #ch("HNO3")], ch("HNO3(aq) #to -> H+(aq) #to + NO3-(aq)"),
  [Sulfuric acid, #ch("H2SO4")], ch("H2SO4(aq) #to -> 2H+(aq) #to + SO4^2-(aq)"),
)

You need to recognize and write the formulae of these 3 acids.

#aside(title: [Aside: Other acids helpful to know])[
  - Hydrofluoric acid, #ch("HF")
  - Phosphoric acid, #ch("H3PO4")
  - Ethanoic acid, #ch("CH3COOH")
  - Carbonic acid, #ch("H2CO3")
  - Sulfurous acid, #ch("H2SO3")
]


#aside(title: [Aside: Formation of hydronium ions, #ch("H3O+")])[
Consider what happens when hydrochloric acid (#ch("HCl")) dissolves in water.

#diagram(caption: [HCl and water],
  alt: "Dot-and-cross diagrams of an HCl molecule and an H2O molecule, side by side with a plus sign between them. In HCl the hydrogen and chlorine share one pair of electrons. In H2O the oxygen shares one pair with each of two hydrogen atoms.")[
  #grid(columns: 3, column-gutter: 1.2cm, align: horizon,
    dotcross("HCl"), text(size: 1.6em)[+], dotcross("H2O"))
]

The #ch("HCl") molecule donates a #ch("H+") ion to a water molecule, forming a hydronium ion (#ch("H3O+")) and a chloride ion (#ch("Cl-")).

#diagram(caption: [Hydrogen chloride donates an #ch("H+") ion to a water molecule. The orange box follows the proton. The new O–H bond in the hydronium ion is made from two electrons that both came from the oxygen atom.],
  alt: "Dot-and-cross diagrams of the reaction of HCl with water. A curved arrow labelled H plus transferred goes from the hydrogen atom of HCl to a lone pair on the oxygen atom of water. The products are a chloride ion, Cl minus, with four pairs of electrons, and a hydronium ion, H3O plus, in which oxygen has three bonds and one lone pair.")[
  #hcl-water-transfer()
]
This #ch("H3O+") ion is called a hydronium ion because it is a water molecule with an extra hydrogen ion attached to it. 

It is the true form of the #ch("H+") ion in water, where the #ch("H+") ion does not exist on its own, however it is usually written as #ch("H+") for simplicity.
]





= What is a base? What is an alkali? Are they the same thing?

A base in the Brønsted-Lowry theory is a substance that can accept a #ch("H+") ion from another substance. In other words, a #kw([base], [a substance that can accept a #ch("H+") ion]) is a #kw([proton/#ch("H+") acceptor], [a substance that can take in a #ch("H+") ion]). Bases will therefore react with acids to remove #ch("H+") ions from solution in a neutralisation reaction.

#keydef(term: [Base], definition: [
  A substance that can accept a #ch("H+") ion from another substance i.e. a #kw([proton/#ch("H+") acceptor], [a substance that can take in a #ch("H+") ion]).
])

Note that an alkali is a #underline[soluble] base (one that dissolves in water):

#diagram(caption: [Acids, bases and alkalis. Every alkali is a base, but not every base is an alkali.],
  alt: "Venn diagram with two separate circles, one for acids and one for bases. A smaller circle for alkalis is drawn completely inside the bases circle. Examples: acids HCl and H2SO4, bases CuO and Mg(OH)2, alkalis NaOH and KOH.")[
  #acid-base-venn()
]



Here are three examples of acids reacting with bases. Sodium hydroxide, #ch("NaOH"), is a soluble base (an alkali), and copper(II) oxide, #ch("CuO"), is an insoluble base. In both reactions the base accepts #ch("H+") ions from the acid to form water and a salt. The last equation shows what is happening to the ions in any neutralisation:

// #to before each + and arrow lines them up between the rows (keep the equation column left-aligned)
#figure(
  table(columns: (1fr, 25.2em, auto), align: left,
    table.header[*Reaction*][*Equation*][*Type of base*],
    [Sodium hydroxide and hydrochloric acid], ch("NaOH(aq) #to + HCl(aq) #to -> NaCl(aq) #to + H2O(l)"), [Soluble base / alkali],
    [Copper(II) oxide and sulfuric acid], ch("CuO(s) #to + H2SO4(aq) #to -> CuSO4(aq) #to + H2O(l)"), [Insoluble base],
    [Overall neutralisation (ionic equation)], ch("H+(aq) #to + OH-(aq) #to -> H2O(l)"), [Any base]
  ),
  caption: [Acids reacting with bases to form water and a salt.]
)


Common base types that you need to know are listed below:

// The metal is blue and the counterion green in this table only (not red, for the answers version).
// On the web the colour is a CSS class (see web.css), because HTML export drops text colour.
#{
  let metal-col(body) = context if _web() { _el("span", class: "metal-col", body) } else { text(fill: rgb("#0056a1"), body) }
  let counter-col(body) = context if _web() { _el("span", class: "counter-col", body) } else { text(fill: rgb("#d22304"), body) }
  figure(
    table(columns: (auto, auto, auto, auto), align: left + horizon,
      table.header[*Type of base*][*Counterion*][*Example*][*Name*],
      [Metal oxides], counter-col(ch("O^2-")), [#metal-col(ch("Cu"))#h(0pt)#counter-col(ch("O"))], [#metal-col[Copper(II)] #counter-col[oxide]],
      [Metal hydroxides], counter-col(ch("OH-")), [#metal-col(ch("Mg"))#h(0pt)#counter-col(ch("(OH)2"))], [#metal-col[Magnesium] #counter-col[hydroxide]],
      [Carbonates], counter-col(ch("CO3^2-")), [#metal-col(ch("Ca"))#h(0pt)#counter-col(ch("CO3"))], [#metal-col[Calcium] #counter-col[carbonate]],
    ),
    caption: [Common types of base, with the counterion that each contains.]
  )
}

For more information on neutralisation reactions, see the next chapter on Neutralisation and salts.
  


#aside(title: [Working out the formula of an ionic compound], open: true)[
  A metal oxide, hydroxide or carbonate is made of a metal ion and a #kw([counterion], [the oppositely charged ion that it is joined to]). 
  
  The compound has no overall charge, so the total positive and negative charges must cancel to zero.

  *Step 1. Find the charge on the metal ion.* 
  
  Use the periodic table: Group 1 metals form #ch("M+")-type ions (1+), Group 2 metals form #ch("M^2+")-type ions (2+), and aluminium (Group 3) forms #ch("M^3+"). 
  
  A transition metal can form more than one ion, so its charge is *given* to you, in Roman numerals in the name: copper(II) is #ch("Cu^2+") and iron(III) is #ch("Fe^3+").

  *Step 2. Write the charge on the counterion.* 
  
  These are the ones to know for bases:

  #align(center, table(columns: 3, align: left, inset: 0.5em,
    table.header[*Counterion*][*Formula*][*Charge*],
    [oxide], ch("O^2-"), [2−],
    [hydroxide], ch("OH-"), [1−],
    [carbonate], ch("CO3^2-"), [2−],
  ))

  *Step 3. Balance the charges.* 
  
  Choose the smallest numbers of each ion so that the total positive charge equals the total negative charge. 
  
  A quick way is the *crossover*: the size of the metal's charge becomes the number of counterions, and the size of the counterion's charge becomes the number of metal ions. Then divide both numbers by any common factor, so that you have the simplest ratio.

  *Step 4. Write the formula.* Write the number of each ion as a small number after it, and leave out a 1. If you need more than one of a counterion that has several atoms, put it in brackets first: #ch("Mg(OH)2") but #ch("NaOH").

  #figure(
    table(columns: 4, align: left + horizon, inset: 0.5em,
      table.header[*Metal ion*][*Counterion*][*Charges balance*][*Formula*],
      ch("Na+"), ch("O^2-"), [2 × (+1) + 1 × (−2) = 0], ch("Na2O"),
      ch("Mg^2+"), ch("OH-"), [1 × (+2) + 2 × (−1) = 0], ch("Mg(OH)2"),
      ch("Al^3+"), ch("CO3^2-"), [2 × (+3) + 3 × (−2) = 0], ch("Al2(CO3)3"),
      [#ch("Cu^2+") (copper(II))], ch("O^2-"), [1 × (+2) + 1 × (−2) = 0], ch("CuO"),
    ),
    caption: [Balancing the charges. The crossover for copper(II) oxide gives #ch("Cu2O2"), which simplifies to #ch("CuO").]
  )
]




= Check your understanding

#checkpoint[
  #q(answer: [
    + An acid is a proton donor: a substance that can donate a #ch("H+") ion to another substance.
    + A base is a proton acceptor: a substance that can accept a #ch("H+") ion from another substance.
  ])[
    *State* what is meant by
    + an acid
    + a base
    #lines(3)
  ]

  #q(answer: [
    + #ch("Na2O"). Two #ch("Na+") ions (2 × (+1) = +2) balance one #ch("O^2-") ion (−2).
    + #ch("Ca(OH)2"). One #ch("Ca^2+") ion (+2) balances two #ch("OH-") ions (2 × (−1) = −2). The brackets show that the 2 applies to the whole hydroxide ion.
    + #ch("Al(OH)3"). One #ch("Al^3+") ion (+3) balances three #ch("OH-") ions (3 × (−1) = −3).
  ])[
    *Deduce* the formula of each of these bases. Show that the charges balance.
    + sodium oxide (sodium is in Group 1)
    + calcium hydroxide (calcium is in Group 2)
    + aluminium hydroxide (aluminium is in Group 13)
    #hint[Write the charge on each ion first, then use the crossover.]
    #lines(5)
  ]

  #q(answer: [
    + Iron(III) is #ch("Fe^3+") and oxide is #ch("O^2-"). The crossover gives #ch("Fe2O3"): 2 × (+3) + 3 × (−2) = 0.
    + #ch("Fe2O3(s) + 6HCl(aq) -> 2FeCl3(aq) + 3H2O(l)")
    + Iron(III) oxide is an insoluble metal oxide, so it is a base but not an alkali. In the reaction, each oxide ion accepts two #ch("H+") ions from the acid to form water: #ch("O^2- + 2H+ -> H2O"). Because it accepts #ch("H+") ions (protons), the oxide ion is acting as a Brønsted-Lowry base.
  ])[
    Hydrochloric acid, #ch("HCl(aq)"), reacts with iron(III) oxide to form iron(III) chloride, #ch("FeCl3"), and water.
    + *Deduce* the formula of iron(III) oxide.
    + *Write* a balanced equation for the reaction, including state symbols.
    + *Explain*, in terms of #ch("H+") ions, why iron(III) oxide is classed as a base but not as an alkali.
    #hint[Part (b) needs six #ch("HCl") for every iron(III) oxide. Think about what the oxide ion does to the #ch("H+") ions.]
    #lines(6)
  ]
]
