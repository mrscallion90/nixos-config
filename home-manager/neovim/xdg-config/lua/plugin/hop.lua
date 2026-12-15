-- Jump to a word in buffer

-- Plugin load
vim.pack.add(
  {
    {src="https://github.com/smoka7/hop.nvim"},
  }
)

require("hop").setup()

-- Plugin Setup
local map = vim.keymap.set
map('n', '<leader>w', ':HopWord<CR>')
