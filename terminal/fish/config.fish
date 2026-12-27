set -q DOTFILES; or set -g DOTFILES (path resolve (status filename) | path dirname | path dirname | path dirname)

set -gx DOTNET_CLI_TELEMETRY_OPTOUT true
set -gx DO_NOT_TRACK 1
set -gx BAT_THEME dark-plus-black
set -gx EZA_CONFIG_DIR ~/.config/eza
set -gx TERMINAL /Applications/Ghostty.app/Contents/MacOS/ghostty

set -gx HOMEBREW_PREFIX /opt/homebrew
set -gx HOMEBREW_CELLAR /opt/homebrew/Cellar
set -gx HOMEBREW_REPOSITORY /opt/homebrew

status is-interactive; or return

set -g fish_greeting

abbr -a ll 'eza -la --git --icons --group-directories-first'
abbr -a la 'eza -a --icons --group-directories-first'
abbr -a c clear
abbr -a reload 'exec fish'
abbr -a home 'cd ~'
abbr -a dev 'cd ~/Dev'
abbr -a dot 'cd $DOTFILES'
abbr -a desk 'cd ~/Desktop'
abbr -a docs 'cd ~/Documents'
abbr -a dl 'cd ~/Downloads'
abbr -a news eilmeldung
abbr -a dotdot --regex '^\.\.+$' --function multicd
abbr -a tmp 'cd $TMPDIR'

set -g fish_color_normal D4D4D4
set -g fish_color_command DCDCAA
set -g fish_color_keyword C586C0
set -g fish_color_param 9CDCFE
set -g fish_color_option B5CEA8
set -g fish_color_valid_path --underline
set -g fish_color_quote CE9178
set -g fish_color_escape D7BA7D
set -g fish_color_operator D4D4D4
set -g fish_color_redirection D4D4D4
set -g fish_color_end D4D4D4
set -g fish_color_comment 888888 --italics
set -g fish_color_error F44747
set -g fish_color_autosuggestion 666666
set -g fish_color_selection --background=264F78
set -g fish_color_search_match --background=264F78
set -g fish_pager_color_prefix 4FC1FF
set -g fish_pager_color_completion CCCCCC
set -g fish_pager_color_description 8B949E
set -g fish_pager_color_progress 8B949E
set -g fish_pager_color_selected_background --background=323232

set -g fzf_theme_opts \
    '--color=bg+:#323232,bg:-1,spinner:#C586C0,hl:#4FC1FF' \
    '--color=fg:#CCCCCC,header:#D7BA7D,info:#8B949E,pointer:#0078D4' \
    '--color=marker:#DCDCAA,fg+:#FFFFFF,prompt:#569CD6,hl+:#4FC1FF'

zoxide init fish --cmd cd | source

set -gx FZF_DEFAULT_COMMAND 'fd --type f --hidden --follow --exclude .git'
set -gx FZF_CTRL_T_COMMAND $FZF_DEFAULT_COMMAND
set -gx FZF_ALT_C_COMMAND 'fd --type d --hidden --follow --exclude .git'
set -gx FZF_DEFAULT_OPTS '--height 40% --layout=reverse --border' $fzf_theme_opts
fzf --fish | source
atuin init fish --disable-up-arrow | source

function starship_transient_prompt_func
    starship module character $argv
end
starship init fish --print-full-init | source
enable_transience

source ~/.orbstack/shell/init2.fish 2>/dev/null || :

