# Documentation

## Repository layout

```
.
├── flake.nix                  # Inputs, host discovery, nixosConfigurations
├── disko.nix                  # Reusable GPT + EFI + ext4 disk layout
├── configuration.nix          # Shared NixOS modules (auto-imports ./system)
├── hosts/
│   └── <hostname>/
│       ├── default.nix        # Host imports, disko invocation, stateVersion
│       └── hardware.nix       # Machine-specific hardware configuration
├── system/                    # Shared NixOS modules, auto-imported by import-tree
└── home-manager/
    ├── default.nix            # NixOS wiring; auto-imports the Home Manager modules
    ├── deepseek-harness.nix   # DSH profiles and plugins via dsh-nix
    ├── plasma/default.nix     # Plasma configuration
    ├── window-manager/default.nix
    └── ...                    # One Home Manager module per program/topic
```

Module discovery uses [import-tree](https://github.com/denful/import-tree):

- `flake.nix` discovers every `hosts/*/default.nix`; the directory name becomes
  the flake attribute and `networking.hostName`.
- `configuration.nix` auto-imports all `.nix` files under `system/`.
- `home-manager/default.nix` wires Home Manager into NixOS and uses
  import-tree to auto-import all `.nix` files under `home-manager/`, except
  itself and files prefixed with `_` (such as the disabled
  `window-manager/_night-light.nix`).

Files whose names begin with `_` are ignored by import-tree, which is useful
for scratch, disabled, or shared helper files that are not NixOS/HM modules.

## Bootstrap a new machine

### Option A: fresh install with disko (wipes the target disk)

> **Warning:** disko formats the configured disk. Double-check `device`,
> `efiUuid`, and `rootUuid` in the host's `default.nix` first.

From a NixOS installer ISO:

```sh
git clone https://github.com/mrscallion90/nixos-config ~/nixos-config
cd ~/nixos-config

# Generate hardware.nix for the new machine (or reuse an existing one).
# The flake already enables hardware-configuration through the host module;
# replace hosts/<hostname>/hardware.nix with the generated output.
nixos-generate-config --show-hardware-config > hosts/<hostname>/hardware.nix

# Partition and format according to disko.nix.
sudo nix --extra-experimental-features "nix-command flakes" \
  run github:nix-community/disko/latest -- \
  --mode disko ./hosts/<hostname>

# Install NixOS.
sudo nixos-install --flake .#<hostname>
```

### Option B: existing NixOS installation (no reformat)

The host's `disko.nix` invocation describes the existing layout, so it is
only needed for fresh installs. From a working graphical installation:

```sh
git clone https://github.com/mrscallion90/nixos-config ~/nixos-config
cd ~/nixos-config
sudo nixos-rebuild switch --flake .#the-greatest-larp-machine-known-to-man
```

If the target disk is not `/dev/nvme0n1`, adjust the `device` (and partition
UUIDs) in the host's `default.nix`.

## Multi-host configuration

Each host directory owns only machine-specific details:

```nix
# hosts/my-laptop/default.nix
{ ... }:
{
  imports = [
    ./hardware.nix
    (import ../../disko.nix {
      device = "/dev/nvme0n1";
      efiUuid = "...";
      rootUuid = "...";
    })
  ];

  system.stateVersion = "26.11";
}
```

### Adding a host

1. Create `hosts/<hostname>/`.
2. Copy an existing host's `default.nix` and adjust `device`, UUIDs, and
   `stateVersion`.
3. Generate `hardware.nix` on the target machine:

   ```sh
   nixos-generate-config --show-hardware-config
   ```

4. Confirm the flake sees it:

   ```sh
   nix flake show
   # or
   nixos-rebuild switch --flake .#<hostname>
   ```

Any host-specific overrides (extra modules, kernel, audio card names, etc.)
belong in that host's `default.nix`; shared behavior belongs in `system/` or
`home-manager/`.

## Rebuilding and updating

From Fish (host is derived automatically from `hostname`):

```fish
nixos-rebuild-shortcut           # doas nixos-rebuild switch --flake ~/nixos-config#(hostname)
nixos-rebuild-shortcut-upgrade   # nix flake update, then rebuild
nixos-config                     # open the repo in $EDITOR
```

From any shell without the helpers:

```sh
sudo nixos-rebuild switch --flake .#$(hostname)
nix flake update
sudo nixos-rebuild switch --flake .#$(hostname)
```

Garbage collection:

```sh
nix-collect-garbage -d
```
