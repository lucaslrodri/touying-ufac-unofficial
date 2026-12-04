// Body of the `elements/enum` test: included by test.typ (Tytanic) and by /tests.typ (the catalogue).
#import "../../common.typ": *

== Numbered lists (`+`)
#[
#set text(size: .9em)
#cols(divider: true)[
  Default: `1.`, `a)` and `i.`, blue and *bold*:
  + first level
    + second level
      + third level
      + another item
    + another item
  + another item

  Explicit numbers and `#enum(start: 3)`:
  1. one
  2. two
  #enum(start: 3)[three][four]
][
  `#set enum(numbering: "a)")`: `a)`, `i.` and `1.`, also blue:
  #[
  #set enum(numbering: "a)")
  + first level
    + second level
      + third level
  ]

  `#enum(numbering: "a)")[..][..]`:
  #enum(numbering: "a)")[alpha][beta]

  Mixing `+` and `-`:
  + step one
    - detail
    - another detail
  + step two
]
]

== Other patterns
Any other `numbering` is plain, in the color of the text and not bold: only the numbering of the theme and `"a)"` are blue.

#cols[
  `"(a)"` in an `#enum`:
  #enum(numbering: "(a)")[alpha][beta]
][
  `"1."` in a `#set`:
  #[
    #set enum(numbering: "1.")
    + one
    + two
  ]
][
  `"i."` in a `#set`:
  #[
    #set enum(numbering: "i.")
    + one
    + two
  ]
]

== Subitems under other patterns
Under a pattern of one symbol, a subitem shows only its own number; a pattern of one symbol per level shows them all.

#cols[
  `"(a)"`:
  #[
    #set enum(numbering: "(a)")
    + one
      + nested
  ]
][
  `"1."`:
  #[
    #set enum(numbering: "1.")
    + one
      + nested
  ]
][
  `"1.a)"`:
  #[
    #set enum(numbering: "1.a)")
    + one
      + nested
  ]
]

== Lists with a label
A list written as a function, with a label after it, under another pattern and under `"a)"`: both compile and keep their labels.

#enum(numbering: "(a)")[alpha][beta] <enum-labeled-paren>
#enum(numbering: "a)")[gamma][delta] <enum-labeled-letter>

Lists found by their labels: #context query(<enum-labeled-paren>).len() and #context query(<enum-labeled-letter>).len().

== Full numbering
Under a pattern of one symbol, a subitem shows only its own number, also under `#set enum(full: true)`; the pattern `"1.1."` shows the numbers of all levels.

#cols[
  `"1."` and `full: true`:
  #[
    #set enum(numbering: "1.", full: true)
    + one
      + nested
  ]
][
  `"1.1."`:
  #[
    #set enum(numbering: "1.1.")
    + one
      + nested
        + deeper
  ]
]
