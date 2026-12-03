// Body of the `sections/items-solution-blocks` test: included by test.typ (Tytanic) and by /tests.typ (the catalogue).
#import "../../common.typ": *

== A numbered list <question>
`#answer(sep: ":")` and a `+` list on the next line: "Answer:" alone on its line, and the list right under it.

#answer(sep: ":")
+ $I$ in steps of 0.1 A
+ $P$ element by element

== A list of dashes <example>
`#solution` and a `-` list on the next line.

#solution
- The tide rises.
- The tide falls.

== A list with its own numbering <question>
`#answer` and a list inside `#[ ]` with `#set enum(numbering: "(a)")`.

#answer
#[
  #set enum(numbering: "(a)")
  + The first part
  + The second part
]

== A list with blank lines <question>
`#answer` and a `+` list with a blank line between its items: the spacing of paragraphs.

#answer
+ The first item

+ The second item

== A list of arrows <example>
`#solution` and `->` items on the next line: a list of arrows under the word, as after a blank line.

#solution
-> The tide rises.
-> The tide falls.

== A box <example>
`#solution` and `> text` on the next line: a box under the word, as after a blank line.

#solution
> The water boils at 100 °C at sea level.

== A code block <example>
`#solution` and a code block on the next line.

#solution
```python
print(6 + 12)
```

== A table <question>
`#answer` and a table on the next line, outside a `#figure`.

#answer
#table(columns: 2, table.header([Tide], [Time]), [High], [6:10], [Low], [12:22])

== A figure <example>
`#solution` and a `#figure` on the next line.

#solution
#figure(image("../../logo.svg", height: 4em), caption: [The figure of the solution.])

== Columns <example>
`#solution` and `#cols` on the next line.

#solution
#cols[The left column.][The right column.]

== A callout <example>
`#solution` and a `#remark` on the next line.

#solution
#remark[The water boils at 100 °C at sea level.]

== An equation <example>
`#solution` and an equation on its own line: the spacing of the equation.

#solution
$ P = R I^2 = 40 "W" $

== A figure after a pause <example>
`#pause`, `#solution` and a figure in `#align(center, ..)`: the line, the word and the figure appear on the next subslide.

#pause
#solution
#align(center, image("../../logo.svg", height: 4em))

== A list after a pause <question>
`#answer`, `#pause` and a `+` list: the line, the word and the list appear on the next subslide.

#answer
#pause
+ The first item
+ The second item

== A list after a blank line <question>
`#answer`, a blank line and a `+` list: the spacing of paragraphs.

#answer

+ The first item
+ The second item
