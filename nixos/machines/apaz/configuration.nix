# Work PC: apaz (RNL, static IP)
{ pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  # Version of the FIRST install of this machine. Never bump it.
  system.stateVersion = "25.05";

  networking = {
    hostName = "apaz";
    interfaces.enp3s0.ipv4.addresses = [{ address = "193.136.164.210"; prefixLength = 27; }];
    defaultGateway = "193.136.164.222";
    nameservers = [ "1.1.1.1" "193.136.164.1" "193.136.164.2" ];
    firewall.enable = false;
  };

  users.users.apaz = {
    isNormalUser = true;
    description = "apaz";
    extraGroups = [ "networkmanager" "wheel" "docker" ];
  };

  # Always-on desk machine: no sleep.
  systemd.targets = {
    sleep.enable = false;
    suspend.enable = false;
    hibernate.enable = false;
    hybrid-sleep.enable = false;
  };

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  # ===== PRINTING (DEI/RNL) =====
  services.printing = {
    enable = true;
    drivers = [ pkgs.brlaser ];
  };
  hardware.printers = {
    ensurePrinters = [{
      name = "DEI_RNL_Brother_MFC_L8900CDW";
      model = "everywhere";
      deviceUri = "ipp://print.rnl.tecnico.ulisboa.pt/ipp/print";
      description = "DEI/RNL Printer | Brother MFC-L8900CDW";
      location = "DEI";
      ppdOptions.PageSize = "A4";
    }];
    ensureDefaultPrinter = "DEI_RNL_Brother_MFC_L8900CDW";
  };

  environment.systemPackages = [ pkgs.tcpdump ];

  # Libraries for running unpatched (non-Nix) binaries.
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    stdenv.cc.cc glib nspr nss atk at-spi2-atk gtk3 pango cairo dbus alsa-lib
    libdrm libgbm libxkbcommon expat cups mesa
    libx11 libxcomposite libxdamage libxext libxfixes libxrandr libxcb
    libxcursor libxi libxrender libxtst libxscrnsaver
  ];
}
