# Builds and installs Spicer82 for packaging (RPM). For development, `make install`
# (tools/install.sh) installs the same app files in ~/.local.
# Today it covers the app and its translations; the theme and spices join later.
project('spicer82', version: '0.0.0', meson_version: '>= 1.0')

i18n = import('i18n')

app_id = 'com.oito2.Spicer82.Appearance'
pythondir = get_option('prefix') / get_option('datadir') / 'spicer82'
localedir = get_option('prefix') / get_option('localedir')

install_subdir('app' / 'spicer82', install_dir: pythondir, exclude_directories: ['__pycache__', 'pages' / '__pycache__'])

configure_file(
  input: 'app' / 'spicer82-appearance.in',
  output: 'spicer82-appearance',
  configuration: {'pythondir': pythondir, 'localedir': localedir},
  install: true,
  install_dir: get_option('bindir'),
  install_mode: 'rwxr-xr-x',
)

i18n.merge_file(
  input: 'app' / 'data' / app_id + '.desktop.in',
  output: app_id + '.desktop',
  type: 'desktop',
  po_dir: 'po',
  install: true,
  install_dir: get_option('datadir') / 'applications',
)

install_data(
  'app' / 'data' / app_id + '.metainfo.xml.in',
  rename: app_id + '.metainfo.xml',
  install_dir: get_option('datadir') / 'metainfo',
)

subdir('po')
