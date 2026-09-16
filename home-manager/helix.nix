# Fallback editor if neovim fails lol
# maybe add yazi
{ ... }:
{
  programs.helix = {
    enable = true;
    settings = {
      theme = "ataraxia";
    };
  };
}

