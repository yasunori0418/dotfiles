{ ... }:
{
  services.gnome = {
    gnome-keyring.enable = true;
    # gnome-keyring に連動して既定で有効になり、SSH_AUTH_SOCK を
    # 自前の ssh-agent (options/systemd/ssh-agent.nix) から奪うため無効にする
    gcr-ssh-agent.enable = false;
  };
}
