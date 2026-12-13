(require (prefix-in hx. "helix/commands.scm"))
(require "cogs/util.scm")

(provide git-add)

;;@doc
;; Adds the current file to git	
(define (git-add)
  (hx.run-shell-command "git" "add" (current-path)))
  ; (hx.echo "git" "add" (current-path)))
