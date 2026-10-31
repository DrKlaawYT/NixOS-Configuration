{ config, pkgs, ... }:

{
  boot = {
    kernelPackages = pkgs.linuxPackages_latest;
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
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

    greetd = {
      enable = true;
      settings = {
        default_session = {
          command = "${config.programs.niri.package}/bin/niri-session";
          user = "drklaaw";
        };
      };

      keyd = {
        enable = true;

	keyboards.default = {
          ids = [ "*" ];
            settings = {
              main = {
                "alt.h" = "left";
                "alt.j" = "down";
                "alt.k" = "up";
                "alt.l" = "right";
              };
            };
          };
	};
      };
    };

    tailscale = {
      enable = true;
    };
  };

  users.users."drklaaw" = {
    isNormalUser = true;
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
    shell = pkgs.zsh;
  };

  programs = {
    niri.enable = true;
    dms-shell.enable = true;
    steam.enable = true;
    zsh.enable = true;
  };
  
  services.flatpak.enable = true;
  services.upower.enable = true;

  environment.systemPackages = with pkgs; [
    vim
    wget
    tree
    zsh
    fastfetch
    btop
    bluetui
    zip
    unzip
    feh
    mpv
    tailscale
    cowsay
    qrrs
    tmux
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

    cargo
    rustc
    clang
    python3
    go

    alacritty
    ungoogled-chromium
    ollama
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

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  system.stateVersion = "26.05"; # don't touch this
}
