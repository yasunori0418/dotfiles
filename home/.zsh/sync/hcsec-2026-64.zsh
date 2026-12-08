# HCSEC-2026-64 v2: 署名鍵のローテーション完了後にこのブロックを消す
export TFENV_AUTO_INSTALL=false
export TENV_AUTO_INSTALL=false
export HOMEBREW_NO_AUTO_UPDATE=1
export MISE_AUTO_INSTALL_DISABLE_TOOLS=terraform,vault,packer,consul,nomad,boundary,terraform-ls,sentinel,waypoint
terraform() {
    case " $* " in
        *" -upgrade"*) echo "HCSEC-2026-64: -upgrade は停止中" >&2; return 1 ;;
        *" init "*)
            [ -f .terraform.lock.hcl ] || [ -n "$TF_ALLOW_NO_LOCK" ] || {
            echo "HCSEC-2026-64: .terraform.lock.hcl の無い init は停止中 (意図的なら TF_ALLOW_NO_LOCK=1)" >&2; return 1; } ;;
    esac
    command terraform "$@"
}
