#GPG - set
export GPG_TTY=$(tty)
# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Created by Zap installer
[ -f "${XDG_DATA_HOME:-$HOME/.local/share}/zap/zap.zsh" ] && source "${XDG_DATA_HOME:-$HOME/.local/share}/zap/zap.zsh"
plug "zsh-users/zsh-autosuggestions"
plug "zap-zsh/supercharge"
plug "zap-zsh/zap-prompt"
plug "zsh-users/zsh-syntax-highlighting"
plug "romkatv/powerlevel10k"
plug "zsh-users/zsh-completions"
plug "Aloxaf/fzf-tab"
plug "zap-zsh/fzf"
# Load and initialise completion system
autoload -Uz compinit
compinit
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=8"
# 4. Accept the suggestion with Right Arrow or Ctrl+F
bindkey '^f' autosuggest-accept
bindkey '^e' autosuggest-accept

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# --- Zoxide & Fuzzy Finder ---
eval "$(zoxide init zsh)"
source <(fzf --zsh)

# just autocomplete
fpath=(~/.zfunc $fpath)

# --- Aliases for Modern Replacements ---
alias ls="eza --icons --group-directories-first"
alias ll="eza -la --icons --git --group-directories-first"
alias lt="eza --tree --level=2 --icons"
alias cat="bat --paging=never"
alias grep="rg"
alias find="fd"

. "$HOME/.local/share/../bin/env"
# dart-pubs-home
export PATH="$PATH":"$HOME/.pub-cache/bin"

# Java Home
export JAVA_HOME=/usr/lib/jvm/java-26-openjdk
export PATH="$JAVA_HOME/bin:$PATH"

# Android SDK
export ANDROID_HOME=$HOME/Android/Sdk
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools

# omarchy-apple-dev: Swift toolchain's clang must come before system clang for iOS builds
export PATH="$(dirname "$(readlink -f "$(command -v swift)")"):$PATH"

# Flutter SDK
export PATH="$HOME/tools/flutter/bin:$PATH"

# Hermes Agent command
case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) export PATH="$HOME/.local/bin:$PATH" ;; esac
