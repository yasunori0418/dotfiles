{ lib, ... }:
{
  services.gnome = {
    gnome-keyring.enable = true;
    # gnome-keyring に連動して既定で有効になり、SSH_AUTH_SOCK を
    # 自前の ssh-agent (options/systemd/ssh-agent.nix) から奪うため無効にする
    gcr-ssh-agent.enable = false;
  };

  # passwd でのパスワード変更をキーリングにも反映し、次回ログインの自動解錠を保つ
  security.pam.services.passwd = {
    enableGnomeKeyring = true;
    # 既定の sufficient では pam_unix の成功で終わり、pam_gnome_keyring に到達しない
    rules.password.unix.control = lib.mkForce "requisite";
  };
}
