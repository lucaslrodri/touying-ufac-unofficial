/// Synopsis: `===` repeats after `---`/`#pagebreak()`, `====` does not, replacement by a new `===`; a new `==` with the same title as the slide before does not repeat its `===` (page 8); a `===` in a box, a column, a callout or a `#[ ]` with a `#set` stays in the flow and is never repeated: the continuation shows the top-level `===` of the slide, or no pill (pages 9 to 14).
#import "../../common.typ": *
#show: setup
#include "body.typ"
