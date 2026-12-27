# See https://fishshell.com/docs/current/language.html#configuration-files
fish_add_path -mP /opt/homebrew/bin /opt/homebrew/sbin
fish_add_path -P ~/go/bin ~/.local/bin ~/.cargo/bin

mise activate fish | source
