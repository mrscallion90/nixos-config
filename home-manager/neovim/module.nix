{ ... }:
{
  programs.neovim = {
    enable = true;
    viAlias = true;
    vimAlias = true;

    # initLua =  builtins.readFile ./init.lua;
  };

  home.file.".config/nvim" = {
    source = ./xdg-config;
    recursive = true;
  };

}
