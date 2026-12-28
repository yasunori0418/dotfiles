direnv_cache="${XDG_CACHE_HOME}/direnv.zsh"
dotfiles_pins_lock="${DOTFILES}/.tack/pins.lock.json"
if [[ ! -f ${direnv_cache} || ${dotfiles_pins_lock} -nt ${direnv_cache} ]]; then
    direnv hook zsh >| ${direnv_cache}
fi
source ${direnv_cache}
unset direnv_cache dotfiles_pins_lock
