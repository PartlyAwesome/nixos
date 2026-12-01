{lib, ...}: {
  services.xserver.xkb = {
    layout = lib.mkDefault "gb";
    variant = lib.mkDefault "";
  };

  console.keyMap = lib.mkDefault "uk";
}
