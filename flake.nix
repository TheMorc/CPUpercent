{
  description = "Simple C program";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
  }

  outputs =
    { nixpkgs, self, ... }@inputs:
    let
      forAllSystems = nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
      ];
    in {
    packages.${system}.cpupercent = pkgs.stdenv.mkDerivation {
      pname = "cpupercent";
      pname = "1.0";

      src = ./.;

      installPhase = ''
        runHook preInstall
        install -Dm555 CPUpercent -t $out/bin
        runHook postInstall
      '';
    };

    defaultPackage.${system} = self.packages.${system}.cpupercent;
  };
}
