-- Commands
-- sh (helix), read shell output into buffer
vim.api.nvim_create_user_command(
'Sh',
function(opts)
  vim.cmd('read ! ' .. opts.args)
end,
{ nargs = '+', desc = 'Read shell output into buffer' }
)


vim.api.nvim_create_user_command( 'Config',
  function()
    vim.cmd.edit(vim.fn.fnameescape("/home/user/nixos-config"))
  end,
  { nargs = 0, desc = 'Open NixOS config directory' }
)
