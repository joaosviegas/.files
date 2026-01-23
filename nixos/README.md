# NixOS Configuration Template

A simple, beginner-friendly NixOS configuration for managing multiple machines:
- **apaz** - Desktop
- **parrot** - Desktop  
- **zen** - Laptop

## 📁 Structure

```
nixos/
├── flake.nix                    # Main flake configuration (defines all machines)
├── common/
│   └── configuration.nix        # Shared configuration for all machines
└── machines/
    ├── apaz/
    │   ├── configuration.nix    # apaz-specific settings
    │   └── hardware-configuration.nix
    ├── parrot/
    │   ├── configuration.nix    # parrot-specific settings
    │   └── hardware-configuration.nix
    └── zen/
        ├── configuration.nix    # zen-specific settings
        └── hardware-configuration.nix
```

## 🚀 Quick Start

### First Time Setup (On Each Machine)

1. **Install NixOS** using the official installer

2. **Generate hardware configuration** for your machine:
   ```bash
   # This creates a hardware-configuration.nix file specific to your hardware
   sudo nixos-generate-config --show-hardware-config > /tmp/hardware-configuration.nix
   ```

3. **Clone this repository**:
   ```bash
   git clone https://github.com/joaosviegas/.files.git ~/.files
   cd ~/.files
   ```

4. **Copy your hardware configuration**:
   ```bash
   # For apaz:
   sudo cp /tmp/hardware-configuration.nix ~/.files/nixos/machines/apaz/hardware-configuration.nix
   
   # For parrot:
   sudo cp /tmp/hardware-configuration.nix ~/.files/nixos/machines/parrot/hardware-configuration.nix
   
   # For zen:
   sudo cp /tmp/hardware-configuration.nix ~/.files/nixos/machines/zen/hardware-configuration.nix
   ```

5. **Link the configuration** (optional but recommended):
   ```bash
   # This makes it easier to manage
   sudo ln -s ~/.files/nixos /etc/nixos-flake
   ```

6. **Review and customize** the configuration files:
   - Edit `common/configuration.nix` to change shared settings (timezone, username, etc.)
   - Edit `machines/<hostname>/configuration.nix` for machine-specific settings

7. **Apply the configuration**:
   ```bash
   cd ~/.files/nixos
   sudo nixos-rebuild switch --flake .#<hostname>
   ```
   Replace `<hostname>` with `apaz`, `parrot`, or `zen` depending on which machine you're on.

## 🔧 Common Tasks

### Updating Your System

```bash
cd ~/.files/nixos
sudo nixos-rebuild switch --flake .#<hostname>
```

### Updating NixOS Packages

```bash
cd ~/.files/nixos
nix flake update
sudo nixos-rebuild switch --flake .#<hostname>
```

### Testing Changes Before Applying

```bash
# Build the configuration without switching
sudo nixos-rebuild build --flake .#<hostname>

# Test the configuration (creates a boot entry, doesn't set as default)
sudo nixos-rebuild test --flake .#<hostname>

# Boot into the new config once (doesn't set as default)
sudo nixos-rebuild boot --flake .#<hostname>
```

### Adding New Packages

Edit the appropriate configuration file:

- **System-wide packages** (available to all users): Add to `common/configuration.nix` in the `environment.systemPackages` section
- **Machine-specific packages**: Add to `machines/<hostname>/configuration.nix`

Example:
```nix
environment.systemPackages = with pkgs; [
  firefox
  vlc
  gimp
];
```

Then rebuild:
```bash
sudo nixos-rebuild switch --flake .#<hostname>
```

### Rolling Back

If something goes wrong, you can always boot into a previous generation:

1. Reboot your machine
2. In the bootloader, select "NixOS - All configurations"
3. Choose a previous generation
4. Once booted, make it permanent:
   ```bash
   sudo nixos-rebuild switch --rollback
   ```

## 📝 Customization Guide

### Change Username

Edit `common/configuration.nix`:
```nix
users.users.joao = {  # Change 'joao' to your username
  isNormalUser = true;
  description = "Your Name";
  # ... rest of configuration
};
```

### Change Timezone

Edit `common/configuration.nix`:
```nix
time.timeZone = "America/New_York";  # Your timezone
```

### Change Desktop Environment

Edit `common/configuration.nix`. Current setup uses GNOME. To change:

**For KDE Plasma:**
```nix
services.xserver.displayManager.sddm.enable = true;
services.xserver.desktopManager.plasma5.enable = true;
# Comment out GNOME lines
```

**For XFCE:**
```nix
services.xserver.displayManager.lightdm.enable = true;
services.xserver.desktopManager.xfce.enable = true;
# Comment out GNOME lines
```

### Enable NVIDIA Drivers

Edit machine-specific configuration (e.g., `machines/apaz/configuration.nix`):
```nix
services.xserver.videoDrivers = [ "nvidia" ];
hardware.opengl.enable = true;
```

### Laptop Power Management (zen)

The laptop configuration already includes TLP for power management. Customize in `machines/zen/configuration.nix`:
```nix
services.tlp.settings = {
  START_CHARGE_THRESH_BAT0 = 40;  # Start charging at 40%
  STOP_CHARGE_THRESH_BAT0 = 80;   # Stop charging at 80%
};
```

## 🆘 Troubleshooting

### "error: getting status of '/nix/store/...': No such file or directory"

Run:
```bash
nix-store --verify --check-contents --repair
```

### Configuration errors

Check syntax:
```bash
sudo nixos-rebuild build --flake .#<hostname>
```

Look for the error message and fix the corresponding file.

### Need help?

- [NixOS Manual](https://nixos.org/manual/nixos/stable/)
- [NixOS Wiki](https://nixos.wiki/)
- [Nix Pills](https://nixos.org/guides/nix-pills/) - Great learning resource

## 📚 Learning Resources

- **NixOS Manual**: https://nixos.org/manual/nixos/stable/
- **Package Search**: https://search.nixos.org/packages
- **Options Search**: https://search.nixos.org/options
- **Home Manager**: https://nix-community.github.io/home-manager/

## 🔒 Best Practices

1. **Always test before switching**: Use `nixos-rebuild test` first
2. **Commit your changes**: Keep your configuration in git
3. **Document custom changes**: Add comments to explain non-obvious configurations
4. **Keep it simple**: Start minimal, add complexity as you learn
5. **Update regularly**: Run `nix flake update` periodically

## 📌 Notes

- The `system.stateVersion` in `common/configuration.nix` should match your NixOS installation version. Don't change it unless you know what you're doing!
- Flakes are enabled by default in this configuration
- Automatic garbage collection is set to weekly to save disk space
