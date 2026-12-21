vim.pack.add(
  {
    -- Colorscheme
    {src="https://github.com/vague2k/vague.nvim"},
    {src="https://github.com/nyoom-engineering/oxocarbon.nvim"},
    {src="https://github.com/kungfusheep/mfd.nvim"}, -- Monochrome theme
    {src="https://github.com/bjarneo/pixel.nvim"}, -- Adaptive theme
  }
)

-- Colorscheme/appearance
function set_transparent()
  vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
  -- Add other groups if needed, like SignColumn or LineNr
  vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
  vim.api.nvim_set_hl(0, "LineNr", { bg = "none" })
end

-- vim.cmd("colorscheme vague")
-- vim.cmd("colorscheme oxocarbon")
vim.cmd("colorscheme industry") -- nice contrast
-- vim.cmd("colorscheme mfd-lumon") -- neon blue
-- vim.cmd("colorscheme mfd-stealth") -- eyestrain-friendly green
-- vim.cmd("colorscheme mfd-blackout") -- pure black
-- vim.cmd("colorscheme mfd-flir-fusion") -- lava
-- vim.cmd("colorscheme pixel") -- pixel, adapts to terminal theme
-- vim.cmd("colorscheme retrobox") -- readability
-- vim.cmd("colorscheme koehler") -- contrast
-- vim.cmd("colorscheme morning") -- light theme

set_transparent()

-- Status bar
vim.cmd(":hi statusline guibg=NONE") -- Transparent status line
vim.opt.laststatus = 0 -- hide bottom status bar
vim.opt.winbar = "%f %m %= %l:%c" -- top status bar : [Filename] [Modified flag] [Right-aligned line:column]
-- vim.opt.cmdheight = 0 -- Another part of status bar hidden until needed
