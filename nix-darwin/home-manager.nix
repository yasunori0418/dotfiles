# Home Manager の設定。本体の darwinModules.home-manager は、
# activation script の結合順を保つため呼び出し側の modules に並べる。
{ inputs, ... }:
{
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "hm_backup";
    extraSpecialArgs = { inherit inputs; };
    users."taiki.watanabe".imports = import ../home-manager/common.nix inputs ../home-manager/macos;
  };
}
