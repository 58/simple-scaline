{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { nixpkgs, ... }:
    let pkgs = nixpkgs.legacyPackages.aarch64-darwin; # Apple Silicon の Mac
    in {
      devShells.aarch64-darwin.default = pkgs.mkShell {
        name = "scaline";
        packages = [ pkgs.scala-cli ];
      };
    };
}
