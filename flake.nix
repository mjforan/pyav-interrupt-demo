{
  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    treefmt-nix.url = "github:numtide/treefmt-nix";
  };

  outputs =
    {
      self,
      nixpkgs,
      treefmt-nix,
    }:
    let
      supportedSystems = [
        "x86_64-linux"
        "x86_64-darwin"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
      pkgs = forAllSystems (system: nixpkgs.legacyPackages.${system});
      pyav-interrupt-demo = forAllSystems (
        system: pkgs.${system}.python3Packages.callPackage ./package.nix { }
      );
      treefmtEval = forAllSystems (
        system:
        treefmt-nix.lib.evalModule pkgs.${system} {
          imports = [ ./treefmt.nix ];
          _module.args.pyav-interrupt-demo = pyav-interrupt-demo.${system};
        }
      );
    in
    {

      packages = forAllSystems (system: {
        default = pyav-interrupt-demo.${system};
      });

      devShells = forAllSystems (system: {
        default = pkgs.${system}.mkShell {
          packages = pyav-interrupt-demo.${system}.dependencies;
        };
      });

      formatter = forAllSystems (system: treefmtEval.${system}.config.build.wrapper);
      checks = forAllSystems (system: {
        formatting = treefmtEval.${system}.config.build.check self;
      });
    };
}
