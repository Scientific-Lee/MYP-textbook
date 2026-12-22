// The book. Build with .\build.ps1
// Each unit is a folder in chapters/ with one file per lesson: chapters/matter/density.typ.
#import "@preview/haita:0.4.0": chapter
#import "book.typ": textbook, unit

#textbook(
  title: "MYP Science",
  tree: (
    chapter("index", content: include "chapters/index.typ"),
    ..unit("Matter and particles", "matter", ("density",)),
    ..unit("Atomic structure and bonding", "atoms-bonding", ("historical-models", "structure-of-the-atom", "isotopes", "relative-atomic-mass", "formation-of-ions", "electron-configurations", "ionic-bonding", "giant-ionic-compounds", "electrolysis", "covalent-bonding", "covalent-structures", "polyatomic-ions")),
    ..unit("Acids, bases and identifying substances", "acids-bases", ("what-is-an-acid", "ph-and-concentration", "strong-and-weak-acids", "neutralisation-and-salts", "acids-with-metals-and-carbonates", "writing-reaction-equations", "making-a-soluble-salt", "insoluble-salts", "titration", "eggshell-back-titration", "ion-tests-cations", "ion-tests-anions", "substance-detection-assays")),
  ),
)
