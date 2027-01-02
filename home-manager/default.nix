{
  inputs,
  profileName,
  system,
  ...
}:
{
  pkgs = import inputs.nixpkgs {
    inherit system;
    config.allowUnfree = true;
  };
  extraSpecialArgs = { inherit inputs; };
  modules = [
    ./${profileName}
    inputs.nix-index-database.homeModules.default
    inputs.layat.homeManagerModules.default
  ];
}
