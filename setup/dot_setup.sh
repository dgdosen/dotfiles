# scripting test - link files based on shell type?
# - link files based on all files?
# - link files based on folders and environment!

# bin
[ ! -L "$HOME/.bin" ] && ln -sfnv ~/.dotfiles/.bin ~/.bin

# Parent dirs that don't exist on a fresh Mac; the sqlua/db_ui and bearcli links
# below fail without them.
mkdir -p ~/.local/bin ~/.local/share/nvim

# Stale links from the pre-XDG layout. git and tmux ignore dangling symlinks and
# fall through to ~/.config, so these are cosmetic — but only remove a link that
# still points into ~/.dotfiles, never a real file the user put there.
for stale in "$HOME/.gitconfig" "$HOME/.tmux.conf"; do
  if [ -L "$stale" ] && case "$(readlink "$stale")" in "$HOME/.dotfiles/"*) true;; *) false;; esac; then
    rm -v "$stale"
  fi
done

# dotfiles
ln -sfnv ~/.dotfiles/.androidrc  ~/.androidrc
ln -sfnv ~/.dotfiles/.bash_profile  ~/.bash_profile
ln -sfnv ~/.dotfiles/.bashrc  ~/.bashrc
ln -sfnv ~/.dotfiles/.dotrc ~/.dotrc
ln -sfnv ~/.dotfiles/.gemrc ~/.gemrc
ln -sfnv ~/.dotfiles/.p10k.zsh  ~/.p10k.zsh
ln -sfnv ~/.dotfiles/phoenix.js  ~/.phoenix.js
ln -sfnv ~/.dotfiles/.pomorc ~/.pomorc
ln -sfnv ~/.dotfiles/.prettierrc ~/.prettierrc
ln -sfnv ~/.dotfiles/.pryrc ~/.pryrc
ln -sfnv ~/.dotfiles/.rubocop.yml ~/.rubocop.yml
ln -sfnv ~/.dotfiles/.ruby-version ~/.ruby-version

# database support in neovim
DB_SOURCE="$HOME/.dotfiles/local/share/nvim/sqlua"
ln -sfnv "$DB_SOURCE" "$HOME/.local/share/nvim/sqlua"
ln -sfnv "$DB_SOURCE" "$HOME/.local/share/db_ui"

# tmux. The config lives at ~/.config/tmux/tmux.conf (XDG); ~/.tmux stays
# because TPM hardcodes ~/.tmux/plugins as its install path.
[ ! -L "$HOME/.tmux" ] && ln -sfnv ~/.dotfiles/.tmux ~/.tmux
# ln -sfnv ~/.dotfiles/.tmux-theme-gruvbox.conf ~/.tmux-theme-gruvbox.conf

# vim/nvim
[ ! -L "$HOME/.vim" ] && ln -sfnv ~/.dotfiles/.vim ~/.vim
[ ! -L "$HOME/.vim_nvim" ] && ln -sfnv ~/.dotfiles/.vim_nvim ~/.vim_nvim
[ ! -L "$HOME/.nvim" ] && ln -sfnv ~/.dotfiles/.nvim ~/.nvim
ln -sfnv ~/.dotfiles/.vimrc ~/.vimrc

# zsh
[ ! -L "$HOME/.zsh" ] && ln -sfnv ~/.dotfiles/.zsh ~/.zsh
[ ! -L "$HOME/.zsh_customizations" ] && ln -sfnv ~/.dotfiles/.zsh_customizations ~/.zsh_customizations
ln -sfnv ~/.dotfiles/.zshrc ~/.zshrc

# launchd jobs touch marker files here. Do NOT create dotfiles_primary in it on
# a new machine — only the one machine that commits submodule bumps gets that.
[ ! -d "$HOME/.cron_support" ] && mkdir ~/.cron_support

# config files
[ ! -d "$HOME/.config" ] && mkdir ~/.config
[ ! -d "$HOME/.config/karabiner" ] && mkdir ~/.config/karabiner
[ ! -L "$HOME/.config/alacritty" ] && ln -sfnv ~/.dotfiles/.config/alacritty ~/.config/alacritty
[ ! -L "$HOME/.config/ghostty" ] && ln -sfnv ~/.dotfiles/.config/ghostty ~/.config/ghostty
# git: config + ignore both live under ~/.config/git. Do not re-add a
# ~/.gitconfig link — git ignores ~/.config/git/config when ~/.gitconfig exists.
[ ! -L "$HOME/.config/git" ] && ln -sfnv ~/.dotfiles/.config/git ~/.config/git
[ ! -L "$HOME/.config/nvim" ] && ln -sfnv ~/.dotfiles/nvim_dgd ~/.config/nvim
[ ! -L "$HOME/.config/smug" ] && ln -sfnv ~/.dotfiles/.config/smug ~/.config/smug
[ ! -L "$HOME/.config/tmux" ] && ln -sfnv ~/.dotfiles/.config/tmux ~/.config/tmux
[ ! -L "$HOME/.config/lazygit" ] && ln -sfnv ~/.dotfiles/.config/lazygit ~/.config/lazygit
[ ! -L "$HOME/.config/rex" ] && ln -sfnv ~/.dotfiles/.config/rex ~/.config/rex  # Rex terminal: init.lua keymaps
[ ! -L "$HOME/.config/opencode" ] && ln -sfnv ~/.dotfiles/.config/opencode ~/.config/opencode
ln -sfnv ~/.dotfiles/.config/karabiner/karabiner.json ~/.config/karabiner/karabiner.json
# fish + ack links dropped 2026-10-06 (both uninstalled; configs left in repo).

# pi coding agent (~/.pi/agent). The authored config lives in ~/.dotfiles/.pi/agent
# and is linked item-by-item rather than as a whole directory, because pi keeps
# auth.json (credentials), trust.json, sessions/, npm/ and models-store.json in
# the same directory; per-item links keep that state local by construction.
# pi writes settings.json in place (writeFileSync), so that symlink survives.
# models.json holds hand-written custom providers (e.g. the Tailscale-hosted Qwen
# on the Mac Studio); its apiKey is a dummy placeholder, so it's safe to track.
# If a real (non-link) file/dir already occupies a target path, warn instead of
# letting `ln` nest the link inside it; merge it into the repo copy and re-run.
mkdir -p ~/.pi/agent
for item in settings.json models.json AGENTS.md keybindings.json extensions skills prompts themes; do
  src=~/.dotfiles/.pi/agent/$item
  dst=~/.pi/agent/$item
  if [ -L "$dst" ] || [ ! -e "$dst" ]; then
    ln -sfnv "$src" "$dst"
  else
    echo "- WARNING: $dst exists and is not a symlink; merge it into $src and re-run"
  fi
done
# Extensions are NOT auto-installed from settings.json's `packages` at startup,
# so install any that are missing; guarded on the install dir so re-runs are no-ops.
# stdin is redirected so `pi install` can never consume the rest of the list.
if command -v pi >/dev/null && command -v jq >/dev/null; then
  jq -r '.packages[]? // empty' ~/.pi/agent/settings.json | while read -r pkg; do
    name="${pkg#npm:}"
    [ -d "$HOME/.pi/agent/npm/node_modules/$name" ] || pi install "$pkg" </dev/null
  done
fi

# claude code
[ ! -d "$HOME/.claude/scripts" ] && mkdir -p ~/.claude/scripts
ln -sfnv ~/.dotfiles/.claude/scripts/notify.sh ~/.claude/scripts/notify.sh
# Custom status line: the script draws the line and its colors; the config.txt
# holds the SHOW_*/COLOR_MODE toggles it sources. settings.json's statusLine
# runs `bash $HOME/.claude/statusline-command.sh`, so these links must exist.
# Note: if a status line tool rewrites these files by replacing them (rather than
# writing in place), the link turns into a regular file; re-run this to restore it.
ln -sfnv ~/.dotfiles/.claude/statusline-command.sh ~/.claude/statusline-command.sh
ln -sfnv ~/.dotfiles/.claude/statusline-config.txt ~/.claude/statusline-config.txt

# ssh
[ ! -d "$HOME/.ssh" ] && mkdir -p ~/.ssh && chmod 700 ~/.ssh
ln -sfnv ~/.dotfiles/.ssh/config ~/.ssh/config

# bearcli (link Bear.app's CLI into ~/.local/bin)
[ ! -L "$HOME/.local/bin/bearcli" ] && ln -sfnv /Applications/Bear.app/Contents/MacOS/bearcli "$HOME/.local/bin/bearcli"

# project b share
# Canonical anchor used by every project_b script: ~/project_b_share. All those
# scripts reference $HOME/project_b_share (machine-independent); this is the ONE
# place that knows the real Dropbox path — which varies by machine and Dropbox
# install layout (classic "makerboarding Dropbox" vs macOS CloudStorage, with or
# without the "Daniel Dosen" account subfolder). Probe the known locations and
# link the first that exists. Replaces the former ~/dropboxm link.
if [ ! -L "$HOME/project_b_share" ]; then
  for pb in \
    "$HOME/Library/CloudStorage/Dropbox-makerboarding/Daniel Dosen/joined_shares/project_b_share" \
    "$HOME/makerboarding Dropbox/Daniel Dosen/joined_shares/project_b_share" \
    "$HOME/Library/CloudStorage/Dropbox-makerboarding/joined_shares/project_b_share"; do
    if [ -d "$pb" ]; then
      ln -sfnv "$pb" "$HOME/project_b_share"
      break
    fi
  done
fi

# personal documents
# Canonical anchor for the personal Dropbox "_my.documents" root: ~/personal_dropbox_share.
# Same idea as ~/project_b_share above — scripts reference $HOME/personal_dropbox_share and
# this probe is the ONE place that knows the real path, which varies by Dropbox
# install (macOS CloudStorage vs classic "Dropbox (Personal)"). Replaces the
# former ~/pdropbox link.
if [ ! -L "$HOME/personal_dropbox_share" ]; then
  for md in \
    "$HOME/Library/CloudStorage/Dropbox-Personal/_my.documents" \
    "$HOME/Dropbox (Personal)/_my.documents" \
    "$HOME/Dropbox/_my.documents"; do
    if [ -d "$md" ]; then
      ln -sfnv "$md" "$HOME/personal_dropbox_share"
      break
    fi
  done
fi

# project b database utils
[ ! -d "$HOME/.postgres" ] && mkdir ~/.postgres
# ln -sfnv ~/.dotfiles/.postgres/postgres_project_b_reset.sh ~/.postgres/postgres_project_b_reset.sh
# ln -sfnv ~/.dotfiles/.postgres/postgres_project_b_dw_reset.sh ~/.postgres/postgres_project_b_dw_reset.sh
# ln -sfnv ~/.dotfiles/.postgres/postgrestunnel_ssi.pl ~/.postgres/postgrestunnel_ssi.pl
# ln -sfnv ~/.dotfiles/.postgres/postgrestunnel_hendricks.pl ~/.postgres/postgrestunnel_hendricks.pl


# TODO: project b config files
# TODO: is there a way to automate VSCode setup?

