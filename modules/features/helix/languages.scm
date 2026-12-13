; languages.scm
; Language-specific configuration. Require this module in init.scm.
; All functions exported with provide will be available as typed commands.
(require "helix/configuration.scm")

;; TODO: Move all functionallity from languages.toml here

;; Steel
(define-lsp "steel-language-server" (command "steel-language-server") (args '()))
(define-language "scheme"
                 (language-servers '("steel-language-server")))
