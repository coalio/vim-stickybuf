# stickybuf.vim

VS Code-like preview buffers for Vim, with optional `vim-airline` status suffix.

## What it does

- Opening a new normal file marks it as the current preview buffer.
- Opening another new file replaces the previous preview buffer if that preview was:
  - unmodified, and
  - not visible in any window.
- Editing or entering insert mode pins the preview buffer (it stops being replaceable).
- Optional `vim-airline` integration appends ` [Preview]` to section C for the current preview buffer.

## Install

Use your GitHub username or org in place of `coal` if you forked the repo.

### vim-plug

```vim
Plug 'coalio/vim-stickybuf'
```

### Vundle

```vim
Plugin 'coalio/vim-stickybuf'
```

Then run your plugin install command (`:PlugInstall` or `:PluginInstall`).

After installing, generate help tags so `:help stickybuf` works:

```vim
:helptags ALL
```

## Default keymap

- `<C-k>`: manually pin current preview buffer.

Also available as:

- `:StickyBufPin`
- `:StickyBufStatus`

## Configuration

Put these in your `vimrc` before plugin load if you want to change defaults:

```vim
" Disable default mapping (<C-k>)
let g:stickybuf_no_default_mapping = 1

" Change default manual pin mapping
let g:stickybuf_manual_pin_mapping = '<leader>kp'

" Disable airline [Preview] suffix integration
let g:stickybuf_enable_airline_preview_suffix = 0
```

