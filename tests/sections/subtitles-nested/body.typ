// Body of the `sections/subtitles-nested` test: included by test.typ (Tytanic) and by /tests.typ (the catalogue).
#import "../../common.typ": *
== A pill in a box
#emph-box[=== The pill of the box]

---

Continuation: no pill above, since the pill of the box stays in its box.

== A pill in a column and in a callout
=== The pill of the slide
#cols[=== The pill of the column][Right]
#tip[=== The pill of the callout]

---

Continuation: the pill of the slide above, not the pill of the column nor that of the callout.

== A pill in brackets with a set rule
=== The pill of the slide
#[
  #set text(size: .8em)
  === The small pill
  Small text.
]

---

Continuation: the pill of the slide above, in its size.

== A pill in a box of a question <question>
=== The pill of the question
The statement, with a box:
#emph-box[=== The pill of the box]

---

Continuation: the pill of the question above, not the pill of the box.

== A pill in brackets with a show rule
=== The pill of the slide
#[
  #show strong: underline
  === The pill with a show rule
  An *underlined* word.
]

---

Continuation: the pill of the slide above.
