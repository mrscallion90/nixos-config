{ ... }:
{
  programs.git = {
    enable = true;
    config = {
      user = {
        name  = "Naufal Razin";
        email = "naufalrazin.43@gmail.com";
      };
      init.defaultBranch = "main";
      pull.rebase="false";
    };
  };
}
