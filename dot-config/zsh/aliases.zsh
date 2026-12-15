# ~/.config/zsh/aliases.zsh
# Common aliases. Sourced by .zshrc; keep dependency-free.

# --- ls: colorized output + human-readable sizes ---
alias ls='ls --color=auto'
alias la='ls -A'            # include dotfiles
alias ll='ls -lh'           # long listing, human-readable sizes
alias l='ls -1A'            # one per line, include dotfiles

# --- grep: colorized matches ---
# (use grep -E/-F instead of the deprecated egrep/fgrep binaries)
alias grep='grep --color=auto'
alias egrep='grep -E --color=auto'
alias fgrep='grep -F --color=auto'

# --- navigation shortcuts ---
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# --- convenience / safety ---
alias mkdir='mkdir -pv'
alias cp='cp -i'
alias mv='mv -i'
alias rm='rm -I'            # prompt once when removing 3+ files (less naggy than -i)
