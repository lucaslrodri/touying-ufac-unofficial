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

== A list with its own spacing <question>
`#answer` and a list inside `#[ ]` with `#set enum(spacing: 1.5em)`: the list keeps its spacing, also under the word.

#answer
#[
  #set enum(spacing: 1.5em)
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

== A box of an equation <example>
`#solution` and a lone `>` before an equation: the box of the equation under the word, as after a blank line.

#solution
>
$ P = R I^2 = 40 "W" $

== A quote <example>
`#solution` and a line with a quote: the quote under the word, as after a blank line.

#solution
"The tide waits for no one."

== A quote that opens the text <question>
`#answer` and a line that opens with a quote and goes on: the word opens the text, on its line.

#answer
"Yes", since the tide rises twice a day.

== A box with a title <example>
`#solution` and an `#emph-box` with a title on the next line.

#solution
#emph-box(title: [Boiling point])[The water boils at 100 °C at sea level.]

== An arrow list <example>
`#solution` and an `#arrow-list` on the next line: right under the word, as a `-` list.

#solution
#arrow-list[
  - The tide rises.
  - The tide falls.
]

== A list of terms <question>
`#answer` and a list of terms on the next line: the first term on the line of the word.

#answer
/ High tide: 6:10
/ Low tide: 12:22

== The marker at the top of a continuation <question>
The statement goes on after `---`, where `#answer` and a `+` list open the page.

---

#answer
+ The first item
+ The second item

== A quote by its function <example>
`#solution` and a `#quote` on the next line: the box of the quote under the word.

#solution
#quote(attribution: [A sailor])[The tide waits for no one.]

== An escaped sign <question>
`#answer` and `\> text` on the next line: the sign stays as text, on the line of the word.

#answer
\> 100 °C at sea level.

== A separator with a line break before a list <example>
`#solution(sep: [:\ ])` and a `-` list on the next line: the list right under "Solution:", without an empty line.

#solution(sep: [:\ ])
- The tide rises.
- The tide falls.

== A list written as a function <example>
`#solution` and `#list[..][..]` on the next line: right under the word, as a `-` list.

#solution
#list[The tide rises.][The tide falls.]

== A list of dashes with its own spacing <example>
`#solution` and a `-` list inside `#[ ]` with `#set list(spacing: 1.5em)`: the list keeps its spacing, also under the word.

#solution
#[
  #set list(spacing: 1.5em)
  - The tide rises.
  - The tide falls.
]

== An enum with its own spacing <example>
`#solution` and `#enum(spacing: 1.5em)[..][..]` on the next line: 1.5em between the word and the first item, as between the items.

#solution
#enum(spacing: 1.5em)[The tide rises.][The tide falls.]

== A wide list by a rule <example>
`#solution` and `#list[..][..]` inside `#[ ]` with `#set list(tight: false)`: the space of a paragraph between the word and the first item, as between the items.

#solution
#[
  #set list(tight: false)
  #list[The tide rises.][The tide falls.]
]

== An enum with the spacing of a rule <question>
`#answer` and `#enum[..][..]` inside `#[ ]` with `#set enum(spacing: 1.5em)`: 1.5em between the word and the first item, as between the items.

#answer
#[
  #set enum(spacing: 1.5em)
  #enum[The tide rises.][The tide falls.]
]
