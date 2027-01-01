# `wordometer`

[![Manual](https://img.shields.io/badge/docs-manual.pdf-green)](docs/manual.pdf)
![Version](https://img.shields.io/badge/dynamic/toml?url=https%3A%2F%2Fgithub.com%2FJollywatt%2Ftypst-wordometer%2Fraw%2Fmaster%2Ftypst.toml&query=package.version&label=latest%20version)
[![Repo](https://img.shields.io/badge/GitHub-repo-blue)](https://github.com/Jollywatt/typst-wordometer)




A small [Typst](https://typst.app/) package for quick and easy in-document word counts.


## Basic usage

```typ
#import "@preview/wordometer:0.1.6": word-count, total-words

#show: word-count

In this document, there are #total-words words all up.

#word-count(total => [
  The number of words in this block is #total.words
  and there are #total.characters letters.
])
```

## Counting text produced by show rules

Normally Wordometer counts the content you pass in, before Typst lays it out.
If a show rule repeats or removes words, try `method: "shown"` on the affected
block. Put the rule **inside** the block so that it runs before the counting
rule. Moving it outside can give you the original count again.

```typ
#import "src/exports.typ": word-count, total-words

#word-count(method: "shown")[
  #show "word": name => box[#name #name]
  word word word word
]
#total-words // 8
```

This example uses the local checkout. With a callback, any number printed
inside the block counts too. For example, this displays eight words and a 9.

```typ
#word-count(method: "shown", total => [
  #show "word": name => box[#name #name]
  word word word word $=>$ #total.words
])
```

For a whole document, put `#show: word-count.with(method: "shown")` before
the rules you want to observe. For a generated abstract, wrap just the call
that produces it, e.g. `#word-count(method: "shown")[#pubmatter.show-abstract-block(fm)]`.
This mode needs layout, so it isn't available on `word-count-of`.

**Limits.** This is a count of text runs, not a PDF text extractor. It records
non-whitespace matches as labelled metadata and passes them, joined by spaces,
to the counter on the next layout pass. It skips hidden content and equations.
For additional exclusions use element functions, labels or where selectors,
not string names. Generated headings or numbering can count, and styling
that splits a word or replacements within a word can affect the result.

Use this mode on short blocks first. Markers can affect spacing and are visible
to metadata queries. Very long unbroken paragraphs can hit Typst's grouping
limit. If the count changes the text being counted, layout may not converge.
Printing the total outside the counted block avoids counting it again.

## Excluding elements

You can exclude elements by name (e.g., `"caption"`), function (e.g., `figure.caption`), where-selector (e.g., `raw.where(block: true)`), or label (e.g., `<no-wc>`).


```typ
#show: word-count.with(exclude: (heading.where(level: 1), strike))

= This Heading Doesn't Count
== But I do!

In this document #strike[(excluding me)], there are #total-words words all up.

#word-count(total => [
  You can exclude elements by label, too.
  #[That was #total.words, excluding this sentence!] <no-wc>
], exclude: <no-wc>)
```

## Development and testing

We use [Tytanic](https://typst-community.github.io/tytanic/) for unit tests. Run with
```
tt run --font-path tests/
```
to ensure CJK fonts are available.

## Changelog

### v0.1.6

- Improve CJK word counting support (#10)
- Add support for term list elements (#21)
- Fix crash with labeled footnotes (#20)

### v0.1.5

- Count CJK characters as one word each (#9)
- Fix deprecation warning comparing types to strings.
- Put utility functions in `utils` submodule. *Possibly breaking.*
- Refresh the manual.

### v0.1.4

- Fix deprecated use of `locate()` for Typst `>=0.12.0`

### v0.1.3

(No changes 🤡)

### v0.1.2

- Fix bugs when using labels and where-selectors to exclude elements

### v0.1.1

- Allow excluding elements by passing their element functions
- Add basic `element.where(..)` selectors
- Fix crash for figures without captions

### v0.1.0

- Initial version
