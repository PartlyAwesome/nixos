{lib, ...}: {
  services.xserver.xkb = {
    layout = lib.mkForce "us";
    variant = lib.mkForce "";
  };

  console.keyMap = lib.mkForce "us";
}
