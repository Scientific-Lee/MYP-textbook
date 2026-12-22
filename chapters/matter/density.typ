// Sample chapter: shows every component. Copy it to start a new chapter, then add it to main.typ.
#import "../../textbook_template.typ": *
#import "../../ws.typ": mcq   // worksheet question types work inside #drawn[...]

#show: chapter-page.with(title: [Density])

#inquiry[Why does a steel ship float when a steel nail sinks?]

#objectives(
  [describe density using the idea of particles],
  [calculate density from mass and volume],
  [predict whether an object will float or sink],
)

= Mass, volume and density

A block of iron is much heavier than a block of wood of the same size. The iron has more mass packed into each cubic centimetre.

#keydef(term: [density], definition: [
  The #kw([density], [the mass in each unit of volume]) of a substance is its mass divided by its volume.
  #kw([Mass], [the amount of matter in an object, in grams or kilograms]) is measured with a balance.
  #kw([Volume], [the space an object takes up, in cubic centimetres or cubic metres]) is the space it takes up.
])

$ rho = m / V $

Here $rho$ (the Greek letter rho) is density, $m$ is mass and $V$ is volume. Common units are $"g/cm"^3$ and $"kg/m"^3$.

#example(title: [an aluminium block])[
  A block of aluminium has a mass of 54 g and a volume of 20 cm#super[3]. *Calculate* its density.

  $ rho = m / V = (54 thin "g") / (20 thin "cm"^3) = 2.7 thin "g/cm"^3 $
]

= Density and particles

#diagram(caption: [Particles in the same volume of two solids],
  alt: "Two squares of equal size. The left square holds more particles than the right square.", {
  let cell(n, label) = stack(spacing: 0.6em, box(width: 3.6cm, height: 3.6cm, stroke: 1pt + black, {
    for i in range(n) { for j in range(n) {
      place(top + left, dx: (i + 0.5) * 3.6cm / n - 0.22cm, dy: (j + 0.5) * 3.6cm / n - 0.22cm,
        circle(radius: 0.22cm, fill: accent.lighten(40%)))
    } }
  }), box(width: 3.6cm, align(center, text(size: 9pt, label))))
  box(grid(columns: 2, column-gutter: 1.5cm, cell(6, [higher density]), cell(3, [lower density])))
})

#misconception[
  "Heavy things sink." A large log is heavy, but it floats. What matters is the *density*, not the mass.
]

= Floating and sinking

#keydef(idea: [
  An object *floats* if it is less dense than the liquid. It *sinks* if it is denser than the liquid.
])

#figure(
  table(columns: 2, align: left,
    table.header[*Substance*][*Density in* $"g/cm"^3$],
    [cork], [0.24],
    [ice], [0.92],
    [water], [1.00],
    [aluminium], [2.70],
    [iron], [7.87],
  ),
  caption: [Densities of some substances],
)

#practical(title: [the volume of a stone])[
  + Measure the mass of a small stone.
  + Put water in a measuring cylinder and record the volume.
  + Lower the stone into the water and record the new volume.
  + Subtract to find the volume of the stone.
]

#safety[Lower the stone gently. A dropped stone can crack a glass cylinder.]

= Chemistry check

#ext Water is #chem("H2O"). Hydrogen burns to make it: #chem("2H2 + O2 -> 2H2O").
#skel("C")
#checkpoint[
  #q(answer: [$rho = 120 / 15 = 8.0 thin "g/cm"^3$])[
    A metal has a mass of 120 g and a volume of 15 cm#super[3]. *Calculate* its density.
    #hint[density = mass divided by volume]
    #lines(3)
  ]

  #q(answer: [It floats. Its density, $0.92 thin "g/cm"^3$, is less than that of water, $1.00 thin "g/cm"^3$.])[
    *Predict* whether ice floats on water. *Explain* your answer.
    #lines(3)
  ]

  #q(answer: [B. The ship contains a lot of air, so its average density is less than that of water.])[
    *Explain* why a steel ship floats. Choose one.
    #drawn(mcq(cols: 1, ok: (1,),
      [Steel is less dense than water.],
      [The average density of the ship and the air inside it is less than that of water.],
      [Water pushes only on large objects.],
    ))
  ]
]
