########### SETUP #########
# zsh history
export HISTFILE="${XDG_STATE_HOME:-$HOME/.local/state}/zsh/history"
export HISTSIZE=100000
export SAVEHIST=$HISTSIZE
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# The history directory must exist before zsh writes the file.
[[ -d ${HISTFILE:h} ]] || mkdir -p ${HISTFILE:h}

# https://github.com/mattmc3/ez-compinit?tab=readme-ov-file#how-do-i-use-it
zstyle ':plugin:ez-compinit' 'compstyle' 'zshzoo'

# antidote plugin manager
source "${ZDOTDIR:-$HOME}/.antidote/antidote.zsh"
antidote load "${ZDOTDIR:-$HOME}/.zsh_plugins.txt"

# Completions installed outside packages.
fpath=(
	${XDG_CONFIG_HOME:-$HOME/.config}/zsh/completions
	$fpath
)

# Keep the completion dump out of the config directory.
[[ -d "${XDG_CACHE_HOME:-$HOME/.cache}/zsh" ]] || mkdir -p "${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
compinit -d "${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump-$ZSH_VERSION"

# dotfiles
alias dotfiles='/usr/bin/git --git-dir="$HOME/.dotfiles/" --work-tree="$HOME"'
alias dfi=dotfiles
compdef _git dfi # use git comp for alias `dotfiles`

# themeing
eval "$(oh-my-posh init zsh --config "${XDG_CONFIG_HOME:-$HOME/.config}/ohmyposh/config.toml")"

# settings for zsh-history-substring-search
HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_FOUND="bg=yellow,fg=white,bold"
HISTORY_SUBSTRING_SEARCH_PREFIXED=1 # do not glob fuzzy the start of command
HISTORY_SUBSTRING_SEARCH_ENSURE_UNIQUE=1 # absolutely no dupes

# better fzf key bindings
# autoload tells zsh to look for this function on fpath as needed
autoload -U up-line-or-beginning-search
autoload -U down-line-or-beginning-search

# register function for zsh line editor widget
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

# vim-like bindings. KEYTIMEOUT is the Esc disambiguation delay in hundredths
# of a second; the default is 40, 5 makes mode switches feel immediate.
bindkey -v
export KEYTIMEOUT=5
bindkey '^p' up-line-or-beginning-search
bindkey '^n' down-line-or-beginning-search
bindkey '^y' accept-line
bindkey "^[[A" up-line-or-beginning-search
bindkey "^[[B" down-line-or-beginning-search

# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

# init fzf (fuzzy cd)
eval "$(fzf --zsh)"

# dynamically set window title
autoload -Uz add-zsh-hook  # allow custom hook functions for zsh
function xterm_title_precmd () {
	print -Pn -- '\e]2;%n@%m %~\a'
	[[ "$TERM" == 'screen'* ]] && print -Pn -- '\e_\005{g}%n\005{-}@\005{m}%m\005{-} \005{B}%~\005{-}\e\\'
}
#
function xterm_title_preexec () {
	print -Pn -- '\e]2;%n@%m %~ %# ' && print -n -- "${(q)1}\a"
	[[ "$TERM" == 'screen'* ]] && { print -Pn -- '\e_\005{g}%n\005{-}@\005{m}%m\005{-} \005{B}%~\005{-} %# ' && print -n -- "${(q)1}\e\\"; }
}
#
if [[ "$TERM" == (Eterm*|alacritty*|aterm*|foot*|gnome*|konsole*|kterm*|putty*|rxvt*|screen*|wezterm*|tmux*|xterm*) ]]; then
	add-zsh-hook -Uz precmd xterm_title_precmd
	add-zsh-hook -Uz preexec xterm_title_preexec
fi

# foot integration: OSC 7 cwd reporting
# https://codeberg.org/dnkl/foot/wiki#zsh
#
# allows <C-N> (capital N) to spawn new instance of same pwd
function osc7-pwd() {
	emulate -L zsh # also sets localoptions for us
	setopt extendedglob
	local LC_ALL=C
	printf '\e]7;file://%s%s\e\\' $HOST ${PWD//(#m)([^@-Za-z&-;_~])/%${(l:2::0:)$(([##16]#MATCH))}}
}
#
function chpwd-osc7-pwd() {
	(( ZSH_SUBSHELL )) || osc7-pwd
}
add-zsh-hook -Uz chpwd chpwd-osc7-pwd
#
# foot integration: OSC 133 prompt markers
# D closes the previous command, A marks the new prompt, preexec marks the
# command line (B) and the start of its execution (C). Ignored elsewhere.
function prompt-marker-precmd() {
	[[ -t 1 ]] || return
	print -n $'\e]133;D\e\\'
	print -n $'\e]133;A\e\\'
}
function prompt-marker-preexec() {
	[[ -t 1 ]] || return
	print -n $'\e]133;B\e\\'
	print -n $'\e]133;C\e\\'
}
add-zsh-hook -Uz precmd prompt-marker-precmd
add-zsh-hook -Uz preexec prompt-marker-preexec

# init zoxide better cd
export _ZO_EXCLUDE_DIRS="$HOME:/home/private"
eval "$(zoxide init zsh)"

# use neovim over less when viewing man pages
export MANPAGER='nvim +Man!'

###########
# ALIASES #
###########
# Make sudo work with aliases
alias sudo='sudo '

alias adb='HOME="$XDG_DATA_HOME"/android adb'

alias vim=nvim

alias jaex="unzip -O CP932"

# Per xdg-ninja alias to declutter $HOME
alias nvidia-settings='nvidia-settings --config="$XDG_CONFIG_HOME"/nvidia/settings'
alias wget=wget --hsts-file="$XDG_DATA_HOME/wget-hsts"

# yazi wrapper to cd as we navigate
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}
alias yy=y

# better folder navigation
alias ..='cd ..'
alias ...='cd ../..'

# systemd management
alias sys='systemctl'
alias sysu='systemctl --user'
alias ja='journalctl'
alias jab='journalctl -b'
alias jau='journalctl --user'
alias jaub='journalctl --user -b'

# safe-rm replaces rm, and its default behavior does not ask for confirmation,
# so make it ask always.
alias rm='rm -i'

# uv run autocomplete files fix
# https://github.com/astral-sh/uv/issues/8432#issuecomment-2453494736
_uv_run_mod() {
	if [[ "$words[2]" == "run" && "$words[CURRENT]" != -* ]]; then
		_arguments '*:filename:_files'
	else
		_uv "$@"
	fi
}
compdef _uv_run_mod uv

alias ncp=ncmpcpp

alias sm=scrollmsg

alias zhist='nvim "$HISTFILE"'

alias gdu='echo Deprecated, use dua now'

# Keep Rust build output out of the snapshotted home subvolume.
# ~/.cache is its own btrfs subvolume (@timmy-cache) which snapper does not
# snapshot, so target/ churn no longer gets pinned by every home snapshot.
export CARGO_TARGET_DIR="$HOME/.cache/cargo"

# open-webui for oikb. The API key lives in local.zsh (untracked, mode 600).
export OPEN_WEBUI_URL="http://localhost:8080"

# weather
# Current temperature only (one-line)
alias temp='curl -s "wttr.in/elk_grove?format=3"'
alias weather='curl -s "wttr.in/elk_grove"'

# Local, untracked configuration and secrets.
[[ -r "${XDG_CONFIG_HOME:-$HOME/.config}/zsh/local.zsh" ]] && source "${XDG_CONFIG_HOME:-$HOME/.config}/zsh/local.zsh"
