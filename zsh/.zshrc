# Load Pure
fpath+=("$(brew --prefix)/share/zsh/site-functions")

autoload -U promptinit; promptinit
prompt pure

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# No theme since using starship
ZSH_THEME=""

# Fixes conda error
export CRYPTOGRAPHY_OPENSSL_NO_LEGACY=1
export PATH="$HOME/.local/bin:$PATH"

# zsh completions
fpath+=${ZSH_CUSTOM:-${ZSH:-~/.oh-my-zsh}/custom}/plugins/zsh-completions/src
autoload -U compinit && compinit

# Plugins
plugins=(git zsh-autosuggestions fast-syntax-highlighting zsh-autocomplete )
source $ZSH/oh-my-zsh.sh

# Aliases
alias ls="eza --icons --colour -G -l -ahB"

# History
SAVEHIST=1000
HISTFILE=~/.zsh_history

# NVIM
export EDITOR='nvim'

# tmuxifier
export PATH="$HOME/.tmuxifier/bin:$PATH"
eval "$(tmuxifier init -)"

# NVM
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# yazi
function yy() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

# redis cli completions
compdef '_dispatch redis-cli_completion redis-cli' valkey-cli

export PATH=$PATH:/home/chris/.spicetify

export TERM=xterm-256color

# pyenv
export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init --path)"
eval "$(pyenv init -)"


# terminal shell integration
test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"

export JAVA_HOME=/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home

eval "$(op completion zsh)"; compdef _op op

export ANDROID_HOME=$HOME/Library/Android/sdk
export PATH=$PATH:$ANDROID_HOME/emulator
export PATH=$PATH:$ANDROID_HOME/platform-tools

