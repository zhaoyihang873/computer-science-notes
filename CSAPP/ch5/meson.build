chapter_sources = run_command(
  chapter_python,
  '-c',
  scan_chapter_sources,
  meson.current_source_dir(),
  check: true,
).stdout().split()

foreach entry : chapter_sources
  target = entry.split(':')
  executable('csapp_ch5_' + target[0], target[1])
endforeach

# bench.h uses x86-64 timestamp instructions and registers.
if host_machine.cpu_family() == 'x86_64'
  executable(
    'csapp_ch5_combine',
    'examples/combine.c',
    'examples/bench.h',
    c_args: ['-fno-tree-vectorize', '-fwrapv'],
    override_options: ['optimization=1'],
  )
endif
