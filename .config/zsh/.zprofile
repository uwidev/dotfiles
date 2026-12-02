# Login shells only: TTY login, SSH login, and the shell that starts uwsm.
# Nothing in this file may assume a compositor or a graphical session is up.

# Shared, compositor-agnostic environment. Also sourced by ~/.config/uwsm/env.
# Not every machine has the file, so the source is conditional.
if [[ -r ${XDG_CONFIG_HOME:-$HOME/.config}/shell/env.sh ]]; then
	source "${XDG_CONFIG_HOME:-$HOME/.config}/shell/env.sh"
fi

# pyenv: shims are put on PATH by .zshenv for every shell. This is the
# once-per-login half: shell function, PYENV_SHELL and rehash. Guarded so a
# machine without pyenv does not print an error on login.
if command -v pyenv >/dev/null 2>&1; then
	eval "$(pyenv init - zsh --no-push-path)"
fi

# Colored sudo prompt, only when a real terminal with a usable TERM exists.
if [[ -t 1 && -n ${TERM:-} && ${TERM} != dumb ]]; then
	export SUDO_PROMPT="$(tput setab 1 setaf 7 bold)[sudo]$(tput sgr0) $(tput setaf 6)password for$(tput sgr0) $(tput setaf 5)%p$(tput sgr0): "
fi

# Start the Wayland session on the login VT. `uwsm check may-start` already
# rejects SSH/remote sessions, non-login shells and VTs other than 1.
# The compositor is selected in ~/.config/uwsm/default-id, not here, so
# switching compositors never touches this file. `exec` lets uwsm replace the
# login shell so the session lifecycle is tracked properly.
if command -v uwsm >/dev/null 2>&1 && uwsm check may-start; then
	exec systemd-cat -t uwsm_start uwsm start default
fi
