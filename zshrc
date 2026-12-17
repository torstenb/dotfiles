# Homebrew location and command-line tools
export HOMEBREW_PREFIX="${HOMEBREW_PREFIX:-/opt/homebrew}"
export PATH="$HOMEBREW_PREFIX/bin:$PATH"

# Save command history for reuse across terminal sessions
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt APPEND_HISTORY

# Activate mise tool environment
eval "$("$HOME/.local/bin/mise" activate zsh)"

# Initialize Starship prompt
eval "$(starship init zsh)"

# Initialize Zsh's completion system
autoload -Uz compinit
compinit

# Explicitly set keybindings to either Emacs/Bash or vim
bindkey -e # Emacs/Bash-style shortcuts
# bindkey -v # Vim shortcuts

# Optional short name for a detailed listing; leaves ls available.
alias ll='lsd -lh --group-directories-first'
alias lla='lsd -lhA --group-directories-first'
alias ls='lsd -h --group-directories-first'
alias lsa='lsd -hA --group-directories-first'

# Optional replacement of vim command
alias vi='nvim'
alias vim='nvim'

# Enable fuzzy history search and file selection
source <(fzf --zsh)

# Suggest commands from history as faint text
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#6c7086'
source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

# Highlight commands and syntax; load after other shell integrations
source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

