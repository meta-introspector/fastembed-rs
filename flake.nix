{
  inputs = {
    nixpkgs.url = "github:meta-introspector/nixpkgs?ref=feature/CRQ-016-nixify";
    flake-utils.url = "github:meta-introspector/flake-utils?ref=main?ref=feature/CRQ-016-nixify";
  };

  outputs = inputs:
    inputs.flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = inputs.nixpkgs.legacyPackages.${system};

      in {
        devShells.default = pkgs.mkShell {
          packages = (with pkgs; [
            openssl
            pkg-config
          ]);
        };
      });
}
