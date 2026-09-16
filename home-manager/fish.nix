{ ... }:
{
  programs.fish = {
    enable = true; # Need this to load the config below, dunno why but yeah
    interactiveShellInit = ''
      set fish_greeting # Disable greeting

      # nixos stuff (host is derived from the current hostname)
      function nixos-rebuild-shortcut
        set -l host (hostname)
        doas nixos-rebuild switch --flake "$HOME/nixos-config#$host" --show-trace --verbose $argv
      end

      function nixos-rebuild-shortcut-upgrade
        nix flake update --flake "$HOME/nixos-config"
        nixos-rebuild-shortcut --upgrade $argv
      end

      alias nixos-config="$EDITOR $HOME/nixos-config"
      alias nix-search="nix search nixpkgs $argv"

      bind alt-b 'nixos-rebuild-shortcut'
      bind alt-space '$EDITOR .'

      # QOL
      alias lg="lazygit"
      alias xo="xdg-open"
      alias cd="z"
      alias v="nvim"

      # Aesthetics
      alias ls="eza --icons --git"
      alias la="eza --icons --git -a"
      alias ll="eza --icons --git -l"

      # Laravel
      fish_add_path --path "/home/user/.config/herd-lite/bin"

      function music-dl -a ytlink
        set --local WORK_DIR $(pwd)
        cd $(realpath $HOME/Music/* | fzf --prompt "Music Folder to download to:  ")
        yt-dlp -f bestaudio -x "$ytlink"
        cd "$WORK_DIR"
      end

      function music-play
        mpv --shuffle --loop-playlist $(realpath $HOME/Music/* | fzf --prompt "Music Folder: ")
      end

      function fish_prompt -d "Write out the prompt"
          set_color $fish_color_cwd
          printf '%s' (prompt_pwd)
          set_color normal
          printf ' > '
      end

      # yes (the mommy wont read the env for this so whatever, hope an update will fix this)
      set -x -g MOMMY_SWEETIE "sugarbun/honeypie/babyboy/sweetie/#user"
      set -x -g MOMMY_FORBIDDEN_WORDS "user"
      function fish_right_prompt
          mommy -1 -s $status
      end
      alias mommy-toggle="mommy -t" # bcs u need to present to class and share ur screen lmao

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
      fortune | cowsay | lolcat
    '';
  };
}
