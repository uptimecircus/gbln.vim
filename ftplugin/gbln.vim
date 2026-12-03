" Copyright 2026 Vivian Voss. Licensed under the Apache License, Version 2.0.
" SPDX-License-Identifier: Apache-2.0
if exists('b:did_ftplugin')
  finish
endif
let b:did_ftplugin = 1

let &l:comments = '::|'
let &l:commentstring = ':| %s'
let b:undo_ftplugin = 'setlocal comments< commentstring<'
