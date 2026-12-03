" Copyright 2026 Vivian Voss. Licensed under the Apache License, Version 2.0.
" SPDX-License-Identifier: Apache-2.0
" Vim syntax file for GBLN (Goblin Bounded Lean Notation), specification 1.0.
" When several items match at one position Vim takes the one defined last,
" so the generic items come first and the typed ones after them.

if exists('b:current_syntax')
  finish
endif

" Structure: comments, keys, objects, untyped arrays and untyped values
syn match  gblnComment ":|.*$"
syn match  gblnKey     "[A-Za-z_][A-Za-z0-9_]*"
syn region gblnObject  matchgroup=gblnDelim start="{"  end="}"  contains=TOP
syn region gblnArray   matchgroup=gblnDelim start="\[" end="\]" contains=TOP
syn region gblnValue   matchgroup=gblnDelim start="(" skip="\\." end=")" contains=gblnEscape,gblnNested

" Value content shared by every type
syn match  gblnEscape "\\[\\()nrt]" contained
syn region gblnNested start="(" skip="\\." end=")" contained transparent contains=gblnEscape,gblnNested
syn match  gblnTypeDelim "[<>]" contained

" Type hints: unknown first, then each known family with its value and array
syn match gblnTypeInvalid "<[^<>[:space:]]*>" contains=gblnTypeDelim
syn match gblnTypeInt   "<[iu]\%(8\|16\|32\|64\)>" contains=gblnTypeDelim nextgroup=gblnIntValue,gblnIntArray skipwhite
syn match gblnTypeFloat "<f\%(32\|64\)>"           contains=gblnTypeDelim nextgroup=gblnFloatValue,gblnFloatArray skipwhite
syn match gblnTypeStr   "<s\d\+>"                  contains=gblnTypeDelim nextgroup=gblnStrValue,gblnStrArray skipwhite
syn match gblnTypeBool  "<b>"                      contains=gblnTypeDelim nextgroup=gblnBoolValue,gblnBoolArray skipwhite
syn match gblnTypeNull  "<n>"                      contains=gblnTypeDelim nextgroup=gblnNullValue,gblnNullArray skipwhite

syn region gblnIntValue   matchgroup=gblnDelim start="(" skip="\\." end=")" contained contains=gblnEscape,gblnNested
syn region gblnFloatValue matchgroup=gblnDelim start="(" skip="\\." end=")" contained contains=gblnEscape,gblnNested,gblnFloatSpecial
syn region gblnStrValue   matchgroup=gblnDelim start="(" skip="\\." end=")" contained contains=gblnEscape,gblnNested
syn region gblnBoolValue  matchgroup=gblnDelim start="(" skip="\\." end=")" contained contains=gblnEscape,gblnNested
syn region gblnNullValue  matchgroup=gblnDelim start="(" skip="\\." end=")" contained contains=gblnEscape,gblnNested
syn match  gblnFloatSpecial "\c\%([A-Za-z0-9.]\)\@1<![-+]\=\%(inf\|nan\)\%([A-Za-z0-9.]\)\@!" contained

" Typed arrays: whitespace-separated elements of one type
syn region gblnIntArray   matchgroup=gblnDelim start="\[" end="\]" contained contains=gblnComment,gblnIntElem
syn region gblnFloatArray matchgroup=gblnDelim start="\[" end="\]" contained contains=gblnComment,gblnFloatElem
syn region gblnStrArray   matchgroup=gblnDelim start="\[" end="\]" contained contains=gblnComment,gblnStrElem
syn region gblnBoolArray  matchgroup=gblnDelim start="\[" end="\]" contained contains=gblnComment,gblnBoolElem
syn region gblnNullArray  matchgroup=gblnDelim start="\[" end="\]" contained contains=gblnComment,gblnNullElem
syn match  gblnIntElem   "\%(:|\)\@![^[:space:]\]]\+" contained
syn match  gblnFloatElem "\%(:|\)\@![^[:space:]\]]\+" contained contains=gblnFloatSpecial
syn match  gblnStrElem   "\%(:|\)\@![^[:space:]\]]\+" contained
syn match  gblnBoolElem  "\%(:|\)\@![^[:space:]\]]\+" contained
syn match  gblnNullElem  "\%(:|\)\@![^[:space:]\]]\+" contained

syn sync minlines=200

hi def link gblnComment      Comment
hi def link gblnKey          Identifier
hi def link gblnDelim        Delimiter
hi def link gblnTypeDelim    Delimiter
hi def link gblnTypeInvalid  Error
hi def link gblnTypeInt      Type
hi def link gblnTypeFloat    Type
hi def link gblnTypeStr      Type
hi def link gblnTypeBool     Type
hi def link gblnTypeNull     Type
hi def link gblnValue        String
hi def link gblnStrValue     String
hi def link gblnStrElem      String
hi def link gblnIntValue     Number
hi def link gblnIntElem      Number
hi def link gblnFloatValue   Float
hi def link gblnFloatElem    Float
hi def link gblnFloatSpecial Constant
hi def link gblnBoolValue    Boolean
hi def link gblnBoolElem     Boolean
hi def link gblnNullValue    Constant
hi def link gblnNullElem     Constant
hi def link gblnEscape       SpecialChar

let b:current_syntax = 'gbln'
