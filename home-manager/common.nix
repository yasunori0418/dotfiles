# OS 別モジュールに共通の外部モジュールを足した modules のリストを返す。
# NixOS / nix-darwin への組み込みと homeConfigurations の両方がこれを使う。
# 並び順は home.packages の結合順に影響するので、OS 別モジュールを先頭に置く。
inputs: osModule: [
  osModule
  inputs.nix-index-database.homeModules.default
  inputs.layat.homeManagerModules.default
]
