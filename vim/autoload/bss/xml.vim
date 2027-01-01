let s:Tag = #{
      \   name: v:t_string,
      \   args: v:t_dict,
      \   nest: v:t_list,
      \ }

function! bss#xml#RenderTag(tag, top=v:true) abort
  if type(a:tag) == v:t_string
    return [a:tag]
  endif
  let l:header = a:top ? ['<?xml version="1.0" encoding="UTF-8"?>'] : []
  let l:has_args = !empty(a:tag.args)
  let l:args = values(mapnew(a:tag.args, {name, value -> $'{name}="{value}"'}))->join(' ')
  if type(a:tag.nest) is v:t_none
    return l:header + [$'<{a:tag.name}{s:NonEmptySpace(l:args)}{l:args}/>']
  elseif type(a:tag.nest) is v:t_string
    return l:header + [
          \   $'<{a:tag.name}{s:NonEmptySpace(l:args)}{l:args}>{a:tag.nest}<{a:tag.name}/>',
          \ ]
  else
    let l:nested_tags = type(a:tag.nest) is v:t_dict ? [a:tag.nest] : a:tag.nest
    let l:rendered_nested_tags = l:nested_tags->map({i, v -> bss#xml#RenderNestedTag(v)})->flatten()
    let l:nested_tag_indent = '  '
    let l:nested_tag_prefix = s:NonEmptySpace(l:rendered_nested_tags, l:nested_tag_indent)
    let l:tag_prefix = [$'<{a:tag.name}{s:NonEmptySpace(l:args)}{l:args}>']
    let l:tag_suffix = [$'<{a:tag.name}/>']
    return l:header
          \ + l:tag_prefix
          \ + map(
          \     l:rendered_nested_tags,
          \     {i, v -> $'{l:nested_tag_prefix}{v}'})
          \ + l:tag_suffix
  endif
endfunction

function! bss#xml#RenderNestedTag(tag) abort
  return bss#xml#RenderTag(a:tag, v:false)
endfunction

function! bss#xml#TagN(name, nest=v:none, args={}) abort
  return #{
        \   name: a:name,
        \   args: a:args,
        \   nest: a:nest,
        \ }
endfunction

function! bss#xml#TagA(name, args={}, nest=v:none) abort
  return #{
        \   name: a:name,
        \   args: a:args,
        \   nest: a:nest,
        \ }
endfunction

function! s:NonEmptySpace(container, space=' ') abort
  return !empty(a:container) ? a:space : ''
endfunction
