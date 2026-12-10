{nixpkgs, ...} @ inputs: let
  inherit (nixpkgs) lib;
  inherit (builtins) attrNames readDir;
  inherit (lib) nixosSystem genAttrs;
  inherit (inputs.self.utils) recursivelyImport;
  inherit (inputs.self) aspects;
  hosts = attrNames (readDir ./sys);
  user = "hayley";
  setupHost = modules:
    nixosSystem {
      specialArgs = {
        inherit inputs;
      };
      inherit modules;
    };
  userModule = ./users/${user}.nix;
  homeModule = import ./homeModule.nix user;
  hostAspects = host: import ./sys/${host}/aspects.nix aspects;
in
  genAttrs hosts (
    host:
      setupHost (
        [
          ./options.nix
          {
            networking.hostName = host;
          }
          ./sys/${host}
          homeModule
          userModule
          {
            nixpkgs.overlays = [inputs.self.overlays.input-pkgs];
          }
        ]
        ++ (recursivelyImport (hostAspects host))
      )
  )
