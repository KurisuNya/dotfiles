#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

export PATH="$HOME/.local/bin:$PATH"

# ghcup
export PATH="$HOME/.cabal/bin:$HOME/.ghcup/bin:$PATH"

# luarocks
export PATH="$HOME/.luarocks/bin:$PATH"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

if [[ $(ps --no-header --pid=$PPID --format=cmd) != "fish" ]]; then
	if [ -z "$BASH_EXECUTION_STRING" ]; then exec fish; fi
fi
