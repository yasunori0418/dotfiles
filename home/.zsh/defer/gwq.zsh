gwq_cache="${XDG_CACHE_HOME}/gwq.zsh"
dotfiles_pins_lock="${DOTFILES}/.tack/pins.lock.json"
if [[ ! -f ${gwq_cache} || ${dotfiles_pins_lock} -nt ${gwq_cache} ]]; then
    gwq completion zsh >| ${gwq_cache}
fi
source ${gwq_cache}
unset gwq_cache dotfiles_pins_lock
