set_fzf_evergarden() {
  if defaults read -g AppleInterfaceStyle 2>/dev/null | grep -q "Dark"; then
    # Evergarden Winter, matching the Neovim dark variant
    export FZF_DEFAULT_OPTS="
	--color=fg:#f8f9e8,bg:#1e2528,hl:#f57f82
	--color=fg+:#f8f9e8,bg+:#262f33,hl+:#f57f82
	--color=border:#4a585c,header:#b3e3ca,gutter:#1e2528
	--color=spinner:#f5d098,info:#b2caed
	--color=pointer:#cbe3b3,marker:#f7a182,prompt:#cbe3b3"
  else
    # Evergarden Spring, matching the Neovim light variant (which keeps a dark background)
    export FZF_DEFAULT_OPTS="
	--color=fg:#f8f9e8,bg:#2b3438,hl:#f57f82
	--color=fg+:#f8f9e8,bg+:#343e43,hl+:#f57f82
	--color=border:#4a585c,header:#b3e3ca,gutter:#2b3438
	--color=spinner:#f5d098,info:#b2caed
	--color=pointer:#cbe3b3,marker:#f7a182,prompt:#cbe3b3"
  fi
}

# Run immediately for new terminal windows/tabs
set_fzf_evergarden

# Re-evaluate before drawing every shell prompt
typeset -ag precmd_functions
if (( ! ${precmd_functions[(I)set_fzf_evergarden]} )); then
  precmd_functions+=(set_fzf_evergarden)
fi

zstyle ':fzf-tab:*' use-fzf-default-opts yes

ZSH_AUTOSUGGEST_STRATEGY=(completion history)

# LSPs like expert-lsp seems to fail to load if fzf is installed
# and since it's not possible to conditionally load a zmodule in zimrc
# this prevents loading the whole zimfw when the shell is not interactive
[[ ! -t 0 || ! -o zle ]] && return

# Download zimfw plugin manager if missing.
if [[ ! -e ${ZIM_HOME}/zimfw.zsh ]]; then
  curl -fsSL --create-dirs -o ${ZIM_HOME}/zimfw.zsh \
      https://github.com/zimfw/zimfw/releases/latest/download/zimfw.zsh
fi

# Install missing modules and update ${ZIM_HOME}/init.zsh if missing or outdated.
if [[ ! ${ZIM_HOME}/init.zsh -nt ${ZIM_CONFIG_FILE:-${ZDOTDIR:-${HOME}}/.zimrc} ]]; then
  source ${ZIM_HOME}/zimfw.zsh init
fi

# Initialize modules.
source ${ZIM_HOME}/init.zsh
