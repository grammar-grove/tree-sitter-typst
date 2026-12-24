=====================|||
Else and if on separate lines in a code block
=====================|||
#{
  if ready {} else
  if waiting {} else
  {}
}
---------------------|||

(source_file (code (block (branch condition: (ident) (block) (branch condition: (ident) (block) (block))))))

=====================|||
Backslash before blank space in a string
=====================|||
#let path = "left\ right\
next"
---------------------|||

(source_file (code (let pattern: (ident) value: (string))))

=====================|||
Punctuation after a link is prose
=====================|||
Visit https://example.org/a.b, or http://example.org/c?d!
---------------------|||

(source_file (text) (url) (text) (url) (text))

=====================|||
No-break space in code and math
=====================|||
#{ tally = 1 }
$ a \ b $
---------------------|||

(source_file (code (block (assign pattern: (ident) value: (number)))) (math (formula (letter) (linebreak) (letter))))

=====================|||
Heading title with markup and a trailing label
=====================|||
== Using `tar` *safely* <tar>
body
---------------------|||

(source_file (section (heading (title (text) (raw_span (blob)) (strong (text))) (label)) (content (text))))

=====================|||
Heading with only a label
=====================|||
= <empty>
---------------------|||

(source_file (section (heading (label)) (content)))

=====================|||
Very deep heading level
=====================|||
============================================================================================================================================================================================================================================================ deep
body
= top
---------------------|||

(source_file (section (heading (title (text))) (content (text))) (section (heading (title (text))) (content)))
