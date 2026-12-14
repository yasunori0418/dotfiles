_: {
  nixpkgs = {
    config.allowUnfree = true;
    overlays = [
      (import ../../nix-overlays/clipcat.nix)
      (import ../../nix-overlays/sway.nix)
    ];
  };
}
