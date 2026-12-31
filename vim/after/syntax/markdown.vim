""
" Some modifications to the default markdown syntax highlighting
"
" -   Disable indented code blocks
"

if exists('g:bss_markdown_indent') && g:bss_markdown_indent
  syntax clear markdownCodeBlock
  syntax region markdownCodeBlock matchgroup=markdownCodeDelimiter start="^\s*\z(`\{3,\}\).*$" end="^\s*\z1\ze\s*$" keepend
  syntax region markdownCodeBlock matchgroup=markdownCodeDelimiter start="^\s*\z(\~\{3,\}\).*$" end="^\s*\z1\ze\s*$" keepend
endif

if exists('g:bss_markdown_colors') && g:bss_markdown_colors && exists('g:gruvbox_bold')
  highlight link markdownH1 GruvboxRedBold
  highlight link markdownH2 GruvboxBlueBold
  highlight link markdownH3 GruvboxGreenBold
  highlight link markdownH4 GruvboxPurpleBold

  highlight link markdownBold GruvboxFg4
  highlight link markdownBoldDelimiter GruvboxFg4
  highlight link markdownItalic GruvboxFg2
  highlight link markdownItalicDelimiter GruvboxFg2
endif

if exists('g:bss_markdown_definitions') && g:bss_markdown_definitions
  let &l:formatlistpat .= '\|^\s*:\s\+'
  setlocal comments+=fb::
  setlocal formatoptions+=nro
endif
