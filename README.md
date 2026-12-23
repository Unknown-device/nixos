# NixOS Configuration

Personal NixOS configurations managed with [flake-parts](https://github.com/hercules-ci/flake-parts) and [import-tree](https://github.com/vic/import-tree).

## Structure

```text
modules/
├── base/          # Shared system settings and primary user definition
├── features/      # Reusable NixOS modules and wrapped packages
│   ├── niri/      # Niri compositor package and configuration
│   ├── noctalia/  # Noctalia shell package and configuration
│   └── shell/     # Kitty, fish, Starship and CLI tooling
└── hosts/         # Per-machine configurations
    ├── common.nix # Shared host configuration and desktop setup
    ├── 865G9/
    └── L-E5470/
```

## Usage

```sh
# Format Nix files
nix fmt $(git ls-files '*.nix')

# Check the flake
nix flake check

# Rebuild a host
sudo nixos-rebuild switch --flake .#L-E5470
sudo nixos-rebuild switch --flake .#865G9
```

`nh` is enabled on both hosts for managing rebuilds and garbage collection.
