# This filename overrides Homebrew's vendor_conf.d hook so mise uses the PATH below.
fish_add_path -mP /opt/homebrew/bin /opt/homebrew/sbin
fish_add_path -P ~/go/bin ~/.local/bin ~/.cargo/bin

if status is-interactive; or test -d /opt/homebrew
    mise activate fish | source
end
