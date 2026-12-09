{
  description = "namedoverlays: named overlay specifications for Beamer";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        # A small TeX Live with everything needed to build the examples and
        # run the l3build regression tests.
        tex = pkgs.texliveSmall.withPackages (ps: with ps; [
          beamer
          pgf
          l3build
          latexmk
          appendixnumberbeamer
          hypdoc
        ]);
      in {
        devShells.default = pkgs.mkShell {
          packages = [ tex ];
        };

        # `nix flake check` runs the regression test suite.
        checks.default = pkgs.runCommand "namedoverlays-tests" {
          nativeBuildInputs = [ tex ];
          src = self;
        } ''
          cp -r $src/. ./src
          chmod -R u+w ./src
          cd ./src
          export HOME=$TMPDIR
          l3build check -q || { cat build/test/*.diff 2>/dev/null; exit 1; }
          touch $out
        '';
      }) // {
        # The CI matrix used by .github/workflows/nix-github-actions.yml: one
        # job per check and runner.  See github.com/actions/runner-images when
        # these labels retire.
        githubActions = let
          runners = {
            x86_64-linux = "ubuntu-26.04";
            aarch64-linux = "ubuntu-26.04-arm";
            aarch64-darwin = "macos-26";
          };
        in {
          matrix.include = nixpkgs.lib.concatLists (nixpkgs.lib.mapAttrsToList
            (system: os: map (name: {
              inherit name system os;
              attr = "checks.${system}.\"${name}\"";
            }) (builtins.attrNames self.checks.${system}))
            runners);
        };
      };
}
