{
  # homebrew
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      cleanup = "uninstall"; # nix-darwin経由だけでbrew installさせる
    };
    casks = [
      "1password"
      "1password-cli"
      "stats"
      "temurin@17"
      "temurin@21"
      "rancher" # similar docker desktop
      "as-timer"
      "raycast"
      "jordanbaird-ice"
      "keycastr"
    ];
    brews = [
      "watch"
      "tfenv"
    ];
  };

}
