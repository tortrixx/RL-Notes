#import "template.typ": notes

#show: notes.with(
  title: "Reinforcement Learning",
  author: "Jiaxin Liu",
  semester: "2026 秋",
  cjk: sys.inputs.at("cjk", default: "Songti SC"),
)

#include "chapters/01-introduction.typ"

#pagebreak()

#include "chapters/02-basic-concepts.typ"

#pagebreak()

#include "chapters/03-bellman-equation.typ"

#pagebreak()

#include "chapters/09-policy-gradient.typ"

#show bibliography: none
#bibliography("refs.bib")
