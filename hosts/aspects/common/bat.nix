{pkgs, ...}: {
  home-pkgs = with pkgs; [
    yq-go
    prettier
  ];
  hm.programs.bat = {
    enable = true;
    extraPackages = [
      pkgs.bat-extras.core
    ];
  };
}
