; init.scm
; Ran after helix.scm, used to load plugins.
; All top-level functions will be available as typed commands.

;; Plugins ;;
(require "languages.scm")
(require "cogs/splash.scm")
(when (equal? (command-line) '("hx"))
  (show-splash))
(require "cogs/git.scm")
(require "cogs/xxd.scm")
(require "cogs/zoom/zoom.scm")
