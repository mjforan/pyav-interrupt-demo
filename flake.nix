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
        "aarch64-linux"
        "aarch64-darwin"
      ];
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
      pkgs = forAllSystems (system: nixpkgs.legacyPackages.${system});
      pyav-interrupt-demo = forAllSystems (
        system: pkgs.${system}.python3Packages.callPackage ./package.nix { python = python.${system}; }
      );
      treefmtEval = forAllSystems (
        system:
        treefmt-nix.lib.evalModule pkgs.${system} {
          imports = [ ./treefmt.nix ];
          _module.args.pyav-interrupt-demo = pyav-interrupt-demo.${system};
        }
      );
      python = forAllSystems (
        system:
        pkgs.${system}.python3.override {
          packageOverrides = final: prev: {
            av = prev.av.overridePythonAttrs (oldAttrs: {
              src = pkgs.${system}.fetchFromGitHub {
                owner = "mjforan";
                repo = "PyAV";
                rev = "a4ad0133b13eb84067dc6e8105eb1fc8f8b93c4f";
                hash = "sha256-vCrlozqBMevKIszzH9bngyL2i810YJBPrO40kd0Q/vA=";
              };
            });
          };
        }
      );
      pythonEnv = forAllSystems (
        system:
        (python.${system}.withPackages (
          ps:
          with ps;
          [
            mypy
            ruff
          ]
          ++ pyav-interrupt-demo.${system}.dependencies
        ))
      );
    in
    {

      packages = forAllSystems (system: {
        default = pyav-interrupt-demo.${system};
      });

      devShells = forAllSystems (system: {
        default = pkgs.${system}.mkShell {
          packages = [
            pythonEnv.${system}
          ];
          # Because pyside6 doesn't ship py.typed markers
          shellHook = ''
            export MYPYPATH="${pythonEnv.${system}}/${pkgs.${system}.python3.sitePackages}"
          '';
        };
      });

      formatter = forAllSystems (system: treefmtEval.${system}.config.build.wrapper);
      checks = forAllSystems (system: {
        formatting = treefmtEval.${system}.config.build.check self;
      });
    };
}
