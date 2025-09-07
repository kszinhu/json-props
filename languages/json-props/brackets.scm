; Bracket matching rules for JSON Props Template files

; Standard brackets
[
  "("
  ")"
] @bracket

[
  "["
  "]"
] @bracket

[
  "{"
  "}"
] @bracket

; Ruby block keywords
[
  "do"
  "end"
] @bracket

; Ruby class/module/method definitions
[
  "class"
  "end"
] @bracket

[
  "module"
  "end"
] @bracket

[
  "def"
  "end"
] @bracket

; Control flow structures
[
  "if"
  "end"
] @bracket

[
  "unless"
  "end"
] @bracket

[
  "case"
  "end"
] @bracket

[
  "while"
  "end"
] @bracket

[
  "until"
  "end"
] @bracket

[
  "for"
  "end"
] @bracket

; Exception handling
[
  "begin"
  "end"
] @bracket
