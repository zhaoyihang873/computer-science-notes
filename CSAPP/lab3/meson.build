if host_machine.system() == 'linux' and host_machine.cpu_family() in ['x86', 'x86_64']
  perflab_sources = files('driver.c', 'fcyc.c', 'clock.c')
  perflab_options = ['c_std=gnu11', 'optimization=2']
  perflab_math = meson.get_compiler('c').find_library('m')
  perflab_includes = include_directories('.')

  perflab_driver = executable(
    'perflab_driver', perflab_sources, 'kernels.c',
    dependencies: perflab_math,
    override_options: perflab_options,
  )
  test('perflab', perflab_driver, args: ['-t', '-g'], is_parallel: false)
  subdir('solutions')
endif
