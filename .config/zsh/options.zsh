autoload -Uz compinit && compinit
autoload -U colors && colors

# enviroment variables
export PATH="$HOME/.local/share/nvim/mason/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"
export EDITOR="nvim"
export VISUAL="nvim"

# bind gpg-agent to this TTY if gpg commands are used
export GPG_TTY=$(tty)

# history
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000

# fix useless space in right prompt
ZLE_RPROMPT_INDENT=0

# https://zsh.sourceforge.io/Doc/Release/Options.html
setopt \
  AUTOCD \
  AUTO_PUSHD \
  EXTENDED_GLOB \
  EXTENDED_HISTORY \
  HIST_FIND_NO_DUPS \
  HIST_IGNORE_ALL_DUPS \
  HIST_IGNORE_SPACE \
  HIST_REDUCE_BLANKS \
  HIST_SAVE_NO_DUPS \
  INTERACTIVE_COMMENTS \
  NO_BEEP \
  NO_FLOW_CONTROL \
  PUSHD_IGNORE_DUPS \
  PUSHD_SILENT \
  SHARE_HISTORY

# plugins
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
