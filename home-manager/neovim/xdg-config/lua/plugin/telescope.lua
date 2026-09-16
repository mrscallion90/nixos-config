-- File, buffer and grep picker

-- Plugin load
vim.pack.add(
{
  {src="https://github.com/nvim-lua/plenary.nvim"}, -- Depedency
  {src="https://github.com/nvim-telescope/telescope.nvim", version="v0.2.2"},
}
)

require("telescope").setup()

-- Plugin Setup
local map = vim.keymap.set
local opts = { noremap = true, silent = true }
map('n', '<leader>f', ':Telescope find_files<CR>')
map('n', '<leader>g', ':Telescope live_grep<CR>')
map('n', '<leader>b', ':Telescope buffers<CR>')
map('n', '<leader>d', ':Telescope diagnostics<CR>')
