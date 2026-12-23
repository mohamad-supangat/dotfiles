set fish_greeting "Semangat jangan menyerah 😃"

# add some path
fish_add_path $HOME/.scripts
fish_add_path $HOME/.local/bin
fish_add_path /usr/local/bin
fish_add_path $HOME/.config/composer/vendor/bin
fish_add_path $HOME/.local/share/gem/ruby/3.0.0/bin
fish_add_path /usr/lib/jvm/java-8-openjdk/bin
fish_add_path /opt/android-sdk/build-tools/30.0.3
fish_add_path $HOME/go/bin
fish_add_path $HOME/bin
fish_add_path $HOME/.local/share/zana/bin
fish_add_path $HOME/.cargo/bin
fish_add_path $HOME/.local/share/nvim/mason/bin

if test -f "$HOME/.private-env"
    source "$HOME/.private-env"
end

if test -f "$HOME/.cache/wal/colors.fish"
    source "$HOME/.cache/wal/colors.fish"
end

set --export EDITOR nvim

# init starship default prompts
# starship init fish | source

# aliases sections
# alias node="bun run --bun"
alias ace="node ace"
alias ask="sgpt"
alias ls="ls -a --color"
alias art="php artisan"
alias gi="lazygit"
alias artisan="$HOME/projects/php/8.3/cli-no-port.sh php artisan"
alias artisan7="$HOME/projects/php/7.4/cli-no-port.sh php artisan"
alias artisan8.4="$HOME/projects/php/8.4/cli-no-port.sh php artisan"

alias dc="docker-compose"
alias pm="python manage.py"
alias tmuxproject="tmuxinator"
alias se="sudo -E"
alias composer7="$HOME/projects/php/7.4/cli-no-port.sh composer"
alias update-font-cache="fc-cache -f -v"
alias mc="mariadb -uroot -pdocker -h127.0.0.1"

# neovim drop in
alias vi="nvim"
alias v="nvim"
alias vim="nvim"

alias create-laravel-project="composer create-project laravel/laravel"
alias create-vite-project="pnpm create vite"
alias readme-md-generator="pnpx readme-md-generator"
alias adb-screenshot="adb exec-out screencap -p > $HOME/Pictures/screenshots/android-(date +'%Y-%m-%d-%H-%M-%S').png"
alias tmux-save-pane='tmux capture-pane -pS -'
alias pnpm-install-aura-erp-installer="pnpm add -g git+ssh://git@gitlab.com:aura-erp/installer.git"
alias pac="sudo pacman"
alias comigo="comi -c $HOME/.config/comigo/config.toml"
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

# pnpm
set -gx PNPM_HOME "$HOME/.local/share/pnpm"
if not string match -q -- $PNPM_HOME $PATH
    set -gx PATH "$PNPM_HOME" $PATH
end
# pnpm end

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

# flutter
fish_add_path $HOME/Android/flutter/bin

# android-sdk
if test -n "$ANDROID_HOME"
    fish_add_path $ANDROID_HOME/platform-tools
    fish_add_path $ANDROID_HOME/cmdline-tools/bin
    fish_add_path $ANDROID_HOME/tools
end

alias dart_build='dart run build_runner build --delete-conflicting-outputs'

# phpenv
set -x PHPENV_ROOT "$HOME/.phpenv"
if test -d "$HOME/.phpenv"
    set -x PATH "$HOME/.phpenv/bin" $PATH
    status --is-interactive; and . (phpenv init - | psub)
end

set -gx PATH $HOME/bin $PATH

# Added by Antigravity CLI installer
set -gx PATH "$HOME/.local/bin" $PATH

set --export RIPGREP_CONFIG_PATH "$HOME/.ripgreprc"
