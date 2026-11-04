" Russian langmap
" https://www.linux.org.ru/forum/development/14418127
" https://github.com/esm7/obsidian-vimrc-support/issues/204
set langmap=ФИСВУАПРШОЛДЬТЩЗЙКЫЕГМЦЧНЯ;ABCDEFGHIJKLMNOPQRSTUVWXYZ,фисвуапршолдьтщзйкыегмцчня;abcdefghijklmnopqrstuvwxyz

" Yank to system clipboard
set clipboard=unnamed

"Doesn't work
"nmap Ё ~
"nmap ё ~

" https://github.com/esm7/obsidian-vimrc-support
exmap checkmark obcommand editor:cycle-list-checklist
" doesn't work in multiline visual mode
nmap m :checkmark

" doesn't work 
"nmap n <C-l>

exmap tabnext obcommand workspace:next-tab
nmap gt :tabnext<CR>

exmap tabprev obcommand workspace:previous-tab
nmap gT :tabprev<CR>

" obsidian-auto-link-title:enhance-url-with-title
exmap linkloadtitle /obcommand obsidian-auto-link-title:enhance-url-with-title

"nmap T :linkloadtitle | j
nmap at :linkloadtitle 

nnoremap <C-e> <C-u>
vnoremap <C-e> <C-u>

nnoremap z<CR> zz
nnoremap zz z<CR>
" doesn't work
"nmap <C-S-d> <C-u>

" doesn't work
"nmap T tj

" doesn't work
"nmap n <down>

"nunmap <C-v>

" [g]o last [c]ursor position
noremap <Space>gc g`"zz

exmap tabclose obcommand workspace:close
exmap tabc :tabclose
exmap q :tabclose

exmap nextheading obcommand obsidian-editor-shortcuts:goToNextHeading

exmap newtab obcommand workspace:new-tab

exmap reloadconfig :source .obsidian.vimrc
"nmap n :newtab

"https://github.com/esm7/obsidian-vimrc-support/issues/277
"exmap back obcommand app:go-back
"exmap forward obcommand app:go-forward

unmap <Space>
" Reload config
"nmap <Space>vr :source reload-config
nmap <Space>vr :reloadconfig<CR>

"map <Space><Space> <C-[>:checkmark
noremap <Space><Space> :checkmark<CR>
"map <Space><Space> <C-[><C-l>
"noremap <Space><Space> <C-l>
"noremap <Space><Space> :tabnext ^V| :tabnext
"noremap <Space><Space> :tabnext ^V| :tabnext
"| :tabnext
nnoremap <Space>d k"_dd
nnoremap <Space>D j"_ddk
"nnoremap <Space><gt> <Tab>
"nnoremap <Space>> <Tab>
"nnoremap <Space>> itest

"Doesn't work
nnoremap <Space>> <tab>
"nnoremap <Space>> :obsidian-editor-shortcuts:indent-using-tabs
"<C-]> 

" To replace without clipboard override
nnoremap c "_c
nnoremap x "_x

" Delete/Backspace: don't replace clipboard
nnoremap <Del> "_<Del>
nnoremap <BS> "_Xi

" uppercase
nnoremap UU gUl
nnoremap Uu gul

" ## Surround

nunmap s
vunmap s

exmap surround_double_quotes surround " "
exmap surround_single_quotes surround ' '
exmap surround_backticks surround ` `
exmap surround_brackets surround ( )
exmap surround_square_brackets surround [ ]
exmap surround_curly_brackets surround { }
exmap surround_angle_brackets surround < >

map s" :surround_double_quotes<CR>
map s' :surround_single_quotes<CR>
map s` :surround_backticks<CR>
map sb :surround_brackets<CR>
map s( :surround_brackets<CR>
map s) :surround_brackets<CR>
map s[ :surround_square_brackets<CR>
map s] :surround_square_brackets<CR>
map s{ :surround_curly_brackets<CR>
map s} :surround_curly_brackets<CR>
map s< :surround_angle_brackets<CR>

" DOESN'T WORK!
"noremap sE` vE:surround_backticks<CR>
"noremap sE` vE
"map sE` vEes`

" Go to next/previous capital letter
map <A-i> /[A-ZА-Я]<CR>
map ]a /[A-ZА-Я]<CR>
map [a ?[A-ZА-Я]<CR>

"map <A-n> /[A-ZА-Я]<CR>
"<Esc> doesn't work
"<C-[> breaks things

" Go to next/previous alphanum word
map <A-u> /[a-zA-Zа-яА-Я0-9]+<CR>
map ]w /[a-zA-Zа-яА-Я0-9]+<CR>
map [w ?[a-zA-Zа-яА-Я0-9]+<CR>

"Next/previous heading
map <A-f> /^#<CR>
map <A-r> ?^#<CR>
map ]h /^#<CR>
map [h ?^#<CR>
map <A-Down> /^#<CR>
map <A-Up> ?^#<CR>
" ru: doesn't work
"map <A-л> /^#<CR>
"map <A-о> ?^#<CR>

"Doesn't work 
"map <A-X> lxh

map ]b }}{j
map [b {{j

"map <A-m> /^.<CR>
"map <A-n> ?^.<CR>

" Delete word with space. Doesn't work!
"nnoremap d<Space> viwohx

" Delete word with space
"nnoremap sd viwohdw
"nnoremap sd viwoh<Esc>/ {0,1}[a-zA-Zа-яА-Я0-9]+<CR>d
nnoremap sd viwoh<Esc>?<Space>{0,1}[a-zA-Zа-яёА-Я0-9]+<CR>Ngnd<Esc>w
nnoremap sD viwoh<Esc>?<Space>{0,1}[a-zA-Zа-яёА-Я0-9@\-_]+<CR>Ngnd<Esc>w
"nnoremap sd viwoh<Esc>:s/<Space>{0,1}[a-zA-Zа-яА-Я0-9]+//<CR>
"nnoremap sd viwoh<Esc>/%s/<Space>{0,1}[a-zA-Zа-яА-Я0-9]+
"//<CR>d

nnoremap sc ?```<CR>jV/```<CR>ky

" Next/previous `code` inside backticks
noremap ]` <Esc>/`<CR>n<Esc>vi`o
"noremap ]` <Esc>/`[^`]/+`<CR><Esc>lvi`
noremap [` <Esc>?`<CR>nhvi`

" Next/previous inside square brackets
noremap ][ <Esc>/\[<CR><Esc>vi[o
noremap ]] <Esc>/\[<CR><Esc>vi[
noremap [] <Esc>?\[<CR><Esc>nlvi[
noremap [[ <Esc>?\[<CR><Esc>nlvi[o

" Next/previous inside round braces
noremap ]( <Esc>/\(<CR><Esc>lvi(o
noremap ]) <Esc>/\(<CR><Esc>lvi(o
noremap [) <Esc>?\(<CR><Esc>nlvi(
noremap [( <Esc>?\(<CR><Esc>nlvi(

" Next/previous strings inside double quotes
noremap ]" <Esc>/"<CR>n<Esc>vi"o
noremap [" <Esc>?"<CR>nhvi"

" Next/previous http link "\b" - js regex word start
noremap ]l <Esc>/\bhttp<CR><Esc>
noremap [l <Esc>?\bhttp<CR><Esc>

" Next/previous target link
noremap ]t <Esc>/(?:^|\s)\^[a-z0-9-]+<CR><Esc>
noremap [t <Esc>?(?:^|\s)\^[a-z0-9-]+<CR><Esc>

" Next/previous [j]ira task
noremap ]j <Esc>/\bNAV-<CR><Esc>
noremap [j <Esc>?\bNAV-<CR><Esc>

" testing reload config
noremap <Space>t hhh

" yank [i]nside [h]eader
nnoremap <Space>yh F#wy$

" yank trimmed text inside line
"map <Space>yl ^y$
"nnoremap <Space>yl ^y$
nnoremap <Space>yl "+^y$
" Doesn't work:
"nnoremap yl "+^y$
"nmap yl "+^y$

" TODO F# doesn't work!
"nmap yh F#wy$

" TODO doesn't work
"nmap `$ <Esc>v$$s`
"nmap `$ <Esc>v\$s`

"nmap <Space>y ^y$

" (G[x] becomes accord beginning to [G]o somewhere) which is singular in file
"map GG G
"nnoremap GG G

unmap G
nnoremap GG :$<CR>

" Hack because :$<CR> doesn't work in visual mode
vnoremap GG 9999999gg

"nnoremap G <nop>
"noremap GG :$<BS><BS><BS><CR>
"noremap GG :<BS><BS><BS><BS><BS><BS><BS>$<CR>
"nunmap G
"vnoremap GG :$<CR>
"noremap GG G
"noremap G <nop>
"noremap GG <C-End>

" [G]o to [P]inned task
noremap GP <Esc>/<Space>\^current-task<CR><Esc>

" Next/previous block of text
"map <A-m> }}{j
"map <A-n> {{j

noremap <A-m> }
noremap <A-n> {

noremap } }}{j
noremap { {{j

noremap j k
noremap k j

noremap K J
"unmap J
"remap
noremap J kJ
