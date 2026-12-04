// Body of the `sections/items-solution-break` test: included by test.typ (Tytanic) and by /tests.typ (the catalogue).
#import "../../common.typ": *

== The word before a figure that does not fit <example>
The statement fills most of the page, so the figure of the solution does not fit below it. The statement fills most of the page, so the figure of the solution does not fit below it. The statement fills most of the page, so the figure of the solution does not fit below it. The statement fills most of the page, so the figure of the solution does not fit below it. The statement fills most of the page, so the figure of the solution does not fit below it.

#solution
#figure(image("../../logo.svg", height: 9em), caption: [The figure goes to the next page with "Solution.".])

== The word before a table that does not fit <question>
The statement fills most of the page, so the table of the answer does not fit below it. The statement fills most of the page, so the table of the answer does not fit below it. The statement fills most of the page, so the table of the answer does not fit below it. The statement fills most of the page, so the table of the answer does not fit below it. The statement fills most of the page, so the table of the answer does not fit below it.

#answer
#figure(table(columns: 2, table.header([Tide], [Time]), [High], [6:10], [Low], [12:22], [High], [18:35], [Low], [0:47]))

== The word before a figure, after a pause <example>
The same with `#pause` before `#solution`: the word and the figure appear together on the next subslide, on the next page, without the line. The statement fills most of the page, so the figure of the solution does not fit below it. The statement fills most of the page, so the figure of the solution does not fit below it. The statement fills most of the page, so the figure of the solution does not fit below it.

#pause
#solution
#figure(image("../../logo.svg", height: 9em), caption: [The figure goes to the next page with "Solution.".])

== The word before a long table <question>
The statement leaves no room for the word with the header and the first row of the table below it. The statement leaves no room for the word with the header and the first row of the table below it. The statement leaves no room for the word with the header and the first row of the table below it. The statement leaves no room for the word with the header and the first row of the table below it. The statement leaves no room for the word with the header and the first row of the table below it. The statement leaves no room for the word with the header and the first row of the table below it. The statement leaves no room for them.

#answer
#table(
  columns: (auto, 1fr),
  table.header([Day], [Tide]),
  [1], [High at 6:10], [2], [High at 6:35], [3], [High at 7:00], [4], [High at 7:25],
)

== The word before a box that does not fit <example>
The statement leaves no room for the word with the box of the solution below it. The statement leaves no room for the word with the box of the solution below it. The statement leaves no room for the word with the box of the solution below it. The statement leaves no room for the word with the box of the solution below it. The statement leaves no room for the word with the box of the solution below it. The statement leaves no room for the word with the box of the solution below it. The statement leaves no room for the word with the box of the solution below it.

#solution
#emph-box(title: [Boiling point])[The box goes to the next page with "Solution.".]

== The word before a list that does not fit <question>
The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. It goes on. It goes on. It goes on. It goes on. It goes on. It goes on. It goes on.

#answer
+ The first item goes to the next page with "Answer.".
+ The second item

== The word before a list of dashes <example>
The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. It goes on. It goes on. It goes on. It goes on. It goes on. It goes on. It goes on.

#solution
- The first item goes to the next page with "Solution.".
- The second item

== The word before an arrow list <example>
The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. It goes on. It goes on. It goes on. It goes on. It goes on. It goes on. It goes on.

#solution
#arrow-list[
  - The first item goes to the next page with "Solution.".
  - The second item
]

== The word before a list with its own spacing <question>
The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. It goes on. It goes on. It goes on. It goes on. It goes on. It goes on. It goes on.

#answer
#[
  #set enum(spacing: 1.5em)
  + The first item goes to the next page with "Answer.".
  + The second item
]

== The word before arrows <example>
The statement leaves no room for the word with the first arrow below it. The statement leaves no room for the word with the first arrow below it. The statement leaves no room for the word with the first arrow below it. The statement leaves no room for the word with the first arrow below it. The statement leaves no room for the word with the first arrow below it. The statement leaves no room for the word with the first arrow below it. The statement leaves no room for the word with the first arrow below it. The statement leaves no room for the word with the first arrow below it. The statement leaves no room for the word with the first arrow below it. It goes on. It goes on. It goes on. It goes on. It goes on. It goes on.

#solution
-> The first arrow goes to the next page with "Solution.".
-> The second arrow

== The word before code <example>
The statement leaves no room for the word with the first line of the code below it. The statement leaves no room for the word with the first line of the code below it. The statement leaves no room for the word with the first line of the code below it. The statement leaves no room for the word with the first line of the code below it. The statement leaves no room for the word with the first line of the code below it. The statement leaves no room for the word with the first line of the code below it. The statement leaves no room for the word with the first line of the code below it. The statement leaves no room for the word with the first line of the code below it. The statement leaves no room for the word with the first line of the code below it. It goes on. It goes on. It goes on. It goes on. It goes on. It goes on.

#solution
```python
print("The code goes to the next page")
print("with the word")
```

== The word before an equation <example>
The statement leaves no room for the word with the equation below it. The statement leaves no room for the word with the equation below it. The statement leaves no room for the word with the equation below it. The statement leaves no room for the word with the equation below it. The statement leaves no room for the word with the equation below it. The statement leaves no room for the word with the equation below it. The statement leaves no room for the word with the equation below it. The statement leaves no room for the word with the equation below it. The statement leaves no room for the word with the equation below it. It goes on. It goes on. It goes on. It goes on. It goes on. It goes on.

#solution
$ P = R I^2 = 40 "W" $

== The word before a > box <question>
The statement leaves no room for the word with the box below it. The statement leaves no room for the word with the box below it. The statement leaves no room for the word with the box below it. The statement leaves no room for the word with the box below it. The statement leaves no room for the word with the box below it. The statement leaves no room for the word with the box below it. The statement leaves no room for the word with the box below it. The statement leaves no room for the word with the box below it. The statement leaves no room for the word with the box below it. It goes on. It goes on. It goes on. It goes on. It goes on. It goes on.

#answer
> The box goes to the next page with "Answer.".

== The word before a callout <example>
The statement leaves no room for the word with the callout below it. The statement leaves no room for the word with the callout below it. The statement leaves no room for the word with the callout below it. The statement leaves no room for the word with the callout below it. The statement leaves no room for the word with the callout below it. The statement leaves no room for the word with the callout below it. The statement leaves no room for the word with the callout below it. The statement leaves no room for the word with the callout below it. The statement leaves no room for the word with the callout below it. It goes on. It goes on. It goes on. It goes on. It goes on. It goes on.

#solution
#remark[The callout goes to the next page with "Solution.".]

== The word before a quote <question>
The statement leaves no room for the word with the quote below it. The statement leaves no room for the word with the quote below it. The statement leaves no room for the word with the quote below it. The statement leaves no room for the word with the quote below it. The statement leaves no room for the word with the quote below it. The statement leaves no room for the word with the quote below it. The statement leaves no room for the word with the quote below it. The statement leaves no room for the word with the quote below it. The statement leaves no room for the word with the quote below it. It goes on. It goes on. It goes on. It goes on. It goes on. It goes on.

#answer
#quote[The quote goes to the next page with "Answer.".]

== The word before a list written as a function <question>
The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. The statement leaves no room for the word with the first item of the list below it. It goes on. It goes on. It goes on. It goes on. It goes on. It goes on. It goes on.

#answer
#enum(numbering: "a)")[The first item goes to the next page with "Answer.".][The second item]

== The word under a repeated subtitle <example>
=== A subtitle
The statement leaves no room for the word with the figure below it. The statement leaves no room for the word with the figure below it. The statement leaves no room for the word with the figure below it. The statement leaves no room for the word with the figure below it. The statement leaves no room for the word with the figure below it. The statement leaves no room for the word with the figure below it. It goes on. It goes on. It goes on. It goes on. It goes on. It goes on.

#solution
#figure(image("../../logo.svg", height: 9em), caption: [The figure goes to the next page with "Solution.", under the subtitle.])

== The word before a paragraph, after a blank line <example>
The statement leaves no room for the word with the paragraph below it. The statement leaves no room for the word with the paragraph below it. The statement leaves no room for the word with the paragraph below it. The statement leaves no room for the word with the paragraph below it. The statement leaves no room for the word with the paragraph below it. The statement leaves no room for the word with the paragraph below it. The statement leaves no room for the word with the paragraph below it. The statement leaves no room for the word with the paragraph below it. The statement leaves no room for the word with the paragraph below it. It goes on. It goes on. It goes on. It goes on. It goes on.

#solution

The paragraph goes to the next page with "Solution.", without the line. It has two lines, so that it is not split in two.
