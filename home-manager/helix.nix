{ ... }:
{
  programs.helix = {
    enable = true;
    settings = {
      theme = "base16_terminal";
    };
  };

  # Loads Neovim's Mason LSP
  home.sessionPath = [
    "/home/user/.local/share/nvim/mason/bin"
  ];
}
