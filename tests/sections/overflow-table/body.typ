// Body of the `sections/overflow-table` test: included by test.typ (Tytanic) and by /tests.typ (the catalogue).
#import "../../common.typ": *
== A long table
=== The schedule goes on to the next pages
A table that does not fit splits across pages, as any long content, outside a `#figure` (which does not break): the
header row comes back blue on each page, under the repeated pill, and no row runs into the footer.

#table(
  columns: (auto, 1fr, auto),
  table.header([Week], [Topic], [Hours]),
  [1], [Topic of week 1], [4],
  [2], [Topic of week 2], [4],
  [3], [Topic of week 3], [4],
  [4], [Topic of week 4], [4],
  [5], [Topic of week 5], [2],
  [6], [Topic of week 6], [4],
  [7], [Topic of week 7], [4],
  [8], [Topic of week 8], [4],
  [9], [Topic of week 9], [4],
  [10], [Topic of week 10], [2],
  [11], [Topic of week 11], [4],
  [12], [Topic of week 12], [4],
  [13], [Topic of week 13], [4],
  [14], [Topic of week 14], [4],
  [15], [Topic of week 15], [2],
  [16], [Topic of week 16], [4],
  [17], [Topic of week 17], [4],
  [18], [Topic of week 18], [4],
  [19], [Topic of week 19], [4],
  [20], [Topic of week 20], [2],
  [21], [Topic of week 21], [4],
  [22], [Topic of week 22], [4],
  [23], [Topic of week 23], [4],
  [24], [Topic of week 24], [4],
  [25], [Topic of week 25], [2],
)

== Rates of the field trip <question>
Fill in the last column of the table.

#table(
  columns: (auto, 1fr, auto),
  table.header([Day], [Station], [Rate]),
  [1], [Station 1], [ ],
  [2], [Station 2], [ ],
  [3], [Station 3], [ ],
  [4], [Station 4], [ ],
  [5], [Station 5], [ ],
  [6], [Station 6], [ ],
  [7], [Station 7], [ ],
  [8], [Station 8], [ ],
  [9], [Station 9], [ ],
  [10], [Station 10], [ ],
  [11], [Station 11], [ ],
  [12], [Station 12], [ ],
  [13], [Station 13], [ ],
  [14], [Station 14], [ ],
  [15], [Station 15], [ ],
  [16], [Station 16], [ ],
)

#answer
The rates are in the report of the trip.
