# .files

NixOS flake for my machines: **zen** (laptop), **apaz** (work PC)

```
nixos/
├── flake.nix                  # machines + inputs (the nixpkgs release lives here)
├── common/configuration.nix   # shared by all machines
└── machines/<name>/           # per-machine config + hardware
```

## Use

```sh
git clone https://github.com/joaosviegas/.files.git ~/.files
cd ~/.files/nixos

sudo nixos-rebuild switch --flake .#zen    # or .#apaz
```

New files must be `git add`ed before rebuilding, or Nix can't see them.

## Upgrade

```sh
nix flake update    # newer packages, same release
```

New release: change `nixpkgs.url` in `flake.nix` (e.g. `nixos-26.11`), then rebuild.
Never change `system.stateVersion`: it is the release of the first install, set per machine.

## New machine

```sh
sudo nixos-generate-config --show-hardware-config > nixos/machines/<name>/hardware-configuration.nix
```

Then set `hostName`, the user and `system.stateVersion` in `machines/<name>/configuration.nix`.

## Notes

- zen's WireGuard private key is outside the repo: `/home/zen/etc/wireguard/private`.
