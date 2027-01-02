# システム構成（nixosConfigurations / darwinConfigurations / homeConfigurations）の定義。
#
# hosts/<class>/<ホスト名>/ を列挙してシステム構成にする。ディレクトリ名がそのまま
# flake の属性名になり、`nixos-rebuild` / `darwin-rebuild` の `--flake .` はこの名前を
# 実機のホスト名で引く。system は各ホストが nixpkgs.hostPlatform で宣言する。

# The importApply argument. Use this to reference things defined locally,
# as opposed to the flake where this is imported.
localFlake:

# Regular module arguments; self, inputs, etc all reference the final user flake,
# where this module was imported.
{ inputs, lib, ... }:
let
  hostsIn =
    dir:
    lib.pipe dir [
      builtins.readDir
      (lib.filterAttrs (_: type: type == "directory"))
      lib.attrNames
    ];

  nixosHost =
    name:
    inputs.nixpkgs.lib.nixosSystem {
      specialArgs = {
        inherit inputs;
        inherit (inputs) nixos-hardware xremap-flake;
      };
      modules = [ (../hosts/nixos + "/${name}") ];
    };

  darwinHost =
    name:
    inputs.nix-darwin.lib.darwinSystem {
      specialArgs = { inherit inputs; };
      # 並び順は activation script の結合順に影響する。
      modules = [
        (../hosts/darwin + "/${name}")
        inputs.mac-app-util.darwinModules.default
        inputs.home-manager.darwinModules.home-manager
        ../nix-darwin/home-manager.nix
      ];
    };

  home =
    system: module:
    inputs.home-manager.lib.homeManagerConfiguration {
      pkgs = import inputs.nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
      extraSpecialArgs = { inherit inputs; };
      modules = import ../home-manager/common.nix inputs module;
    };
in
{
  flake = {
    nixosConfigurations = lib.genAttrs (hostsIn ../hosts/nixos) nixosHost;
    darwinConfigurations = lib.genAttrs (hostsIn ../hosts/darwin) darwinHost;
    homeConfigurations = {
      linux = home "x86_64-linux" ../home-manager/linux;
      macos = home "aarch64-darwin" ../home-manager/macos;
    };
  };
}
