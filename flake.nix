{
  description = "My dotfiles, all my wisdom, my castle.";

  nixConfig = {
    extra-substituters = [
      "https://cache.nixos.org/"
      "https://nix-community.cachix.org"
      "https://cache.numtide.com"
      "https://yasunori0418.cachix.org"
      "https://ryoppippi.cachix.org"
      "https://arto.cachix.org"
      "https://cclens.cachix.org"
      "https://cache.manic.systems"
    ];

    extra-trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
      "yasunori0418.cachix.org-1:mC1j+M5A6063OHaOB5bH2nS0BiCW/BJsSRiOWjLeV9o="
      "ryoppippi.cachix.org-1:b2LbtWNvJeL/qb1B6TYOMK+apaCps4SCbzlPRfSQIms="
      "arto.cachix.org-1:yaH0JQomRJTosIcTh2xZPKBEny41D7h6QUePYQzWYqc="
      "cclens.cachix.org-1:0QUNU6PuVyf+yXOvg3n1rd3FksBoB3s3/Jty50iKRNQ="
      "cache.manic.systems-1:s6OZanN8Us8vRi0jVivP3qlMn0cYHBjBALKrNe5nH8s="
    ];
  };

  outputs =
    { self, ... }:
    let
      # 依存は flake の inputs ではなく .tack/pins.toml で管理する。
      tack = import ./.tack;
      inherit (tack.nixpkgs) lib;
      pins = lib.pipe tack [
        # _ で始まる属性と __functor は tack の管理用なので、inputs として渡さない。
        (lib.flip removeAttrs [
          "_meta"
          "_patched"
          "__functor"
        ])
        # fetch / fixed の pin は素の文字列なので、flake = false の input と同じ { outPath } に揃える。
        (lib.mapAttrs (_: pin: if lib.isString pin then { outPath = pin; } else pin))
      ];
      # flake-parts の inputs' は引数の inputs ではなく self.inputs を読むため、self 側にも載せる。
      inputs = pins // {
        self = self // {
          inputs = pins;
        };
      };
    in
    inputs.flake-parts.lib.mkFlake { inherit inputs; } (
      { withSystem, flake-parts-lib, ... }:
      let
        # ref: https://flake.parts/dogfood-a-reusable-module.html?highlight=imports#example-with-importapply
        importApply =
          nixPath:
          let
            inherit (flake-parts-lib) importApply;
          in
          importApply nixPath { inherit withSystem; };
      in
      {
        imports =
          let
            treefmt.default = importApply ./flake-parts/treefmt.nix;
            devshell.default = importApply ./flake-parts/devshell.nix;
            layat.default = importApply ./flake-parts/layat.nix;
          in
          [
            inputs.treefmt-nix.flakeModule
            inputs.layat.flakeModules.default
            treefmt.default
            devshell.default
            layat.default
          ];
        systems = import inputs.systems;
        flake =
          let
            args =
              targetSystem:
              let
                f =
                  { profileName, system }:
                  import ./${targetSystem} {
                    inherit inputs profileName system;
                  };
              in
              f;
          in
          {
            nixosConfigurations =
              let
                inherit (inputs.nixpkgs.lib) nixosSystem;
                nixosArgs = args "nixos";
                system = "x86_64-linux";
              in
              {
                yasunori-laptop = nixosSystem (nixosArgs {
                  profileName = "yasunori-laptop";
                  inherit system;
                });
                yasunori-laptop2 = nixosSystem (nixosArgs {
                  profileName = "yasunori-laptop2";
                  inherit system;
                });
                yasunori-desktop = nixosSystem (nixosArgs {
                  profileName = "yasunori-desktop";
                  inherit system;
                });
                iso = nixosSystem {
                  inherit system;
                  modules = [ ./hosts/nixos/iso ];
                };
              };

            homeConfigurations =
              let
                mkHome =
                  system: module:
                  inputs.home-manager.lib.homeManagerConfiguration {
                    pkgs = import inputs.nixpkgs {
                      inherit system;
                      config.allowUnfree = true;
                    };
                    extraSpecialArgs = { inherit inputs; };
                    modules = import ./home-manager/common.nix inputs module;
                  };
              in
              {
                linux = mkHome "x86_64-linux" ./home-manager/linux;
                macos = mkHome "aarch64-darwin" ./home-manager/macos;
              };

            darwinConfigurations =
              let
                inherit (inputs.nix-darwin.lib) darwinSystem;
                darwinArgs = args "nix-darwin";
                system = "aarch64-darwin";
              in
              {
                LGPM-0151 = darwinSystem (darwinArgs {
                  profileName = "LGPM-0151";
                  inherit system;
                });
              };

          };
      }
    );
}
