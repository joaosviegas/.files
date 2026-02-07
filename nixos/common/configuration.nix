# Common configuration shared across all machines
{ config, pkgs, ... }:

{
  # ===== BOOTLOADER =====
  # Using systemd-boot for UEFI systems
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # ===== NETWORKING =====
  # Enable NetworkManager for easy network management
  networking.networkmanager.enable = true;
  
  # ===== LOCALE & TIME =====
  # Set your time zone
  time.timeZone = "Europe/Lisbon";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "pt_PT.UTF-8";
    LC_IDENTIFICATION = "pt_PT.UTF-8";
    LC_MEASUREMENT = "pt_PT.UTF-8";
    LC_MONETARY = "pt_PT.UTF-8";
    LC_NAME = "pt_PT.UTF-8";
    LC_NUMERIC = "pt_PT.UTF-8";
    LC_PAPER = "pt_PT.UTF-8";
    LC_TELEPHONE = "pt_PT.UTF-8";
    LC_TIME = "pt_PT.UTF-8";
  };

  # ===== DESKTOP ENVIRONMENT =====
  # Enable the X11 windowing system
  services.xserver.enable = true;
  
  # Enable GNOME Desktop Environment (you can change to KDE, XFCE, etc.)
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;
  
  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "pt";
    variant = "";
  };
  
  # Configure console keymap
  console.keyMap = "pt-latin1";

  # ===== AUDIO =====
  # Enable sound with pipewire
  hardware.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # ===== SYSTEM PACKAGES =====
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
  
  # System-wide packages available to all users
  environment.systemPackages = with pkgs; [
    # Tools
    vim
    wget
    vscode
    git
    docker
    jdk21
    nodejs
    maven
    postgresql
    mariadb
    dbeaver-bin
    mattermost-desktop
    gnumake
    gcc
    vesktop
    (discord.override {
      withVencord = true;
    })
    libreoffice-qt
    hunspell
    hunspellDicts.pt_PT
    hunspellDicts.en_US
    curl
    htop
    
    # File management
    file
    tree
    
    # Network tools
    networkmanager
  ];

  # ===== NIX SETTINGS =====
  # Enable flakes and nix-command (required for modern Nix)
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  
  # Automatic garbage collection to save disk space
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  # ===== SYSTEM STATE VERSION =====
  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. DO NOT CHANGE THIS unless you know what you're doing!
  system.stateVersion = "24.05";
}
