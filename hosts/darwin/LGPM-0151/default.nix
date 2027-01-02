{ pkgs, ... }:
{
  nixpkgs.hostPlatform = "aarch64-darwin";

  imports =
    let
      name = "taiki.watanabe";
      hostName = "LGPM-0151";

      nix = ../../../nix-darwin/settings/nix.nix;
      nixpkgs = ../../../nix-darwin/settings/nixpkgs.nix;
      users = import ../../../nix-darwin/settings/users.nix {
        inherit pkgs name;
      };
      homebrew = ../../../nix-darwin/settings/homebrew.nix;
      fonts = ../../../nix-darwin/settings/fonts.nix;
      time = ../../../nix-darwin/settings/time.nix;
      security = ../../../nix-darwin/settings/security.nix;
      networking = import ../../../nix-darwin/settings/networking.nix {
        inherit hostName name;
      };
      system = import ../../../nix-darwin/settings/system.nix { inherit name; };
    in
    [
      nix
      nixpkgs
      users
      homebrew
      fonts
      time
      security
      networking
      system
    ];
}
