; Indentation rules for JSON Props Template files

; Ruby blocks with do...end
(do_block) @indent

; Ruby blocks with braces
(block) @indent

; Method definitions
(method) @indent
(singleton_method) @indent

; Class and module definitions
(class) @indent
(module) @indent

; Control flow structures
(if) @indent
(unless) @indent
(case) @indent
(while) @indent
(until) @indent
(for) @indent

; Exception handling
(begin) @indent
(rescue) @indent
(ensure) @indent

; Array literals
(array) @indent

; Hash literals
(hash) @indent

; JSON Props specific blocks - json.method do...end
(call
  receiver: (identifier) @_receiver
  method: (identifier)
  block: (do_block) @indent
  (#eq? @_receiver "json"))

; JSON Props blocks with arguments - json.array! collection do |item|
(call
  receiver: (identifier) @_receiver
  method: (identifier)
  arguments: (argument_list)
  block: (do_block) @indent
  (#eq? @_receiver "json"))

; Nested JSON Props calls
(call
  receiver: (call
    receiver: (identifier) @_receiver
    (#eq? @_receiver "json"))
  block: (do_block) @indent)

; String interpolation
(interpolation) @indent

; Heredoc
(heredoc_beginning) @indent

; When clauses in case statements
(when) @indent

; Elsif clauses
(elsif) @indent

; Else clauses
(else) @indent

; Lambda expressions
(lambda) @indent

; Proc expressions
(call
  method: (identifier) @_method
  block: (do_block) @indent
  (#match? @_method "^(proc|lambda)$"))
