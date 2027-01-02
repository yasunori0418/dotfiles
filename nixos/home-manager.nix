# Home Manager の組み込み。使うホストが個別に import する（iso は使わない）。
{ inputs, ... }:
{
  imports = [ inputs.home-manager.nixosModules.home-manager ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "hm_backup";
    extraSpecialArgs = { inherit inputs; };
    users.yasunori.imports = import ../home-manager/common.nix inputs ../home-manager/linux;
  };
}
