# Catppuccin Latte Bright: the high-contrast Latte below with its background
# shades moved one step lighter (base #eff1f5->#fafafc, mantle #e6e9ef->#eff1f5,
# crust #dce0e8->#e6e9ef). Accents and surfaces unchanged.
# === CATPPUCCIN-LATTE (LIGHT) ===
# Segment backgrounds are the Catppuccin hues darkened (lightness only, hue and
# saturation kept) until the #fafafc text on them reaches >= 5:1 WCAG contrast.
# The stock latte accents only gave 2.3-2.8:1, which read as muted-on-muted.
# Was -> now: lavender #7287fd -> #0b58f1 (blue), yellow #df8e1d -> #8e5a12,
# green #40a02b -> #2e741f, red #d20f39 -> #cb0e37, grey #9ca0b0 -> #62667a.
# The flat right prompt reuses these as foregrounds on #fafafc, so it gets the
# same contrast.
typeset -g POWERLEVEL9K_DIR_BACKGROUND='#0b58f1'            # catppuccin blue #1e66f5, darkened (was lavender #7287fd)
typeset -g POWERLEVEL9K_DIR_FOREGROUND='#fafafc'            # catppuccin bg (off-white)
typeset -g POWERLEVEL9K_DIR_SHORTENED_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_DIR_ANCHOR_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_VCS_CLEAN_BACKGROUND='#2e741f'      # catppuccin green #40a02b, darkened
typeset -g POWERLEVEL9K_VCS_CLEAN_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_VCS_MODIFIED_BACKGROUND='#8e5a12'   # catppuccin yellow #df8e1d, darkened
typeset -g POWERLEVEL9K_VCS_MODIFIED_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_VCS_UNTRACKED_BACKGROUND='#2e741f'  # catppuccin green #40a02b, darkened
typeset -g POWERLEVEL9K_VCS_UNTRACKED_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_VCS_CONFLICTED_BACKGROUND='#cb0e37' # catppuccin red #d20f39, darkened
typeset -g POWERLEVEL9K_VCS_CONFLICTED_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_VCS_LOADING_BACKGROUND='#62667a'    # catppuccin overlay0 #9ca0b0, darkened
typeset -g POWERLEVEL9K_VI_MODE_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_VI_MODE_NORMAL_BACKGROUND='#62667a'
typeset -g POWERLEVEL9K_VI_MODE_NORMAL_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_VI_MODE_VISUAL_BACKGROUND='#62667a'
typeset -g POWERLEVEL9K_VI_MODE_VISUAL_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_VI_MODE_INSERT_BACKGROUND='#62667a'
typeset -g POWERLEVEL9K_VI_MODE_INSERT_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_VI_MODE_OVERWRITE_BACKGROUND='#8e5a12'
typeset -g POWERLEVEL9K_OS_ICON_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_OS_ICON_BACKGROUND='#62667a'
# ASDF version managers
typeset -g POWERLEVEL9K_ASDF_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_ASDF_BACKGROUND='#62667a'
typeset -g POWERLEVEL9K_ASDF_RUBY_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_ASDF_RUBY_BACKGROUND='#cb0e37'      # red
typeset -g POWERLEVEL9K_RBENV_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_RBENV_BACKGROUND='#cb0e37'          # red
typeset -g POWERLEVEL9K_PYENV_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_PYENV_BACKGROUND='#0b58f1'          # blue
typeset -g POWERLEVEL9K_ASDF_PYTHON_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_ASDF_PYTHON_BACKGROUND='#0b58f1'    # blue
typeset -g POWERLEVEL9K_ASDF_GOLANG_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_ASDF_GOLANG_BACKGROUND='#0b58f1'    # blue
typeset -g POWERLEVEL9K_NODENV_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_NODENV_BACKGROUND='#2e741f'         # green
typeset -g POWERLEVEL9K_ASDF_NODEJS_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_ASDF_NODEJS_BACKGROUND='#2e741f'    # green
typeset -g POWERLEVEL9K_ASDF_RUST_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_ASDF_RUST_BACKGROUND='#62667a'
typeset -g POWERLEVEL9K_ASDF_DOTNET_CORE_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_ASDF_DOTNET_CORE_BACKGROUND='#62667a'
typeset -g POWERLEVEL9K_ASDF_FLUTTER_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_ASDF_FLUTTER_BACKGROUND='#62667a'
typeset -g POWERLEVEL9K_ASDF_LUA_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_ASDF_LUA_BACKGROUND='#62667a'
typeset -g POWERLEVEL9K_ASDF_JAVA_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_ASDF_JAVA_BACKGROUND='#62667a'
typeset -g POWERLEVEL9K_ASDF_PERL_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_ASDF_PERL_BACKGROUND='#62667a'
typeset -g POWERLEVEL9K_ASDF_ERLANG_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_ASDF_ERLANG_BACKGROUND='#62667a'
typeset -g POWERLEVEL9K_ASDF_ELIXIR_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_ASDF_ELIXIR_BACKGROUND='#62667a'
typeset -g POWERLEVEL9K_ASDF_POSTGRES_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_ASDF_POSTGRES_BACKGROUND='#62667a'
typeset -g POWERLEVEL9K_ASDF_PHP_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_ASDF_PHP_BACKGROUND='#62667a'
typeset -g POWERLEVEL9K_ASDF_HASKELL_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_ASDF_HASKELL_BACKGROUND='#62667a'
typeset -g POWERLEVEL9K_GO_VERSION_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_GO_VERSION_BACKGROUND='#0b58f1'     # blue
typeset -g POWERLEVEL9K_NODE_VERSION_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_NODE_VERSION_BACKGROUND='#2e741f'   # green
typeset -g POWERLEVEL9K_PHP_VERSION_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_PHP_VERSION_BACKGROUND='#62667a'
typeset -g POWERLEVEL9K_JAVA_VERSION_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_JAVA_VERSION_BACKGROUND='#62667a'
typeset -g POWERLEVEL9K_LARAVEL_VERSION_FOREGROUND='#fafafc'
typeset -g POWERLEVEL9K_LARAVEL_VERSION_BACKGROUND='#62667a'
typeset -g P10K_GIT_META_COLOR='%F{#fafafc}'
typeset -g P10K_GIT_CLEAN_COLOR='%F{#fafafc}'
typeset -g P10K_GIT_MODIFIED_COLOR='%F{#fafafc}'
typeset -g P10K_GIT_UNTRACKED_COLOR='%F{#fafafc}'
typeset -g P10K_GIT_CONFLICTED_COLOR='%F{#fafafc}'

