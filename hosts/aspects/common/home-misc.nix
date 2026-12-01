{pkgs, ...}: {
  home-pkgs = with pkgs; [
    wget
    unzip
    gimp
    nurl
    catppuccin-kde
    # bitwarden-desktop
    bitwarden-cli
    moonlight-qt
    fastfetch
    ffmpeg-full
    pinta
    heroic
    rustdesk-flutter
    davinci-resolve
  ];
}
