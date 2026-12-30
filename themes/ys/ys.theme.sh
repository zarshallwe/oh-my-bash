#! bash oh-my-bash.module

# Based on Yad Smood's ys theme for Oh My Zsh.
# https://github.com/ohmyzsh/ohmyzsh/blob/master/themes/ys.zsh-theme

PROMPT_DIRTRIM=0

function _omb_theme_ys_vcs {
  local SCM SCM_BRANCH SCM_DIRTY=0 SCM_STATE SCM_PREFIX SCM_SUFFIX SCM_CHANGE
  scm
  case $SCM in
    git)
      _omb_prompt_git_status_enabled || return 0
      SCM_BRANCH=$(_omb_prompt_git symbolic-ref --short -q HEAD 2>/dev/null) ||
        SCM_BRANCH=$(_omb_prompt_git rev-parse --short HEAD 2>/dev/null) || return 0
      local flags=(--porcelain)
      [[ $SCM_GIT_IGNORE_UNTRACKED == true ]] && flags+=(--untracked-files=no)
      [[ $(_omb_prompt_git status "${flags[@]}" 2>/dev/null) ]] && SCM_DIRTY=1
      ;;
    hg) hg_prompt_vars ;;
    svn) svn_prompt_vars ;;
    *) return 0 ;;
  esac

  # Expand repository names as data when Bash renders the prompt.
  _omb_theme_ys_branch=${SCM_BRANCH:-$SCM_CHANGE}
  PS1+=" on ${_omb_prompt_navy}$SCM:${_omb_prompt_teal}"'${_omb_theme_ys_branch}'
  if ((SCM_DIRTY)); then
    PS1+=" ${_omb_prompt_brown}x"
  else
    PS1+=" ${_omb_prompt_green}o"
  fi
  PS1+=$_omb_prompt_normal
}

function _omb_theme_PROMPT_COMMAND {
  local status=$? reset=$_omb_prompt_normal user_color=$_omb_prompt_teal
  if ((EUID == 0)); then
    user_color=$_omb_prompt_black$_omb_prompt_background_olive
  fi

  PS1="\n${_omb_prompt_bold_navy}#$reset $user_color\u$reset @ ${_omb_prompt_green}\h$reset"
  PS1+=" in ${_omb_prompt_bold_olive}\w$reset"
  _omb_theme_ys_vcs
  if [[ ${VIRTUAL_ENV-} && ${OMB_PROMPT_SHOW_PYTHON_VENV-true} == true ]]; then
    PS1+=" $_omb_prompt_green"'${VIRTUAL_ENV##*/}'"$reset"
  fi
  PS1+=' [\t] '
  ((status)) && PS1+="C:$_omb_prompt_brown$status$reset"
  PS1+="\n${_omb_prompt_bold_brown}$ $reset"
}

_omb_util_add_prompt_command _omb_theme_PROMPT_COMMAND
