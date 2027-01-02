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
    inherit (inputs) nixos-hardware xremap-flake;
  };
  modules = [ ../hosts/nixos/${profileName} ];
}
