# `j <query>` jumps to a frequently used directory; `ji` picks one with fzf.
if status is-interactive; and type -q zoxide
    zoxide init fish --cmd j | source
end
