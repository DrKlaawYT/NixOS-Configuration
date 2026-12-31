{ config, pkgs, inputs, ... }:

{
  boot = {
    kernelPackages = pkgs.linuxPackages_latest;
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    kernelModules = [ "uinput" ];
    plymouth = {
      enable = true;
      theme = "bgrt";
    };
  };

  i18n = {
    defaultLocale = "en_GB.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "en_GB.UTF-8";
      LC_IDENTIFICATION = "en_GB.UTF-8";
      LC_MEASUREMENT = "en_GB.UTF-8";
      LC_MONETARY = "en_GB.UTF-8";
      LC_NAME = "en_GB.UTF-8";
      LC_NUMERIC = "en_GB.UTF-8";
      LC_PAPER = "en_GB.UTF-8";
      LC_TELEPHONE = "en_GB.UTF-8";
      LC_TIME = "en_GB.UTF-8";
    };
  };

  services = {
    udev.extraRules = ''
      KERNEL=="uinput", GROUP="input", TAG+="uaccess"
    '';
    flatpak = {
      enable = true;

      packages = [
        "org.vinegarhq.Sober"
      ];

      update.onActivation = true;
    };
    upower.enable = true;
    displayManager.ly = {
      enable = true;
      settings.tty = 1;
    };
    xserver.xkb = {
      layout = "us";
      variant = "";
    };

    pipewire = {
      enable = true;
      pulse.enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
    };

    tailscale = {
      enable = true;
    };

    ollama.enable = true;

    open-webui = {
      enable = true;
      host = "127.0.0.1";
      port = 8080;
    };

    mullvad-vpn = {
      enable = true;
      gui.enable = true;
    };
  };

  users.users."drklaaw" = {
    isNormalUser = true;
    extraGroups = [ "networkmanager" "wheel" "input" ];
    packages = with pkgs; [];
    shell = pkgs.zsh;
  };

  programs = {
    appimage = {
      enable = true;
      binfmt = true;
    };
    nix-ld = {
      enable = true;
      libraries = with pkgs; [
        alsa-lib
        libxkbcommon
        libpulseaudio
        wayland
        vulkan-loader
        stdenv.cc.cc.lib
        zlib
        openssl
      ];
    };
    niri.enable = true;
    dux-shell.enable = true;
    steam.enable = true;
    zsh.enable = true;
    kdeconnect = {
      enable = true;
      package = pkgs.valent;
    };
  };
  
  environment.systemPackages = with pkgs; [
    vim
    wget
    tree
    zsh
    fastfetch
    figlet
    bonsai
    btop
    bluetui
    inputs.wlctl.packages.${pkgs.stdenv.hostPlatform.system}.default
    wl-clip-persist
    proton-vpn
    proton-vpn-cli
    tor
    monero-cli
    monero-gui
    zip
    unzip
    feh
    mpv
    tailscale
    cowsay
    qrrs
    tmux
    zellij
    mangohud
    gamemode
    ncdu
    libqalculate
    qalculate-qt
    playerctl
    yazi
    bat
    localsend
    goverlay
    zenity
    qbittorrent
    tty-clock
    libreoffice
    appimage-run
    ripgrep
    lazygit
    television
    wiremix
    broot
    presenterm
    ffmpeg
    pnpm
    speedtest-cli
    wine
    libnotify
    nextcloud-client

    cargo
    rustc
    clang
    python3
    go

    ghostty
    ungoogled-chromium
    mullvad-browser
    ddgr
    ollama
    open-webui
    gparted

    xdg-desktop-portal-gtk
    xwayland-satellite
    bibata-cursors
    nautilus
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  console.keyMap = "us";
  time.timeZone = "Europe/London";
  documentation.enable = false;
  hardware.bluetooth.enable = true;
  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;
  hardware.uinput.enable = true;

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  system.stateVersion = "26.05"; # don't touch this

  swapDevices = [
    {
      device = "/swapfile2";
      size = 8192;
    }
  ];
}
