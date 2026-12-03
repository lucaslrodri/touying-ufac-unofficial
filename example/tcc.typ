// Example deck of the touying-ufac-unofficial theme: the defense of an undergraduate thesis (`flavor: "tcc"`), with
// the student and the advisors under their labels, the cover style "gradient", the tag of the work on the cover,
// a picture on a section slide and a figure on an ordinary slide (park.svg and song.svg sit next to this file:
// use your own).
#import "@preview/touying:0.7.4": *
#import "@preview/touying-ufac-unofficial:0.4.0": *

#show: ufac-theme.with(
  lang: "en",
  cover-style: "gradient",
  config-info(
    flavor: "tcc",
    title: [Recognizing bird songs in city parks],
    course: [Bachelor's in Biology],
    author: [_Student_ \ Student Name \ _Advisor_ \ Prof. Dr. Advisor Name \ _Co-advisor_ \ Prof. Dr. Co-advisor Name],
    date: [December 2026],
    contact: [`student.name@example.com`],
  ),
)

#title-slide()

= Introduction

== The problem
-> City parks are full of birds, heard more often than seen
-> Telling the songs apart by ear takes years of practice
-> A phone can record them, and a program can name the species

#cols(divider: true)[
  #tag[goal]

  Name the species from a short recording.
][
  #tag(color: colors.quaternary)[result]

  A classifier evaluated on 300 recordings.
]

= Method
#image("park.svg")

== The recordings
#table(columns: 3, table.header([Set], [Recordings], [Accuracy]),
  [Training], [1200], [--],
  [Validation], [300], [0.88],
  [Test], [300], [0.86],
)

#note[The accuracy is the share of recordings named right (0 to 1).]

== A song, as the program sees it
#cols[
  -> The recording becomes a spectrogram
  -> Each syllable is a mark: time across, pitch up
  -> The classifier learns the marks of each species
][
  // on an ordinary slide, a large image needs a height (a share of the content area), so that it fits with its caption
  #figure(image("song.svg", height: 60%), caption: [The song of a great kiskadee.])
]

= Conclusion

== Contributions
- A set of 1800 labeled recordings of 25 species
- A classifier with an accuracy of 0.86 on the test set
- The code, open

#ending-slide[Thank you!][Questions?][#info("contact")]
