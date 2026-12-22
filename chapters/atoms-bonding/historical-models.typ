// Plan (Grade 8, 2026-27): Historical models of the atom
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Historical models of the atom])

#inquiry[How can scientists find out what is inside an atom when they can never see one?]

#objectives(
  [Describe the models of the atom from Dalton to Chadwick, in order],
  [Explain how the gold foil experiment showed that an atom has a small, dense, positive nucleus],
  [Explain why a scientific model changes when new evidence does not fit it],
)

= Models and evidence

Atoms are far too small to see. So scientists build a *model*: a simple picture of the atom that explains what they observe.

A model is only as good as the evidence for it. When a new experiment gives a result that the model cannot explain, the model has to change.

#keydef(term: [scientific model], definition: [
  A #kw([model], [a simplified picture or description that explains observations]) is a simplified picture or description that explains what we observe. It changes when new #kw([evidence], [observations or measurements from experiments]) does not fit it.
])

= Dalton: a solid sphere (1803)

John Dalton said that all matter is made of tiny particles called atoms.

- Each atom is a *solid sphere* that cannot be split into anything smaller.
- Atoms of the same element are all the same. Atoms of different elements are different.

#figure(image("../../images/atoms-bonding/1_Dalton_solid_sphere.png", width: 40%),
  caption: [Dalton's model: the atom as a solid sphere.])

= Thomson: the plum pudding model (1904)

In 1897, J. J. Thomson discovered the *electron*: a tiny particle with a *negative* charge. It was much smaller than an atom, so it had to come from *inside* atoms. Atoms can be split after all.

Atoms have no overall charge, so there must also be positive charge inside to cancel out the electrons.

- Thomson's #kw([plum pudding model], [Thomson's model: a ball of positive charge with electrons dotted through it]): the atom is a *ball of positive charge* with negative electrons dotted through it, like plums in a pudding.

#figure(image("../../images/atoms-bonding/2_Thomson_plum_pudding.png", width: 40%),
  caption: [Thomson's plum pudding model.])

= Rutherford: the nuclear model (1911)

In 1909, Geiger and Marsden, working with Ernest Rutherford, fired *alpha particles* at a very thin sheet of gold foil. Alpha particles are small and *positive*. A screen all round the foil flashed wherever a particle hit it.

#figure(image("../../images/atoms-bonding/3_Gold_foil_apparatus.png", width: 62%),
  caption: [The gold foil experiment.])

If the plum pudding model were right, the positive charge would be spread thinly through each atom. Every alpha particle should go almost straight through. That is not what happened.

#figure(image("../../images/atoms-bonding/4_Gold_foil_prediction_vs_result.png", width: 90%),
  caption: [What the plum pudding model predicted (left) and what was observed (right).])

#figure(
  table(columns: (1fr, 1fr), align: left + horizon,
    table.header[*Observation*][*Conclusion*],
    [Most alpha particles went *straight through*.], [The atom is mostly *empty space*.],
    [Some were *deflected* (bent off course).], [The centre of the atom is *positive*: it repels the positive alpha particles.],
    [A very few (about 1 in 8000) *bounced back*.], [The centre is *tiny* and very *dense*: nearly all the mass is there.],
  ),
  caption: [What the gold foil results showed.])

Rutherford's #kw([nuclear model], [Rutherford's model: a tiny, dense, positive nucleus with electrons around it in mostly empty space]): a tiny, dense, positive #kw([nucleus], [the tiny centre of an atom, which holds nearly all its mass]) in the middle, with electrons moving around it in mostly empty space.

#figure(image("../../images/atoms-bonding/5_Rutherford_nuclear_model.png", width: 42%),
  caption: [Rutherford's nuclear model.])

#keydef(idea: [The nucleus is tiny. If an atom were the size of Kōshien Stadium, its nucleus would be about the size of a marble on the pitch.])

= Bohr: electron shells (1913)

Niels Bohr said that electrons cannot be just anywhere. They move in fixed #kw([shells], [the fixed energy levels that electrons occupy around the nucleus]) (energy levels) around the nucleus.

His evidence came from *flame tests*. When a metal compound is heated in a flame:

+ The heat gives an electron energy, so it *jumps up* to a higher shell.
+ The electron *falls back* to its own shell.
+ It gives out the energy as *light of one exact colour*.

The gaps between the shells are different in each element, so each element gives its own colour. Lithium gives a red flame and sodium an orange-yellow one. You will use flame tests to identify metal ions in #see("acids-bases/ion-tests-cations")[Ion tests: cations].

#figure(image("../../images/atoms-bonding/6_Bohr_shells_and_light.png", width: 55%),
  caption: [Bohr's shell model. An electron that falls back to a lower shell gives out light.])

= Chadwick: the neutron (1932)

The nucleus was heavier than its protons alone could explain. James Chadwick found the missing particle: the *neutron*. It is in the nucleus, it has about the same mass as a proton, and it has *no charge*.

#figure(image("../../images/atoms-bonding/7_Current_model_of_the_atom.png", width: 45%),
  caption: [The model we use today: protons and neutrons in the nucleus, electrons in shells.])

This is the model you will use for the rest of this unit. It is described in #see("atoms-bonding/structure-of-the-atom")[Structure of the atom].

= Summary

#figure(image("../../images/atoms-bonding/8_Timeline_of_atomic_models.png", width: 100%),
  caption: [How the model of the atom changed.])

#figure(
  table(columns: (auto, auto, 1fr, 1fr), align: left + horizon,
    table.header[*Year*][*Scientist*][*Model*][*New evidence*],
    [1803], [Dalton], [solid sphere], [—],
    [1904], [Thomson], [plum pudding], [the electron (1897)],
    [1911], [Rutherford], [nuclear model], [gold foil experiment (1909)],
    [1913], [Bohr], [electron shells], [flame tests: one colour per element],
    [1932], [Chadwick], [neutrons in the nucleus], [the nucleus was too heavy],
  ),
  caption: [Each model changed because of new evidence.])

= Check your understanding

#checkpoint[
  #q(answer: [Dalton (solid sphere), Thomson (plum pudding), Rutherford (nuclear model), Bohr (electron shells), Chadwick (neutron).])[
    *List* these models in the order they were proposed: nuclear model, solid sphere, electron shells, plum pudding.
    Name the scientist for each one.
    #lines(3)
  ]

  #q(answer: [
    + The atom is mostly empty space, so most alpha particles did not hit anything.
    + The positive alpha particles were repelled by the positive nucleus. Only the very few that came very close to the tiny, dense nucleus bounced back.
  ])[
    In the gold foil experiment:
    + *Explain* why most of the alpha particles went straight through the foil.
    + *Explain* why a very few bounced back.
    #lines(5)
  ]

  #q(answer: [The model changed each time a new experiment gave evidence that the old model could not explain. For example, the plum pudding model predicted that all alpha particles would pass almost straight through the gold foil. Some bounced back, so the positive charge had to be concentrated in a tiny nucleus. Rutherford's nuclear model replaced it.])[
    The model of the atom changed four times in 130 years. *Explain* why scientists keep changing a model. Use *one* change in this chapter as an example.
    #hint[Say what the old model predicted, what was actually observed, and what the new model said.]
    #lines(6)
  ]
]
