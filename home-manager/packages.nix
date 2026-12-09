{ pkgs, ... }:
{
  # Programs with no configs
  home.packages = with pkgs; [
    # Packages in root enviroment already: helix, tmux
    # unstable.pkg

    # Work/school
    libreoffice-stable
    kdePackages.kolourpaint

    # Streaming/Recording
    obs-studio # Might have to create a module for this guy for settings tho

    # CLI Stuff
    fastfetch btop # flex/larp purposes (very important and necessary)
    mpv yt-dlp ffmpeg-full # music
    tree fzf wl-clipboard tldr unzip # actual usage
    zoxide bat fd ripgrep eza # pretty
    fortune lolcat cowsay # funsies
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
    rustc cargo clippy

    # Gaming
    lutris protonplus # sailing the seas
    steam 
    prismlauncher # minecraft
  ];
}
