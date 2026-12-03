" Copyright 2026 Vivian Voss. Licensed under the Apache License, Version 2.0.
" SPDX-License-Identifier: Apache-2.0
" Checks a file of concatenated GBLN examples: every non-blank character must
" carry a GBLN syntax group and no unknown type hint may appear.
" Usage: vim -Nu NONE -es -S tests/examples_check.vim FILE (summary to $GBLN_OUT)
set nomore
syntax on
execute 'source' fnameescape(expand('<sfile>:p:h:h') . '/syntax/gbln.vim')
let s:out = []
let s:chars = 0
for s:lnum in range(1, line('$'))
  let s:text = getline(s:lnum)
  for s:col in range(1, len(s:text))
    if s:text[s:col - 1] =~# '\s' | continue | endif
    let s:chars += 1
    let s:names = map(synstack(s:lnum, s:col), 'synIDattr(v:val, "name")')
    if empty(s:names) || index(s:names, 'gblnTypeInvalid') >= 0
      call add(s:out, printf('%d:%d %s in: %s', s:lnum, s:col, string(s:names), s:text))
    endif
  endfor
endfor
call add(s:out, printf('%d lines, %d characters, %d faults', line('$'), s:chars, len(s:out)))
call writefile(s:out, $GBLN_OUT, 'a')
qall!
