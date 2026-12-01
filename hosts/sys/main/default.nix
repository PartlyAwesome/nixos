{pkgs, ...}: {
  imports = [
    ./hardware
    ./scx.nix
    #./3proxy.nix # proxy for fast ps4 downloads
  ];

  kernel = pkgs.cachyosKernels.linuxPackages-cachyos-latest-lto-zen4;

  system.stateVersion = "25.05";
}
