{
  nixos-hardware,
  xremap-flake,
  ...
}:
{
  imports =
    let
      hardwareModules = with nixos-hardware.nixosModules; [
        common-cpu-amd-zenpower
        common-gpu-nvidia-sync
        # common-gpu-amd
        common-pc-ssd
      ];
      hardware = ./hardware-configuration.nix;
      extraMountFilesystems = ./extra-mount-filesystems.nix;
      nvidia = ../../../nixos/options/nvidia.nix;
      bluetooth = ../../../nixos/options/hardware/bluetooth.nix;

      # configuration.nix top level keys
      nix = ../../../nixos/options/nix.nix;
      nixpkgs = ../../../nixos/options/nixpkgs.nix;
      boot = ../../../nixos/options/boot.nix;
      networking = import ../../../nixos/options/networking.nix { hostName = "yasunori-desktop"; };
      environment = ../../../nixos/options/environment.nix;
      time = ../../../nixos/options/time.nix;
      i18n = ../../../nixos/options/i18n.nix;
      security = ../../../nixos/options/security.nix;
      programs = ../../../nixos/options/programs.nix;
      users = ../../../nixos/options/users.nix;
      fonts = ../../../nixos/options/fonts.nix;
      virtualisation = ../../../nixos/options/virtualisation.nix;
      qt = ../../../nixos/options/qt.nix;
      # sane = ../../../nixos/options/hardware/sane.nix;
      acplight = ../../../nixos/options/hardware/acplight.nix;

      services = [
        ../../../nixos/options/services/printing.nix
        ../../../nixos/options/services/openssh.nix
        ../../../nixos/options/services/tlp.nix
        ../../../nixos/options/services/displayManager/ly.nix
        # ../../../nixos/options/services/displayManager/lemurs.nix
        ../../../nixos/options/services/resolved.nix
        ../../../nixos/options/services/gnome-keyring.nix
      ];

      systemdUserServiceUnits = [
        # ../../../nixos/options/systemd/polkit-kde-agent.nix
        ../../../nixos/options/systemd/clipcatd.nix
        ../../../nixos/options/systemd/initial-dotfiles.nix
      ];
      systemd-conf = ../../../nixos/options/systemd/system-conf.nix;

      applications = [
        xremap-flake.nixosModules.default
        ../../../nixos/options/applications/xremap.nix
        ../../../nixos/options/applications/fcitx5.nix
        ../../../nixos/options/applications/tailscale.nix
        ../../../nixos/options/applications/pipewire.nix
        ../../../nixos/options/applications/thunar.nix
        # ../../../nixos/options/applications/xss-i3lock.nix
        ../../../nixos/options/applications/_1password.nix
        ../../../nixos/options/applications/sway.nix
        ../../../nixos/options/applications/gnupg.nix
      ];
    in
    [
      hardware
      extraMountFilesystems
      nvidia
      bluetooth

      # configuration.nix top level keys
      nix
      nixpkgs
      boot
      networking
      environment
      time
      i18n
      security
      programs
      users
      fonts
      virtualisation
      qt
      # sane
      acplight
      systemd-conf
    ]
    ++ services
    ++ systemdUserServiceUnits
    ++ hardwareModules
    ++ applications
    ++ [ ../../../nixos/home-manager.nix ];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.05"; # Did you read the comment?
}
