-- Any plugins your FYP need

-- Plugin load
vim.pack.add(
{
  -- Markdown
  {src='https://github.com/nvim-treesitter/nvim-treesitter'}, -- Depedency for render-markdown
  {src='https://github.com/MeanderingProgrammer/render-markdown.nvim'},

  {src='https://github.com/folke/todo-comments.nvim'},
}
)

require('render-markdown').setup()
require('todo-comments').setup()

-- Plugin Setup
local map = vim.keymap.set
map('n', '<leader>t', ':TodoQuickFix<CR>')
