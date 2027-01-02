# ThinkPad P14s Gen6
{
  pkgs,
  xremap-flake,
  ...
}:
{
  imports =
    let
      hardware = ./hardware-configuration.nix;

      # configuration.nix top level keys
      nix = ../../../nixos/options/nix.nix;
      nixpkgs = ../../../nixos/options/nixpkgs.nix;
      boot = ../../../nixos/options/boot.nix;
      networking = import ../../../nixos/options/networking.nix {
        hostName = "yasunori-laptop2";
        wifi-power-save = true;
      };
      environment = ../../../nixos/options/environment.nix;
      time = ../../../nixos/options/time.nix;
      i18n = ../../../nixos/options/i18n.nix;
      security = ../../../nixos/options/security.nix;
      programs = ../../../nixos/options/programs.nix;
      users = ../../../nixos/options/users.nix;
      fonts = ../../../nixos/options/fonts.nix;
      virtualisation = ../../../nixos/options/virtualisation.nix;
      qt = ../../../nixos/options/qt.nix;
      acplight = ../../../nixos/options/hardware/acplight.nix;
      bluetooth = ../../../nixos/options/hardware/bluetooth.nix;

      services = [
        ../../../nixos/options/services/printing.nix
        ../../../nixos/options/services/openssh.nix
        ../../../nixos/options/services/tlp.nix
        ../../../nixos/options/services/displayManager/ly.nix
        # ../../../nixos/options/services/displayManager/lemurs.nix
        ../../../nixos/options/services/resolved.nix
        ../../../nixos/options/services/gnome-keyring.nix
        ../../../nixos/options/services/logind.nix
        ../../../nixos/options/services/fwupd.nix
      ];

      systemd = [
        ../../../nixos/options/systemd/system-conf.nix
        # ../../../nixos/options/systemd/polkit-kde-agent.nix
        ../../../nixos/options/systemd/clipcatd.nix
        ../../../nixos/options/systemd/initial-dotfiles.nix
      ];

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
      acplight
      bluetooth
    ]
    ++ services
    ++ systemd
    ++ applications
    ++ [ ../../../nixos/home-manager.nix ];

  hardware = {
    enableRedistributableFirmware = true;
    graphics = {
      enable = true;
      extraPackages = with pkgs; [
        intel-media-driver # VA-API用 (iHDドライバ)
        intel-vaapi-driver # 古いアプリケーション用
        libvdpau-va-gl
        vpl-gpu-rt # Intel Arc/12世代以降のQuick Sync (QSV) 用
        intel-compute-runtime # OpenCL用
      ];
    };
  };

  environment.sessionVariables = {
    # VA-APIドライバの指定
    LIBVA_DRIVER_NAME = "iHD";
    # Waylandを使用する場合、Electronアプリ等の安定性を向上
    NIXOS_OZONE_WL = "1";
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.05"; # Did you read the comment?
}
