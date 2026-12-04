// Body of the `sections/items-colors` test: included by test.typ (Tytanic) and by /tests.typ (the catalogue).
#import "../../common.typ": *

== Everything without a style of its own <question>
==== A subtitle in the color of the item
Write a program that shows the *amount* of an investment month by month, as in the #link("https://www.ufac.br")[handout]:

+ Read the capital and the rate ==per month==
- Use a ~loop~ `for` from 1 to 12
-> Show the result with ~~two~~ decimals #icon("tip")

== What keeps its own style <example>
#cols[
  #callout("caution")[A callout keeps its color.]
  #emph-box(title: [Definition])[An `emph-box` keeps its blue.]
][
  ```python
  print("a code block too")
  ```
  ```text
  a code block too
  ```
]

== Letters first <question>
`#set enum(numbering: "a)")`: the letters and the numbers under them in the color of the item, as the default numbers.

#set enum(numbering: "a)")
+ Read the capital
  + and the rate
+ Show the amount

== Letters first <example>
The same in an example.

#set enum(numbering: "a)")
+ Read the capital
  + and the rate
+ Show the amount

#[
  #set enum(numbering: "(a)")

  == A pattern of the deck on a slide
  `#set enum(numbering: "(a)")` in a `#[ ]` around this slide and the next: on this slide, the letters are plain, in the color of the text.

  + The tide rises.
  + The tide falls.

  == A pattern of the deck in a question <question>
  The same rule does not reach the question: the numbers of the theme, in the color of the box.

  + The tide rises.
  + The tide falls.
]

== A pattern written in a question <question>
`#set enum(numbering: "(a)")` written in the question reaches it: the letters are plain, in the color of the text, and a subitem shows only its own letter.

#set enum(numbering: "(a)")
+ The tide rises.
  + The water climbs the beach.
+ The tide falls.

== A list with a label in a question <question>
`#enum(numbering: "a)")[..][..]` with a label after it, in a question: it compiles, in the color of the box, and keeps its label (found: #context query(<enum-labeled-question>).len()).

#enum(numbering: "a)")[The tide rises.][The tide falls.] <enum-labeled-question>
