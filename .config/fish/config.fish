source /usr/share/cachyos-fish-config/cachyos-config.fish

# ─── Custom Functions ───
function foam
    # This launches bash, sources your HOME version of OpenFOAM, 
    # and keeps the terminal open.
    bash --rcfile ~/software/OpenFOAM/OpenFOAM-12/etc/bashrc
end

# ─── Modern CLI Replacements & Aliases ───
alias ls='eza --icons=always --group-directories-first'
alias ll='eza -la --icons=always --group-directories-first --git'
alias la='eza -a --icons=always --group-directories-first'
alias lt='eza --tree --level=2 --icons=always'
alias tree='eza --tree --icons=always'
alias cat='bat --paging=never'
alias grep='grep --color=auto'
alias matlab='env QT_QPA_PLATFORM=xcb /usr/bin/matlab'

# ─── Dotfiles Git Aliases ───
alias dst='dots status -s'
alias ddiff='dots diff'
alias dcommit='dots commit -am'
alias dpush='dots push'

# ─── Interactive Integrations ───
if status is-interactive
    # Fast smart directory navigation: 'z <dir>'
    zoxide init fish | source

    # Fuzzy finder with rounded border and bat syntax preview
    fzf --fish | source
    set -gx FZF_DEFAULT_OPTS "--height 45% --layout=reverse --border=rounded --inline-info --color=16 --preview 'bat --style=numbers --color=always --line-range :300 {}'"
end

# opencode
fish_add_path /home/goatnath/.opencode/bin
