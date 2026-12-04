/// Synopsis: the word of a solution goes to the next page with the block after it when that does not fit, and the dashed line, at the top of that page, is not drawn: a figure, a table in a `#figure`, a figure after a `#pause` (pages 5 to 8), a table outside a `#figure` of which not even the header and the first row fit below the statement, an `#emph-box`, a tight list (`+`, `-`, an `#arrow-list`, in a `#[ ]` with its own `#set enum(spacing:)`), `->` items, code, an equation, a `>` box, a callout, a `#quote`, a list written as a function (`#enum(..)[..][..]`), a figure under a `===` repeated at the top of the page and a paragraph after a blank line.
#import "../../common.typ": *
#show: setup
#include "body.typ"
