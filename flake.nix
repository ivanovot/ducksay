{
  description = "cowsay but ducksay";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
      overlays = [ self.overlays.default ];
    };
  in {
    overlays.default = final: prev: {
      myapp = final.callPackage ./default.nix { };
    };

    packages.${system}.default = pkgs.myapp;

    nixosModules.default = { config, pkgs, ... }: {
      environment.systemPackages = [ pkgs.myapp ];
    };
  };
}
