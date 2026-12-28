{
  description = "My dotfiles, all my wisdom, my castle.";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/1e69be93f90631933f1b6cb823bc985c152d2575";
    nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    flake-parts.url = "github:hercules-ci/flake-parts";
    mac-app-util = {
      url = "github:hraban/mac-app-util";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    yasunori-nur.url = "github:yasunori0418/nur-packages";
    claude-desktop = {
      url = "github:k3d3/claude-desktop-linux-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    systems.url = "github:nix-systems/default";
    xremap-flake = {
      url = "github:xremap/nix-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    llm-agents-nix.url = "github:numtide/llm-agents.nix";
    nix-claude-code.url = "github:ryoppippi/nix-claude-code";
    cryoflow.url = "github:yasunori0418/cryoflow";
    arto.url = "github:arto-app/Arto";
    cclens.url = "git+https://github.com/lambdalisue/cclens?ref=refs/tags/v0.5.0&shallow=1";
    neovim-nightly-overlay.url = "github:nix-community/neovim-nightly-overlay";
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    layat.url = "github:yasunori0418/layat";

    matt-skills = {
      url = "github:mattpocock/skills";
      flake = false;
    };
    yomiyasu = {
      url = "github:nanaism/yomiyasu";
      flake = false;
    };
    yasunori-skills = {
      url = "github:yasunori0418/skills";
      flake = false;
    };
    tirith = {
      url = "github:sheeki03/tirith";
      flake = false;
    };
    herdr = {
      url = "github:herdrdev/herdr";
      flake = false;
    };
    herdr-worktrunk = {
      url = "github:devashish2203/herdr-worktrunk";
      flake = false;
    };
    herdr-navigator = {
      url = "github:thanhdat77/herdr-navigator";
      flake = false;
    };
    herdr-plus = {
      url = "github:cloudmanic/herdr-plus";
      flake = false;
    };
    skk-dict = {
      url = "github:skk-dev/dict";
      flake = false;
    };
    # 辞書は GitHub Releases でのみ配布される。更新はタグを書き換えて `nix flake lock`。
    # releases/latest の URL は中身が変わると lock の narHash と食い違うため使わない。
    skk-jawiki = {
      url = "file+https://github.com/tokuhirom/jawiki-kana-kanji-dict/releases/download/v2026.12.21.215743/SKK-JISYO.jawiki";
      flake = false;
    };
  };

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
    {
      # self,
      flake-parts,
      ...
    }@inputs:
    flake-parts.lib.mkFlake { inherit inputs; } (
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
                  profileName = "ThinkPadE14Gen2";
                  inherit system;
                });
                yasunori-laptop2 = nixosSystem (nixosArgs {
                  profileName = "ThinkPadP14sGen6";
                  inherit system;
                });
                yasunori-desktop = nixosSystem (nixosArgs {
                  profileName = "Desktop";
                  inherit system;
                });
                iso = nixosSystem {
                  inherit system;
                  modules = [ ./nixos/iso ];
                };
              };

            homeConfigurations =
              let
                inherit (inputs.home-manager.lib) homeManagerConfiguration;
                hmArgs = args "home-manager";
              in
              {
                linux = homeManagerConfiguration (hmArgs {
                  profileName = "linux";
                  system = "x86_64-linux";
                });
                macos = homeManagerConfiguration (hmArgs {
                  profileName = "macos";
                  system = "aarch64-darwin";
                });
              };

            darwinConfigurations =
              let
                inherit (inputs.nix-darwin.lib) darwinSystem;
                darwinArgs = args "nix-darwin";
                system = "aarch64-darwin";
              in
              {
                LGPM-0151 = darwinSystem (darwinArgs {
                  profileName = "lg-darwin";
                  inherit system;
                });
              };

          };
      }
    );
}