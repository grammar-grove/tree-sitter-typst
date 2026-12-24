(raw_blck
  (blob) @injection.shebang @injection.content)

; The always-true predicate keeps tree-sitter from reporting @injection.language before
; @injection.content has matched, which makes tree-sitter-highlight drop the injection.
((raw_blck
  lang: (ident) @injection.language
  (blob) @injection.content)
  (#match? @injection.content ""))
