{ lib, ... }:
{
  # gcr-ssh-agent も連動して有効になる。ソケットは home/.zshenv の SSH_AUTH_SOCK で指す
  services.gnome.gnome-keyring.enable = true;

  # passwd でのパスワード変更をキーリングにも反映し、次回ログインの自動解錠を保つ
  security.pam.services.passwd = {
    enableGnomeKeyring = true;
    # 既定の sufficient では pam_unix の成功で終わり、pam_gnome_keyring に到達しない
    rules.password.unix.control = lib.mkForce "requisite";
  };
}
