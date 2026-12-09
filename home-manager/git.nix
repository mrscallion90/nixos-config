{ ... }:
{
  programs.git = {
    enable = true;
    settings  = {
      user = {
        name  = "Naufal Razin";
        email = "naufalrazin.43@gmail.com";
      };
      init.defaultBranch = "main";
      pull.rebase="false";
    };
  };
}
