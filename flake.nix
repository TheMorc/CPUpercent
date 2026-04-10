{
  description = "A singlefile C file CPU time application";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { nixpkgs, self, ... }:
    let
      forAllSystems = nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
      ];
    in
    {
      packages = forAllSystems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = self.packages.${system}.cpupercent;

          cpupercent = pkgs.stdenv.mkDerivation {
            pname = "CPUpercent";
            version = "1.0";

            src = ./.;

           installPhase = ''
              runHook preInstall
              install -Dm755 CPUpercent -t $out/bin
              runHook postInstall
            '';

          };
        }
      );

      formatter = forAllSystems (system:
        nixpkgs.legacyPackages.${system}.nixfmt-tree
      );
    };
}
