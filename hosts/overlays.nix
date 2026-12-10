inputs: lib: let
  inherit (lib) filterAttrs mapAttrs;
in {
  input-pkgs = final: prev: let
    system = prev.stdenv.hostPlatform.system;
    inputWithPkgs = filterAttrs (_: input: input ? packages && input.packages ? ${system}) inputs;
  in {
    inputs = mapAttrs (_: input: input.packages.${system}) inputWithPkgs;
  };
}
