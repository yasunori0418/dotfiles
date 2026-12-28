# mise - polyglot runtime manager
mise_cache="${XDG_CACHE_HOME}/mise.zsh"
dotfiles_pins_lock="${DOTFILES}/.tack/pins.lock.json"
if [[ ! -f ${mise_cache} || ${dotfiles_pins_lock} -nt ${mise_cache} ]]; then
    mise activate zsh >| ${mise_cache}
fi
source ${mise_cache}
unset mise_cache dotfiles_pins_lock
