# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      # Import common configuration (GNOME, packages, settings)
      ../../common/configuration.nix
    ];

  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking = {
    hostName = "apaz";
    # Static IP Configuration specific to this machine
    interfaces.enp3s0 = {
      ipv4 = {
        addresses = [{
          address = "193.136.164.210";
          prefixLength = 27;
          }];
        };                
    };
    defaultGateway = "193.136.164.222";
    nameservers = ["1.1.1.1" "193.136.164.1" "193.136.164.2"];

    # Open ports in the firewall.
    firewall.allowedTCPPorts = [];
    firewall.allowedUDPPorts = [];
    firewall.enable = false;
    # Or disable the firewall altogether.
    # networking.firewall.enable = false;
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Firefox certificates from DEI (?)
  security.pki.certificateFiles = [/etc/nixos/cacert.crt];

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.apaz = {
    isNormalUser = true;
    description = "apaz";
    extraGroups = [ "networkmanager" "wheel" "docker" ];
    packages = with pkgs; [
      # User specific packages not in common
      # thunderbird
    ];
  };

  # Install firefox.
  programs.firefox.enable = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    # vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    # wget
    # Note: vscode, git, docker, java, etc are already in common/configuration.nix
    
    onlyoffice-desktopeditors
  ];

  # Enable docker virtualisation (The package is in common, but the service needs to be enabled here)
  virtualisation.docker = {
    enable = true;
  };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?
}