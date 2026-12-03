# GBLN for Vim and Neovim

Syntax highlighting, filetype detection and comment settings for [GBLN](https://gitlab.com/gbln.org/gbln) specification 1.0. One plugin serves both editors.

## Install from the command line

```sh
# Vim
git clone https://github.com/uptimecircus/gbln.vim.git ~/.vim/pack/gbln/start/gbln

# Neovim
git clone https://github.com/uptimecircus/gbln.vim.git "${XDG_DATA_HOME:-$HOME/.local/share}/nvim/site/pack/gbln/start/gbln"
```

Vim needs `filetype plugin on` and `syntax on` in `~/.vimrc`. Neovim enables both by default.

## Test

The assertion files in `tests/` are the same as those of the VS Code grammar, so both editors are held to one standard.

```sh
for f in tests/*.gbln; do GBLN_OUT=/tmp/gbln.out vim -Nu NONE -es -S tests/assertions_check.vim "$f"; done; cat /tmp/gbln.out
awk '/^```gbln/{f=1;next} /^```/{f=0} f' ../../docs/02-examples.md > /tmp/ex.gbln
GBLN_OUT=/tmp/gbln.out vim -Nu NONE -es -S tests/examples_check.vim /tmp/ex.gbln
```

## Licence

Apache License 2.0.
