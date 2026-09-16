-- Autocompletion

-- Plugin load
vim.pack.add(
{
  {src="https://github.com/rafamadriz/friendly-snippets"}, -- Dependency
  {src="https://github.com/saghen/blink.lib"}, -- Dependency
  {src="https://github.com/saghen/blink.cmp"},
}
)

local b = require("blink.cmp")
b.download():pwait() -- Downloads the library/exec or sumn
b.setup()
