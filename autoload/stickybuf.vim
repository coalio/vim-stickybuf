function! stickybuf#on_buf_enter() abort
  " During startup, mark pre-opened buffers as visited so they are not treated
  " as replaceable previews.
  if !v:vim_did_enter
    let b:stickybuf_visited = 1
    return
  endif

  " Ignore special buffers.
  if &buftype !=# '' || &previewwindow
    return
  endif

  " Existing/visited buffers are navigation, not "new open" events.
  if get(b:, 'stickybuf_visited', 0)
    return
  endif

  let b:stickybuf_visited = 1
  let l:cur_buf = bufnr('%')

  " Replace prior preview buffer only when it is unmodified and not displayed.
  if g:stickybuf_preview_bufnr != -1
        \ && bufexists(g:stickybuf_preview_bufnr)
        \ && g:stickybuf_preview_bufnr != l:cur_buf
    if !getbufvar(g:stickybuf_preview_bufnr, '&modified')
      if empty(win_findbuf(g:stickybuf_preview_bufnr))
        execute 'silent! bdelete ' . g:stickybuf_preview_bufnr
      endif
    endif
  endif

  let g:stickybuf_preview_bufnr = l:cur_buf
  call stickybuf#refresh_airline()
endfunction

function! stickybuf#pin_current() abort
  if g:stickybuf_preview_bufnr == bufnr('%')
    let g:stickybuf_preview_bufnr = -1
    call stickybuf#refresh_airline()
  endif
endfunction

function! stickybuf#manual_pin() abort
  if g:stickybuf_preview_bufnr == bufnr('%')
    call stickybuf#pin_current()
    echo 'Buffer pinned (kept open)!'
  else
    echo 'Buffer is already pinned.'
  endif
endfunction

function! stickybuf#register_airline_suffix() abort
  if !get(g:, 'stickybuf_enable_airline_preview_suffix', 1)
    return
  endif

  if exists('g:loaded_airline') && !exists('g:stickybuf_airline_registered')
    call airline#add_statusline_func('stickybuf#airline_preview')
    let g:stickybuf_airline_registered = 1
    call stickybuf#refresh_airline()
  endif
endfunction

function! stickybuf#airline_preview(...) abort
  if !get(g:, 'stickybuf_enable_airline_preview_suffix', 1)
    return
  endif

  if g:stickybuf_preview_bufnr == bufnr('%')
    call airline#extensions#append_to_section('c', ' [Preview]')
  endif
endfunction

function! stickybuf#refresh_airline() abort
  if exists('g:loaded_airline')
    silent! execute 'AirlineRefresh'
  endif
endfunction

function! stickybuf#status() abort
  if g:stickybuf_preview_bufnr == -1
    echo 'stickybuf: no preview buffer'
    return
  endif

  echo 'stickybuf: preview bufnr=' . g:stickybuf_preview_bufnr . ' name=' . bufname(g:stickybuf_preview_bufnr)
endfunction
