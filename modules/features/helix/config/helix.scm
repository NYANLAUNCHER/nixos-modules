; helix.scm
; Loaded before all other modules, used for custom editor logic and user config.
; Only functions exposed by provide will be available as typed commmands.
(require "helix/editor.scm")
(require (prefix-in hx. "helix/commands.scm"))
(require "helix/ext.scm") (provide eval-buffer evalp)
(require "helix/static.scm")
(provide wonly
         rotate_selection_contents_backward
         rotate_selection_contents_forward)
(require "cogs/util.scm") (provide cd current-path get-language)

;; Events ;;
(register-hook 'document-focus-lost
               (lambda (_) (cd)))
(register-hook 'document-opened
               (lambda (_) (cd)))

;; Commands ;;
(provide Q Qa W Wa)
;;@doc
;; Alias to :quit!
(define (Q) (hx.quit!))
;;@doc
;; Alias to :quit-all!
(define (Qa) (hx.quit-all!))
;;@doc
;; Alias to :write
(define (W) (hx.write))
;;@doc
;; Alias to :write-all
(define (W) (hx.write-all))
;;@doc
;; Print 'ls -l' info on the current file
(define (file-info) (hx.run-shell-command "ls -l %{file_path_absolute}"))
