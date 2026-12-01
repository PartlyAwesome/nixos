{pkgs, ...}: {
  home-pkgs = with pkgs; [
    proton-vpn
    proton-pass
    proton-authenticator
    protonmail-desktop
  ];
}
