project('vala-gtk4-demo', ['c', 'vala'], version: '0.1.0')

gtk4_dep = dependency('gtk4')

executable(
  'vala-gtk4-demo',
  'main.vala',
  dependencies: [gtk4_dep],
  win_subsystem: 'windows',
  install: true,
)
