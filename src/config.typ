// Spacing, typography, and color constants for the memorandum layout.

#let spacing = (
  line: .5em, // `par.leading`: the gap between line boxes
  tab: 0.5in, // Tab stop for multi-column recipient alignment
  margin: 1in, // AFH 33-337 §4: "Use 1-inch margins on the left, right and bottom"
  // AFH 33-337 "Page numbering" §12: "Place page numbers 0.5-inch from the top
  // of the page"
  page-number: 0.5in,
  // AFH 33-337 "Continuation Pages" §11: "Begin typing the text of the
  // continuation page four lines below the page number."
  continuation-lines: 4,
)

#let DEFAULT_LETTERHEAD_FONTS = ("Copperplate CC", "TeX Gyre Termes")
// AFH 33-337 §5: "Use 12 point Times New Roman font for text". TeX Gyre Termes is
// a metric-compatible clone of it; Liberation Mono, which sets raw text, is one
// of Courier New and carries its regular weight alone.
#let DEFAULT_BODY_FONTS = ("TeX Gyre Termes",)
#let DEFAULT_MONO_FONTS = ("Liberation Mono",)
#let LETTERHEAD_COLOR = rgb("#355e93")  // Faded USAF blue
// Word's hyperlink blue, the color a memo drafted from the AF template shows.
#let LINK_COLOR = rgb("#0563c1")

// AFH 33-337 "The Text of the Official Memorandum" §2: "Number and letter each
// paragraph and subparagraph". The handbook divides a paragraph eight deep:
// 1. / a. / (1) / (a) / an underlined 1 / an underlined a / [1] / [a]. Deeper
// nesting repeats the last. Each level is what it counts in and the marks
// around its number, which the PDF's label and Word's numbering both read.
#let numbering-levels = (
  (format: "decimal", suffix: "."),
  (format: "lower-letter", suffix: "."),
  (format: "decimal", prefix: "(", suffix: ")"),
  (format: "lower-letter", prefix: "(", suffix: ")"),
  (format: "decimal", underline: true),
  (format: "lower-letter", underline: true),
  (format: "decimal", prefix: "[", suffix: "]"),
  (format: "lower-letter", prefix: "[", suffix: "]"),
)

// A level as `numbering` takes it: a pattern, or a function where the number
// is underlined and the marks around it are not.
#let level-numbering(level) = {
  let pattern = if level.format == "decimal" { "1" } else { "a" }
  let prefix = level.at("prefix", default: "")
  let suffix = level.at("suffix", default: "")
  if level.at("underline", default: false) {
    n => [#prefix#underline(numbering(pattern, n))#suffix]
  } else {
    prefix + pattern + suffix
  }
}

#let paragraph-config = (
  counter-prefix: "par-counter-",
  levels: numbering-levels,
  numbering-formats: numbering-levels.map(level-numbering),
)

// DAF (Headquarters) memo body: first-line indent for unnumbered paragraphs; nested
// items start at 1in, then +0.5in per additional nesting depth.
#let daf-paragraph = (
  top-first-line-indent: 0.5in,
  nested-first-level-indent: 1in,
  nested-step: 0.5in,
)

#let counters = (
  indorsement: counter("indorsement"),
)

// DoD/CAPCO standard marking colors, except CONFIDENTIAL and CUI, which this
// template sets black.
#let CLASSIFICATION_COLORS = (
  "TOP SECRET": rgb(255, 103, 31),
  "SECRET": rgb(200, 16, 46),
  "CONFIDENTIAL": rgb(0, 0, 0),
  "CUI": rgb(0, 0, 0),
  "UNCLASSIFIED": rgb(0, 122, 51),
)
