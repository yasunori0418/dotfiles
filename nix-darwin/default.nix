{
  inputs,
  profileName,
  system,
  ...
}:
{
  inherit system;
  specialArgs = { inherit inputs; };
  modules = [
    ./${profileName}
    inputs.mac-app-util.darwinModules.default
    inputs.home-manager.darwinModules.home-manager
    ./home-manager.nix
  ];
}
