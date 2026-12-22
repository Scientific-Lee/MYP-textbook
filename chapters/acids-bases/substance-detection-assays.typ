// Plan (Grade 9, 2026-27): Crit D: Substance detection assays
#import "../../textbook_template.typ": *
#show: chapter-page.with(title: [Substance detection assays])

#inquiry[How do we know whether a test for a substance can be trusted, and who is affected when it is wrong?]

#objectives(
  [Describe what a detection assay is, and tell qualitative and quantitative assays apart],
  [Explain what makes an assay specific and sensitive, and what false positives and false negatives are],
  [Discuss the social, economic, environmental and ethical implications of using an assay #crit-d],
)

= What is a detection assay?

#keydef(term: [assay], definition: [
  An #kw([assay], [a test that shows whether a substance is present, or how much of it there is]) is a test that shows whether a substance is present in a sample, or how much of it there is.
])

The ion tests in #see("acids-bases/ion-tests-cations")[Ion tests: cations] and #see("acids-bases/ion-tests-anions")[Ion tests: anions] are assays. Many assays used outside the lab work in the same way: a chemical reaction gives a result you can see, such as a colour change or a precipitate.

#figure(
  table(columns: (auto, 1fr, auto), align: (left + horizon, left + horizon, left + horizon),
    table.header[*Assay*][*How it works*][*Type*],
    [nitrate test strip for drinking water], [the strip changes colour; a darker colour means more nitrate], [quantitative (roughly)],
    [home test kit for lead in water], [a reagent changes colour if lead ions are present], [qualitative],
    [blood glucose meter], [a reaction on the strip makes a small current, which the meter turns into a number], [quantitative],
    [lateral flow test], [a coloured line appears if a target substance (such as a virus protein) is present], [qualitative],
  ),
  caption: [Some assays used outside the lab.])

#keydef(term: [qualitative and quantitative], definition: [
  A #kw([qualitative], [tells you whether something is there, but not how much]) assay tells you *whether* a substance is there. A #kw([quantitative], [tells you how much of something is there]) assay tells you *how much* is there.
])

= Can the result be trusted?

#figure(
  table(columns: (auto, 1fr, 1fr), align: (left + horizon, left + horizon, left + horizon),
    table.header[*Word*][*Meaning*][*Example from this unit*],
    [#kw([specific], [gives a positive result only for the substance it is testing for])], [gives a positive result *only* for the substance it is testing for], [the squeaky pop test for hydrogen; limewater for carbon dioxide],
    [not specific], [other substances give the same result], [a lit splint going out: many gases do this],
    [#kw([sensitive], [can detect a very small amount of the substance])], [can detect a very *small amount* of the substance], [the yellow flame of sodium shows even a trace of sodium],
  ),
  caption: [What makes a good assay.])

No assay is perfect. Its result can be wrong in two ways:

#figure(
  table(columns: (auto, 1fr, 1fr), align: (left + horizon, left + horizon, left + horizon),
    table.header[][*The substance is really there*][*The substance is really not there*],
    [*Test says yes*], [correct], [#kw([false positive], [the test says a substance is present when it is not])],
    [*Test says no*], [#kw([false negative], [the test says a substance is absent when it is present])], [correct],
  ),
  caption: [False positives and false negatives.])

#example(title: [false results in ion tests])[
  - *False positive:* a carbonate also gives a white precipitate with silver nitrate. If you forget to add nitric acid first, you might wrongly conclude that a chloride is present.
  - *Masking:* a tiny trace of sodium gives a strong yellow-orange flame, which can hide the colour of another metal. This could give a *false negative* for that metal.
]

#keydef(idea: [A quick, cheap test is often used first to *screen* many samples. A positive result is then *confirmed* with a more specific test, usually in a laboratory.])

= Thinking about impacts

#crit-d When you evaluate an assay, think about who uses it, what it costs, and what happens if it is wrong.

#figure(
  table(columns: (auto, 1fr), align: left + horizon,
    table.header[*Implication*][*Questions to ask*],
    [*social*], [Who can use it? Is it easy to read without training? Does it help people make decisions about their health or their water?],
    [*economic*], [How much does each test cost, compared with a laboratory test? Who pays?],
    [*environmental*], [What waste does it make? Are the chemicals in it harmful?],
    [*ethical*], [What happens to a person if the result is a false positive or a false negative? Who sees the result?],
  ),
  caption: [Questions to help you discuss and evaluate an assay.])

Always support your points with evidence, such as data on how often the test gives false results, and give the sources you used.

= Check your understanding

#checkpoint[
  #q(answer: [
    + An assay is specific if it gives a positive result only for the substance it is testing for.
    + The test says that a substance is present, when it is not.
  ])[
    *Define*
    + a specific assay
    + a false positive
    #lines(3)
  ]

  #q(answer: [Sodium gives a strong yellow-orange flame even when there is only a tiny trace of it. The yellow can hide the colour of the metal you are testing for, so you might miss it (a false negative) or wrongly identify sodium.])[
    A flame test wire that is not cleaned properly often has a little sodium on it. *Explain* how this could give a wrong result.
    #lines(4)
  ]

  #q(answer: [Answers should include: an advantage (e.g. cheap, quick, can be used at home without a lab, so more families can check their water); a limitation (e.g. qualitative only, may not detect lead below a certain amount, colour can be hard to judge); the consequence of a false negative (a family keeps drinking water that contains lead, which is harmful, especially to children); a justified conclusion (e.g. useful for screening, but a positive or uncertain result should be confirmed by a laboratory test).])[
    A company sells a cheap home test kit for lead in drinking water. It changes colour if lead ions are present.
    *Evaluate* the use of this kit by families. In your answer, include:
    + one advantage and one limitation of the kit
    + the possible consequence of a false negative
    + a conclusion about whether families should rely on it
    #hint[Use the questions in the table above. Think about who is affected if the result is wrong.]
    #lines(10)
  ]
]
