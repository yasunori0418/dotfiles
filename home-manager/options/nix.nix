{ lib, pkgs, ... }:
{
  nix = {
    # standalone の homeConfigurations 用。NixOS/nix-darwin モジュール経由では OS 側の nix.package が優先される
    package = lib.mkDefault pkgs.nix;
    checkConfig = true;
    nixPath = [
      "nixpkgs=flake:nixpkgs"
    ];
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
        "pipe-operators"
      ];
      max-jobs = 8;
      sandbox = if pkgs.stdenv.hostPlatform.isLinux then true else false;
      substituters = [
        "https://cache.nixos.org/"
        "https://nix-community.cachix.org"
        "https://yasunori0418.cachix.org"
        "https://devenv.cachix.org"
        "https://cache.numtide.com"
        "https://ryoppippi.cachix.org"
        "https://arto.cachix.org"
        "https://cclens.cachix.org"
        "https://cache.manic.systems"
      ];
      trusted-substituters = [
        "https://cache.nixos.org/"
        "https://nix-community.cachix.org"
        "https://yasunori0418.cachix.org"
        "https://devenv.cachix.org"
        "https://cache.numtide.com"
        "https://ryoppippi.cachix.org"
        "https://arto.cachix.org"
        "https://cclens.cachix.org"
        "https://cache.manic.systems"
      ];
      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "yasunori0418.cachix.org-1:mC1j+M5A6063OHaOB5bH2nS0BiCW/BJsSRiOWjLeV9o="
        "devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuibQv+f9TZLr6cv/Hm9XgU50cw="
        "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
        "ryoppippi.cachix.org-1:b2LbtWNvJeL/qb1B6TYOMK+apaCps4SCbzlPRfSQIms="
        "arto.cachix.org-1:yaH0JQomRJTosIcTh2xZPKBEny41D7h6QUePYQzWYqc="
        "cclens.cachix.org-1:0QUNU6PuVyf+yXOvg3n1rd3FksBoB3s3/Jty50iKRNQ="
        "cache.manic.systems-1:s6OZanN8Us8vRi0jVivP3qlMn0cYHBjBALKrNe5nH8s="
      ];
    };
    registry = {
      nixpkgs = {
        from = {
          id = "nixpkgs";
          type = "indirect";
        };
        to = {
          type = "path";
          path = "${builtins.toString pkgs.path}";
        };
      };
    };
  };
}
