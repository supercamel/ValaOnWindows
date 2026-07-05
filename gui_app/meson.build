project('app', 'vala')

sources = files(
    'src/main.vala',
    'src/utils.vala',
    'src/models.vala',
    'src/views.vala',
    )

dependencies = [
    dependency('glib-2.0'),
    dependency('gobject-2.0'),
    dependency('gtk4'),
    dependency('json-glib-1.0'),
    dependency('libsoup-3.0'),
    meson.get_compiler('c').find_library('m', required: false)
    ]

executable('app', sources, dependencies: dependencies, gui_app: true)

