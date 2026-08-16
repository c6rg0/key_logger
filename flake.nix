{
  description = "A key logger";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = { self, nixpkgs }: {
    packages = nixpkgs.lib.genAttrs [ "x86_64-linux" ] (system:
    let
      pkgs = import nixpkgs { inherit system; };
    in
    rec {
      key-logger = pkgs.stdenv.mkDerivation {
        pname = "key-logger";
        version = "0.0.1";

        src = ./.;

        nativeBuildInputs = with pkgs; [ 
          gcc
          gnumake
        ];

        buildInputs = with pkgs; [ 
          clang-tools
        ];

        buildPhase = '' 
          make BUILD_DIR="$TMPDIR/build"
          runHook postBuild
        '';

        installPhase = ''
          runHook preInstall
          mkdir -p $out/bin
          mv $TMPDIR/build/key-logger $out/bin/
        '';

        meta = with pkgs.lib; {
          description = "";
          license = licenses.mit;
          maintainers = [ maintainers.c6rg0 ];
          platforms = platforms.unix;
        };
      };
    });

    defaultPackage = {
      x86_64-linux = self.packages.x86_64-linux.key-logger;
    };
  };
}
