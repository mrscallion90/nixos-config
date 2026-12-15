-- Supposedly for note-taking but whatever ig

-- Plugin load
vim.pack.add(
{
  -- Markdown
  {src='https://github.com/nvim-treesitter/nvim-treesitter'}, -- Depedency for render-markdown
  {src='https://github.com/MeanderingProgrammer/render-markdown.nvim'},
  {src="https://github.com/xheisenbugx/org.nvim"}, -- Emacs Org Mode
}
)

require('render-markdown').setup()
require("org").setup({
  org_directory = "~/org",
  agenda_files = { "~/org/**/*.org" },
  default_notes_file = "~/org/refile.org",
})
