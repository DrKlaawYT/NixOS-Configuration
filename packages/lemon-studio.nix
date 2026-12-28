{
  lib,
  appimageTools,
  fetchurl,
  makeDesktopItem,
}:

let
  pname = "lemon-studio";
  version = "2026.12.11.1";

  src = fetchurl {
    url = "https://github.com/ItsAlphaNeon/Lemon-Studio/releases/download/nightly-${version}/LemonStudioNightly.AppImage";
    hash = "sha256-SFURuFycLwIxRRcCTOExcnclW9JYkK9DebAgLNpaWeE=";
  };

  desktopItem = makeDesktopItem {
    name = pname;
    desktopName = "Lemon Studio";
    comment = "Digital Audio Workstation";
    exec = pname;
    icon = "audio-x-generic";
    categories = [
      "AudioVideo"
      "Audio"
      "Midi"
    ];
    terminal = false;
  };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    mkdir -p $out/share/applications
    cp ${desktopItem}/share/applications/* $out/share/applications/
  '';

  meta = {
    description = "Free and open-source digital audio workstation written in Rust";
    homepage = "https://getlemonstudio.app";
    license = lib.licenses.gpl3Plus;
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}
