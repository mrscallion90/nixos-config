-- Self explanatory, multicursors since nixpkgs gay and doesnt have 0.13.0 out yet
-- Could use nvs/nvf, which lets you download binaries but whatever, nix-ld or sumn

-- Plugin load
vim.pack.add(
{
  {src="https://github.com/jake-stewart/multicursor.nvim"},
}
)

require("multicursor-nvim").setup()

-- Plugin Setup
local map = vim.keymap.set
local mc = require("multicursor-nvim")

map({"n", "x"}, "C", function() mc.lineAddCursor(1) end)
map({"n"     }, "s", function() mc.matchAddCursor(1) end)
map({"n", "x"}, ",", function() mc.clearCursors()   end)
