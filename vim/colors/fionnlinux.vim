" fionnlinux colours for Vim
" Needs termguicolors

highlight clear
if exists("syntax_on")
    syntax reset
endif
set background=dark
let g:colors_name = "fionnlinux"

" Editor
highlight Normal       guifg=#cbd5dc guibg=#14222b
highlight CursorLine   guibg=#0c171e gui=NONE cterm=NONE
highlight CursorColumn guibg=#0c171e
highlight ColorColumn  guibg=#0c171e
highlight LineNr       guifg=#627580 guibg=NONE
highlight CursorLineNr guifg=#5ec8d8 guibg=#0c171e gui=bold cterm=bold
highlight SignColumn   guibg=#14222b
highlight VertSplit    guifg=#334048 guibg=#14222b gui=NONE cterm=NONE
highlight StatusLine   guifg=#5ec8d8 guibg=#0c171e gui=NONE cterm=NONE
highlight StatusLineNC guifg=#8fa3ae guibg=#0c171e gui=NONE cterm=NONE
highlight Visual       guifg=NONE    guibg=#1d3a45
highlight Search       guifg=#14222b guibg=#fdba74
highlight IncSearch    guifg=#14222b guibg=#fb923c gui=NONE cterm=NONE
highlight MatchParen   guifg=#fb923c guibg=#334048 gui=bold cterm=bold
highlight Pmenu        guifg=#cbd5dc guibg=#0c171e
highlight PmenuSel     guifg=#5ec8d8 guibg=#1d3a45
highlight Folded       guifg=#8fa3ae guibg=#0c171e
highlight NonText      guifg=#334048
highlight SpecialKey   guifg=#4a5b65
highlight Directory    guifg=#5ec8d8
highlight Title        guifg=#fb923c gui=bold cterm=bold
highlight ErrorMsg     guifg=#f47067 guibg=NONE
highlight WarningMsg   guifg=#fdba74
highlight ModeMsg      guifg=#5ec8d8
highlight Question     guifg=#5ec8d8

" Code
highlight Comment      guifg=#8fa3ae gui=italic cterm=italic
highlight Constant     guifg=#fdba74
highlight String       guifg=#9ccc84
highlight Identifier   guifg=#cbd5dc
highlight Function     guifg=#5ec8d8
highlight Statement    guifg=#fb923c gui=NONE cterm=NONE
highlight PreProc      guifg=#80d4e0
highlight Type         guifg=#80d4e0 gui=NONE cterm=NONE
highlight Special      guifg=#c8a2c8
highlight Underlined   guifg=#5ec8d8
highlight Error        guifg=#f47067 guibg=NONE gui=underline cterm=underline
highlight Todo         guifg=#14222b guibg=#fdba74 gui=bold cterm=bold

" Git diffs
highlight DiffAdd      guifg=#9ccc84 guibg=#1b3329
highlight DiffDelete   guifg=#f47067 guibg=#3a2329
highlight DiffChange   guifg=NONE    guibg=#1d3a45
highlight DiffText     guifg=#f0f4f6 guibg=#0b5a6f
highlight diffAdded    guifg=#9ccc84
highlight diffRemoved  guifg=#f47067

" Spelling
highlight SpellBad     guifg=NONE guibg=NONE guisp=#f47067 gui=undercurl cterm=undercurl
highlight SpellCap     guifg=NONE guibg=NONE guisp=#5ec8d8 gui=undercurl cterm=undercurl