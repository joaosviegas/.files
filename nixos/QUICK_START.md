# Quick Reference

## One-Command Setup (After NixOS Installation)

```bash
# 1. Generate hardware config
sudo nixos-generate-config --show-hardware-config > /tmp/hardware-config.nix

# 2. Clone this repo
git clone https://github.com/joaosviegas/.files.git ~/.files

# 3. Copy hardware config to the right machine folder
# For apaz:
sudo cp /tmp/hardware-config.nix ~/.files/nixos/machines/apaz/hardware-configuration.nix

# 4. Apply configuration
cd ~/.files/nixos
sudo nixos-rebuild switch --flake .#apaz  # or .#parrot or .#zen
```

## Daily Commands

```bash
# Update and rebuild
cd ~/.files/nixos
nix flake update
sudo nixos-rebuild switch --flake .#$(hostname)

# Just rebuild (no updates)
sudo nixos-rebuild switch --flake .#$(hostname)

# Test before applying
sudo nixos-rebuild test --flake .#$(hostname)

# Rollback if something breaks
sudo nixos-rebuild switch --rollback
```

## Where to Edit What

- **Username, timezone, locale**: `common/configuration.nix`
- **System-wide packages**: `common/configuration.nix` → `environment.systemPackages`
- **Desktop environment**: `common/configuration.nix` → `services.xserver`
- **Machine name**: `machines/<name>/configuration.nix` → `networking.hostName`
- **GPU drivers**: `machines/<name>/configuration.nix`
- **Hardware specifics**: `machines/<name>/hardware-configuration.nix` (auto-generated)

## Useful Searches

- Find packages: https://search.nixos.org/packages
- Find options: https://search.nixos.org/options
