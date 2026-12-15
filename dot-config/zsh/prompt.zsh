# ~/.config/zsh/prompt.zsh
# Self-contained two-line prompt, no framework dependencies:
#   ╭─ user@host [cwd](git) <duration>
#   ╰λ
# Uses zsh built-ins (add-zsh-hook, prompt escapes) plus plain git(1).

setopt PROMPT_CR PROMPT_SP PROMPT_SUBST

autoload -Uz add-zsh-hook

# --- command duration (shown only if >= 2s) ---
typeset -g _cmd_start=$SECONDS
typeset -g _duration_info=''

_prompt_preexec() { _cmd_start=$SECONDS }
_prompt_precmd() {
  local -i d=$(( SECONDS - _cmd_start ))
  if (( d >= 2 )); then
    _duration_info=" %F{244}${d}s%f"
  else
    _duration_info=''
  fi
}
add-zsh-hook preexec _prompt_preexec
add-zsh-hook precmd _prompt_precmd

# --- git status: branch + staged + unstaged + ahead/behind + stash ---
typeset -g _git_info=''

_prompt_git() {
  _git_info=''
  local branch=$(git symbolic-ref --quiet --short HEAD 2>/dev/null)
  [[ -z $branch ]] && { branch=$(git rev-parse --short HEAD 2>/dev/null); [[ -z $branch ]] && return }

  local staged='' unstaged='' ahead='' behind='' stash='' counts
  git diff --quiet --cached 2>/dev/null || staged='+'
  git diff --quiet 2>/dev/null || unstaged='!'
  if counts=($(git rev-list --left-right --count @{upstream}...HEAD 2>/dev/null)); then
    (( counts[2] > 0 )) && ahead='>'
    (( counts[1] > 0 )) && behind='<'
  fi
  [[ -n $(git stash list 2>/dev/null) ]] && stash='$'

  _git_info=" %F{135}(${branch}${staged}${unstaged}${ahead}${behind}${stash})%f"
}
add-zsh-hook precmd _prompt_git

# --- nix-shell indicator: show [nix-shell] when inside a nix shell ---
# IN_NIX_SHELL is set by nix-shell (pure/impure) and nix develop; evaluated at
# prompt render time so direnv-based nix shells are picked up too.
_nix_shell_info() {
  if [[ -n $IN_NIX_SHELL ]]; then
    print -P ' %F{81}[nix-shell]%f'
  fi
}

# --- the prompt itself ---
# %n user, %m short host, %~ cwd with ~ collapsed
PS1=$'%F{220}╭─%F{34}%n%F{40}@%F{46}%m %F{154}[%~]%f$(_nix_shell_info)${_git_info}${_duration_info}\n%F{154}╰λ%f '
RPS1=''
