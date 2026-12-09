{
  description = "gripui - local CLI that drives Chrome or Firefox over CDP and WebDriver BiDi";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";
  };

  outputs =
    { self, nixpkgs }:
    let
      version = "6.5.3";

      sources = {
        aarch64-darwin = {
          url = "https://github.com/DO-SAY-GO/gripui/releases/download/v${version}/gripui-macos-arm64.zip";
          hash = "sha256-P7bE2VHk+VeIcj/p4lDCk0/hJDhQe8M+dim33Ct+1Dg=";
        };
        x86_64-darwin = {
          url = "https://github.com/DO-SAY-GO/gripui/releases/download/v${version}/gripui-macos-x64.zip";
          hash = "sha256-uGWf93OVYmv6nTyoZYafuZVnC3K5vY+HbAelLiBeKo4=";
        };
        x86_64-linux = {
          url = "https://github.com/DO-SAY-GO/gripui/releases/download/v${version}/gripui-linux-x64.tar.gz";
          hash = "sha256-XN1GozlwR0tTWrbygfkbnwJtmEa2khSCw4UpYKxiqok=";
        };
      };

      supportedSystems = builtins.attrNames sources;
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          inherit (pkgs) lib stdenvNoCC;
          source = sources.${system};

          gripui = stdenvNoCC.mkDerivation {
            pname = "gripui";
            inherit version;

            src = pkgs.fetchurl {
              inherit (source) url hash;
            };

            sourceRoot = ".";

            nativeBuildInputs =
              lib.optionals stdenvNoCC.hostPlatform.isDarwin [ pkgs.unzip ]
              ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [ pkgs.autoPatchelfHook ];

            dontConfigure = true;
            dontBuild = true;
            dontStrip = true;

            installPhase = ''
              runHook preInstall
              install -Dm755 gripui "$out/bin/gripui"
              runHook postInstall
            '';

            meta = {
              description = "Local CLI that drives Chrome or Firefox over CDP and WebDriver BiDi";
              homepage = "https://gripui.com/go/pkg-nix-grip?to=pricing";
              changelog = "https://github.com/DO-SAY-GO/gripui/releases/tag/v${version}";
              license = lib.licenses.unfree;
              sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
              platforms = supportedSystems;
              mainProgram = "gripui";
            };
          };
        in
        {
          inherit gripui;
          default = gripui;
        }
      );

      apps = forAllSystems (system: {
        gripui = {
          type = "app";
          program = "${self.packages.${system}.gripui}/bin/gripui";
          meta = self.packages.${system}.gripui.meta;
        };
        default = self.apps.${system}.gripui;
      });
    };
}
