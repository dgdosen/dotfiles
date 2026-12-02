-- Auto-load theme based on ~/.dotfiles/.nvim-theme file
local theme_file = vim.fn.expand("~/.dotfiles/.nvim-theme")

-- Default theme if file doesn't exist
local default_theme = "gruvbox"

-- Read theme from file
local function load_theme()
  local file = io.open(theme_file, "r")
  if file then
    local theme = file:read("*line")
    file:close()

    if theme and theme ~= "" then
      -- Map theme names to nvim colorscheme names
      local theme_map = {
        ["gruvbox_dark"] = "gruvbox",
        ["gruvbox-dark"] = "gruvbox",
        ["gruvbox_light"] = "gruvbox",
        ["gruvbox-light"] = "gruvbox",
        ["catppuccin-mocha"] = "catppuccin-mocha",
        ["catppuccin-mocha-dark"] = "catppuccin-mocha-dark",
        ["catppuccin-mocha-crust"] = "catppuccin-mocha-crust",
        ["catppuccin-latte"] = "catppuccin-latte",
        ["catppuccin-latte-bright"] = "catppuccin-latte-bright",
        ["everforest_dark"] = "everforest",
        ["everforest-dark"] = "everforest",
        ["everforest_light"] = "everforest",
        ["everforest-light"] = "everforest",
        ["kanagawa_dark"] = "kanagawa-wave",
        ["kanagawa-dark"] = "kanagawa-wave",
        ["kanagawa_light"] = "kanagawa-lotus",
        ["kanagawa-light"] = "kanagawa-lotus",
        ["merino_dark"] = "github_dark_default",
        ["merino-dark"] = "github_dark_default",
        ["merino_light"] = "github_light_default",
        ["merino-light"] = "github_light_default",
      }

      local colorscheme = theme_map[theme] or theme

      -- Set gruvbox background if needed
      if colorscheme == "gruvbox" then
        if string.match(theme, "light") then
          vim.opt.background = "light"
        else
          vim.opt.background = "dark"
        end
      elseif colorscheme == "everforest" then
        if string.match(theme, "light") then
          vim.opt.background = "light"
        else
          vim.opt.background = "dark"
        end
      end

      -- Apply colorscheme
      local ok, _ = pcall(vim.cmd.colorscheme, colorscheme)
      if not ok then
        vim.cmd.colorscheme(default_theme)
      end
      return
    end
  end

  -- Fallback to default
  vim.cmd.colorscheme(default_theme)
end

-- Load theme after plugins are loaded
vim.api.nvim_create_autocmd("VimEnter", {
  callback = load_theme,
  nested = true,
})
