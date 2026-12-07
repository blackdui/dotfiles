set number
set relativenumber
set incsearch
set hlsearch
set wildmenu
set wildoptions=pum
set expandtab
set cursorline
"at start of a file, #<space>vim: set nu|set rnu
set modeline
set termguicolors
set colorcolumn=80
set wildmode=longest,full
set mouse=n
set fileencodings=utf-8
set colorcolumn=80


"for kitty
let &t_ut=''
let mapleader = " "
let g:termdebug_config = {}
        
let g:termdebug_config['wide'] = 1
let g:termdebug_config['command'] = "rust-gdb"
" map{{{1
inoremap jk <esc>

nnoremap <leader>w :w<cr>
nnoremap <leader>q :q<cr>
nnoremap <leader>Q :q!<cr>
nnoremap <leader>ev :e ~/.vimrc<cr>
nnoremap <leader>ee :e %:h<cr>
vnoremap <leader>x :source<cr>
inoremap <C-u> <ESC>mmgUiw`ma
nnoremap <C-c> :nohl<cr>
nnoremap <leader>fc :Commands<CR>
nnoremap <leader>ff :Files<CR>         
nnoremap <leader>fg :Rg <c-r><c-w><CR>
nnoremap <leader>fb :Buffers<CR>
nnoremap <leader>fh :History<CR>       

nnoremap <leader>fm :%!
nnoremap <c-q> :G 
nnoremap <leader>tm :tab term<cr>
nnoremap <c-m> :make 
nnoremap <c-x> :!
nnoremap <leader>tt :set list!<cr>
inoremap <c-j> <esc>mmF x`ma
syntax on

" plugin{{{1
packadd! matchit
packadd! termdebug

call plug#begin()
Plug 'mg979/vim-visual-multi'
Plug 'tpope/vim-surround'
Plug 'machakann/vim-highlightedyank'
Plug 'tpope/vim-commentary'
Plug 'habamax/vim-habamax'
Plug '~/.fzf'
Plug 'junegunn/fzf.vim'
Plug '~/Downloads/uxntal.vim/'
Plug 'tpope/vim-fugitive'
Plug 'tpope/vim-unimpaired'
call plug#end()

colorscheme habamax
