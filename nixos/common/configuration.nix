# Shared by every machine. Machine-specific things live in machines/<name>/.
# stateVersion is NOT here: it is per machine (version of first install).
{ pkgs, inputs, ... }:

let
  unstable = import inputs.nixpkgs-unstable {
    inherit (pkgs.stdenv.hostPlatform) system;
    config.allowUnfree = true;
  };
in
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.networkmanager.enable = true;

  # DEI/RNL CA. Must live in the repo: flakes can't read /etc/nixos.
  security.pki.certificateFiles = [ ./cacert.crt ];

  time.timeZone = "Europe/Lisbon";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = builtins.listToAttrs (map
    (n: { name = "LC_${n}"; value = "pt_PT.UTF-8"; })
    [ "ADDRESS" "IDENTIFICATION" "MEASUREMENT" "MONETARY" "NAME" "NUMERIC" "PAPER" "TELEPHONE" "TIME" ]);

  services.xserver.enable = true;
  services.xserver.xkb.layout = "pt";
  console.keyMap = "pt-latin1";
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  nixpkgs.hostPlatform = "x86_64-linux";
  nixpkgs.config.allowUnfree = true;

  # GNOME logs "No cursor theme available" and shows an invisible pointer without this.
  environment.sessionVariables.XCURSOR_THEME = "Adwaita";
  # amdgpu hw-cursor bug in Mutter (drmModeAtomicCommit: Invalid argument). Both machines are AMD.
  environment.sessionVariables.MUTTER_DEBUG_DISABLE_HW_CURSORS = "1";

  programs.firefox.enable = true;
  virtualisation.docker.enable = true;

  environment.systemPackages = with pkgs; [
    adwaita-icon-theme
    vim git wget curl htop file tree unzip
    gcc gnumake python3 nodejs pnpm_10
    steam-run
    vesktop
    hunspell hunspellDicts.pt_PT hunspellDicts.en_US
    vscode
    unstable.claude-code

    jdk21 maven postgresql mariadb dbeaver-bin
    mattermost-desktop libreoffice-qt onlyoffice-desktopeditors
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };
}
