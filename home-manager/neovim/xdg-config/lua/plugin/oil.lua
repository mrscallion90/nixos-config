-- Emacs like file explorer

-- Plugin load
vim.pack.add(
{
  {src="https://github.com/stevearc/oil.nvim"}, -- Emacs-like file explorer
}
)

require("oil").setup()

-- Plugin Setup
local map = vim.keymap.set
map('n', '<leader>i', ':Oil<CR>')
