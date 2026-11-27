# Interactive zsh configuration. Loaded only for interactive shells; the
# environment (XDG dirs, PATH, ZVM) is set in .zshenv.
#
# Load order (see zsh(1)):
#   1. $ZDOTDIR/.zshenv    always
#   2. $ZDOTDIR/.zprofile  login only
#   3. $ZDOTDIR/.zshrc     interactive only
#   4. $ZDOTDIR/.zlogin    login only, after .zprofile
# NOTE: history is NOT affected by ZDOTDIR, HISTFILE must be set explicitly.


[ -f "$HOME/.config/zsh/env.sh" ] && source "$HOME/.config/zsh/env.sh"

if [[ ! -d $XDG_CACHE_HOME/zsh ]]
then
    mkdir -p "$XDG_CACHE_HOME/zsh"
fi
export HISTFILE="$XDG_CACHE_HOME/zsh/zsh_history"


# Install missing modules and update ${ZIM_HOME}/init.zsh if missing or outdated.
if [[ ! ${ZIM_HOME}/init.zsh -nt ${ZIM_CONFIG_FILE} ]]; then
  source ${ZIM_HOME}/zimfw.zsh init
fi

source ${ZIM_HOME}/init.zsh

# Prompt built on Zim's prompt modules (prompt-pwd, git-info, duration-info)
[ -f "$HOME/.config/zsh/prompt.zsh" ] && source "$HOME/.config/zsh/prompt.zsh"

# Shell functions (proxy, ncd)
[ -f "$HOME/.config/zsh/utils.sh" ] && source "$HOME/.config/zsh/utils.sh"



[ -f "$HOME/.shell_local" ] && . "$HOME/.shell_local"
