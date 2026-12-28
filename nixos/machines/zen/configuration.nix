# Laptop: zen
{ pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  networking.hostName = "zen";
  networking.networkmanager.plugins = [ pkgs.networkmanager-openvpn ];

  boot.loader.systemd-boot.configurationLimit = 1;

  # Version of the FIRST install of this machine.
  system.stateVersion = "22.05";

  # ===== WIREGUARD (RNL) =====
  networking.wg-quick.interfaces.wg0 = {
    address = [ "192.168.20.88/24" "fd92:3315:9e43:c490::88/64" ];
    privateKeyFile = "/home/zen/etc/wireguard/private";
    mtu = 1360;
    peers = [{
      publicKey = "g08PXxMmzC6HA+Jxd+hJU0zJdI6BaQJZMgUrv2FdLBY=";
      endpoint = "193.136.164.216:34266";
      persistentKeepalive = 25;
      allowedIPs = [
        # 193.136.164.0/24 minus 193.136.164.216
        "193.136.164.0/25" "193.136.164.128/26" "193.136.164.192/28" "193.136.164.208/29"
        "193.136.164.217/32" "193.136.164.218/31" "193.136.164.220/30" "193.136.164.224/27"
        "193.136.154.0/24" "10.16.64.0/18" "192.168.154.0/24" "2001:690:2100:80::/58"
      ];
    }];
  };

  users.users.zen = {
    isNormalUser = true;
    description = "zen";
    extraGroups = [ "networkmanager" "wheel" "docker" ];
  };

  # ===== LAPTOP =====
  services.libinput.touchpad.naturalScrolling = true;
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = false;
  environment.systemPackages = with pkgs; [ acpi powertop ];
}
