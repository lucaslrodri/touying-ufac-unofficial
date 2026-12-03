// Body of the `sections/items-solution-rules` test: included by test.typ (Tytanic) and by /tests.typ (the catalogue).
#import "../../common.typ": *

== Numbers in the statement and in the answer <question>
The items of the statement and `#answer`, without a rule: the slide to compare the next one with.

+ $2 + 2$
+ $3 dot 3$

#answer
+ 4
+ 9

== Letters in the statement and in the answer <question>
`#set enum(numbering: "a)")` before the items of the statement and `#answer`: the line and "Answer." stay, and the letters take the color of the question.

#set enum(numbering: "a)")
+ $2 + 2$
+ $3 dot 3$

#answer
+ 4
+ 9

== A show rule in the body <example>
`#show "tide": underline` and then `#solution`: the line and "Solution." stay, and the rule holds in the solution.

#show "tide": underline
The tide rises twice a day.

#solution
The tide falls twice a day too.

== A set rule and a pause <example>
`#set par(justify: true)`, `#pause` and `#solution`: the line and "Solution." appear with the solution, on the next subslide.

#set par(justify: true)
The statement comes first.

#pause
#solution
The solution comes on the next subslide.
