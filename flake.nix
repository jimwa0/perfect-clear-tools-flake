{
  description = "Perfect Clear Tools Flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = {
    self,
    nixpkgs,
  }: let
    systems = [
      "x86_64-linux"
      "aarch64-linux"
    ];

    forAllSystems = nixpkgs.lib.genAttrs systems;
  in {
    packages = forAllSystems (system: let
      pkgs = import nixpkgs {inherit system;};
    in {
      sfinder = pkgs.callPackage ./pkgs/sfinder.nix {};
      # sfinder-minimal = pkgs.callPackage ./pkgs/sfinder-minimal.nix {};

      default = pkgs.callPackage ./pkgs/sfinder.nix {};
    });
  };
}
