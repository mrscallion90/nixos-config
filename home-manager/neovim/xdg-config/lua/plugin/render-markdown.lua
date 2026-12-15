-- Supposedly for note-taking but whatever ig

-- Plugin load
vim.pack.add(
{
  -- Markdown
  {src='https://github.com/nvim-treesitter/nvim-treesitter'}, -- Depedency for render-markdown
  {src='https://github.com/MeanderingProgrammer/render-markdown.nvim'},
  -- https://org-nvim.com/
}
)

require('render-markdown').setup()
