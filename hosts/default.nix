{nixpkgs, ...} @ inputs: let
  inherit (nixpkgs) lib;
  inherit (builtins) attrNames readDir;
  inherit (lib) nixosSystem flatten genAttrs;
  inherit (inputs.self.utils) recursivelyImport;
  inherit (inputs.self) aspects;
  hosts = attrNames (readDir ./sys);
  user = "hayley";
  setupHost = modules:
    nixosSystem {
      specialArgs = {
        inherit inputs;
      };
      modules = flatten modules;
    };
  userModule = ./users/${user}.nix;
  homeModule = import ./homeModule.nix user;
  hostAspects = host: import ./sys/${host}/aspects.nix aspects;
in
  genAttrs hosts (
    host:
      setupHost
      [
        ./options.nix
        {
          networking.hostName = host;
        }
        ./sys/${host}
        homeModule
        userModule
        (recursivelyImport (hostAspects host))
      ]
  )
