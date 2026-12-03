# Interactive zsh. Load order matters: completion before fzf-tab, fzf-tab
# after fzf, syntax highlighting last.

setopt interactive_comments

# One history shared by every terminal; a leading space keeps a command out
HISTFILE="${XDG_STATE_HOME:-$HOME/.local/state}/zsh/history"
HISTSIZE=50000
SAVEHIST=50000
[[ -d ${HISTFILE:h} ]] || mkdir -p ${HISTFILE:h}
setopt extended_history share_history hist_ignore_all_dups hist_ignore_space hist_reduce_blanks hist_verify

# Theme colors from matugen (fzf, autosuggestions, fastfetch)
[[ -r ~/.config/zsh/colors.zsh ]] && source ~/.config/zsh/colors.zsh

# Fastfetch with a random PNG from ~/Pictures/fastfetch in kitty, fitted into
# 30x16 cells (a cell is 2.34 times as tall as wide), else the small Arch logo.
# ff --same redraws with the last image.
ff() {
    local -a args imgs
    imgs=(~/Pictures/fastfetch/*.png(N))
    if [[ $TERM == xterm-kitty ]] && (( $#imgs )); then
        [[ $1 == --same && -r $_ff_img ]] || typeset -g _ff_img=${imgs[RANDOM % $#imgs + 1]}
        local img=$_ff_img
        if [[ $(file -b -- $img) =~ '([0-9]+) x ([0-9]+)' ]]; then
            local -F cell=2.34
            local -F ratio=$(( match[1] * 1.0 / match[2] ))
            local -i rows=$(( 30 / (cell * ratio) ))
            (( rows > 16 )) && rows=16
            (( rows < 1 )) && rows=1
            local -i cols=$(( cell * ratio * rows + 0.5 ))
            args=(--logo "$img" --logo-type kitty --logo-width $cols --logo-height $rows)
        fi
    fi
    (( $#args )) || args=(--logo arch_small --logo-type builtin)
    # matugen primary color as a 24-bit ANSI code
    if [[ $MATUGEN_PRIMARY =~ '^#[0-9a-fA-F]{6}$' ]]; then
        local hex=${MATUGEN_PRIMARY#\#}
        args+=(--color "38;2;$(( 16#${hex[1,2]} ));$(( 16#${hex[3,4]} ));$(( 16#${hex[5,6]} ))")
    fi
    fastfetch "${args[@]}"
}
if [[ -z "$ZED_TERM" ]]; then
    ff
    # kitty rewraps text on resize but leaves the image where it was, so redraw
    # on every real size change until the first command runs
    if [[ $TERM == xterm-kitty ]]; then
        typeset -g _ff_size=$(stty size 2>/dev/null)
        TRAPWINCH() {
            local size=$(stty size 2>/dev/null)
            [[ $size == $_ff_size ]] && return 0
            _ff_size=$size
            zle && zle -I
            clear
            ff --same
        }
        _ff_redraw_off() {
            unfunction TRAPWINCH 2>/dev/null
            add-zsh-hook -d preexec _ff_redraw_off
        }
        autoload -Uz add-zsh-hook
        add-zsh-hook preexec _ff_redraw_off
    fi
fi

# Emacs keys, plus Ctrl+arrows by word and Home / End / Delete as kitty sends them.
bindkey -e
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word
bindkey '^[[1;3C' forward-word
bindkey '^[[1;3D' backward-word
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[[3~' delete-char

# Completion. zsh-completions installs its definitions in a directory that is already in fpath.
eval "$(dircolors -b)"
autoload -Uz compinit
zcompdump="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump-$ZSH_VERSION"
[[ -d ${zcompdump:h} ]] || mkdir -p ${zcompdump:h}
compinit -d "$zcompdump"
# Case-insensitive, then partial matches around . _ - and anywhere in the word.
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "${XDG_CACHE_HOME:-$HOME/.cache}/zsh/compcache"
# Settings fzf-tab expects: group headers, no zsh menu, git branches in their own order.
zstyle ':completion:*:descriptions' format '[%d]'
zstyle ':completion:*' menu no
zstyle ':completion:*:git-checkout:*' sort false

# fzf: Ctrl+R history, Ctrl+T files, Alt+C directories. fd lists files and respects .gitignore.
export FZF_DEFAULT_OPTS="--height=50% --layout=reverse --border=rounded --info=inline-right ${FZF_COLORS:-}"
export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range=:200 {}'"
export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'
export FZF_ALT_C_OPTS="--preview 'eza --tree --level=2 --icons=always --color=always {}'"
source <(fzf --zsh)

# fzf-tab: Tab opens an fzf menu. Loaded after fzf so that it owns the Tab key.
source /usr/share/zsh/plugins/fzf-tab-git/fzf-tab.plugin.zsh
zstyle ':fzf-tab:*' use-fzf-default-opts yes
zstyle ':fzf-tab:*' switch-group '<' '>'
# Preview: directory listing for directories, the first lines of a file otherwise.
zstyle ':fzf-tab:complete:(cd|z|zi|y|l|ll|la|lt|eza|ls|bat|cat|micro|v|nvim|rm|cp|mv):*' fzf-preview \
    '[[ -d $realpath ]] && eza -1 --icons=always --color=always $realpath || bat --color=always --style=numbers --line-range=:100 $realpath 2>/dev/null'
zstyle ':fzf-tab:complete:systemctl-*:*' fzf-preview 'SYSTEMD_COLORS=1 systemctl status $word'

# zoxide: z <part of a path> jumps to the most used match, zi picks one with fzf.
eval "$(zoxide init zsh)"

# yazi: y opens it here, and quitting with q leaves the shell in the last directory (Q does not).
y() {
    local tmp cwd
    tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
    command yazi "$@" --cwd-file="$tmp"
    IFS= read -r -d '' cwd < "$tmp"
    [[ -n "$cwd" && "$cwd" != "$PWD" && -d "$cwd" ]] && builtin cd -- "$cwd"
    command rm -f -- "$tmp"
}

# Suggestions from history first, then from completion; accept with Right or End.
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=200
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# Prompt
eval "$(starship init zsh)"

# ls and cat stay GNU for plain output; eza and bat get their own names
alias c="clear"
alias ls="ls --color=auto"
alias grep="grep --color=auto"
alias l="eza --group-directories-first --icons=auto"
alias ll="eza -l --git --group-directories-first --icons=auto --time-style=long-iso"
alias la="ll -a"
alias lt="eza --tree --level=2 --group-directories-first --icons=auto"
alias b="bat"
alias v="micro"
alias sv="sudo micro"

# Upgrade, then refresh the update count in the bar
alias up='yay && qs ipc call stats refreshUpdates'

# Remove orphans, old package caches, old logs, thumbnails and trash
alias sysclean='sudo pacman -Rns $(pacman -Qtdq) 2>/dev/null; sudo paccache -rk1; sudo paccache -ruk0; yay -Sc --aur --noconfirm; sudo journalctl --vacuum-size=50M; rm -rf ~/.cache/thumbnails ~/.local/share/Trash; echo "System Cleaned Successfully"'

# FPL optimizer project
alias fpl='cd ~/FPL && source venv/bin/activate'

export PATH="$HOME/.local/bin:$PATH"
# Editor for git, sudoedit and pacdiff
export EDITOR=nvim
export VISUAL=nvim
export DIFFPROG='nvim -d'
# ssh-agent.service socket; add the key once per session
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
ssh-add -l >/dev/null 2>&1; [[ $? -eq 1 ]] && ssh-add ~/.ssh/id_ed25519

# Wraps every widget defined before it, so it goes last
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
