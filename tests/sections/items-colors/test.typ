/// Synopsis: the color of the item on what has no style of its own (bold, highlight, underline, alert, markers, numbers, also with `#set enum(numbering: "a)")`, arrow, inline code, link, icon, `====` pill) and what keeps its own (callout, `emph-box`, code and output). A `#set enum(numbering: "(a)")` around a slide and a question: plain letters on the slide, the numbers of the theme in the question; written in the question, plain letters, with a subitem that shows only its own letter; an `#enum(numbering: "a)")` with a label in a question, which keeps it.
#import "../../common.typ": *
#show: setup
#include "body.typ"
