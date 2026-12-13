alias less='less -R'

alias vi="nvim"
# Interactive only: in an rc file these settings also reach scripts, where they break -json output.
alias sqlite3='sqlite3 -cmd ".headers on" -cmd ".mode column" -cmd ".timer on" -cmd ".changes on"'

switch (uname)
    case Linux
        alias del=trash-put
    case Darwin
        alias del=trash
        alias pstree="pstree -g 2"
        alias cliptmux="tmux showb|pbcopy"
        alias chrome="/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome"
        alias sourcetree='open -a sourcetree'
end

if type -q plocate
    alias locate=plocate
end
