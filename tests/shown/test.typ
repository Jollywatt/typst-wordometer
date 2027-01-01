#import "/src/exports.typ": *
#set page(width: 15cm, height: auto)

// The same visible text should count the same with and without a show rule.
// The displayed count is itself a word in both cases.
#let shown = word-count.with(method: "shown")
#shown(total => [
  #show "word": name => box[#name #name]
  word word word word $=>$ #total.words
])

#shown(total => [word word word word word word word word $=>$ #total.words])

#shown(total => [
  #show "omit": it => none
  omit keep omit $=>$ #total.words
])

#shown(exclude: strike, total => [
  #strike[one #hide[two]] three $x + y$ #hide[four] $=>$ #total.words
])

// Content generated during layout should be counted as well.
#shown(total => [#context [one two three] $=>$ #total.words])

#shown(exclude: <skip>, total => [
  #strong[ignore me] <skip> keep $=>$ #total.words
])

#shown(counter: s => (letters: s.matches(regex("[a-z]")).len()), total => [
  #show "a": it => [abc]
  a $=>$ #total.letters
])

// A total printed outside the scope does not count itself.
#shown[
  #show "word": it => [one two]
  word word
]
#total-words
