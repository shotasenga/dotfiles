alias less='less -R'

alias vi="nvim"

switch (uname)
    case Linux
        alias del=trash-put
    case Darwin
        alias del=trash
        alias pstree="pstree -g 2"
        alias cliptmux="tmux showb|pbcopy"
        alias chrome="/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome"
        alias sourcetree='open -a sourcetree'
        # alias diff='diff -u | diff-so-fancy'
end

if type -q plocate
    alias locate=plocate
end
