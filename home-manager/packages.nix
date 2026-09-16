{ pkgs, ... }:
{
  # Programs with no configs
  home.packages = with pkgs; [
    # Packages in root enviroment already: helix, tmux
    # unstable.pkg

    # Work/school
    libreoffice-stable
    kdePackages.kolourpaint
    typst # resume

    # Streaming/Recording
    obs-studio # Might have to create a module for this guy for settings tho
    kdePackages.kdenlive

    # CLI Stuff
    fastfetch btop # flex/larp purposes (very important and necessary)
    mpv yt-dlp ffmpeg-full # music
    dua tree fzf wl-clipboard tldr unzip # actual usage
    zoxide bat fd ripgrep eza # pretty
    fortune lolcat cowsay # funsies
    mpc # debug music player daemon

    # Nix
    dix # diff for nix
    rom # output monitor

    # I want mommy, I want milk, I want to be held, I want to be comforted, and if you do not do all these things immediately, I’ll ruin your life.
    mommy

    # Helpful KDE stuff
    kdePackages.filelight # to see if nixos is bloated or my /home/ dir
    kdePackages.kclock # alarms bcs i am a very important and busy boy

    # heh ( ͡° ͜ʖ ͡°) 
    proton-vpn

    # Password Manager
    bitwarden-desktop

    # Development
    clang-tools gcc # C & clangd
    ollama # Local AI/MCP stuff | qwen2.5:7b
    nodejs_22 pnpm # npx for deepseek-harness
    ungoogled-chromium
    lazygit
    rustup
    asm-lsp # FASM, Assembly
    uv # Python

    # fyp, dont use nixpkgs bcs outdated, use this --> https://laravel.com/php/docs/installation#installing-php
    # php84Packages.composer php84
    # laravel

    alacritty # fallback terminal for niri

    # Gaming
    lutris protonplus # sailing the seas
    steam 
    prismlauncher # minecraft
  ];
}
