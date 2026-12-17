-- Plugin Load
vim.pack.add(
  {
    {src="https://github.com/mason-org/mason.nvim"}, -- LSP Binaries Manager
    {src="https://github.com/neovim/nvim-lspconfig"}, -- Pre-configured LSP settings
  }
)

-- Plugin Setup
require("mason").setup()
-- nvim-lspconfig doesnt need .setup() it seems

-- Enable LSP
vim.lsp.enable(
{
  "superhtml", -- HTML
  "phpantom_lsp", -- PHP
  "laravel_lsp", -- Laravel LSP, prolly works fine alongside phpantom_lsp
  "ruff", -- Python
  "clangd", -- C & C++
  "nil", -- Nix
  "asm_lsp", -- Assembly, FASM
  -- "fish-lsp", -- Fish Shell
  -- "nimlangserver", -- Nim
  -- "tinymist", -- Typst
  -- "zls", -- Zig Lang
  -- "rust-analyzer", -- Rust
}
)
