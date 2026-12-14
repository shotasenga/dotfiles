set nocompatible
set relativenumber number
set tabstop=2 shiftwidth=2 expandtab
set backspace=indent,eol,start
set hls
set termguicolors
set clipboard=unnamedplus


" disable editing in read-only mode
autocmd BufRead * call RONoEdit()

function! RONoEdit()
  if &readonly == 1
    set nomodifiable
  else
    set modifiable
  endif
endfunction


lua << LUA
vim.pack.add({ "https://github.com/ChmaraX/herdr-nvim" })
require("herdr-nvim").setup({})

-- Away from the Mac (e.g. x1 via rex -S), only an escape code to the terminal can reach the macOS clipboard
if vim.fn.has("mac") == 0 then
  vim.g.clipboard = "osc52"
end
LUA
