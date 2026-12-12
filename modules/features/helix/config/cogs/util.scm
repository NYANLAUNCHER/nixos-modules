(require "helix/editor.scm")
(require (prefix-in hx. "helix/commands.scm"))

(provide cd current-path get-language get-helix-data-dir get-helix-config-dir)

;;@doc
;; The absolute path of the file opened in the current buffer
(define (current-path)
  (let* ([focus (editor-focus)]
         [focus-doc-id (editor->doc-id focus)])
    (editor-document->path focus-doc-id)))

;;@doc
;; Change the current working directory.
;; If no arguments are given will cd into the directory of the current file.
;; TODO: Only cd when (parent-name (current-path)) changed
(define (cd [x #f])
  (hx.change-current-directory (or x (parent-name (current-path)))))
; (define (cd [x #f])
;   (let ([target (or x (parent-name (current-path)))])
;     (if (not (equal? target (hx.show-directory)))
;         (hx.push-directory target))))

;;@doc
;; Get the currently set language
;; TODO: Return a string
(define (get-language) (hx.echo "%{language}"))
; (define (get-language) (hx.run-shell-command "echo %{language}"))

;;@doc
;; Get the helix data directory located at $XDG_CONFIG_HOME/helix or ~/.local/share/helix
;; TODO: Attempt getting XDG_DATA_HOME, see: https://mattwparas.github.io/steel/book/builtins/steel_base.html#env-var
(define (get-helix-data-dir)
  (string-append (canonicalize-path "~") "/.local/share/helix"))

;;@doc
;; Get the helix data directory located at $XDG_CONFIG_HOME/helix or ~/.local/share/helix
;; TODO: Attempt getting XDG_CONFIG_HOME, see: https://mattwparas.github.io/steel/book/builtins/steel_base.html#env-var
(define (get-helix-config-dir)
  (string-append (canonicalize-path "~") "/.config/helix"))
