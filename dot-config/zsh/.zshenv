# ~/.config/zsh/.zshenv
# Loaded by every zsh (login, interactive or not), so keep it cheap and
# side-effect free: environment variables only, no aliases, no prompt.
#
# ZDOTDIR is normally set system-wide in /etc/zsh/zshenv. The line below is a
# fallback so this config still works if that file is not installed.
export ZDOTDIR="${ZDOTDIR:-$HOME/.config/zsh}"

# XDG base directories, PATH, ZVM
[ -f "$ZDOTDIR/env.sh" ] && . "$ZDOTDIR/env.sh"

# Machine-specific overrides (optional, not tracked)
[ -f "$HOME/.shell_local" ] && . "$HOME/.shell_local"
