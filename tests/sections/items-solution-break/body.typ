// Body of the `sections/items-solution-break` test: included by test.typ (Tytanic) and by /tests.typ (the catalogue).
#import "../../common.typ": *

== The word before a figure that does not fit <example>
The statement fills most of the page, so the figure of the solution does not fit below it. The statement fills most of the page, so the figure of the solution does not fit below it. The statement fills most of the page, so the figure of the solution does not fit below it. The statement fills most of the page, so the figure of the solution does not fit below it. The statement fills most of the page, so the figure of the solution does not fit below it.

#solution
#figure(image("../../logo.svg", height: 9em), caption: [The figure goes to the next page with the line and "Solution.".])

== The word before a table that does not fit <question>
The statement fills most of the page, so the table of the answer does not fit below it. The statement fills most of the page, so the table of the answer does not fit below it. The statement fills most of the page, so the table of the answer does not fit below it. The statement fills most of the page, so the table of the answer does not fit below it. The statement fills most of the page, so the table of the answer does not fit below it.

#answer
#figure(table(columns: 2, table.header([Tide], [Time]), [High], [6:10], [Low], [12:22], [High], [18:35], [Low], [0:47]))

== The word before a figure, after a pause <example>
The same with `#pause` before `#solution`: the line, the word and the figure appear together on the next subslide, on the next page. The statement fills most of the page, so the figure of the solution does not fit below it. The statement fills most of the page, so the figure of the solution does not fit below it. The statement fills most of the page, so the figure of the solution does not fit below it.

#pause
#solution
#figure(image("../../logo.svg", height: 9em), caption: [The figure goes to the next page with the line and "Solution.".])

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
#emph-box(title: [Boiling point])[The box goes to the next page with the line and "Solution.".]
