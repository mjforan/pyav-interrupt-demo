{ pkgs, ... }:
{
  projectRootFile = "flake.nix";
  programs.black.enable = true;
  programs.ruff-check.enable = true;
  programs.nixfmt.enable = true;
  programs.mypy.enable = true;
}
