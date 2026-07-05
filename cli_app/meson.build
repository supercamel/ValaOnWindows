project('app', 'vala')

sources = files(
    'src/main.vala',
    'src/utils.vala',
    )

dependencies = [
    dependency('glib-2.0'),
    dependency('gobject-2.0'),
    dependency('libsoup-3.0'),
    meson.get_compiler('c').find_library('m', required: false)
    ]

executable('app', sources, dependencies: dependencies)
