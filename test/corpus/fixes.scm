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

=====================|||
Raw block with a very long fence
=====================|||
````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````sh
ls ``` x
````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````
---------------------|||

(source_file (raw_blck lang: (ident) (blob)))

=====================|||
Heading levels beyond one byte
=====================|||
============================================================================================================================================================================================================================================================================================================ deeper
=========================================================================================================================================================================================================================================================================================================== up
============================================================================================================================================================================================================================================================================================================ down
---------------------|||

(source_file (section (heading (title (text))) (content)) (section (heading (title (text))) (content (section (heading (title (text))) (content)))))

=====================|||
Uniform nesting far past the unpacked state size
=====================|||
#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[a]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]] z
---------------------|||

(source_file (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (code (content (text))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))) (text))

=====================|||
Math call rows
=====================|||
$ mat(1, 2; 3, 4) $
---------------------|||

(source_file (math (formula (call item: (ident) (row (formula (number)) (formula (number))) (row (formula (number)) (formula (number)))))))

=====================|||
Math rows with named and empty arguments
=====================|||
$ mat(delim: "[", a b; ; , d;) mat(x y) $
---------------------|||

(source_file (math (formula (call item: (ident) (tagged field: (ident) (formula (string))) (row (formula (letter) (letter))) (row (formula (letter)))) (call item: (ident) (formula (letter) (letter))))))

=====================|||
Nesting past the scanner state limit is an error
:error
=====================|||
#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[#[a]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]
---------------------|||

=====================|||
A statement ending in an if without else
=====================|||
#let f = if a {b}
#show c: it => if d { it }
#let g = if a {b}
else {c}
---------------------|||

(source_file
  (code (let pattern: (ident) value: (branch condition: (ident) (block (ident)))))
  (code (show pattern: (ident) value: (lambda pattern: (ident) value: (branch condition: (ident) (block (ident))))))
  (code (let pattern: (ident) value: (branch condition: (ident) (block (ident)) (block (ident))))))

=====================|||
Decimal units and integers with a base prefix
=====================|||
#(1pt, 2mm, 3cm, 4in, 5deg, 6rad, 7em, 8fr, 9%, 0x1f, 0o7, 0b1)
---------------------|||

(source_file (code (group
  (number (unit)) (number (unit)) (number (unit)) (number (unit))
  (number (unit)) (number (unit)) (number (unit)) (number (unit)) (number (unit))
  (number) (number) (number))))

=====================|||
Unknown decimal suffix
:error
=====================|||
#let x = 1foo
---------------------|||

=====================|||
Unknown hexadecimal suffix
:error
=====================|||
#let y = 0x1g
---------------------|||

=====================|||
A known unit after a binary number
:error
=====================|||
#0b10pt
---------------------|||

=====================|||
Percent after an octal number
:error
=====================|||
#0o7%
---------------------|||

=====================|||
An inline number cannot split an unknown suffix into a unit and markup
:error
=====================|||
#1ptx
---------------------|||

=====================|||
Percent after a hexadecimal number
:error
=====================|||
#0xff%
---------------------|||

=====================|||
An exponent and a field access beside units
=====================|||
#(1E2pt, 4.2e-3em, 0.%, 1.bit-not())
---------------------|||

(source_file (code (group
  (number (unit)) (number (unit)) (number (unit))
  (call item: (field (number) field: (ident)) (group)))))
