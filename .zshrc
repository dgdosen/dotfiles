# --- Truecolor (24-bit) ---------------------------------------------------
# Set before the p10k instant-prompt block below: p10k gates its truecolor
# path on $COLORTERM (see themes/powerlevel10k/internal/wizard.zsh).
#
# The terminal emulators already export COLORTERM (.config/ghostty/config,
# .config/alacritty/alacritty.toml, .config/kitty/kitty.conf), but a tmux
# *server* started outside one of them -- launchd, ssh, cron, `tmux new -d`
# from a bare shell -- never inherits it, and COLORTERM is not in tmux's
# default update-environment list, so every pane in that server silently
# drops to 256 colors. Re-export here so the shell fixes it either way.
export COLORTERM=truecolor

# Claude Code clamps itself from truecolor down to 256 colors whenever $TMUX
# is set -- a safe default for tmux configs that don't pass 24-bit through.
# Ours does (.tmux.conf: terminal-overrides ",xterm-256color:Tc"), so opt out.
# Checked for truthiness only; any non-empty value disables the clamp.
export CLAUDE_CODE_TMUX_TRUECOLOR=1
# --------------------------------------------------------------------------

# Claude code default mode
export ANTHROPIC_MODEL="claude-opus-5-5"

# Which prompt engine to load: p10k (default), starship or omp (Oh My Posh).
# Switch with `switch-prompt omp` / `switch-prompt starship` / `switch-prompt p10k`.
# PROMPT_ENGINE in the environment wins, so you can try one for a single shell:
#   PROMPT_ENGINE=starship zsh
if [[ -z "$PROMPT_ENGINE" && -r ~/.dotfiles/.prompt-engine ]]; then
  PROMPT_ENGINE="$(<~/.dotfiles/.prompt-engine)"
fi
typeset -g PROMPT_ENGINE="${PROMPT_ENGINE:-p10k}"
# .prompt-engine is shared by every machine; one without oh-my-posh installed
# falls back to p10k instead of ending up with no prompt. Checked by path too,
# because Homebrew may not be on PATH yet this early in startup.
if [[ "$PROMPT_ENGINE" == omp ]] && ! (( $+commands[oh-my-posh] )) \
    && [[ ! -x /opt/homebrew/bin/oh-my-posh && ! -x /usr/local/bin/oh-my-posh ]]; then
  PROMPT_ENGINE=p10k
fi

if [[ "$PROMPT_ENGINE" == p10k ]]; then
  if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
    source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
  fi
fi

date
ZSH=$HOME/.oh-my-zsh
# source "$HOME/.vim/plugged/gruvbox/gruvbox_256palette_osx.sh"

export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES
export XDG_CONFIG_HOME="$HOME/.config"
export ZSH_CUSTOM=$HOME/.zsh_customizations
source $HOME/.zsh_customizations/docker_aliases.sh
source $HOME/.zsh_customizations/working_aliases.sh
source $HOME/.zsh_customizations/pomo_aliases.sh
source $HOME/.zsh_customizations/environment_aliases.sh
source $HOME/.zsh_customizations/git_aliases.sh
source $HOME/.zsh_customizations/color_aliases.sh
source $HOME/.zsh_customizations/covid_aliases.sh
source $HOME/.zsh_customizations/fetch_daily.sh
source $HOME/.zsh_customizations/project_b_aliases.sh
source $HOME/.zsh_customizations/prouductivity_aliases.sh
source $HOME/.zsh_customizations/vim_aliases.sh
source $HOME/.zsh_customizations/mosh.sh

export CORS_ORIGN='*'

# Machine-specific config (copy .machine.env.template to ~/.machine.env)
[[ -f "$HOME/.machine.env" ]] && source "$HOME/.machine.env"

# Private credentials (not in git; chmod 600)
[[ -f "$HOME/.secrets.env" ]] && source "$HOME/.secrets.env"

# Fallback Dropbox detection if .zshrc.local doesn't set them
if [[ -z "$DROPBOX_PERSONAL" ]]; then
  if [[ -d "$HOME/Dropbox (Personal)" ]]; then
    export DROPBOX_PERSONAL="$HOME/Dropbox (Personal)"
  elif [[ -d "$HOME/Library/CloudStorage/Dropbox-Personal" ]]; then
    export DROPBOX_PERSONAL="$HOME/Library/CloudStorage/Dropbox-Personal"
  fi
fi

if [[ -z "$DROPBOX_BUSINESS" ]]; then
  if [[ -d "$HOME/makerboarding Dropbox" ]]; then
    export DROPBOX_BUSINESS="$HOME/makerboarding Dropbox"
  elif [[ -d "$HOME/Library/CloudStorage/Dropbox-makerboarding" ]]; then
    export DROPBOX_BUSINESS="$HOME/Library/CloudStorage/Dropbox-makerboarding"
  fi
fi

alias zshconfig="vim ~/.zshrc"
alias tailscale="/Applications/Tailscale.app/Contents/MacOS/Tailscale"


export NVIM_DAY="$HOME/.vim_nvim/config/colors_day.vimrc"
export NVIM_NIGHT="$HOME/.vim_nvim/config/colors_night.vimrc"

export APPEARANCE='dark'
# export APPEARANCE='light'

# if [[ "$APPEARANCE" == "dark" ]]
# then
#   # echo 'appearance defaults to dark'
#   appearance_dark
# else
#   # echo 'appearance set to light'
#   appearance_light
# fi

# Set to this to use case-sensitive completion
# CASE_SENSITIVE="true"

if [[ "`uname`" == "Darwin" ]]
then
  # echo 'darwin oh-my-zsh'
  # NOTE: removing zsh-syntax-highlighting and zsh-autosuggestions here - as they're loaded via homebrew
  plugins=(git git-extras lol powify dgdosen brew docker capistrano gem zeus tmux vi-mode common-aliases )
  # plugins=(git git-extras lol powify dgdosen brew docker capistrano gem zeus tmux vi-mode common-aliases zsh-syntax-highlighting zsh-autosuggestions )
else
  # echo 'linux oh-my-zsh'
  plugins=(git git-extras lol powify dgdosen docker capistrano gem zeus tmux vi-mode common-aliases zsh-syntax-highlighting)
fi

export DISABLE_AUTO_TITLE=true


# Run oh-my-zsh's periodic self-update (a `git fetch` to github.com) in the
# background instead of blocking startup — the default mode prompts/fetches
# inline and was intermittently hanging new Alacritty windows.
zstyle ':omz:update' mode background

source $ZSH/oh-my-zsh.sh
# source ~/.zsh/func/zsh_git_timer.sh

unsetopt correct_all

# Customize to your needs...
# DGD customizations

# set vim as the default editor
export EDITOR=nvim
set -o vi


# SSI data:
export PROJECT_B_RAKE_ENVIRONMENT="development"
export PROJECT_B_DEVELOPMENT_CONFIG_LOCATION="$HOME/dev/project_b/config/"
export PROJECT_B_CONFIG_LOCATION="$HOME/dev/project_b/config/"
export PROJECT_B_DOWNLOAD_LOCATION="$HOME/Downloads/download/"
export MB_CONNECTION="{\"adapter\":\"postgresql\", \"encoding\":\"unicode\", \"database\":\"mb_shared_scoreboard_app_development\", \"pool\": \"5\", \"username\":\"postgres\"}"
export MB_DATABASE="mb_shared_scoreboard_app_development"

# homebrew go support
# export GOVERSION=$(brew list go | head -n 1 | cut -d '/' -f 6)
# export GOVERSION="1.16.1"
# export GOROOT=$(go env GOROOT)
# export GOROOT=$(brew --prefix)/Cellar/go/$GOVERSION/libexec
export GOROOT="$(brew --prefix golang)/libexec"
export GOPATH="$HOME/dev/go"
export PATH="$HOME/.cabal/bin:$PATH"
export PATH=$PATH:$GOPATH/bin
# where is GOROOT set?
export PATH=$PATH:$GOROOT/bin

# export GOOGLE_APPLICATION_CREDENTIALS=$HOME/.site-visit-workers-cloud-8706f85a3286.json
# export GOOGLE_APPLICATION_CREDENTIALS="$HOME/.site-visit-workers-cloud-8706f85a3286.json"
export PATH=$PATH:$HOME/dev/flutter/bin
export PATH="$PATH:$HOME/bin"
export PATH="$PATH:$HOME/.bin"
export PATH="$HOME/.local/bin:$PATH"
export PATH="/Users/dgdosen/.bun/bin:$PATH"

export PYTHONPATH="$HOME/dev/forecasting"

# Digitial Ocean API (doctl)
export DIGITALOCEAN_ENABLE_BETA=1

# Google Cloud/Kubernetes API (gcloud)
export REGION=us-east1
export MACHINE_TYPE=n1-standard-1

# Setting fd as the default source for fzf
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'

# calc time since last commit
# export SINCE_LAST_COMMIT="$(prompt_grb_scm_time_since_commit)"

# add a line to the prompt
# PROMPT=$PROMPT"
# > "

# docker
# eval "$(docker-machine env default)"

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"

test -r /Users/dgdosen/.opam/opam-init/init.zsh && . /Users/dgdosen/.opam/opam-init/init.zsh > /dev/null 2> /dev/null || true

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
if [[ "$PROMPT_ENGINE" == p10k ]]; then
  [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
fi


# source platform specific zsh path
source "${HOME}/.zsh/.zshrc-`uname`-`uname -m`-path"
# source platform speicifc zsh (must come last?)
source "${HOME}/.zsh/.zshrc-`uname`"
export PATH="/usr/local/opt/openjdk/bin:$PATH"

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/Users/dgdosen/.pyenv/versions/miniforge3-4.10.3-10/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/Users/dgdosen/.pyenv/versions/miniforge3-4.10.3-10/etc/profile.d/conda.sh" ]; then
        . "/Users/dgdosen/.pyenv/versions/miniforge3-4.10.3-10/etc/profile.d/conda.sh"
    else
        export PATH="/Users/dgdosen/.pyenv/versions/miniforge3-4.10.3-10/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<
export PATH="/opt/homebrew/opt/postgresql@18/bin:$PATH"
export PATH="/opt/homebrew/opt/sqlite/bin:$PATH"

# Prompt engine: exactly one of these takes the prompt.
if [[ "$PROMPT_ENGINE" == starship ]]; then
  command -v starship >/dev/null && eval "$(starship init zsh)"
elif [[ "$PROMPT_ENGINE" == omp ]]; then
  # Oh My Posh: config in .config/oh-my-posh/config.yaml. Its palette follows
  # the active theme: the name of the file the .p10k-theme symlink points at
  # (catppuccin-latte, gruvbox_dark, ...) is also the palette name.
  # switch-theme re-exports this in idle Rex panes.
  export POSH_PALETTE="${$(readlink ~/.dotfiles/.p10k-theme):t:r}"
  eval "$(oh-my-posh init zsh --config ~/.dotfiles/.config/oh-my-posh/config.yaml)"
else
  # Only source Powerlevel10k if not already sourced and file exists
  [[ -f "$ZSH_CUSTOM/themes/powerlevel10k/powerlevel10k.zsh-theme" ]] && source "$ZSH_CUSTOM/themes/powerlevel10k/powerlevel10k.zsh-theme"
fi
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# Terminal color support
# export TERM=term-256color
# alias ls='ls -G'
# alias grep='grep --color=always'

# configurationfor vi_mode within zsh and P10K
# Fix vi mode detection for Powerlevel10k
# Skipped for Oh My Posh: its init wraps zle-keymap-select and zle-line-init
# to re-render the vimode segment, and redefining them here would undo that.
if [[ "$PROMPT_ENGINE" != omp ]]; then
  function zle-keymap-select {
    zle reset-prompt
  }
  zle -N zle-keymap-select

  function zle-line-init {
    zle reset-prompt
  }
  zle -N zle-line-init

  # Make sure we start in insert mode
  function zle-line-finish {
    zle reset-prompt
  }
  zle -N zle-line-finish
fi
export KEYTIMEOUT=1
bindkey -M viins 'jk' vi-cmd-mode
bindkey -M viins 'kj' vi-cmd-mode
# required my claude_code
export DISABLE_AUTOUPDATE=1

# Source Claude Code theme preference
[[ -f ~/.dotfiles/.claude-theme ]] && source ~/.dotfiles/.claude-theme

# Added by Windsurf
export PATH="/Users/dgdosen/.codeium/windsurf/bin:$PATH"

# edit-command-line
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line

# pnpm
export PNPM_HOME="/Users/dgdosen/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# setting default 'smug project b root'
export SMUG_PROJECT_B_ROOT="$HOME/dev/project_b_api"


# Added by Antigravity CLI installer
export PATH="/Users/dgdosen/.local/bin:$PATH"
