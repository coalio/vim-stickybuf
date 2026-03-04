" Legacy shim: source the installable plugin from this repository.
if exists('g:loaded_stickybuf')
  finish
endif

let s:stickybuf_plugin = expand('<sfile>:p:h') . '/plugin/stickybuf.vim'
if filereadable(s:stickybuf_plugin)
  execute 'source' fnameescape(s:stickybuf_plugin)
else
  echohl WarningMsg
  echom 'stickybuf: plugin/stickybuf.vim not found next to script.vim'
  echohl None
endif
Rnlet s:stickybuf_plugin
