# GitHub の user-attachments を落とす CLI（YuitoSato/gh-asset）。nixpkgs に無いため自前で定義する。
# applications.nix（PATH 用。`gh-asset` を直接呼ぶスキルがある）と
# layat/profiles/gh_extension.nix（`gh asset` 用）の両方から callPackage する。
#
# 上流は Cargo.lock を commit しておらず、ソースビルドには lock の同梱が要るため、
# リリースのビルド済みバイナリを使う。更新時は version と hash を変える。
{
  lib,
  stdenvNoCC,
  fetchurl,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "gh-asset";
  version = "0.1.6";

  src = fetchurl {
    url = "https://github.com/YuitoSato/gh-asset/releases/download/v${finalAttrs.version}/gh-asset-aarch64-apple-darwin.tar.gz";
    hash = "sha256-/+ylLyfsMwqh0SCp3kZcpWn5N1buGzF9Sp4363/VTw8=";
    # gh_extension.nix が manifest.yml の組み立てに src の owner / repo / tag を読む。
    passthru = {
      owner = "YuitoSato";
      repo = "gh-asset";
      tag = "v${finalAttrs.version}";
    };
  };

  sourceRoot = ".";

  installPhase = ''
    runHook preInstall
    install -Dm755 gh-asset-aarch64-apple-darwin $out/bin/gh-asset
    runHook postInstall
  '';

  meta = {
    description = "CLI tool to download GitHub issue/PR assets";
    homepage = "https://github.com/YuitoSato/gh-asset";
    license = lib.licenses.asl20;
    mainProgram = "gh-asset";
    platforms = [ "aarch64-darwin" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
})
