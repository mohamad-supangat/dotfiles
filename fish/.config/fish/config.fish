set fish_greeting "Semangat jangan menyerah 😃"

# add some path
fish_add_path ~/.scripts
fish_add_path ~/.local/bin
fish_add_path /usr/local/bin
fish_add_path ~/.config/composer/vendor/bin
fish_add_path ~/.local/share/gem/ruby/3.0.0/bin
fish_add_path /usr/lib/jvm/java-8-openjdk/bin
fish_add_path /opt/android-sdk/build-tools/30.0.3
fish_add_path ~/go/bin
fish_add_path ~/bin
fish_add_path ~/.local/share/zana/bin
fish_add_path ~/.cargo/bin
fish_add_path ~/.local/share/nvim/mason/bin

if test -f "~/.private-env"
    source ~/.private-env
end

if test -f ~/.cache/wal/colors.fish
    source ~/.cache/wal/colors.fish
end

set --export EDITOR nvim

# init starship default prompts
# starship init fish | source

# aliases sections
# alias node="bun run --bun"
alias ace="node ace"
alias ask="sgpt"
alias ls="ls -a --color"
alias ask="sgpt"
alias art="php artisan"
alias gi="lazygit"
alias artisan="~/projects/php/8.3/cli-no-port.sh php artisan"
alias artisan7="~/projects/php/7.4/cli-no-port.sh php artisan"
alias artisan8.4="~/projects/php/8.4/cli-no-port.sh php artisan"

alias dc="docker-compose"
alias pm="python manage.py"
alias tmuxproject="tmuxinator"
alias se="sudo -E"
alias composer7="~/projects/php/7.4/cli-no-port.sh composer"
alias update-font-cache="fc-cache -f -v"
alias mc="mariadb -uroot -pdocker -h127.0.0.1"
# neovim drop in
alias vi="nvim"
alias v="nvim"
alias vim="nvim"

alias create-laravel-project="composer create-project laravel/laravel"
alias create-vite-project="pnpm create vite"
alias readme-md-generator="pnpx readme-md-generator"
# alias odoo-readme-md-to-description="mkdir -p static/description && github-markdown README.md > static/description/index.html"
# alias adb-push-public-key="adb push ~/.android/adbkey.pub /data/misc/adb/adb_keys"
alias adb-screenshot="adb exec-out screencap -p > ~/Pictures/screenshots/android-$(date +"%Y-%m-%d-%H-%M-%S").png"
alias tmux-save-pane='tmux capture-pane -pS -'
alias pnpm-install-aura-erp-installer="pnpm add -g git+ssh://git@gitlab.com:aura-erp/installer.git"
alias pac="sudo pacman"
alias comigo="comi -c ~/.config/comigo/config.toml"
alias de="docker exec"

# lsd ls but for rust
if type -q lsd
    alias ls='lsd'
    alias l='lsd -l'
    alias la='lsd -a'
    alias lla='lsd -la'
    alias lt='lsd --tree'
end

# jika ada helix maka gunakan helix sebagai text editor utama
if type -q hx
    alias vi="hx"
    alias v="hx"
    alias vim="hx"
    alias nvim="hx"
end

if type -q yazi
    alias n='yazi'
end

# alias sync-odoo-addons-pangat="rsync -azP ~/odoo/addons/ pangat@192.168.10.112:/home/pangat/odoo-15/addons/"
# alias sync-odoo-addons="rsync -azP ~/odoo/addons/ root@192.168.10.112:/home/saverid/odoo_22/addons/"

# alias pulseaudi-stream-simple-protocol-tcp="pactl load-module module-simple-protocol-tcp source=102 record=true port=12345 && adb reverse tcp:12345 tcp:12345"
# alias nchat-wa="nchat -d ~/.nchat-main-wa"
# alias release-it-gitlab="release-it --gitlab.release"
# alias release-it-github="release-it --github.release"

# alias mangal="docker run --rm -ti -e \"TERM=xterm-256color\" -v ~/Downloads/Manga/:/downloads -v ~/.config/mangal/config:/config metafates/mangal"
# alias glab-jvm="GITLAB_TOKEN=$GITLAB_JVM_TOKEN glab"
# alias release-it-jvm="GITLAB_TOKEN=$GITLAB_JVM_TOKEN release-it --gitlab.release"

# auto start sway
# if test (tty) = /dev/tty1
#     exec tbsm
# end

# pnpm
set -gx PNPM_HOME "/home/deve/.local/share/pnpm"
if not string match -q -- $PNPM_HOME $PATH
    set -gx PATH "$PNPM_HOME" $PATH
end
# pnpm end
# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

# ruby gem

#flutter
fish_add_path ~/Android/flutter/bin/

# android -sdk
fish_add_path $ANDROID_HOME/platform-tools
fish_add_path $ANDROID_HOME/cmdline-tools/bin
fish_add_path $ANDROID_HOME/tools
alias dart_build='dart run build_runner build --delete-confli
cting-outputs'
# phpenv
set -x PHPENV_ROOT "/home/deve/.phpenv"
if test -d "/home/deve/.phpenv"
    set -x PATH "/home/deve/.phpenv/bin" $PATH
    status --is-interactive; and . (phpenv init -|psub)
end
set -gx PATH $HOME/bin $PATH

# Added by Antigravity CLI installer
set -gx PATH "/home/deve/.local/bin" $PATH

set --export RIPGREP_CONFIG_PATH "$HOME/.ripgreprc"
