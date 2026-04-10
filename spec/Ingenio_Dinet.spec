# -*- mode: python ; coding: utf-8 -*-


a = Analysis(
    ['C:\\Users\\ctrlreckcc\\Desktop\\Erik11\\Proyectos\\Ingenio\\INGENIO_v2_reconstruido.py'],
    pathex=[],
    binaries=[],
    datas=[('C:\\Users\\ctrlreckcc\\Desktop\\Erik11\\Proyectos\\Ingenio\\config.json', '.')],
    hiddenimports=['selenium.webdriver.chrome.webdriver', 'selenium.webdriver.chromium.webdriver', 'selenium.webdriver.common.service'],
    hookspath=[],
    hooksconfig={},
    runtime_hooks=[],
    excludes=[],
    noarchive=False,
    optimize=0,
)
pyz = PYZ(a.pure)

exe = EXE(
    pyz,
    a.scripts,
    [],
    exclude_binaries=True,
    name='Ingenio_Dinet',
    debug=False,
    bootloader_ignore_signals=False,
    strip=False,
    upx=True,
    console=False,
    disable_windowed_traceback=False,
    argv_emulation=False,
    target_arch=None,
    codesign_identity=None,
    entitlements_file=None,
    version='C:\\Users\\ctrlreckcc\\Desktop\\Erik11\\Proyectos\\Ingenio_Executable\\version_info.txt',
    icon=['C:\\Users\\ctrlreckcc\\Desktop\\Erik11\\Proyectos\\Ingenio_Executable\\assets\\ingenio_dinet.ico'],
)
coll = COLLECT(
    exe,
    a.binaries,
    a.datas,
    strip=False,
    upx=True,
    upx_exclude=[],
    name='Ingenio_Dinet',
)
