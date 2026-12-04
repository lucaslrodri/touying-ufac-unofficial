/// Synopsis: blue `+` enumerations, `#set enum(numbering: "a)")`, `#enum(numbering:)`, explicit numbers, `start:`, mixed with `-`; any other pattern (`"(a)"`, `"1."`, `"i."`) plain, in the color of the text; a subitem under `"(a)"` or `"1."` with its own number only, under `"1.a)"` with all of them; a list written as a function with a label, under `"(a)"` and `"a)"`, which keeps it; `"1."` under `full: true` with its own number only, and `"1.1."` with the numbers of all levels.
#import "../../common.typ": *
#show: setup
#include "body.typ"
