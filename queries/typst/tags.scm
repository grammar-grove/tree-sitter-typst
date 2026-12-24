; Headings are the sections of a Typst document, named by their text. `#let` bindings define
; functions (`#let f(x) = ...`) and variables (`#let x = ...`).

(heading (title) @name) @definition.section

(let pattern: (call item: (ident) @name)) @definition.function

; The first matching pattern wins for a name, so a bound closure is a function.
(let pattern: (ident) @name value: (lambda)) @definition.function

(let pattern: (ident) @name) @definition.variable
