prompt_segment() {
  local bg=$1
  local fg=$2
  local text=$3
  local next_bg=$4

  if [[ -n "$next_bg" ]]; then
    echo -n "%K{$bg}%F{$fg}$text%K{$next_bg}%F{$bg}%f"
  else
    echo -n "%K{$bg}%F{$fg}$text%k%F{$bg}%f"
  fi
}

build_prompt() {
  local user_bg=215
  local dir_bg=255
  local user_fg=130
  local dir_fg=243
  local user="${(C)USER}"
  local dir="%~"

  local git_branch="$(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null)"
  local git_bg=211
  local git_fg=162

  local fade=(225 211 162)

  prompt_segment $user_bg $user_fg "♥ ${user}♥ " 223

  prompt_segment 223 0 "" $dir_bg

  prompt_segment $dir_bg $dir_fg "$dir" ${fade[1]}


  for ((i = 1; i <= ${#fade[@]}; i++))
  do
    if (( i == 2 )) && [[ -n "$git_branch" ]]
    then
      prompt_segment $git_bg $git_fg " ${git_branch}" $git_bg
    fi

    local v=${fade[i]}
    local nextBg=${fade[i+1]:-}
    prompt_segment $v 0 "" $nextBg
  done

  # End prompt
  echo -n "%F{117} ✦%f "
}

PROMPT='%F{209}%K{215}$(build_prompt)'
