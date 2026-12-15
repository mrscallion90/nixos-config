-- Keybinds
-- Helix-like keybinds
local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Keep the selection after indenting
map("x", "<", "<gv", opts)
map("x", ">", ">gv", opts)

-- File navigation
-- map("n", "gh", "0", { desc = "Start of line" }) -- This one is used by mini.diff, figure that out
map("n", "gl", "$", { desc = "End of line" })
map("n", "gs", "^", { desc = "First word of line" })
map("n", "ge", "G", { desc = "End of file" })
map("n", "gg", "gg", { desc = "Start of file" })
map("n", "<leader>y", 'ggVG"+y', { desc = "Yank file to System Clipboard" })

-- LSP actions
map("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
map("n", "gr", vim.lsp.buf.references, { desc = "Find references" })
map("n", "<leader>k", vim.lsp.buf.hover, { desc = "Hover documentation" })
map("n", "<leader>a", vim.lsp.buf.code_action, { desc = "Code action" })
map("n", "<leader>r", vim.lsp.buf.rename, { desc = "Rename symbol" })

-- Diagnostics
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic", })
map("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic", })
