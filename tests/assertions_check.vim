" Copyright 2026 Vivian Voss. Licensed under the Apache License, Version 2.0.
" SPDX-License-Identifier: Apache-2.0
" Checks the TextMate-style assertions of a GBLN syntax test file against the
" Vim syntax groups. Usage: vim -Nu NONE -es -S tests/assertions_check.vim FILE
" Writes failures and a summary line to the file named in $GBLN_OUT.

let s:map = [
  \ ['entity.name.tag',           '^gblnKey$'],
  \ ['storage.type',              '^gblnType\%(Int\|Float\|Str\|Bool\|Null\)$'],
  \ ['invalid.illegal',           '^gblnTypeInvalid$'],
  \ ['constant.numeric.integer',  '^gblnInt\%(Value\|Elem\)$'],
  \ ['constant.numeric.float',    '^gblnFloat\%(Value\|Elem\)$'],
  \ ['constant.numeric',          '^gbln\%(Int\|Float\)\%(Value\|Elem\)$'],
  \ ['constant.language.float',   '^gblnFloatSpecial$'],
  \ ['constant.language.boolean', '^gblnBool\%(Value\|Elem\)$'],
  \ ['constant.language.null',    '^gblnNull\%(Value\|Elem\)$'],
  \ ['string.unquoted',           '^gbln\%(Str\%(Value\|Elem\)\|Value\)$'],
  \ ['constant.character.escape', '^gblnEscape$'],
  \ ['comment',                   '^gblnComment$'],
  \ ]

function! s:Pattern(scope) abort
  for [l:prefix, l:pat] in s:map
    if stridx(a:scope, l:prefix) == 0
      return l:pat
    endif
  endfor
  return ''
endfunction

function! s:Has(lnum, col, pat) abort
  for l:id in synstack(a:lnum, a:col)
    if synIDattr(l:id, 'name') =~# a:pat
      return 1
    endif
  endfor
  return 0
endfunction

set nomore
filetype on
syntax on
execute 'source' fnameescape(expand('<sfile>:p:h:h') . '/syntax/gbln.vim')
let s:out = []
let s:checks = 0
let s:source = 0
for s:lnum in range(2, line('$'))
  let s:text = getline(s:lnum)
  if s:text !~# '^:|\s*\%(<-\|\^\)'
    let s:source = s:lnum
    continue
  endif
  let s:m = matchlist(s:text, '^:|\(\s*\)\(<-*\|\^\+\)\s\+\(.*\)$')
  if s:m[2][0] ==# '<'
    let [s:first, s:last] = [0, len(s:m[2]) - 2]
  else
    let s:first = 2 + len(s:m[1])
    let s:last = s:first + len(s:m[2]) - 1
  endif
  let s:parts = split(s:m[3], '\%(^\|\s\+\)-\s\+', 1)
  let s:want = split(s:parts[0])
  let s:deny = len(s:parts) > 1 ? split(s:parts[1]) : []
  for s:c in range(s:first, s:last)
    " synstack takes a byte column; assertions count characters
    let s:bcol = byteidx(getline(s:source), s:c) + 1
    for s:scope in s:want
      let s:pat = s:Pattern(s:scope)
      if s:pat ==# '' | continue | endif
      let s:checks += 1
      if !s:Has(s:source, s:bcol, s:pat)
        call add(s:out, printf('%s:%d:%d missing %s, stack %s', expand('%'), s:source, s:c,
          \ s:scope, string(map(synstack(s:source, s:bcol), 'synIDattr(v:val, "name")'))))
      endif
    endfor
    for s:scope in s:deny
      let s:pat = s:Pattern(s:scope)
      if s:pat ==# '' | continue | endif
      let s:checks += 1
      if s:Has(s:source, s:bcol, s:pat)
        call add(s:out, printf('%s:%d:%d unwanted %s', expand('%'), s:source, s:c, s:scope))
      endif
    endfor
  endfor
endfor
call add(s:out, printf('%s: %d checks, %d failures', expand('%'), s:checks, len(s:out)))
call writefile(s:out, $GBLN_OUT, 'a')
qall!
