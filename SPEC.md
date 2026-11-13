# slim specification

What slim promises, as numbered clauses. A `spec N.M` block at the end
of the module that keeps a clause proves it. A new clause goes last in
its chapter; a removed one leaves its number unused. `ris spec` shows
each clause and its blocks.

## 1. Rendering

* 1.1 `Slim.render(filename, capacity = 256)` renders a template into a
  String on the caller's tape; *capacity* is the buffer's first size,
  and the buffer grows past it, from 0 too.
* 1.2 `Slim.render_string(filename, capacity = 256)` renders the same
  page and copies it to `Program.tape`; the caller's tape, and what is
  on it, stay as they were.
* 1.3 `Slim.embed(filename, io)` writes the page into *io*: a
  `Slim::TapeBuffer`, a `String::Builder` or any writer with `<<`.
* 1.4 `render`, `render_string` and `embed` are also macros at the
  module's top level, so `Slim.render` works in a program file without
  a `module` line.
* 1.5 A template's path is relative to the source file that calls the
  macro, or used as written when absolute.
* 1.6 A template sees the calling method's local variables and
  arguments, and the functions and constants it can reach.
* 1.7 The compiler refuses a `render` result that leaves the tape scope
  owning it: returned from it, or assigned to a variable of the code
  around a `tape` block.
* 1.8 A program built against slim as an exported module
  (`--emit-iyimod`, `--use-iyimod`) renders as one built from source.
* 1.9 A template becomes code at compile time: a template that does not
  parse stops the build with an error naming the template's line.
* 1.10 A compile error in a template's code names the template's line.

## 2. Output and text

* 2.1 `= expr` and `tag= expr` write the value escaped: `&`, `<`, `>`,
  `"` and `'` become `&amp;`, `&lt;`, `&gt;`, `&quot;` and `&#39;`.
* 2.2 `!= expr` and `tag!= expr` write the value as it is; `==` stops
  the template with an error.
* 2.3 Text, after a tag, after `|` or nested in a tag, is HTML written
  as it is; `#{expr}` in it is escaped. `\#{` writes `#{`; any other
  backslash is kept.
* 2.4 No whitespace is written between tags: `'` text ends with a
  space, and `tag<`, `tag>`, `=<` and `=>` put one before or after.
* 2.5 Output follows a tag or its attributes only, with or without a
  space before `=`; elsewhere `=` is text, and `-` after a tag is text.
* 2.6 Text continues on the lines indented under it, keeping their line
  breaks and any indentation beyond the first continued line.
* 2.7 An 8 to 64-bit integer is written as its decimal digits, the
  signed minimum and the unsigned maximum included.
* 2.8 `Slim.escape(value)` returns the value's text escaped as 2.1
  says; text with nothing to escape is returned as it is.
* 2.9 `= call do |x|` passes the nested HTML to the call as the block's
  String; `- code do` repeats the nested lines as the code runs them.
* 2.10 UTF-8 text is written byte for byte.

## 3. Elements and attributes

* 3.1 `tag`, `.class`, `#id` and `tag.class#id` write an element;
  `.class` and `#id` alone are a `div`. Any tag name is an element.
* 3.2 `tag: tag` nests an element in another on the same line.
* 3.3 A line indented deeper than the one before it, by any amount,
  is nested in it.
* 3.4 `attr="text #{expr}"` and `attr=expr` write an attribute; an
  expression may hold calls, parentheses, comparisons and `=`; a value
  without quotes ends at the first space outside brackets.
* 3.5 An attribute value is escaped as 2.1 says, even text that already
  holds an entity.
* 3.6 An attribute whose value is `true` writes the bare name; `false`
  and `nil` leave it out, `id` and `*splat` entries included.
* 3.7 An element's `.class` names, `class=` values and the `class` of a
  splat join into one `class`; blank names are left out, and an
  element with no name left has no `class`.
* 3.8 `tag *hash` writes each entry of a hash as an attribute; its
  expression runs once, after the class expressions and before the
  other attributes.
* 3.9 Attributes may stand in `(…)`, `[…]` or `{…}` after the tag; the
  elements after it read their attributes as usual.
* 3.10 Each attribute expression runs once.
* 3.11 Attribute names may hold `:`, `-` and `_`.

## 4. Code, comments and blocks

* 4.1 `- code` is a line of ris code: `if`/`elsif`/`else`,
  `case`/`when`/`in` and assignments; indentation closes its blocks,
  with no `end`.
* 4.2 `ris:`, `iyi:` and `crystal:` open a block of ris code lines.
* 4.3 `/ text` is not written; `/! text` is an HTML comment and
  `/[if IE]` a conditional comment holding the nested lines.
* 4.4 `javascript:` and `css:` write a `script` and a `style` element
  holding the nested lines as they are.
* 4.5 `doctype html` writes `<!DOCTYPE html>`.
* 4.6 A line starting with `<` is text, as 2.3 says.
