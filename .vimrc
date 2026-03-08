set nocompatible
filetype plugin indent on
syntax on

" ============================================================================
" PLUG SETUP
" ============================================================================
call plug#begin('~/.vim/plugged')

" === AESTHETICS (ENHANCED FOR MAX COLORS) ===
Plug 'sainnhe/sonokai'
Plug 'ghifarit53/tokyonight-vim'
Plug 'nvim-tree/nvim-web-devicons'
Plug 'ryanoasis/vim-devicons'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'Yggdroot/indentLine'
Plug 'luochen1990/rainbow'
Plug 'RRethy/vim-hexokinase', { 'do': 'make hexokinase' }
Plug 'machakann/vim-highlightedyank'
Plug 'ap/vim-css-color'

" === FUZZY FINDING & NAVIGATION ===
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'preservim/nerdtree'
Plug 'Xuyuanp/nerdtree-git-plugin'
Plug 'tiagofumo/vim-nerdtree-syntax-highlight'
Plug 'christoomey/vim-tmux-navigator'

" === GIT INTEGRATION ===
Plug 'tpope/vim-fugitive'
Plug 'airblade/vim-gitgutter'
Plug 'f-person/git-blame.nvim'

" === CODING SUPERPOWERS ===
Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'jiangmiao/auto-pairs'
Plug 'tpope/vim-surround'
Plug 'tpope/vim-commentary'
Plug 'mg979/vim-visual-multi'
Plug 'easymotion/vim-easymotion'
Plug 'terryma/vim-expand-region'
Plug 'mattn/emmet-vim'

" === SNIPPETS (LIKE NVIM-CMP!) ===
Plug 'honza/vim-snippets'
Plug 'SirVer/ultisnips'

" === ENHANCED LANGUAGE SUPPORT (NO TREESITTER NEEDED) ===
Plug 'sheerun/vim-polyglot'
Plug 'fatih/vim-go', { 'do': ':GoUpdateBinaries' }
Plug 'octol/vim-cpp-enhanced-highlight'
Plug 'rust-lang/rust.vim'
Plug 'vim-python/python-syntax'
Plug 'pangloss/vim-javascript'
Plug 'leafgarland/typescript-vim'
Plug 'maxmellon/vim-jsx-pretty'
Plug 'prettier/vim-prettier', { 'do': 'npm install' }
Plug 'jackguo380/vim-lsp-cxx-highlight'

" === UTILITIES ===
Plug 'mbbill/undotree'
Plug 'tpope/vim-sleuth'
Plug 'godlygeek/tabular'
Plug 'junegunn/vim-easy-align'
Plug 'voldikss/vim-floaterm'
Plug 'liuchengxu/vista.vim'
Plug 'iamcco/markdown-preview.nvim', { 'do': 'cd app && npm install' }

call plug#end()

" ============================================================================
" BASIC SETTINGS
" ============================================================================
set number relativenumber
set termguicolors
set lazyredraw
set ttyfast
set mouse=a
set encoding=UTF-8

" Indentation
set tabstop=4 softtabstop=4 shiftwidth=4 expandtab smartindent
set nowrap

" Search
set nohlsearch incsearch ignorecase smartcase

" Performance
set noswapfile nobackup nowritebackup
set updatetime=50
set timeoutlen=500

" UI
set scrolloff=8
set signcolumn=yes
set colorcolumn=80
set shortmess+=sI
set splitright splitbelow
set cursorline
set conceallevel=0
set cmdheight=1
set pumheight=10
set showmode
set showcmd
set completeopt=menuone,noinsert,noselect

" Better file finding
set path+=**
set wildmenu
set wildmode=longest:full,full
set wildignore+=**/node_modules/**,**/.git/**,**/dist/**,**/build/**

" Better syntax highlighting
set synmaxcol=500
syntax sync minlines=256

" ============================================================================
" THEME & COLORS (TOKYONIGHT WITH MAX COLORS)
" ============================================================================
let g:tokyonight_style = 'night'
let g:tokyonight_enable_italic = 1
let g:tokyonight_transparent_background = 1
colorscheme sonokai


" ============================================================================
" GO-SPECIFIC ENHANCEMENTS
" ============================================================================
let g:go_highlight_functions = 1
let g:go_highlight_function_calls = 1
let g:go_highlight_function_parameters = 1
let g:go_highlight_types = 1
let g:go_highlight_fields = 1
let g:go_highlight_build_constraints = 1
let g:go_highlight_generate_tags = 1
let g:go_highlight_operators = 1
let g:go_highlight_extra_types = 1
let g:go_highlight_variable_declarations = 1
let g:go_highlight_variable_assignments = 1
let g:go_highlight_format_strings = 1
let g:go_highlight_string_spellcheck = 0

" Custom Go colors
hi goFunction guifg=#7aa2f7 gui=bold
hi goFunctionCall guifg=#7aa2f7 gui=NONE
hi goType guifg=#2ac3de gui=bold
hi goDeclaration guifg=#bb9af7 gui=bold
hi goField guifg=#e0af68 gui=NONE
hi goOperator guifg=#89ddff gui=NONE

" ============================================================================
" C/C++ ENHANCEMENTS
" ============================================================================
let g:cpp_class_scope_highlight = 1
let g:cpp_member_variable_highlight = 1
let g:cpp_class_decl_highlight = 1
let g:cpp_posix_standard = 1
let g:cpp_experimental_template_highlight = 1
let g:cpp_concepts_highlight = 1

" C++ semantic highlighting
let g:lsp_cxx_hl_use_text_props = 1

" Custom C/C++ colors
hi cppSTLfunction guifg=#7aa2f7 gui=NONE
hi cppStructure guifg=#bb9af7 gui=bold
hi cType guifg=#2ac3de gui=bold
hi cOperator guifg=#89ddff gui=NONE
hi cppOperator guifg=#89ddff gui=NONE
hi cppAccess guifg=#bb9af7 gui=bold

" ============================================================================
" RUST ENHANCEMENTS
" ============================================================================
let g:rustfmt_autosave = 1
let g:rust_fold = 0

" Rust syntax highlighting
let g:rust_recommended_style = 0

" Custom Rust colors
hi rustModPath guifg=#7aa2f7 gui=NONE
hi rustFuncCall guifg=#7aa2f7 gui=NONE
hi rustMacro guifg=#f7768e gui=bold
hi rustStorage guifg=#bb9af7 gui=bold
hi rustAttribute guifg=#ff9e64 gui=NONE
hi rustDerive guifg=#7dcfff gui=bold
hi rustLifetime guifg=#ff9e64 gui=italic

" ============================================================================
" PYTHON ENHANCEMENTS
" ============================================================================
let g:python_highlight_all = 1
let g:python_highlight_space_errors = 0
let g:python_highlight_indent_errors = 0

" Custom Python colors
hi pythonFunction guifg=#7aa2f7 gui=bold
hi pythonBuiltin guifg=#7aa2f7 gui=NONE
hi pythonDecorator guifg=#ff9e64 gui=bold
hi pythonDecoratorName guifg=#ff9e64 gui=NONE
hi pythonClass guifg=#2ac3de gui=bold
hi pythonOperator guifg=#89ddff gui=NONE
hi pythonException guifg=#f7768e gui=bold
hi pythonImport guifg=#bb9af7 gui=bold

" ============================================================================
" AIRLINE CONFIG
" ============================================================================
let g:airline_theme = 'tokyonight'
let g:airline_powerline_fonts = 1

" Enable extensions
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#formatter = 'unique_tail'
let g:airline#extensions#coc#enabled = 1
let g:airline#extensions#branch#enabled = 1
let g:airline#extensions#hunks#enabled = 1

let g:airline_symbols = get(g:, 'airline_symbols', {})
let g:airline_left_sep = ''
let g:airline_left_alt_sep = ''
let g:airline_right_sep = ''
let g:airline_right_alt_sep = ''

" Tabline bubbly separators
let g:airline#extensions#tabline#left_sep = ''
let g:airline#extensions#tabline#left_alt_sep = ''
let g:airline#extensions#tabline#right_sep = ''
let g:airline#extensions#tabline#right_alt_sep = ''

" Custom symbols
let g:airline_symbols.branch = ''
let g:airline_symbols.readonly = ''
let g:airline_symbols.linenr = ' '
let g:airline_symbols.maxlinenr = ''
let g:airline_symbols.colnr = ' :'
let g:airline_symbols.dirty = ' ⚡'
let g:airline_symbols.crypt = '🔒'
let g:airline_symbols.paste = 'ρ'
let g:airline_symbols.spell = 'Ꞩ'
let g:airline_symbols.notexists = ' Ɇ'
let g:airline_symbols.whitespace = 'Ξ'

" Git symbols
let g:airline#extensions#branch#format = 2
let g:airline#extensions#hunks#non_zero_only = 1

" Section customization
let g:airline_section_warning = ''
let g:airline_section_error = '%{airline#util#wrap(airline#extensions#coc#get_error(),0)}'

" Disable certain sections if you want cleaner look
let g:airline_skip_empty_sections = 1
let g:airline#parts#ffenc#skip_expected_string='utf-8[unix]'

" ============================================================================
" PLUGIN CONFIGS
" ============================================================================
" Rainbow Parentheses - MORE COLORS
let g:rainbow_active = 1
let g:rainbow_conf = {
\   'guifgs': ['#f7768e', '#7aa2f7', '#9ece6a', '#e0af68', '#bb9af7', '#7dcfff'],
\   'separately': {
\       'nerdtree': 0,
\   }
\}

" IndentLine
let g:indentLine_char = '▏'
let g:indentLine_color_gui = '#3b4261'
let g:indentLine_fileTypeExclude = ['nerdtree', 'startify']

" Hexokinase (color preview)
let g:Hexokinase_highlighters = ['backgroundfull']

" Highlighted Yank
let g:highlightedyank_highlight_duration = 200

" GitGutter
let g:gitgutter_sign_added = '┃'
let g:gitgutter_sign_modified = '┃'
let g:gitgutter_sign_removed = '┃'
set updatetime=100

" FZF
let g:fzf_layout = { 'window': { 'width': 0.9, 'height': 0.8, 'border': 'rounded' } }
let g:fzf_preview_window = ['right:50%', 'ctrl-/']
let $FZF_DEFAULT_COMMAND = 'rg --files --hidden --follow --glob "!.git/*"'

" NERDTree
let NERDTreeShowHidden=1
let NERDTreeMinimalUI=1
let NERDTreeIgnore=['^node_modules$', '^.git$']
let g:NERDTreeWinSize=35

" EasyMotion
let g:EasyMotion_smartcase = 1
let g:EasyMotion_use_smartsign_us = 1

" Floaterm
let g:floaterm_width = 0.8
let g:floaterm_height = 0.8
let g:floaterm_title = 'Terminal [$1/$2]'
let g:floaterm_borderchars = '─│─│╭╮╯╰'

" ============================================================================
" ULTISNIPS CONFIG (LIKE NVIM-CMP SNIPPETS!)
" ============================================================================
let g:UltiSnipsExpandTrigger = "<tab>"
let g:UltiSnipsJumpForwardTrigger = "<c-j>"
let g:UltiSnipsJumpBackwardTrigger = "<c-k>"
let g:UltiSnipsEditSplit = "vertical"
let g:UltiSnipsSnippetDirectories = ["UltiSnips", "~/.vim/my_snippets"]

" ============================================================================
" COC.NVIM CONFIG (SEMANTIC HIGHLIGHTING + SNIPPETS)
" ============================================================================
let g:coc_global_extensions = [
    \ 'coc-tsserver',
    \ 'coc-json',
    \ 'coc-html',
    \ 'coc-css',
    \ 'coc-python',
    \ 'coc-pyright',
    \ 'coc-go',
    \ 'coc-rust-analyzer',
    \ 'coc-clangd',
    \ 'coc-prettier',
    \ 'coc-eslint',
    \ 'coc-snippets',
    \ 'coc-pairs',
    \ 'coc-sh',
    \ 'coc-yaml',
    \ 'coc-xml',
    \ 'coc-sql',
    \ 'coc-docker',
    \ 'coc-tailwindcss',
    \ 'coc-lua',
    \ 'coc-elixir',
    \ 'coc-java',
    \ 'coc-kotlin',
    \ 'coc-flutter',
    \ 'coc-swagger',
    \ 'coc-markdownlint',
    \ 'coc-toml',
    \ ]

let g:coc_borderchars = ['─', '│', '─', '│', '╭', '╮', '╯', '╰']

" ENABLE SEMANTIC HIGHLIGHTING (THIS IS KEY!)
let g:coc_default_semantic_highlight_groups = 1

" Make coc-snippets work with UltiSnips
let g:coc_snippet_next = '<c-j>'
let g:coc_snippet_prev = '<c-k>'

" Tab completion (works with both CoC and UltiSnips!)
inoremap <silent><expr> <TAB>
    \ coc#pum#visible() ? coc#_select_confirm() :
    \ coc#expandableOrJumpable() ? "\<C-r>=coc#rpc#request('doKeymap', ['snippets-expand-jump',''])\<CR>" :
    \ CheckBackspace() ? "\<TAB>" :
    \ coc#refresh()

inoremap <expr><S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"

" Make <CR> to confirm completion, OR break line if no completion
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm()
    \: "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"

function! CheckBackspace() abort
    let col = col('.') - 1
    return !col || getline('.')[col - 1]  =~# '\s'
endfunction

" Use <c-space> to trigger completion
inoremap <silent><expr> <c-space> coc#refresh()

" Check if snippets can expand/jump
let g:coc_snippet_next = '<tab>'

" ============================================================================
" LEADER KEY
" ============================================================================
let mapleader = " "

" ============================================================================
" KEY MAPPINGS
" ============================================================================
" === YOUR ORIGINAL MAPPINGS ===
nnoremap <silent> [d :CocCommand document.jumpToPrevSymbol<CR>
nnoremap <silent> ]d :CocCommand document.jumpToNextSymbol<CR>
nnoremap <leader>q :CocDiagnostics<CR>

if has('terminal')
    tnoremap <Esc> <C-\><C-n>
    tnoremap <C-w> <C-\><C-n><C-w>
endif

nnoremap <C-j> :vsplit<CR><C-w>l
nnoremap <leader>' :NERDTreeToggle<CR>

vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv

nnoremap J mzJ`z
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz
nnoremap n nzzzv
nnoremap N Nzzzv

nnoremap <leader>y "+y
vnoremap <leader>y "+y
nnoremap <leader>Y "+Y

nnoremap <leader>pv :NERDTreeToggle<CR>
nnoremap <leader>e oif err != nil {<CR>}<Esc>Oreturn err<Esc>

" === SNIPPET MAPPINGS ===
nnoremap <leader>se :UltiSnipsEdit<CR>

" === FZF MAPPINGS ===
nnoremap <leader>pf :GFiles<CR>
nnoremap <leader>pF :Files<CR>
nnoremap <leader>fo :History<CR>
nnoremap <leader>k :Buffers<CR>
nnoremap <leader>b :Buffers<CR>
nnoremap <leader>l :Rg<CR>
nnoremap <leader>L :Rg!<CR>
nnoremap <leader>/ :BLines<CR>
nnoremap <leader>gs :GFiles?<CR>
nnoremap <leader>gc :Commits<CR>
nnoremap <leader>ch :Maps<CR>
nnoremap <leader>fh :Helptags<CR>
nnoremap <leader>fc :Commands<CR>
nnoremap <leader>fk :Maps<CR>

" === COC MAPPINGS (LSP) ===
nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gD <Plug>(coc-declaration)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)
nmap <leader>rn <Plug>(coc-rename)
nmap <leader>ca <Plug>(coc-codeaction)
nmap <leader>D <Plug>(coc-type-definition)

" Hover documentation
nnoremap <silent> K :call ShowDocumentation()<CR>
nnoremap <leader>hr :call ShowDocumentation()<CR>

function! ShowDocumentation()
    if CocAction('hasProvider', 'hover')
        call CocActionAsync('doHover')
    else
        call feedkeys('K', 'in')
    endif
endfunction

" Signature help
inoremap <silent> <C-h> <C-o>:call CocActionAsync('showSignatureHelp')<CR>
nnoremap <silent> <C-h> :call CocActionAsync('showSignatureHelp')<CR>

" Document symbols
nnoremap <leader>ds :CocList outline<CR>
nnoremap <leader>ws :CocList -I symbols<CR>

" Diagnostics
nnoremap <silent> [d <Plug>(coc-diagnostic-prev)
nnoremap <silent> ]d <Plug>(coc-diagnostic-next)
nnoremap <leader>e <Plug>(coc-diagnostic-info)
nnoremap <leader>Q :CocList diagnostics<CR>

" === GIT MAPPINGS ===
nnoremap <leader>gg :Git<CR>
nnoremap <leader>gp :Git push<CR>
nnoremap <leader>gl :Git pull<CR>
nnoremap <leader>gd :Gdiffsplit<CR>
nnoremap <leader>gb :Git blame<CR>

" === TERMINAL MAPPINGS ===
nnoremap <leader>tt :FloatermToggle<CR>
tnoremap <leader>tt <C-\><C-n>:FloatermToggle<CR>
nnoremap <leader>tn :FloatermNew<CR>
nnoremap <leader>tk :FloatermKill<CR>

" === UTILITY MAPPINGS ===
nnoremap <leader>u :UndotreeToggle<CR>
nnoremap <leader>md :MarkdownPreview<CR>
nnoremap <leader>v :Vista!!<CR>

" === EASYMOTION ===
map <leader>s <Plug>(easymotion-s2)
map <leader>w <Plug>(easymotion-w)
map <leader>f <Plug>(easymotion-f)

" === QUICK EDITS ===
nnoremap <leader>vr :source $MYVIMRC<CR>
nnoremap <leader>ve :e $MYVIMRC<CR>

" === BETTER WINDOW NAVIGATION ===
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" === RESIZE WINDOWS ===
nnoremap <C-Left> :vertical resize -2<CR>
nnoremap <C-Right> :vertical resize +2<CR>
nnoremap <C-Up> :resize +2<CR>
nnoremap <C-Down> :resize -2<CR>

" === QUICK SAVE/QUIT ===
nnoremap <leader>w :w<CR>
nnoremap <leader>x :x<CR>
nnoremap <leader>Q :qa!<CR>

" === SPLIT TERMINAL ===
nnoremap <leader>th :split \| term<CR>
nnoremap <leader>tv :vsplit \| term<CR>

" ============================================================================
" AUTOCOMMANDS
" ============================================================================
" Auto-open NERDTree if vim opened with no files
autocmd StdinReadPre * let s:std_in=1
autocmd VimEnter * if argc() == 0 && !exists('s:std_in') | NERDTree | endif

" Close vim if only NERDTree is left
autocmd BufEnter * if tabpagenr('$') == 1 && winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif

" Restore cursor position
autocmd BufReadPost * if line("'\"") >= 1 && line("'\"") <= line("$") && &ft !~# 'commit' | exe "normal! g`\"" | endif

" Format on save for specific languages
autocmd BufWritePre *.js,*.jsx,*.ts,*.tsx,*.json,*.css,*.scss,*.html Prettier

" Auto-close location list when buffer closes
autocmd QuitPre * if empty(&buftype) | lclose | endif

" Auto-detect clipboard tool and use it
if executable('wl-copy')
    " Wayland
    vnoremap <leader>y :w !wl-copy<CR><CR>
    nnoremap <leader>y :.w !wl-copy<CR><CR>
    nnoremap <leader>Y :.w !wl-copy<CR><CR>
    nnoremap <leader>p :r !wl-paste<CR>
elseif executable('xclip')
    " X11
    vnoremap <leader>y :w !xclip -selection clipboard<CR><CR>
    nnoremap <leader>y :.w !xclip -selection clipboard<CR><CR>
    nnoremap <leader>Y :.w !xclip -selection clipboard<CR><CR>
    nnoremap <leader>p :r !xclip -selection clipboard -o<CR>
elseif executable('xsel')
    " X11 alternative
    vnoremap <leader>y :w !xsel --clipboard --input<CR><CR>
    nnoremap <leader>y :.w !xsel --clipboard --input<CR><CR>
    nnoremap <leader>Y :.w !xsel --clipboard --input<CR><CR>
    nnoremap <leader>p :r !xsel --clipboard --output<CR>
endif

augroup AutoFormat
    autocmd!
    " Primary: Use CoC's formatter for ALL languages
    autocmd BufWritePre * silent! call CocAction('format')
augroup END

" Additional error handling mapping
nnoremap <leader>e oif err != nil {<CR>return err<CR>}<Esc>k$B

