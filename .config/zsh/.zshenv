# Read by every zsh invocation: login, interactive, scripts, `ssh host cmd`.
# Keep this file minimal: no output, no TTY assumptions.

# XDG base directories. /etc/zsh/zshenv sets XDG_CONFIG_HOME with a trailing
# slash, so strip it here.
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME%/}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"

# /etc/zsh/zshenv builds ZDOTDIR from that slashed value, leaving doubled
# slashes. Harmless for lookup, but normalize so messages stay readable.
if [ -n "${ZDOTDIR:-}" ]; then
    ZDOTDIR="${ZDOTDIR%/}"
    ZDOTDIR="${ZDOTDIR:gs#//#/#}"
    export ZDOTDIR
fi

# pyenv: every shell gets the cheap shims entry. The expensive half
# (`pyenv init`, which defines the function, sets PYENV_SHELL and refreshes
# shims) runs once per login in .zprofile.
export PYENV_ROOT="${XDG_DATA_HOME}/pyenv"
typeset -U path
path=("$PYENV_ROOT/shims" $path)
export PATH

# Local ssh-agent socket, unless one is already set (forwarded connection).
if [[ -z ${SSH_AUTH_SOCK:-} && -S ${XDG_RUNTIME_DIR:-/run/user/$UID}/ssh-agent.socket ]]; then
    export SSH_AUTH_SOCK="${XDG_RUNTIME_DIR:-/run/user/$UID}/ssh-agent.socket"
fi
