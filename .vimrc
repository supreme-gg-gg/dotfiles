if v:version < 802
    packadd! dracula
endif
syntax enable
filetype plugin indent on
silent! colorscheme dracula
set number
set ruler
set colorcolumn=80
set mouse=a
set backspace=indent,eol,start

" fzf from Homebrew (Apple Silicon, then Intel)
if isdirectory('/opt/homebrew/opt/fzf')
    set rtp+=/opt/homebrew/opt/fzf
elseif isdirectory('/usr/local/opt/fzf')
    set rtp+=/usr/local/opt/fzf
endif

" Set tabs to 4 spaces
set tabstop=4
set shiftwidth=4

" Install vim-plug and the plugins below on first launch of a new machine
let s:plug_vim = expand('~/.vim/autoload/plug.vim')
if empty(glob(s:plug_vim)) && executable('curl')
    silent execute '!curl -fLo ' . s:plug_vim . ' --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
    autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin('~/.vim/plugged')
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'preservim/nerdtree'
Plug 'dense-analysis/ale'
Plug 'jiangmiao/auto-pairs'
Plug 'rhysd/vim-clang-format'
call plug#end()

if !exists('g:airline_symbols')
    let g:airline_symbols = {}
endif

let g:airline_powerline_fonts = 1
let g:airline#extensions#tabline#enabled = 1 " Enable the list of buffers

let g:NERDTreeDirArrowExpandable = '▸'
let g:NERDTreeDirArrowCollapsible = '▾'
autocmd StdinReadPre * let s:std_in=1
autocmd VimEnter * if argc() == 0 && !exists("s:std_in") | NERDTree | endif

" Enable or disable linting on specific events
let g:ale_lint_on_enter = 1        " Lint on file open
let g:ale_lint_on_save = 1         " Lint on save
let g:ale_lint_on_text_changed = 'always' " Lint while typing

let g:ale_linters={'python':['pylint']}
let g:ale_python_executable='python3'
let g:ale_python_pylint_use_global=1

" Enable clang-format
let g:clang_format#enable_fallback_style = 1
" Set the fallback style (e.g., LLVM, Google, Mozilla, etc.)
let g:clang_format#style = 'Google'
" " Format on save
autocmd BufWritePre *.c,*.cpp,*.h ClangFormat

" Use ALE for fixing syntax issues
let g:ale_fix_on_save = 1          " Automatically fix on save
let g:ale_fixers = {
\   '*': ['remove_trailing_lines', 'trim_whitespace'],
\   'python': ['black', 'isort'],
\   'javascript': ['prettier'],
\}

let g:ale_virtualtext_cursor = 0
let g:ale_set_highlights = 0

function! Toggle_transparent()
    hi Normal guibg=NONE ctermbg=NONE
endfunction
nnoremap <C-x><C-t> :call Toggle_transparent()<CR>

" Highlight trailing whitespace and spaces before tabs
" (adapted from https://vim.fandom.com/wiki/Highlight_unwanted_spaces)
highlight ExtraWhitespace ctermbg=red guibg=red
autocmd ColorScheme * highlight ExtraWhitespace ctermbg=red guibg=red
autocmd BufWinEnter * match ExtraWhitespace /\s\+$/
autocmd InsertEnter * match ExtraWhitespace /\s\+\%#\@<!$/
autocmd InsertLeave * match ExtraWhitespace /\s\+$/
autocmd BufWinLeave * call clearmatches()
