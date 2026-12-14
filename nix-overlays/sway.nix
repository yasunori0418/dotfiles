# NixOS/nixpkgs@634ef3af2c3c (sway-unwrapped: handle LIBINPUT_CONFIG_SCROLL_CIRCULAR) が
# nixpkgs-unstable に届くまでの暫定。libinput 1.32.0 で追加された enum 値を sway 1.12 が
# switch で扱っておらず、-Werror=switch でビルドが落ちるため上流 sway の修正コミットを当てる
final: prev: {
  sway-unwrapped = prev.sway-unwrapped.overrideAttrs (oldAttrs: {
    patches = (oldAttrs.patches or [ ]) ++ [
      (prev.fetchpatch2 {
        name = "handle-libinput-config-scroll-circular.patch";
        url = "https://github.com/swaywm/sway/commit/1652c54b73f67df17b7b4ab0b0f7048204aa8104.patch?full_index=1";
        hash = "sha256-BZGG0e9vTwCNe1j5J0QUA7wKfqxSEz3w5OH8PgvIL+k=";
      })
    ];
  });
}
