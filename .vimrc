" =========================================
" WRYA'S VIM CONFIGURATION
" ==========================================

" ==========================================
" APPEARANCE
" ==========================================

set termguicolors
set background=dark
let g:gruvbox_contrast_dark = 'medium'
colorscheme gruvbox
" Syntax highlighting
syntax enable
filetype plugin indent on
"redundent syntax on
" Line numbers
set number
set relativenumber

" Cursor
set cursorline

" ==========================================
" GENERAL stuuf to add
" ==========================================

set nocompatible
set encoding=utf-8
set hidden
set undofile
set mouse=
set backspace=indent,eol,start

"============================================
" INDENTATION
"============================================
set tabstop=4
set shiftwidth=4
set softtabstop=4
set expandtab
set autoindent
set smartindent
"plugin's
call plug#begin('~/.vim/plugged')

Plug 'jiangmiao/auto-pairs'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
call plug#end()

" ==========================================
" COC COMPLETION
" ==========================================

" Navigate completion menu
inoremap <silent><expr> <TAB>
      \ coc#pum#visible() ? coc#pum#next(1) :
      \ CheckBackspace() ? "\<Tab>" :
      \ coc#refresh()

inoremap <expr><S-TAB>
      \ coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"

" Confirm completion
inoremap <silent><expr> <CR>
      \ coc#pum#visible() ? coc#pum#confirm() :
      \ "\<CR>"

" Go to definition
nmap <silent> gd <Plug>(coc-definition)

" Find references
nmap <silent> gr <Plug>(coc-references)

" Show documentation
nnoremap <silent> K :call CocActionAsync('doHover')<CR>

" Rename symbol
nmap <leader>rn <Plug>(coc-rename)

" Show diagnostics
nnoremap <silent> <leader>d :CocDiagnostics<CR>

function! CheckBackspace() abort
    let col = col('.') - 1
    return !col || getline('.')[col - 1] =~# '\s'
endfunction
