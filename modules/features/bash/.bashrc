#!/usr/bin/env bash
[[ -f $INPUTRC ]] && bind -f "$INPUTRC"
shopt -s autocd
shopt -s direxpand
export HISTFILE="$HOME/.local/state/.bash_history"
# Aliases:
alias o="\$OPENER"
alias e="\$EDITOR"
alias a="touch"
alias sudoe="sudo \$EDITOR"
TODO="\${TODO:-\$HOME/notes/TODO.md}"
_todo() {
  [[ -n "$TODO" ]] && "$EDITOR" "$TODO" || echo "\$TODO is not set."
}
alias todo="\$EDITOR \$TODO"
alias ef="_edit_flake"
_edit_flake() { # search upwards for flake.nix
  [[ -f "flake.nix" ]] && $EDITOR "$@" -- "flake.nix" && return 0
  local dir="$PWD"
  while [[ ! -d "$(realpath -s $dir/.git)" ]] && [[ "$(realpath -s $dir)" != "/" ]]; do
    dir="$dir/.." # continue upwards
    if [[ -f "$dir/flake.nix" ]]; then
      [[ ! -z "$@" ]] && echo "$EDITOR" "$(realpath -s $dir)/flake.nix" -- "$@"
      $EDITOR "$@" -- "$dir/flake.nix"
      return 0 # exit function
    fi
  done
  echo "Abandoned search for flake.nix @ $(realpath -s $dir)"
  return 1
}
_ll() (
  [[ -d "$1" ]] && echo || true
  cd -- "${1:-.}" || return
  local -a files=()
  while IFS= read -r -d '' file; do
    files+=("$file")
  done < <(
    {
      # hidden dirs
      find -L . -mindepth 1 -maxdepth 1 -type d -name '.*' -printf '%f\0' | sort -z
      # visible dirs
      find -L . -mindepth 1 -maxdepth 1 -type d ! -name '.*' -printf '%f\0' | sort -z
      # visible files
      find -L . -mindepth 1 -maxdepth 1 ! -type d ! -name '.*' -printf '%f\0' | sort -z
      # hidden files
      find -L . -mindepth 1 -maxdepth 1 ! -type d -name '.*' -printf '%f\0' | sort -z
    }
  )
  ((${#files[@]})) && ls -hlAU --color=always -d -- "${files[@]}"
  [[ -d "$1" ]] || echo
)
alias ll="_ll"
bind -x '"\C-j": "_ll"'

# <A-z>  ->  cd -
bind '"\ez": "\C-e\C-ucd -\C-m"'
alias cdtmp="cd \$(mktemp -d)"

## Rust
alias cargo-docs="cargo doc --no-deps --open"

## Nix & Home-Manager
alias nsh="_nsh"
_nsh() { # `nix shell` wrapper
    local pkgs=()
    local passthrough=false
    for i in "$@"; do
        if [[ "$i" == "--" ]]; then # all args after "--" will be ran with --command
            passthrough=true
            pkgs+=("--command")
        elif [[ "$passthrough" == true ]]; then
            pkgs+=("$i")
        else
            pkgs+=("nixpkgs#$i")
        fi
    done
    echo "nix shell --impure ${pkgs[*]}"
    nix shell --impure "${pkgs[@]}"
}
alias nr="_nr"
_nr() { # `nix run` wrapper
    echo "nix run --impure nixpkgs#$1 -- ${*:2}"
    nix run --impure "nixpkgs#$1" -- "${@:2}"
}
# query nixpkgs
alias npq="nix search nixpkgs" # run `npq <query> --json | jq` if you're cool
alias npq-desc="_npq_desc"
_npq_desc() {
  nix eval --json "nixpkgs#$1.meta" | jq '.description'
}
# query meta data on a nixpkgs package using jq
alias npq-meta="_npq_meta"
_npq_meta() {
  if [[ -n "$2" ]]; then
    nix eval --json "nixpkgs#$1.meta" | jq "${@:2}"
  else
    nix eval --json "nixpkgs#$1.meta" | jq
  fi
}

alias hm="home-manager"
alias hms="_hms"
_hms() {
    # "$hm" variable is defined in ~/config/home-manager/.profile
    local hm_dir="${hm:-$HOME/.config/home-manager}"
    local flake="" # specify the flake configuration to use
    # home-manager switch to the current $USER configuration
    [[ -n "$USER" ]] && flake="--flake $hm_dir#$USER" || true
    # run `USER="" hms` to disable the automatic flake args
    # or run `USER="<username>" hms` to use a different user configuration
    echo "home-manager switch $flake $@"
    home-manager switch $flake $@
    [[ -f ~/.bashrc ]] && source ~/.bashrc || echo "Couldn't find ~/.bashrc"
}

alias y="_yazi"
bind '"\C-o": "\C-e\C-uy\C-m"' # open yazi with <C-o> keybind
_yazi() {
  export YAZI_START_DIR="$(pwd)"
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  yazi "$@" --cwd-file="$tmp"
  if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
    builtin cd -- "$cwd"
  fi
  rm -f -- "$tmp"
}

# Media
alias mpvm="mpv --no-video"
alias mpvv="mpv --no-audio"

# Ai
alias ai="ollama run \$OLLAMA_MODEL"
alias opencode="_opencode"
_opencode() {
    # run `OLLAMA_MODEL="<model_name>" opencode` to override the default model
    local model="${OLLAMA_MODEL:-$OLLAMA_DEFAULT_AGENT_MODEL}"
    if [[ -n "$model" ]]; then
        echo "ollama launch --model=$model opencode -- $*"
        ollama launch --model="$model" opencode -- "$@"
    else
        ollama launch opencode -- "$@"
    fi
}

alias diff="diff --color=always"
alias grep="grep --color=always"
alias rga="rga --line-number"
alias diff="diff --color=always"
