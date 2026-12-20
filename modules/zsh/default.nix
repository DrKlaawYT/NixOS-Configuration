{ pkgs, ...}:

{
  programs.zsh = {
      enable = true;

      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      shellAliases = {
        ff = "fastfetch --logo aperture";
        f = "fetch";
        ssh-pve = "ssh root@100.105.167.120";
        ssh-media = "ssh drklaaw@100.105.167.121";
        ssh-nextcloud = "ssh drklaaw@100.105.167.122";
        rebuild-hp = "sudo nixos-rebuild switch --flake /etc/nixos#hp";
        upgrade = "sudo nixos-rebuild switch --upgrade";
	matrix = "cmatrix -C magenta -u 10 -b";
	chess = "chess-tui -e /run/current-system/sw/bin/stockfish";
	shizuku = "adb shell /data/app/~~Y4384RD3JKhpmQXo0IgJXQ==/moe.shizuku.privileged.api-A5i5QbT2ZNtjHuGjSTWm5A==/lib/arm64/libshizuku.so";
  minecraft-rust = "mangohud --dlsym appimage-run /home/drklaaw/horizon-launcher-linux-x86_64.AppImage play --instance horizon";
  horizon-launcher = "nix-shell ~/horizon-shell.nix --run 'appimage-run ~/horizon-launcher-linux-x86_64.AppImage'";
  hermes = "sudo -u hermes -H hermes";
      };

      oh-my-zsh = {
        enable = true;
        theme = "minimal";

        plugins = [
            "git"
            "sudo"
            "extract"
            "command-not-found"
            "z"
        ];
      };
    };
}
