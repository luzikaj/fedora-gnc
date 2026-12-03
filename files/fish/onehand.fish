# fish: one-handed setup (fedora-setup.sh). Lives in ~/.config/fish/conf.d/.
#
# Autosuggestions (grey text) are built into fish:
#   Right arrow or Ctrl+F  accept the whole suggestion
#   Alt+Right              accept one word
# z NAME     jump to a folder you've used before (zoxide); zi = pick from a list
# Ctrl+R     search history (fzf)   Ctrl+T  pick a file   Alt+C  cd into a folder
# y          yazi, the file manager; quit with q and the shell stays in its folder
# Prompt     Starship: folder (branch *changes ↑ahead) ⎈ k8s-context ❯   time on the right

status is-interactive; or exit

set -g fish_greeting

if type -q zoxide
    # fish 4.8+ keeps cd.fish inside the fish binary; zoxide before 0.9.9 looks
    # for it on disk and warns at every terminal. Give it its copy of cd first.
    if not functions -q __zoxide_cd_internal
        functions cd | string replace --regex -- '^function cd\s' 'function __zoxide_cd_internal ' | source
    end
    zoxide init fish | source
end

if type -q fzf
    fzf --fish | source
end

# Prompt: Starship (~/.config/starship.toml): folder, git branch and status,
# Kubernetes context, time on the right. Without starship fish's own prompt stays.
if type -q starship
    starship init fish | source
end

# LazyVim is the editor for git commits, sudoedit and the like.
set -gx EDITOR nvim
set -gx VISUAL nvim

# Short commands for one hand
abbr -a v nvim
abbr -a g git
abbr -a lg lazygit
abbr -a k kubectl
# "cd.." and "cd/home/git" (no space) turn into "cd .." / "cd /home/git" as you
# press Space or Enter, instead of "Unknown command".
function __onehand_cd_space
    string replace -r '^cd' 'cd ' -- $argv[1]
end
abbr -a onehand_cd_space --regex '^cd(\.\.|/|~).*' --function __onehand_cd_space

# y: yazi, and stay in the folder you left it in (q quits there; Q quits back).
function y --description 'yazi, then cd to where it was left'
    set -l tmp (mktemp -t yazi-cwd.XXXXXX)
    command yazi $argv --cwd-file="$tmp"
    if read -z cwd <"$tmp"; and test -n "$cwd"; and test "$cwd" != "$PWD"; and test -d "$cwd"
        builtin cd -- "$cwd"
    end
    command rm -f -- "$tmp"
end
