" Instructions:
" 1. <Leader>qf is to quick fix clang compile error

set number
set relativenumber
set mouse=a
set cursorline
set commentstring=//\ %s

set tabstop=3
set softtabstop=3
set shiftwidth=3
set expandtab

if exists('+termguicolors')
  let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
  let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
  set termguicolors
endif

set list
set listchars=tab:>-

set path+=**
set makeprg=bash\ md

" 1. Register cocstatus component function inside lightline
let g:lightline.component_function = get(g:lightline, 'component_function', {})
let g:lightline.component_function['cocstatus'] = 'coc#status'

" 2. Inject cocstatus into the active left-side layout panel
let g:lightline.active = get(g:lightline, 'active', {})
let g:lightline.active.left = [ [ 'mode', 'paste' ], [ 'cocstatus', 'readonly', 'filename', 'modified' ] ]

" 3. Event listener to force lightline to refresh when clangd indexing runs
autocmd User CocStatusChange,CocDiagnosticChange call lightline#update()

" let g:lightline = { 'colorscheme': 'PaperColor', 'component_function': { 'cocstatus': 'coc#status' } }
" if !has('g:lightline.component')
"     let g:lightline.component={}
" endif
"
" let g:lightline.component.filename='%F'
set noshowmode


colorscheme gruvbox
set colorcolumn=120

nnoremap <Leader>c :close<cr>

nnoremap <Leader>a :A<cr>
nnoremap <Leader>as :AS<cr>
nnoremap <Leader>av :AV<cr>
nnoremap <Leader>at :AT<cr>

if executable('rg')
    let g:ackprg = 'rg --vimgrep --smart-case -L --ignore-file ~/.rgignore'
else
    let g:ackprg = 'grep -Hnri --exclude-dir=.git --exclude-dir=cmake-build*'
endif
cnoreabbrev Ack Ack!
nnoremap <Leader>gg :Ack -a <cword><cr>
nnoremap <Leader>ga :AckAdd
nnoremap <Leader>gl :LAck
nnoremap <Leader>gla :LAckAdd

nnoremap <Leader>dg :diffget<cr>
nnoremap <Leader>dp :diffput<cr>

nnoremap <Leader>ti :CocCommand document.toggleInlayHint<cr>

" " ALE settings:
" let g:ale_c_build_dir_names=['build', 'bin', '.']
" let g:ale_cpp_clang_options = '-std=c++20 -Wall'
" let g:ale_cpp_clangd_executable='clangd'
" let g:ale_cpp_clangd_options='-j=2 --pch-storage=memory'
"
" let g:ale_cpp_gcc_options='-std=c++20 -Wall'
"
" let g:ale_lint_on_text_changed='never'
" let g:ale_lint_on_insert_leave=0
" let g:ale_lint_on_enter=0
" let g:ale_lint_delay=1000
" let g:ale_c_parse_compile_commands=1

" fzf + fzf.vim (replaces CtrlP, MRU and BufExplorer)
if isdirectory(expand('~/.fzf'))
    set rtp+=~/.fzf
endif
let g:fzf_layout = { 'window': { 'width': 0.9, 'height': 0.8 } }
let g:fzf_vim = {}
let g:fzf_vim.preview_window = ['right,50%', 'ctrl-/']
nnoremap <silent> <Leader>f  :Files<CR>
nnoremap <silent> <C-p>      :Files<CR>
nnoremap <silent> <Leader>ff :History<CR>
nnoremap <silent> <Leader>o  :Buffers<CR>
nnoremap <silent> <Leader>/  :Rg<CR>
nnoremap <silent> <Leader>*  :Rg <C-r><C-w><CR>
nnoremap <silent> <Leader>l  :BLines<CR>
nnoremap <silent> <Leader>gc :Commits<CR>

" Editor settings
set scrolloff=5 sidescrolloff=8
set splitright splitbelow
set timeoutlen=400 ttimeoutlen=10
set wildoptions=pum,fuzzy
set smoothscroll
set jumpoptions=stack
set foldmethod=syntax foldlevel=99
set diffopt+=algorithm:histogram,linematch:60

" Copy yanks to the clipboard: tmux buffer/ssh via OSC 52, and the X desktop via xclip
" (GNOME Terminal ignores OSC 52, so xclip is what reaches the desktop clipboard)
function! s:CopyYank() abort
    if v:event.operator isnot# 'y' || v:event.regname isnot# ''
        return
    endif
    execute 'OSCYankRegister "'
    if !empty($DISPLAY) && executable('xclip')
        call system('xclip -in -selection clipboard >/dev/null 2>&1', getreg('"'))
    endif
endfunction
autocmd TextYankPost * call s:CopyYank()

let $TMPDIR='/var/tmp/'
let maplocalleader='\\'

let g:GIT_LENS_ENABLED=1

let g:vimspector_enable_mappings='HUMAN'

nnoremap <Leader>st :VimspectorReset<cr>
nnoremap <Leader>4 <Plug>VimspectorRestart
" nmap <LocalLeader>- <Plug>VimspectorUpFrame
nmap <Leader>- <Plug>VimspectorUpFrame
" nmap <LocalLeader>= <Plug>VimspectorDownFrame
nmap <Leader>= <Plug>VimspectorDownFrame
nmap <Leader>i <Plug>VimspectorBalloonEval
xmap <Leader>i <Plug>VimspectorBalloonEval
nmap <Leader>bb <Plug>VimspectorBreakpoints

let g:asyncrun_open = 12
nmap <Leader>b :AsyncRun ~/.local/bin/md<cr>
nnoremap <leader>v :call asyncrun#quickfix_toggle(12)<CR>

let g:NERDTreeWinPos="left"
let g:NERDTreeWinSize=50
" No global winfixwidth. NERDTree sets it on its own window.

" If a file buffer ends up in the NERDTree window, move it to the next window and restore the tree
autocmd BufEnter * if winnr('$') > 1 && bufname('#') =~ 'NERD_tree_\d\+' && bufname('%') !~ 'NERD_tree_\d\+'
    \ && getwinvar(winnr(), '&winfixwidth') |
    \ let buf=bufnr() | buffer# | execute "normal! \<C-W>w" | execute 'buffer'.buf | endif

" Don't let Ctrl-O/Ctrl-I jump around inside the tree window
autocmd FileType nerdtree nnoremap <buffer> <C-o> <Nop>
autocmd FileType nerdtree nnoremap <buffer> <C-i> <Nop>

" Close Vim automatically if NERDTree is the last open window
autocmd BufEnter * if tabpagenr('$') == 1 && winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif

" " If another buffer tries to replace NERDTree, put it in the other window, and bring back NERDTree.
" autocmd BufEnter * if bufname('#') =~ 'NERD_tree_\d\+' && bufname('%') !~ 'NERD_tree_\d\+' && winnr('$') > 1 |
"     \ let buf=bufnr() | buffer# | execute "normal! \<C-W>w" | execute 'buffer'.buf | endif

" autocmd BufWritePre * :%s/\s\+$//e

" vim-cpp-modern: function highlighting is on by default
let g:cpp_attributes_highlight = 1
let g:cpp_member_highlight = 1

au BufRead,BufNewFile *.inc  set filetype=cpp
au BufRead,BufNewFile *.sqli set filetype=sql

source ~/.vim_runtime/coc_config.vim
nnoremap <silent> <Leader>gv :call CocActionAsync('jumpDefinition', 'vsplit')<CR>

" clang-format setting
function! FormatBufferWithClangFormat()
    " Save current cursor position and view state
    let l:view = winsaveview()
    
    let l:clang_binary = '/app/mgr/bin/clang-format'

    " Define the variable by expanding the current file's absolute path
    let l:current_file = expand('%:p')

    " Pipe buffer through clang-format
    silent! execute ':%!' . clang_binary . ' --style=file --assume-filename=' . shellescape(l:current_file)
    
    " Restore cursor position and view state
    call winrestview(l:view)
endfunction

" Run function on save for C, C++, and header files
autocmd BufWritePre *.c,*.h,*.cpp,*.hpp,*.cc,*.cxx call FormatBufferWithClangFormat()
