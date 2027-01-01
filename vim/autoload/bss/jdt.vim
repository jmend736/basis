function! bss#jdt#Classpath(classpath = v:none) abort
  let l:classpath = a:classpath is v:none
        \ ? split($CLASSPATH, ':')
        \ : copy(a:classpath)
  let l:classpath = l:classpath->map({i, v -> bss#jdt#ClasspathEntry('lib', v)})
  return bss#xml#TagN('classpath', [
        \   bss#jdt#ClasspathEntry('src', ''),
        \   bss#jdt#ClasspathEntry('src', 'java'),
        \   bss#jdt#ClasspathEntry('src', 'javatests')
        \   ] + l:classpath + [
        \   bss#jdt#ClasspathEntry('con', 'org.eclipse.jdt.launching.JRE_CONTAINER'),
        \   bss#jdt#ClasspathEntry('output', 'bin'),
        \ ])
endfunction

function! bss#jdt#Project(name = 'pg') abort
  let l:name = empty(a:name) ? 'pg' : a:name
  let l:tag = bss#xml#TagN('projectDescription', [
        \   bss#xml#TagN('name', l:name),
        \   bss#xml#TagN('buildSpec', bss#xml#TagN('buildCommand', bss#xml#TagN('name', 'org.eclipse.jdt.core.javabuilder'))),
        \   bss#xml#TagN('natures', bss#xml#TagN('nature', 'org.eclipse.jdt.core.javanature')),
        \ ])
  return l:tag
endfunction

let s:classpathentry_kinds = [
      \   'src', 'lib', 'con', 'var', 'output'
      \ ]

function! bss#jdt#ClasspathEntry(kind, path) abort
  if index(s:classpathentry_kinds, a:kind) == -1
    throw $'ERROR(InvalidArguments): {a:kind} must be one of {s:classpathentry_kinds}'
  endif
  return bss#xml#TagA('classpathentry', #{
        \   kind: a:kind,
        \   path: a:path,
        \ })
endfunction
