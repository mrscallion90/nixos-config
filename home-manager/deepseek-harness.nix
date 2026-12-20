{ pkgs, ... }:
{
  # Enabled through inputs.dsh-nix.homeManagerModules.dsh (imported in
  # default.nix). Use the Nixpkgs build of DSH because it matches the
  # plugin peer range used by dsh-pet.
  programs.dsh = {
    enable = true;
    package = pkgs.deepseek-harness;

    profiles.headless = {
      plugins = [
        "@deepseek-ai/dsh-base"
        "@deepseek-ai/dsh-headless"
        # Ponytail for DSH (was @chonwai/dsh-ponytail)
        "github:Chonwai/dsh-rein#50f7335700540cd8aad3e5f0dd95317e1a693e0c"
        # Token Saver
        "https://github.com/LoveDoLove/dsh-token-saver/releases/download/v1.0.7/dsh-token-saver-1.0.7.tgz"
      ];
      specsHash = "sha256-cNEiIn5JyhhJvYu1QoJvR3VhpfLuw9nhwAL1hrBSNPI=";
    };

    profiles.web = {
      plugins = [
        "@deepseek-ai/dsh-base"
        "@deepseek-ai/dsh-web-app"
        "github:Chonwai/dsh-rein#50f7335700540cd8aad3e5f0dd95317e1a693e0c"
        "https://github.com/LoveDoLove/dsh-token-saver/releases/download/v1.0.7/dsh-token-saver-1.0.7.tgz"
      ];
      specsHash = "sha256-cNEiIn5JyhhJvYu1QoJvR3VhpfLuw9nhwAL1hrBSNPI=";
    };
  };
}
