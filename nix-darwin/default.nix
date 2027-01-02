{
  inputs,
  profileName,
  system,
  ...
}:
{
  inherit system;
  specialArgs = {
    inherit inputs;
  };
  modules =
    let
      inherit (import ../home-manager/args.nix inputs) hmConfigForNixDarwinModules;
      home-manager = hmConfigForNixDarwinModules system;
    in
    [
      ./${profileName}
      inputs.mac-app-util.darwinModules.default
    ]
    ++ home-manager;
}
