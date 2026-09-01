set_fzf_rosepine() {
  if defaults read -g AppleInterfaceStyle 2>/dev/null | grep -q "Dark"; then
    # Rosé Pine Main (Dark)
    export FZF_DEFAULT_OPTS="
	--color=fg:#908caa,bg:#191724,hl:#ebbcba
	--color=fg+:#e0def4,bg+:#26233a,hl+:#ebbcba
	--color=border:#403d52,header:#31748f,gutter:#191724
	--color=spinner:#f6c177,info:#9ccfd8
	--color=pointer:#c4a7e7,marker:#eb6f92,prompt:#908caa"
  else
    # Rosé Pine Dawn (Light)
    export FZF_DEFAULT_OPTS="
	--color=fg:#797593,bg:#faf4ed,hl:#d7827e
	--color=fg+:#575279,bg+:#f2e9e1,hl+:#d7827e
	--color=border:#dfdad9,header:#286983,gutter:#faf4ed
	--color=spinner:#ea9d34,info:#56949f
	--color=pointer:#907aa9,marker:#b4637a,prompt:#797593"
  fi
}

# Run immediately for new terminal windows/tabs
set_fzf_rosepine

# Re-evaluate before drawing every shell prompt
typeset -ag precmd_functions
if (( ! ${precmd_functions[(I)set_fzf_rosepine]} )); then
  precmd_functions+=(set_fzf_rosepine)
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
