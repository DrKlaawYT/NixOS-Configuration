{ pkgs, ...}:

{
  programs.zsh = {
      enable = true;

      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      shellAliases = {
        ff = "fastfetch";
        f = "fetch";
        s = "ssh drklaaw@100.105.167.121";
        rebuild-hp = "sudo nixos-rebuild switch --flake /etc/nixos#hp";
        upgrade = "sudo nixos-rebuild switch --upgrade";
	matrix = "cmatrix -C magenta -u 10 -b";
	chess = "chess-tui -e /run/current-system/sw/bin/stockfish";
	shizuku = "adb shell /data/app/~~Y4384RD3JKhpmQXo0IgJXQ==/moe.shizuku.privileged.api-A5i5QbT2ZNtjHuGjSTWm5A==/lib/arm64/libshizuku.so";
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
