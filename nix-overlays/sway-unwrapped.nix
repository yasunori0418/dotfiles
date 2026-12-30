# 仮想キーボード（fcitx5 など）が消えると seat のキーボードが NULL になり、直後に
# 起動したクライアントへ keymap が届かない。Electron 製アプリ（1Password など）は
# この状態でフォーカスを受けると xkb_state_update_mask で SIGSEGV する。
# 上流では修正済みだが 1.12 には未収録。修正を含む sway へ更新したらこの overlay を消す。
# refer:
# https://github.com/swaywm/sway/pull/9328
# https://github.com/swaywm/sway/issues/8169
final: prev: {
  sway-unwrapped = prev.sway-unwrapped.overrideAttrs (oldAttrs: {
    patches = (oldAttrs.patches or [ ]) ++ [
      (final.fetchpatch2 {
        name = "keep-seat-keyboard-while-others-remain.patch";
        url = "https://github.com/swaywm/sway/commit/f916a0cdc726319f1e88338bb95fb4535a5bbf60.patch?full_index=1";
        hash = "sha256-r4AUCqYdtf4hvvnsFzzRByKn1S5rUW64PHZdp7uV/yU=";
      })
    ];
  });
}
