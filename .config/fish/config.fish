#!/usr/bin/fish

set -gx XDG_CURRENT_DESKTOP sway
set -gx XDG_SESSION_TYPE wayland
set -gx MOZ_ENABLE_WAYLAND 1

#ALIASES
alias sudo 'doas'
alias runsway 'dbus-run-session sway'
alias updateall 'doas xbps-install -Su; flatpak update; cargo install-update -a'
alias cleanup 'doas xbps-remove -oOO'
alias del 'trash-put'
alias trm 'trash-empty'
alias clearss 'del ~/Pictures/Screenshots/*'
alias ff 'fastfetch'
alias v 'nvim'
alias vim 'nvim'
alias add 'touch'
alias a 'touch'
alias ls "eza --icons auto"
alias lt 'eza --icons auto -TL'
alias ll 'eza --icons auto -l'
alias la 'eza --icons auto -la'
alias yt 'ytdlp'
alias dlp 'ytdlp'
alias gp 'git push'
alias ga 'git add .'
alias gs 'git status'
alias reboot 'doas reboot'
alias restart 'doas reboot'
alias poweroff 'doas poweroff'
alias shutdown 'doas poweroff'
alias mountusb0 'doas mount -o uid=$(id -u),gid=$(id -g),umask=022 /dev/sdc1 /mnt/usb0'
alias yy 'yazi'
alias zc 'z ~/.config/'
alias zd 'z ~/.Dotfiles/'
alias z.. 'z ..'
alias z... 'z ../..'
for i in heute notes makenotes today; alias $i 'nvim ~/MyNotes/(date +%F).notes.md'; end

#abbr
abbr -a rmf 'doas rm -rf'
abbr -a tp 'trash-put'
abbr -a tl 'trash-list'
abbr -a trs 'trash-restore'
abbr -a mv 'mv -i'
abbr -a mkdd 'mkdir -p'
abbr -a cat 'bat -p'
abbr -a cp 'cp -i'
abbr -a xbps --set-cursor 'xbps-%'
abbr -a xbpsinstall 'doas xbps-install -s'
abbr -a xbpsquery 'xbps-query -rs'
abbr -a xbpsremove 'doas xbps-remove'
abbr -a xi 'doas xbps-install -s'
abbr -a xq 'xbps-query -rs'
abbr -a xr 'doas xbps-remove'
abbr -a gc --set-cursor 'git commit -m "%"'
abbr -a nmc 'doas nmcli con up'
abbr -a link --set-cursor 'doas ln -s /etc/sv/% /var/service/'
abbr -a symlink --set-cursor 'doas ln -s /etc/sv/% /var/service/'
abbr -a runit --set-cursor 'doas ln -s /etc/sv/% /var/service/'

if status is-interactive

    if test "$TERM" = "linux"
        set -g fish_color_user brgreen
        set -g fish_color_host brred
        set -g fish_color_cwd bryellow
    else
        starship init fish | source
    end

    if type -q fastfetch
        sleep 0.01
        fastfetchtty
    end

    zoxide init fish | source

end

