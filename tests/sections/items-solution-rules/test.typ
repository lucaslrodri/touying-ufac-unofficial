/// Synopsis: a `#set` or a `#show` in the body of a question or example, before `#solution` or `#answer`: the line and the word open the solution as without the rule (the first slide), and the rule holds under them (`#set enum(numbering: "a)")`, with the letters in the color of the question; a `#show` on a word; a `#set` and a `#pause` before the marker, with the line and the word on the next subslide). The line and the word also open it with the rule right before the marker, after a statement in text; with the rule and the marker in a `#[ ]`, and a sentence after the `]` under the answer; and after `---`, on the first line of the next page, without the line.
#import "../../common.typ": *
#show: setup
#include "body.typ"
