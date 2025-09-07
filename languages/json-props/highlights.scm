; JSON Props Template syntax highlighting
; Minimal but complete version focusing on core functionality

; JSON receiver - ensure all "json" instances are highlighted
(call
  receiver: (identifier) @variable.builtin
  (#eq? @variable.builtin "json"))

; Fallback for standalone json identifiers
(identifier) @variable.builtin
  (#eq? @variable.builtin "json")

; JSON Props special methods (set!, array!, extract!, partial!, etc.)
(call
  receiver: (identifier) @_json
  method: (identifier) @keyword
  (#eq? @_json "json")
  (#match? @keyword "^(set!|array!|extract!|partial!|deferred!|fragments!)$"))

; JSON Props regular attribute methods
(call
  receiver: (identifier) @_json
  method: (identifier) @type
  (#eq? @_json "json")
  (#not-match? @type "^(set!|array!|extract!|partial!|deferred!|fragments!)$"))

; Block keywords - do and end highlighting
(do_block
  "do" @keyword
  "end" @keyword)

; Block parameters
(block_parameters
  "|" @punctuation.bracket
  (identifier) @variable.parameter
  "|" @punctuation.bracket)

; JSON Props options in hash pairs
(pair
  key: (simple_symbol) @operator
  (#match? @operator "^:(partial|cache|defer|locals|as|key|fragment|placeholder|auto|manual)$"))

; String values passed to json methods
(call
  receiver: (identifier) @_json
  arguments: (argument_list (string) @string)
  (#eq? @_json "json"))

; Variable values passed to json methods
(call
  receiver: (identifier) @_json
  arguments: (argument_list (identifier) @string)
  (#eq? @_json "json"))

; Instance variable values
(call
  receiver: (identifier) @_json
  arguments: (argument_list (instance_variable) @string)
  (#eq? @_json "json"))

; Method calls as values
(call
  receiver: (identifier) @_json
  arguments: (argument_list (call method: (identifier) @function))
  (#eq? @_json "json"))

; Comments
(comment) @comment

; Strings
(string) @string

; Numbers
(integer) @number
(float) @number

; Basic literals
(true) @constant.builtin
(false) @constant.builtin
(nil) @constant.builtin
(self) @variable.builtin

; Symbols
(simple_symbol) @string.special

; Basic operators
"=" @operator
"==" @operator
"!=" @operator

; Punctuation
"(" @punctuation.bracket
")" @punctuation.bracket
"[" @punctuation.bracket
"]" @punctuation.bracket
"{" @punctuation.bracket
"}" @punctuation.bracket
"," @punctuation.delimiter
"." @punctuation.delimiter
