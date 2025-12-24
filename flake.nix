{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/25.11";
  };

  outputs = {
    self,
    nixpkgs,
  }: let
    pkgs = import nixpkgs {
      system = "x86_64-linux";
    };
    fpgaTools = pkgs.stdenv.mkDerivation {
      name = "oss-cad-suite";
      src = pkgs.fetchurl {
        url = "https://github.com/YosysHQ/oss-cad-suite-build/releases/download/2025-12-22/oss-cad-suite-linux-x64-20251222.tgz";
        hash = "sha256-vUls4//8vxLkA5ESDoqmrR7Jm6TKyeuO7YE5U6F0S3E=";
      };
      nativeBuildInputs = [pkgs.autoPatchelfHook pkgs.zlib pkgs.stdenv.cc.cc.lib pkgs.gcc];
      installPhase = ''
        mkdir -p $out
        cp -r * $out
      '';
    };
  in {
    devShell.x86_64-linux = pkgs.mkShell {
      buildInputs = [
        # toolchain
        pkgs.minicom
        fpgaTools
      ];
    };
  };
}
