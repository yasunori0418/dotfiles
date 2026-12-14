{
  services.displayManager.ly = {
    enable = true;
    settings = {
      # FIXME: nixpkgs の ly モジュールが削除済みの `tty` を参照して eval が落ちる不具合の回避策。
      # NixOS/nixpkgs@5ef3d735f487 (nixos/ly: fix references to old `tty` option) が
      # nixpkgs-unstable に入ったら削除する。値は上流の x_vt 既定値 (tty1) に合わせる。
      tty = 1;
    };
  };
}
