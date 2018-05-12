""""""""""""
" Vundle
""""""""""""
set nocompatible              " be iMproved, required
filetype off                  " required

" set the runtime path to include Vundle and initialize
set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()
" alternatively, pass a path where Vundle should install plugins
"call vundle#begin('~/some/path/here')

" let Vundle manage Vundle, required
Plugin 'VundleVim/Vundle.vim'

Plugin 'godlygeek/tabular'
Plugin 'tpope/vim-markdown'
Plugin 'elzr/vim-json'
Plugin 'wincent/Command-T'

" jinja2 for ansible
Plugin 'Glench/Vim-Jinja2-Syntax'

" terraform
Plugin 'hashivim/vim-terraform'

" Code completion
Plugin 'Shougo/neocomplete.vim'

" markdown beautify
Plugin 'moorereason/vim-markdownfmt'

" Go IDE
Plugin 'fatih/vim-go'

" Go test stub generator
Plugin 'buoto/gotests-vim'

" elm support
Plugin 'lambdatoast/elm.vim'

" case stuff 
Plugin 'tpope/vim-abolish'

" All of your Plugins must be added before the following line
call vundle#end()            " required
filetype plugin indent on    " required
" To ignore plugin indent changes, instead use:
"filetype plugin on
"
" Brief help
" :PluginList       - lists configured plugins
" :PluginInstall    - installs plugins; append `!` to update or just :PluginUpdate
" :PluginSearch foo - searches for foo; append `!` to refresh local cache
" :PluginClean      - confirms removal of unused plugins; append `!` to auto-approve removal
"
" see :h vundle for more details or wiki for FAQ
"
" update your Vundle with: vim +PluginInstall +qall
" Put your non-Plugin stuff after this line

""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" BASIC EDITING CONFIGURATION
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

" minimal number of columns for current window
set winwidth=79
" prevent vim from clobbering the scrollback buffer
set t_ti= t_te=
" keep more context when scrolling off the end of a buffer
set scrolloff=3
" store temporary files in a central spot
set backup
set backupdir=~/.vim-tmp,~/.tmp,~/tmp,/var/tmp,/tmp
set directory=~/.vim-tmp,~/.tmp,~/tmp,/var/tmp,/tmp
syntax on
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" COLORS AND FONTS
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

" set background theme
set background=dark

if has('gui_running')
  " hide toolbar
  set guioptions-=T
endif

""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" MAPPINGS
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

" multipurpose tab key: indent at the beginning of a line; else, do completion
function! InsertTabWrapper()
  let col = col('.') - 1
  if !col || getline('.')[col - 1] !~ '\k'
    return "\<tab>"
  else
    return "\<c-p>"
  endif
endfunction
inoremap <tab> <c-r>=InsertTabWrapper()<cr>
inoremap <s-tab> <c-n>

""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" NEOCOMPLETE
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" Disable AutoComplPop.
let g:acp_enableAtStartup = 0
" Use neocomplete.
let g:neocomplete#enable_at_startup = 1
" Use smartcase.
let g:neocomplete#enable_smart_case = 1
" Set minimum syntax keyword length.
let g:neocomplete#sources#syntax#min_keyword_length = 3

" Plugin key-mappings.
inoremap <expr><C-g>     neocomplete#undo_completion()
inoremap <expr><C-l>     neocomplete#complete_common_string()

" Recommended key-mappings.
" <CR>: close popup and save indent.
inoremap <silent> <CR> <C-r>=<SID>my_cr_function()<CR>
function! s:my_cr_function()
    return neocomplete#close_popup() . "\<CR>"
endfunction
" <TAB>: completion.
inoremap <expr><TAB>  pumvisible() ? "\<C-n>" : "\<TAB>"
" <C-h>, <BS>: close popup and delete backword char.
inoremap <expr><C-h> neocomplete#smart_close_popup()."\<C-h>"
inoremap <expr><BS> neocomplete#smart_close_popup()."\<C-h>"
inoremap <expr><C-y>  neocomplete#close_popup()
inoremap <expr><C-e>  neocomplete#cancel_popup()

" Go related mappings
au FileType go nmap <F1> <Plug>(go-doc)
au FileType go nmap <F2> <Plug>(go-metalinter)
au FileType go nmap <F3> <Plug>(go-def-split)
au FileType go nmap <F4> <Plug>(go-info)
au FileType go nmap <F5> <Plug>(go-build)
au FileType go nmap <F6> <Plug>(go-run)
au FileType go nmap <F7> <Plug>(go-test)
au FileType go nmap <F8> <Plug>(go-test-compile)
au FileType go nmap <F9> <Plug>(go-test-func)
au FileType go nmap <F10> <Plug>(go-coverage)
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" CUSTOM AUTOCMDS
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

augroup vimrcEx
  " clear all autocmds in this group
  autocmd!

  " language-dependent indenting
  autocmd FileType text,markdown set ts=4|set sw=4|set et|set si|set tw=80
  autocmd FileType sh,perl,awk,python,php set ts=4|set sw=4|set et|set si
  autocmd FileType ruby set ts=2|set sw=2|set et|set si
  autocmd FileType c,h,cpp set ts=8|set sw=8|set noet|set cindent
  autocmd FileType make set ts=8|set sw=8|set noet
  autocmd FileType asm set ts=8|set sw=8|set noet
  autocmd FileType json set ts=2|set sw=2|set et|set si
  autocmd FileType elm set ts=2|set sw=2|set et|set si
  autocmd FileType terraform set ts=2|set sw=2|set et|set si
  autocmd FileType yaml set ts=2|set sw=2|set et|set si
augroup END

""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" ADD LOCAL SETTINGS
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

if filereadable(expand("$HOME/.vimrc.local"))
  source $HOME/.vimrc.local
endif
