{ pkgs, ... }:
{
  # Programs with no configs
  home.packages = with pkgs; [
    # Packages in root enviroment already: helix, tmux
    # unstable.pkg

    # Work/school
    libreoffice-still
    kdePackages.kolourpaint

    # Streaming/Recording
    obs-studio # Might have to create a module for this guy for settings tho

    # CLI Stuff
    fastfetch btop
    mpv yt-dlp ffmpeg-full
    tree fzf wl-clipboard tldr
    zoxide bat fd ripgrep eza
    mpc # debug music player daemon

    # Helpful GUI
    kdePackages.filelight

    # heh ( ͡° ͜ʖ ͡°) 
    proton-vpn

    # Password Manager
    bitwarden-desktop

    # Development
    ollama # Local AI/MCP stuff | qwen2.5:7b
    nodejs_22 pnpm # npx for deepseek-harness
    ungoogled-chromium
    lazygit

    # Gaming
    lutris protonplus # sailing the seas
    steam 
    prismlauncher # minecraft
  ];
}
