-- Mini series of plugins

-- Plugin load
vim.pack.add(
{
  -- Depedency
  {src='https://github.com/nvim-mini/mini.diff',   version="stable"}, -- mini.git
  {src='https://github.com/nvim-mini/mini.notify', version="stable"}, -- mini.git

  -- Mini series
  {src='https://github.com/nvim-mini/mini.comment',    version="stable"},
  -- {src='https://github.com/nvim-mini/mini.completion', version="stable"}, -- Completion
  {src='https://github.com/nvim-mini/mini-git',        version="stable"}, -- Productivity, maybe? I am used to lazygit
  {src='https://github.com/nvim-mini/mini.icons',    version = 'stable'}, -- Icons since I am lazy to install that system-wide
  {src='https://github.com/nvim-mini/mini.pairs',      version="stable"},
}
)

-- Plugin setup
require("mini.diff").setup() -- Required for mini.git
require("mini.notify").setup() -- Required for mini.git
-- require("mini.completion").setup()
require("mini.git").setup()
require('mini.icons').setup()
require('mini.pairs').setup()
