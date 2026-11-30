# /etc/profile.d/onehand-starship.sh: the Starship prompt in bash and zsh too
# (One-Handed Fedora Remix; fish loads it from its own config).
# Your prompt settings: ~/.config/starship.toml. Don't want it in one shell?
# Set ONEHAND_NO_STARSHIP=1 before this runs (e.g. at the top of ~/.bashrc).
case "$-" in *i*) ;; *) return 0 2>/dev/null ;; esac
if [ -z "${ONEHAND_NO_STARSHIP:-}" ] && command -v starship >/dev/null 2>&1; then
    if [ -n "${BASH_VERSION:-}" ]; then
        eval "$(starship init bash)"
    elif [ -n "${ZSH_VERSION:-}" ]; then
        eval "$(starship init zsh)"
    fi
fi
