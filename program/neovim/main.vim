" set the runtime path to include Vundle and initialize set rtp+=~/.vim/autoload/plug.vim
set encoding=utf-8
set fileencoding=utf-8
" leader key
let mapleader=","

" independent setting
set display+=lastline               "show all wrapped lines.
set tabstop=4
set shiftwidth=4
set expandtab
set smartindent
set cmdheight=2
set shell=fish
set t_Co=256
set splitbelow
set splitright
set scrolloff=5
"set colorcolumn=80
set cursorline
set signcolumn=yes
set hlsearch                        "gutter
set ruler
set backspace=indent,eol,start      "fix backspace
set laststatus=2                    "statusline
set statusline=%f%=%y\ \@%l,\ total:\ \%L,\ In:\ \%p%%
set matchpairs+=<:>
set exrc                            "local setting
set number
set mouse=a
set textwidth=80

" lua require("init")

lua require'main'


" Set Editor Font
if exists('g:GuiFont')
    " Use GuiFont! to ignore font errors
    let g:GuiFont="Everson Mono:h16"
endif

" Disable GUI Tabline
if exists('g:GuiTabline')
    let g:GuiTabline=0
endif

" Disable GUI Popupmenu
if exists('g:GuiPopupmenu')
    let g:GuiPopupmenu=0
endif

" Enable GUI ScrollBar
if exists('g:GuiScrollBar')
    let g:GuiScrollBar=1
endif

" ignore binaries
set wildignore+=*.pyc,*.o,*.obj,*.svn,*.swp,*.class,*.hg,*.DS_Store,*.fasl,*.bci,*.bin,*.com,*.hi,*.cmo,*.cmi,*.agdai

" if hidden is not set, TextEdit might fail.
set hidden

" Some servers have issues with backup files, see #649
set nobackup
set nowritebackup

" You will have bad experience for diagnostic messages when it's default 4000.
set updatetime=300

" don't give |ins-completion-menu| messages.
set shortmess+=c
set completeopt=menu,menuone,noinsert,noselect

"
" NerdTree
"
nnoremap <C-e> :NERDTreeToggle<CR>
let NERDTreeRespectWildIgnore=1
let g:NERDTreeWinSize = 35
nnoremap <space>n  <cmd>NERDTreeFind<cr>


" floatterm
"
let g:floaterm_width = 0.8
let g:floaterm_shell = 'fish'
nmap <leader>a :FloatermToggle<CR>
tnoremap <silent> <leader>a  <C-\><C-n>:FloatermToggle<CR>
tnoremap <Esc> <C-\><C-n>


"
" Scratch Buffer
"

nmap <leader>sc :Scratch<CR>
let g:scratch_horizontal = 0
let g:scratch_top = 0
let g:scratch_height = 30
let g:scratch_autohide = 0


nmap # <nop>
nnoremap # <cmd>Telescope grep_string<cr>

"
" System copy
"

let g:system_copy#copy_command='xclip -sel clibpoard'
let g:system_copy#paste_command='xclip -sel clibpoard -o'


" highlight hieracy
function! SynGroup()
    let l:s = synID(line('.'), col('.'), 1)
    echo synIDattr(l:s, 'name') . ' -> ' . synIDattr(synIDtrans(l:s), 'name')
endfun

" check current syntax group
command -nargs=0 SynCheckGroup :call SynGroup()<cr>


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" Syntax Modification

" Create an augroup so these rules don't duplicate on reload
augroup CustomHighlights
  autocmd!
  autocmd ColorScheme * highlight! link Directory Type
augroup END
doautocmd ColorScheme


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" Autocmd
"

augroup set_shiftwidth
  autocmd! set_shiftwidth
  autocmd FileType javascript set shiftwidth=2 tabstop=2
  autocmd FileType json set shiftwidth=4 tabstop=4
  autocmd FileType koka set shiftwidth=2 tabstop=2
  autocmd FileType typescript set shiftwidth=2 tabstop=2
  autocmd FileType typescriptreact set shiftwidth=2 tabstop=2
  autocmd FileType c set shiftwidth=4 tabstop=4
  autocmd FileType cuda set shiftwidth=4 tabstop=4
  autocmd FileType lua set shiftwidth=4 tabstop=4
  autocmd FileType nix set shiftwidth=2 tabstop=2
  autocmd FileType haskell set shiftwidth=2 tabstop=2
  autocmd FileType ocaml set shiftwidth=2 tabstop=2
  autocmd FileType just set shiftwidth=2 tabstop=2
  autocmd FileType lean set shiftwidth=2 tabstop=2
  autocmd FileType markdown set conceallevel=0
  autocmd FileType org set conceallevel=0
augroup end


"
" Automatically remove trailing space
"
autocmd BufWritePre * :%s/\s\+$//e
autocmd FileType make setlocal noexpandtab tabstop=8 shiftwidth=8 softtabstop=0
