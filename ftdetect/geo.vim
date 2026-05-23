" ftdetect/geo.vim
" File-type detection for TRUMPF ToPs GEO geometry files.
"
" The .geo extension is also used by other tools (Gmsh, for instance), so we
" sniff the first few lines for a TRUMPF marker before claiming the file.
" Users who want unconditional detection can set g:geo_force_filetype = 1.

augroup filetypedetect_geo
  autocmd!
  autocmd BufNewFile,BufRead *.geo,*.GEO call s:DetectGeo()
augroup END

function! s:DetectGeo() abort
  " We use `set filetype=geo` rather than `setfiletype geo` on purpose:
  " Vim's default runtime claims *.geo for the `conf` syntax, and once that
  " has run setfiletype becomes a no-op. We only override after we have
  " positive evidence (a TRUMPF marker), so non-TRUMPF .geo files (Gmsh
  " etc.) keep whatever detection they had.
  if get(g:, 'geo_force_filetype', 0)
    set filetype=geo
    return
  endif

  " Look at the first 5 lines for a TRUMPF block marker.
  let l:head = getline(1, 5)
  for l:line in l:head
    if l:line =~# '^\s*#\~1\s*$' || l:line =~# '^\s*#\~EOF\s*$'
      set filetype=geo
      return
    endif
  endfor
endfunction
