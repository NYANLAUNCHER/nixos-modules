c = c
config = config

# Documentation:
#   qute://help/configuring.html
#   qute://help/settings.html
import subprocess
import os
import qutebrowser.api
from qutebrowser.api import interceptor

# Load settings configured via autoconfig.yml
config.load_autoconfig(False)

# Editor settings
c.editor.command = [
    "ghostty",
    "--config-default-files=false",
    "--keybind=clear",
    "--keybind=ctrl+shift+v=paste_from_clipboard",
    "-e",
    "hx",
    "+{line}",
    "{file}",
]
c.editor.encoding = "utf-8"

# Set aliases
c.aliases = {
    "q": "close",# close current instance
    "qa": "quit",# close all instances
    "wqa": "quit --save",# save and close all instances
    "w": "session-save",
    "sd": "session-delete",
    "sl": "session-load",
    "so": "config-source",
    "theme": "config-cycle colors.webpage.darkmode.enabled",# toggle theme
    "enable-javascript": "content.javascript.enabled true",
    "disable-javascript": "content.javascript.enabled false",
}

# Auto save settings
c.auto_save.session = True
c.auto_save.interval = 800

# Set default page
c.url.default_page = "https://search.brave.com/"
c.url.start_pages = "https://search.brave.com/"

# Search engines which can be used via the address bar.  Maps a search
# engine name (such as `DEFAULT`, or `ddg`) to a URL with a `{}`
# placeholder. The placeholder will be replaced by the search term, use
# `{{` and `}}` for literal `{`/`}` braces.  The following further
# placeholds are defined to configure how special characters in the
# search terms are replaced by safe characters (called 'quoting'):  *
# `{}` and `{semiquoted}` quote everything except slashes; this is the
# most   sensible choice for almost all search engines (for the search
# term   `slash/and&amp` this placeholder expands to `slash/and%26amp`).
# * `{quoted}` quotes all characters (for `slash/and&amp` this
# placeholder   expands to `slash%2Fand%26amp`). * `{unquoted}` quotes
# nothing (for `slash/and&amp` this placeholder   expands to
# `slash/and&amp`).  The search engine named `DEFAULT` is used when
# `url.auto_search` is turned on and something else than a URL was
# entered to be opened. Other search engines can be used by prepending
# the search engine name to the search term, e.g. `:open google
# qutebrowser`.
# Type: Dict
c.url.searchengines = {
    'DEFAULT': 'https://search.brave.com/search?q={}',
    #:open /s <site> <query>
    '/s': 'https://search.brave.com/search?q=site%3A{}',
    '/sgh': 'https://search.brave.com/search?q=site%3Agithub.com {}',
    '/gh': 'https://github.com/NYANLAUNCHER?tab=repositories&q={}',# search personal repos
    '/rs': 'https://docs.rs/releases/search?query={}',
    '/nw': 'https://wiki.nixos.org/w/index.php?search={}', # NixOS Wiki
    '/no': 'https://search.nixos.org/options?channel=26.05&query={}&type=options', # NixOS configuration options
    '/np': 'https://search.nixos.org/packages?channel=26.05&query={}', # nixpkgs
    '/yt': 'https://www.youtube.com/results?search_query={}',
    '/od': 'https://odysee.com/$/search?q={}',
    '/symbl': 'https://symbl.cc/en/search/?q={}',
}

# Set download settings
c.downloads.location.remember = False
c.downloads.location.directory = os.getenv('XDG_DOWNLOADS_DIR', '~/tmp/')
c.downloads.remove_finished = 3 #seconds

# Set content settings
c.content.autoplay = False
c.content.pdfjs = False
c.content.blocking.method = 'both'

# Block youtube ads (hopefully)
def filter_yt(info: interceptor.Request):
    """Block given request if necessary"""
    url = info.request_url
    if (
        url.host() == "www.youtube.com"
        and url.path() == "/get_video_info"
        and "&adformat=" in url.query()
    ):
        info.block
interceptor.register(filter_yt)

c.scrolling.bar = "when-searching"

# Theme:
c.colors.webpage.bg = "#e5e9f0" # see: https://www.nordtheme.com/docs/colors-and-palettes#snow-storm
c.colors.webpage.darkmode.enabled = True
c.colors.webpage.preferred_color_scheme = "dark"

# Which cookies to accept. With QtWebEngine, this setting also controls
# other features with tracking capabilities similar to those of cookies;
# including IndexedDB, DOM storage, filesystem API, service workers, and
# AppCache. Note that with QtWebKit, only `all` and `never` are
# supported as per-domain values. Setting `no-3rdparty` or `no-
# unknown-3rdparty` per-domain on QtWebKit will have the same effect as
# `all`. If this setting is used with URL patterns, the pattern gets
# applied to the origin/first party URL of the page making the request,
# not the request URL. With QtWebEngine 5.15.0+, paths will be stripped
# from URLs, so URL patterns using paths will not match. With
# QtWebEngine 5.15.2+, subdomains are additionally stripped as well, so
# you will typically need to set this setting for `example.com` when the
# cookie is set on `somesubdomain.example.com` for it to work properly.
# To debug issues with this setting, start qutebrowser with `--debug
# --logfilter network --debug-flag log-cookies` which will show all
# cookies being set.
# Type: String
# Valid values:
#   - all: Accept all cookies.
#   - no-3rdparty: Accept cookies from the same origin only. This is known to break some sites, such as GMail.
#   - no-unknown-3rdparty: Accept cookies from the same origin only, unless a cookie is already set for the domain. On QtWebEngine, this is the same as no-3rdparty.
#   - never: Don't accept cookies at all.
config.set('content.cookies.accept', 'all', 'chrome-devtools://*')
config.set('content.cookies.accept', 'all', 'devtools://*')

# Value to send in the `Accept-Language` header. Note that the value
# read from JavaScript is always the global value.
# Type: String
config.set('content.headers.accept_language', '', 'https://matchmaker.krunker.io/*')

# User agent to send.  The following placeholders are defined:  *
# `{os_info}`: Something like "X11; Linux x86_64". * `{webkit_version}`:
# The underlying WebKit version (set to a fixed value   with
# QtWebEngine). * `{qt_key}`: "Qt" for QtWebKit, "QtWebEngine" for
# QtWebEngine. * `{qt_version}`: The underlying Qt version. *
# `{upstream_browser_key}`: "Version" for QtWebKit, "Chrome" for
# QtWebEngine. * `{upstream_browser_version}`: The corresponding
# Safari/Chrome version. * `{qutebrowser_version}`: The currently
# running qutebrowser version.  The default value is equal to the
# unchanged user agent of QtWebKit/QtWebEngine.  Note that the value
# read from JavaScript is always the global value. With QtWebEngine
# between 5.12 and 5.14 (inclusive), changing the value exposed to
# JavaScript requires a restart.
# Type: FormatString
user_agents = {
    'https://web.watsapp.com':       'Mozilla/5.0 ({os_info}) AppleWebKit/{webkit_version} (KHTML, like Gecko) {upstream_browser_key}/{upstream_browser_version} Safari/{webkit_version}',
    'https://accounts.google.com/*': 'Mozilla/5.0 ({os_info}; rv:90.0) Gecko/20100101 Firefox/90.0',
    'https://*.slack.com/*':         'Mozilla/5.0 ({os_info}) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/99 Safari/537.36',
}
for k, v in user_agents.items():
    config.set('content.headers.user_agent', v, k)

# Load images automatically in web pages.
config.set('content.images', True, 'chrome-devtools://*')

# Load images automatically in web pages.
config.set('content.images', True, 'devtools://*')

# Enable javascript
config.set('content.javascript.enabled', True)

# Allow websites to show notifications.
# Type: BoolAsk
# Valid values:
#   - true
#   - false
#   - ask
config.set('content.notifications.enabled', False, 'https://www.youtube.com')
config.set('content.notifications.enabled', False, 'https://discord.com')

# Keybinds
config.unbind("gC")
config.unbind("co")

# Scroll page,                  X:    Y:
config.bind("j", "scroll-page   0    0.1")
config.bind("k", "scroll-page   0   -0.1")
config.bind("h", "scroll-page  0.1    0")
config.bind("l", "scroll-page -0.1    0")
config.bind("gg", "scroll-to-perc 0")
config.bind("ge", "scroll-to-perc 100")

config.bind("J", "tab-prev")
config.bind("K", "tab-next")

config.bind("<Ctrl-h>", "home")
# '-s' add space to end
# '-tr' create new tab after current
config.bind("o", "cmd-set-text -s :open")
config.bind("O", "cmd-set-text -s :open -tr")
config.bind("Pp", "open -tr -- {clipboard}")
config.bind("PP", "open -tr -- {primary}")
config.bind("ga", "open -tr")
config.bind("<Ctrl-t>", "open -tr")
config.bind("gA", "open -tr ;; tab-move -")
config.bind("gc", "tab-clone")
config.bind("gC", "tab-clone ;; tab-move -")
config.bind("gO", "open -tr {url:pretty}")

config.bind("gD", "cmd-set-text -s :tab-give")

config.unbind("gb")
config.unbind("gm")
config.bind("gh", "help")
config.bind("gH", "open -tr ;; help")
config.bind("gb", "bookmark-list")
config.bind("b", "cmd-set-text -s :bookmark-load")
config.bind("gM", "tab-move")
config.bind("gs", "open qute://settings")
config.bind(",h", "cmd-set-text -s :help")
config.bind("<Ctrl-q>", "close")

config.bind("<Alt-1>", "tab-focus 1")
config.bind("<Alt-2>", "tab-focus 2")
config.bind("<Alt-3>", "tab-focus 3")
config.bind("<Alt-4>", "tab-focus 4")
config.bind("<Alt-5>", "tab-focus 5")
config.bind("<Alt-6>", "tab-focus 6")
config.bind("<Alt-7>", "tab-focus 7")
config.bind("<Alt-8>", "tab-focus 8")
config.bind("<Alt-9>", "tab-focus 9")
config.bind("<Alt-0>", "tab-focus 10")

config.bind("<Ctrl-o>", "tab-focus last")
c.tabs.select_on_remove = "next"
c.tabs.last_close = "close"
config.bind("<Ctrl-n>", "fake-key <Tab>")
config.bind("<Ctrl-p>", "fake-key <Shift-Tab>")

#view yt/od playlists in mpv
config.bind(",v", "spawn --detach mpv --force-window=yes {url}")
config.bind(";v", "hint links spawn --detach mpv --force-window=yes {hint-url}")
config.bind(";m", "hint links spawn --detach mpv --no-video {hint-url}") # play music

#hide tabs and cmdline
config.bind("xf", "config-cycle tabs.show always never;; config-cycle statusbar.show always never;; config-cycle scrolling.bar when-searching never")
config.bind("-", "zoom-out")
config.bind("=", "zoom-in")
config.bind("+", "zoom")
config.bind("<Ctrl-j>", "tab-move -")
config.bind("<Ctrl-k>", "tab-move +")

def bind(key, command, modes):
    for mode in modes:
        config.bind(key, command, mode=mode)

def unbind(key, modes):
    for mode in modes:
        config.bind(key, "nop", mode=mode)

## Readline-style bindings
m=["insert"]
bind("<Alt-e>",  "edit-text",                           modes=m) # open text prompt in text editor
bind("<Ctrl-m>", "fake-key <Enter>",                    modes=m) # return
bind("<Ctrl-h>", "fake-key <Backspace>",                modes=m) # backspace
bind("<Ctrl-a>", "fake-key <Home>",                     modes=m) # go to start
bind("<Ctrl-e>", "fake-key <End>",                      modes=m) # go to end
bind("<Ctrl-f>", "fake-key <Ctrl-Right>",               modes=m) # go forward a word
bind("<Ctrl-b>", "fake-key <Ctrl-Left>",                modes=m) # go back a word
bind("<Ctrl-w>", "fake-key <Ctrl-backspace>",           modes=m) # delete last word
bind("<Alt-d>",  "fake-key <Ctrl-Shift-Right><Delete>", modes=m) # delete next word
bind("<Ctrl-u>", "fake-key <Shift-Home><Delete>",       modes=m) # delete to start
bind("<Ctrl-k>", "fake-key <Shift-End><Delete>",        modes=m) # delete to end
m=["command", "prompt"]
bind("<Ctrl-m>", "command-accept",          modes=m)
bind("<Ctrl-h>", "rl-backward-delete-char", modes=m)
bind("<Ctrl-a>", "rl-beginning-of-line",    modes=m)
bind("<Ctrl-e>", "rl-end-of-line",          modes=m)
bind("<Ctrl-f>", "rl-forward-word",         modes=m)
bind("<Ctrl-b>", "rl-backward-word",        modes=m)
bind("<Ctrl-w>", "rl-backward-kill-word",   modes=m)
bind("<Alt-d>",  "rl-kill-word",            modes=m)
bind("<Ctrl-u>", "rl-unix-line-discard",    modes=m)
bind("<Ctrl-k>", "rl-kill-line",            modes=m)

## Completion
unbind("<Ctrl-p>", modes=m)
unbind("<Ctrl-n>", modes=m)
bind("<Ctrl-p>", "completion-item-focus prev", modes=m)
bind("<Ctrl-n>", "completion-item-focus next", modes=m)
