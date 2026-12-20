{ ... }:
{
  programs.opencode = {
    enable = true;
    settings = {
      # Dynamic context pruning / token saving
      plugin = [
        "@tarquinen/opencode-dcp@3.2.2"
        "@dietrichgebert/ponytail@5.4.0"
      ];
    };
  };
}
