set updatetime=100
set rnu
set expandtab
set tabstop=4
set softtabstop=4
set shiftwidth=4
"set smartindent
set nowrap
set noswapfile
set incsearch
set ignorecase
set smartcase
set clipboard+=unnamedplus
set errorformat=%f:%l:\ %m

" Start NERDTree. If a file is specified, move the cursor to its window.
autocmd StdinReadPre * let s:std_in=1

" Exit Vim if NERDTree is the only window remaining in the only tab.
autocmd BufEnter * if tabpagenr('$') == 1 && winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif

" only for cpp tab = 2 spaces
autocmd FileType cpp setlocal tabstop=2 softtabstop=2 shiftwidth=2 expandtab

autocmd BufRead,BufNewFile *.yaml.j2,*.yml.j2 setfiletype yaml

autocmd FileType python nnoremap <buffer> <leader>r :let g:python_file = expand("%") <bar> vnew <bar> setlocal buftype=nofile bufhidden=hide noswapfile <bar> execute "r!python " . g:python_file<CR>


augroup PythonIndentFix
  autocmd!
  autocmd FileType python
    \ setlocal shiftwidth=4 |
    \ setlocal softtabstop=4 |
    \ setlocal expandtab |
    \ setlocal nosmartindent
  let g:pyindent_open_paren = 'shiftwidth()'
  let g:pyindent_continue_indent = 'shiftwidth()'
augroup END

augroup JsonMappings
  autocmd!
  autocmd FileType json nnoremap <buffer> <leader>fj :%!jq .<CR>
augroup END


autocmd BufReadPre *.asm let g:asmsyntax = "fasm"

" Set the completion menu options
" - menuone: show menu even if only one match
" - noselect: don't select the first match automatically
" - noinsert: don't insert text until a selection is made
" set completeopt=menuone,noinsert,noselect
set completeopt=menuone,noinsert

" Map <C-space> to trigger the completion menu in Insert Mode
inoremap <expr> <C-space> pumvisible() ? "\<C-n>" : "\<C-x>\<C-o>"

lua << EOF
vim.lsp.config('pyright', {
    settings = {
        python = {
            analysis = {
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
                typeCheckingMode = "basic",
            }
        }
    }
}
)

vim.lsp.enable('pyright')

vim.diagnostic.config({
    virtual_text = true,      -- Shows the error at the end of the line
    signs = true,             -- Shows 'E' or 'W' in the gutter (sidebar)
    underline = true,         -- Underlines the specific code causing the issue
    update_in_insert = false, -- Don't yell at you while you're still typing
    severity_sort = true,
})

vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(args)
        local opts = { noremap=true, silent=true, buffer=args.buf }
        vim.keymap.set('n', 'gd', function()
            vim.cmd('vsplit')
            vim.lsp.buf.definition() end
            , opts)
    end,
})

EOF

set completeopt-=preview
map <C-n> :NERDTreeToggle<CR>
map <leader>t :NERDTreeToggle<CR>
nmap <silent> <A-Up> :wincmd k<CR>
nmap <silent> <A-Down> :wincmd j<CR>
nmap <silent> <A-Left> :wincmd h<CR>
nmap <silent> <A-Right> :wincmd l<CR>


" Map Escape to exit terminal mode
" tnoremap <Esc> <C-\><C-n>

" if hidden not set, TextEdit might fail.
set hidden

" Better display for messages
set cmdheight=2

" Smaller updatetime for CursorHold & CursorHoldI
set updatetime=300

" don't give |ins-completion-menu| messages.
set shortmess+=c

" always show signcolumns
set signcolumn=yes

" enable true colors support, for ayu
set termguicolors

let ayucolor="dark"

let g:airline#extensions#hunks#enabled = 0

call plug#begin()
Plug 'neovim/nvim-lspconfig'
Plug 'joshdick/onedark.vim'
Plug 'morhetz/gruvbox'
Plug 'ayu-theme/ayu-vim'
Plug 'preservim/nerdtree'
Plug 'Xuyuanp/nerdtree-git-plugin'
Plug 'ryanoasis/vim-devicons'
Plug 'mhinz/vim-signify'
Plug 'tpope/vim-fugitive'
Plug 'ctrlpvim/ctrlp.vim'
Plug 'vim-airline/vim-airline'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'mustache/vim-mustache-handlebars'
Plug 'folke/snacks.nvim'
call plug#end()

syntax on
colorscheme ayu

lua << EOF
require("snacks").setup({
  image = {
    enabled = true,
    formats = { "png" },
  },
})
EOF
