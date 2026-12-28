# zoxide - smarter cd command with directory history tracking
zoxide_cache="${XDG_CACHE_HOME}/zoxide.zsh"
dotfiles_pins_lock="${DOTFILES}/.tack/pins.lock.json"
if [[ ! -f ${zoxide_cache} || ${dotfiles_pins_lock} -nt ${zoxide_cache} ]]; then
    zoxide init zsh >| ${zoxide_cache}
fi
source ${zoxide_cache}
unset zoxide_cache dotfiles_pins_lock
