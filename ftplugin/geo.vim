" Vim filetype plugin
" Language:  TRUMPF ToPs GEO geometry file
" Purpose:   per-buffer settings + optional block folding

if exists('b:did_ftplugin')
  finish
endif
let b:did_ftplugin = 1

" GEO files have no documented comment syntax. Leave commentstring empty so
" plugins like commentary.vim don't insert garbage.
setlocal commentstring=

" The format is line-oriented; soft-wrapping just makes records harder to
" read. Disable wrap and let users opt back in.
setlocal nowrap

" Records are space- or tab-separated columns. Treat tabs as a real width.
setlocal tabstop=4
setlocal shiftwidth=4
setlocal expandtab

" ---------------------------------------------------------------------------
" Optional folding
" ---------------------------------------------------------------------------
" Enable by adding   let g:geo_fold = 1   to your vimrc.
"
" Folds run from each #~<digits> start marker down to its matching block
" terminator. We use a simple expression: anything starting with '#~' that
" isn't an end marker opens a fold; the END/EOF markers close it.

if get(g:, 'geo_fold', 0)
  setlocal foldmethod=expr
  setlocal foldexpr=GeoFoldExpr(v:lnum)

  function! GeoFoldExpr(lnum) abort
    let l:line = getline(a:lnum)
    if l:line =~# '^#\~\%(END\|EOF\|KONT_END\|BIEG_END\|SUB_END\|TTINFO_END\|ATTRIBUTE_END\|BEND_ATTRIBUTE_END\)\s*$'
      return '<1'
    elseif l:line =~# '^#\~\d\+\s*$' || l:line =~# '^#\~TEXTINFO\s*$'
      return '>1'
    elseif l:line =~# '^###\~TEXTINFO\s*$'
      return '<1'
    endif
    return '='
  endfunction
endif

let b:undo_ftplugin = 'setlocal commentstring< wrap< tabstop< shiftwidth< expandtab< foldmethod< foldexpr<'
