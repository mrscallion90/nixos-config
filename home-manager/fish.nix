{ ... }:
{
  programs.fish = {
    enable = true; # Need this to load the config below, dunno why but yeah
    interactiveShellInit = ''
      set fish_greeting # Disable greeting

      # nixos stuff
      alias nixos-rebuild-shortcut="doas nixos-rebuild switch -I nixos-config=$HOME/nixos-config/configuration.nix"
      alias nixos-config="$EDITOR $HOME/nixos-config"
      alias nix-search="nix search nixpkgs $argv"

      bind alt-b 'nixos-rebuild-shortcut'
      bind alt-space '$EDITOR .'


      # Helper
      alias lg="lazygit"
      alias xo="xdg-open"
      alias cd="z"

      # Aesthetics
      alias ls="eza --icons --git"
      alias la="eza --icons --git -a"
      alias ll="eza --icons --git -l"

      function music-dl -a ytlink
        set --local WORK_DIR $(pwd)
        cd $(realpath $HOME/Music/* | fzf --prompt "Music Folder to download to:  ")
        yt-dlp -f bestaudio -x "$ytlink"
        cd "$WORK_DIR"
      end

      function music-play
        mpv --shuffle --loop-playlist $(realpath $HOME/Music/* | fzf --prompt "Music Folder: ")
      end

      # Autostart tmux
      if status is-interactive
          and not set -q TMUX
          # and not set -q KONSOLE_DBUS_SESSION # <-- skip if inside Yakuake, Konsole
          if tmux has-session -t larp
              exec tmux attach-session -t larp
          else
              tmux new-session -s larp
          end
      end

      # End of file init
      zoxide init fish | source
      starship init fish | source
      fortune | cowsay | lolcat
    '';
  };


  programs.starship = {
    enable = true;
    presets = [ "bracketed-segments" ];
    settings = {
      add_newline = true;
      command_timeout = 1300;
      scan_timeout = 50;
      # format = "$all$nix_shell$nodejs$lua$golang$rust$php$git_branch$git_commit$git_state$git_status$dotnet$docker_context\n$username$hostname$directory";
      character = {
        success_symbol = "[](bold green) ";
        error_symbol = "[✗](bold red) ";
      };
    };
  };
}
