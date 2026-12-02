-- Catppuccin Latte with its background shades one step lighter (base #fafafc).
-- Matches the terminal theme catppuccin-latte-bright (alacritty/kitty/ghostty/tmux).
-- Same approach as catppuccin-mocha-crust.lua: load Latte (with the
-- high-contrast accent overrides from plugins/ui.lua) and remap its background
-- shades in every highlight group. Surfaces and accents are unchanged.
local remap = {
  [0xeff1f5] = 0xfafafc, -- base    editor background
  [0xe6e9ef] = 0xeff1f5, -- mantle  sidebars, statusline
  [0xdce0e8] = 0xe6e9ef, -- crust
}

-- Call catppuccin's loader directly: a nested `:colorscheme` inside a colors
-- file is silently ignored (Neovim blocks recursive colorscheme loads).
vim.o.background = "light"
require("catppuccin").load("latte")

for name, hl in pairs(vim.api.nvim_get_hl(0, {})) do
  if not hl.link then
    local changed = false
    for _, key in ipairs({ "bg", "fg", "sp" }) do
      local new = hl[key] and remap[hl[key]]
      if new then
        hl[key] = new
        changed = true
      end
    end
    if changed then vim.api.nvim_set_hl(0, name, hl) end
  end
end

vim.g.colors_name = "catppuccin-latte-bright"
