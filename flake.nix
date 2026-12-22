{
  description = "JaxonWright's Quickshare Cli";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      # Support both standard x86_64 and ARM64 Linux machines
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        rec {
          quickshare = pkgs.rustPlatform.buildRustPackage rec {
            pname = "quickshare";
            version = "0.3.0";

            src = pkgs.fetchFromGitHub {
              owner = "JaxonWright";
              repo = "quickshare";
              # Replace "main" with the exact commit hash your sha256 corresponds to
              rev = "v0.3.0";
              hash = "sha256-9mDcnZIh/AzYKu/1d6pZJ+gC1Eayu3xeL6zAPyRclyk=";
            };

            cargoLock = {
              lockFile = "${src}/Cargo.lock";
              outputHashes = {
                "mdns-sd-0.10.4" = "sha256-y8pHtG7JCJvmWCDlWuJWJDbCGOheD4PN+WmOxnakbE4=";
                "sys_metrics-0.2.7" = "sha256-hCialGTBTA7QdiqlTV6sBdiXpgDEB+96IWLFV2M+36o=";
              };
            };

            nativeBuildInputs = [
              pkgs.pkg-config
              pkgs.protobuf
            ];

            buildInputs = [
              pkgs.dbus
            ];
          };

          default = quickshare;
        }
      );
    };
}
