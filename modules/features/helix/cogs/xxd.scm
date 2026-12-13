(require (prefix-in hx. "helix/commands.scm"))
(require "helix/static.scm")
(require "cogs/util.scm")

;; equivalent macros:
;; "@%|xxd" ; xxd-dump
;; "@%|xxd -r" ; xxd-revert
(provide xxd-dump xxd-revert xxd-save)

;; TODO:
;; 2. Create language definition for "xxd"
;; 1. Automatically toggle language to "xxd" and back

;;@doc
;; Converts the current buffer to xxd hex output.
;; TODO: Set language to xxd to track if revert is safe to run
(define (xxd-dump)
  (select_all)
  (hx.pipe "xxd"))

;;@doc
;; Reverts the xxd output in the current buffer.
;; TODO: Only run on buffers where (get-language) returns "xxd"
(define (xxd-revert)
  (select_all)
  (hx.pipe "xxd -r"))

;;@doc
;; Save buffer as the reverted xxd output
(define (xxd-save)
  (xxd-revert)
  (hx.write))
