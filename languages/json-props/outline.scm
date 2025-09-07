; Outline rules for JSON Props Template files
; Single-match rules to prevent duplicates in buffer symbols

; JSON Props method calls - using specific patterns to avoid overlaps
(call
  receiver: (identifier) @_receiver
  method: (identifier) @name
  (#eq? @_receiver "json")) @item

; Method definitions
(method
  name: (identifier) @name) @item

; Class definitions
(class
  name: (constant) @name) @item

; Module definitions
(module
  name: (constant) @name) @item

; Constant assignments
(assignment
  left: (constant) @name) @item

; Instance variable assignments
(assignment
  left: (instance_variable) @name) @item

; Control flow for navigation
(if) @item
(unless) @item
(case) @item

; Comments for context
(comment) @context
