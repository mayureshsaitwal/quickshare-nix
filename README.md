# quickshare-nix

A Nix Flake for [JaxonWright/quickshare](https://github.com), an Android Quick Share CLI for Linux with a JSON event stream for front-ends.


## Quick Start

### Run without installing

```bash
nix run github:mayureshsaitwal/quickshare-nix -- --help
```

### Install to user profile

```bash
nix profile install github:mayureshsaitwal/quickshare-nix
```

---

## NixOS Installation

1. Add this repository to your `flake.nix` inputs:

   ```nix
   {
     inputs = {
       nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
       quickshare.url = "github:mayureshsaitwal/quickshare-nix";
     };

     outputs = { self, nixpkgs, ... }@inputs: {
       nixosConfigurations.your-hostname = nixpkgs.lib.nixosSystem {
         system = "x86_64-linux"; # or "aarch64-linux"
         specialArgs = { inherit inputs; };
         modules = [ ./configuration.nix ];
       };
     };
   }
   ```

2. Add the package and required runtime settings to your `configuration.nix`:

   ```nix
   { config, pkgs, inputs, ... }:

   {
     environment.systemPackages = [
       inputs.quickshare.packages.\${pkgs.stdenv.hostPlatform.system}.default
     ];

     # Required: BlueZ is needed to send Bluetooth wake advertisements to phones
     hardware.bluetooth.enable = true;

     # Required for receiving files: Allow incoming TCP connections on port 53318
     networking.firewall.allowedTCPPorts = [ 53318 ];
   }
   ```

3. Rebuild your system:
   ```bash
   sudo nixos-rebuild switch --flake .#your-hostname
   ```

---

## Home Manager Installation

1. Add `quickshare.url = "github:YOUR_USERNAME/quickshare-nix";` to your `flake.nix` inputs and pass `inputs` via `extraSpecialArgs`.
2. Add the package to your `home.nix`:

   ```nix
   { config, pkgs, inputs, ... }:

   {
     home.packages = [
       inputs.quickshare.packages.\${pkgs.stdenv.hostPlatform.system}.default
     ];
   }
   ```

   _(Note: If you are on NixOS, you still need to enable Bluetooth and open TCP port `53318` in your system's `configuration.nix`.)_

---

## Usage Examples

Check system readiness (Bluetooth, firewall, downloads directory):

```bash
quickshare doctor
```

Scan for nearby Android devices:

```bash
quickshare browse
```

Send files to a device:

```bash
quickshare send --to "Device Name" photo.jpg document.pdf
```

Listen for incoming files:

```bash
quickshare receive
```

For full usage details, JSON output schemas, and troubleshooting, see the [upstream documentation](https://github.com).

## License

This flake packaging is licensed under the GPL-3.0 license, matching the upstream [quickshare](https://github.com) project.
