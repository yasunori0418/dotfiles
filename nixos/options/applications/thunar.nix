# Refer: https://nixos.wiki/wiki/Thunar
{ pkgs, ... }:
{
  programs = {
    # If xfce is not used as desktop and therefore xfconf is not enabled,
    # preference changes are discarded.
    # In that case enable the xfconf program manually to be able to save preference
    xfconf.enable = true;
    thunar = {
      enable = true;
      plugins = with pkgs; [
        thunar-archive-plugin
        thunar-volman
        thunar-media-tags-plugin
      ];
    };
  };
  services = {
    gvfs.enable = true; # Mount, trash, and other functionalities
    tumbler.enable = true; # Thumbnail support for images
  };

  # ブート時の home-manager activation は dconf load を一時的な D-Bus セッションで実行し、
  # そこで gvfsd が起動する。XDG_RUNTIME_DIR が無いため gvfsd-fuse は ~/.gvfs にマウントし、
  # 直後のバス終了で SEGV して死んだマウントが残り、thunar がホームを開くたびにエラーになる。
  systemd.services.home-manager-yasunori.environment.GVFS_DISABLE_FUSE = "1";
}
