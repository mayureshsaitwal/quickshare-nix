# quickshare-nix

Nix flake packaging for the [quickshare](https://github.com) Android Quick Share CLI tool on Linux.

> [!NOTE]
> This README was generated with the assistance of AI.


## Quick Start

Try the CLI without permanent installation:

```bash
nix run github:mayureshsaitwal/quickshare-nix -- --help
```

Install directly into your user profile:

```bash
nix profile install github:mayureshsaitwal/quickshare-nix
```

## NixOS Setup

Declare the flake input in your system `flake.nix`:

```nix
inputs.quickshare.url = "github:mayureshsaitwal/quickshare-nix";
```

Add the binary, enable Bluetooth discovery, and open the transfer port in `configuration.nix`:

```nix
{ pkgs, inputs, ... }:
{
  environment.systemPackages = [
    inputs.quickshare.packages.\${pkgs.stdenv.hostPlatform.system}.default
  ];
  hardware.bluetooth.enable = true;
  networking.firewall.allowedTCPPorts = [ 53318 ];
}
```

Apply your changes with `sudo nixos-rebuild switch --flake .`.

## Home Manager Setup

Add the same `inputs.quickshare.url` line to your flake inputs, then include the package in `home.nix`:

```nix
{ pkgs, inputs, ... }:
{
  home.packages = [
    inputs.quickshare.packages.\${pkgs.stdenv.hostPlatform.system}.default
  ];
}
```

Ensure BlueZ and TCP port `53318` remain enabled at the system level.

## Common Commands

- `quickshare doctor` — Verify Bluetooth, firewall, and download folder readiness.
- `quickshare browse` — Scan for visible nearby Android phones.
- `quickshare send --to "Phone" file.pdf` — Transmit files to a target device.
- `quickshare receive` — Accept incoming file transfers.

See the [upstream project page](https://github.com) for JSON stream details and troubleshooting.

## License

Distributed under GPL-3.0 to match the upstream project.
