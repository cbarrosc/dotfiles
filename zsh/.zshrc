#Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

#OH MY ZSH and Themes
source ~/dotfiles/zsh/omz.zsh

# ---- FZF -----
source ~/dotfiles/zsh/fzf.zsh

#  ----- Syntax highlight  -----
source ~/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# ----- Bat (better cat) -----
source ~/dotfiles/zsh/bat.zsh

# ---- Eza (better ls) -----
source ~/dotfiles/zsh/eza.zsh

# thefuck alias
source ~/dotfiles/zsh/thefuck.zsh

# ---- Zoxide (better cd) ----
#eval "$(zoxide init zsh)"

#alias cd="z"

# --- Yazi Setup ---

export EDITOR=nvim

function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

export NVM_DIR="$HOME/.nvm"
  [ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
  [ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"  # This loads nvm bash_completion

export JAVA_HOME="$SDKMAN_CANDIDATES_DIR/java/current"

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
alias neo="source ~/neoenv/.venv/bin/activate && neo"
# Created by `ngen` on 2026-03-19 12:43:49
# ==========================================

# SECRETOS Y CONFIG LOCAL (No en Git)
# ==========================================
if [[ -f ~/.tokens ]]; then
    source ~/.tokens
fi
export NGEN_HOME="/Users/camilo.barros/.ngen"
export PATH="$PATH:$NGEN_HOME/bin"
