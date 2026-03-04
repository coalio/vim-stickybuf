" stickybuf.vim - VS Code-like preview buffers for Vim

if exists('g:loaded_stickybuf')
  finish
endif
let g:loaded_stickybuf = 1

let g:stickybuf_preview_bufnr = get(g:, 'stickybuf_preview_bufnr', -1)
let g:stickybuf_enable_airline_preview_suffix = get(g:, 'stickybuf_enable_airline_preview_suffix', 1)
let g:stickybuf_no_default_mapping = get(g:, 'stickybuf_no_default_mapping', 0)
let g:stickybuf_manual_pin_mapping = get(g:, 'stickybuf_manual_pin_mapping', '<C-k>')

augroup stickybuf
  autocmd!
  autocmd BufEnter * call stickybuf#on_buf_enter()
  autocmd InsertEnter,TextChanged,TextChangedI * call stickybuf#pin_current()
  autocmd VimEnter * call stickybuf#register_airline_suffix()
  autocmd User AirlineAfterInit call stickybuf#register_airline_suffix()
augroup END

nnoremap <silent> <Plug>(stickybuf-pin-current) :call stickybuf#manual_pin()<CR>
if !g:stickybuf_no_default_mapping
  if maparg(g:stickybuf_manual_pin_mapping, 'n') ==# ''
    execute 'nnoremap <silent> ' . g:stickybuf_manual_pin_mapping . ' <Plug>(stickybuf-pin-current)'
  endif
endif

command! StickyBufPin call stickybuf#manual_pin()
command! StickyBufStatus call stickybuf#status()
