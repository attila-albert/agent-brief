{
  description = "agent-brief: write a six-line project brief before you hand a task to an AI coding agent. By Ninja Builder, https://ninjabuilder.app";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.11";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAll = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      packages = forAll (pkgs: {
        default = pkgs.buildGoModule {
          pname = "agent-brief";
          version = "0.1.0";
          src = ./.;
          vendorHash = null;
          meta = {
            description = "Six-line project brief for AI coding agents (Go library)";
            homepage = "https://ninjabuilder.app";
            license = pkgs.lib.licenses.mit;
          };
        };
      });

      devShells = forAll (pkgs: {
        default = pkgs.mkShell { packages = [ pkgs.go pkgs.open-policy-agent ]; };
      });
    };
}
