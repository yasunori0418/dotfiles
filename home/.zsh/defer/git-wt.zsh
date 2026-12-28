git_wt_cache="${XDG_CACHE_HOME}/git-wt.zsh"
dotfiles_pins_lock="${DOTFILES}/.tack/pins.lock.json"
if [[ ! -f ${git_wt_cache} || ${dotfiles_pins_lock} -nt ${git_wt_cache} ]]; then
    git-wt --init zsh >| ${git_wt_cache}
fi
source ${git_wt_cache}
unset git_wt_cache dotfiles_pins_lock
