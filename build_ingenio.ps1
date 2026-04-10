$ErrorActionPreference = "Stop"

$ProjectRoot = "C:\Users\ctrlreckcc\Desktop\Erik11\Proyectos\Ingenio"
$PythonExe = "C:\Users\ctrlreckcc\Desktop\venv\Scripts\python.exe"
$BuildRoot = "C:\Users\ctrlreckcc\Desktop\Erik11\Proyectos\Ingenio_Executable"
$DistPath = Join-Path $BuildRoot "dist"
$WorkPath = Join-Path $BuildRoot "build"
$SpecPath = Join-Path $BuildRoot "spec"
$ReleasePath = Join-Path $BuildRoot "release"
$AssetsPath = Join-Path $BuildRoot "assets"
$InstallerPath = Join-Path $BuildRoot "installer"
$EntryPoint = Join-Path $ProjectRoot "INGENIO_v2_reconstruido.py"
$ConfigPath = Join-Path $ProjectRoot "config.json"
$IconPath = Join-Path $AssetsPath "ingenio_dinet.ico"
$VersionFile = Join-Path $BuildRoot "version_info.txt"
$AppName = "Ingenio_Dinet"
$AppVersion = "1.0.0"

New-Item -ItemType Directory -Force -Path $DistPath | Out-Null
New-Item -ItemType Directory -Force -Path $WorkPath | Out-Null
New-Item -ItemType Directory -Force -Path $SpecPath | Out-Null
New-Item -ItemType Directory -Force -Path $ReleasePath | Out-Null
New-Item -ItemType Directory -Force -Path $AssetsPath | Out-Null
New-Item -ItemType Directory -Force -Path $InstallerPath | Out-Null

if (-not (Test-Path $IconPath)) {
  & $PythonExe (Join-Path $BuildRoot "generate_icon.py")
}

& $PythonExe -m PyInstaller `
  --noconfirm `
  --windowed `
  --name $AppName `
  --distpath $DistPath `
  --workpath $WorkPath `
  --specpath $SpecPath `
  --icon $IconPath `
  --version-file $VersionFile `
  --hidden-import selenium.webdriver.chrome.webdriver `
  --hidden-import selenium.webdriver.chromium.webdriver `
  --hidden-import selenium.webdriver.common.service `
  --add-data "$ConfigPath;." `
  $EntryPoint

$AppFolder = Join-Path $DistPath $AppName
Copy-Item $ConfigPath (Join-Path $AppFolder "config.json") -Force
New-Item -ItemType Directory -Force -Path (Join-Path $AppFolder "logs") | Out-Null

$Stamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$ReleaseFolder = Join-Path $ReleasePath "${AppName}_$Stamp"
New-Item -ItemType Directory -Force -Path $ReleaseFolder | Out-Null
Copy-Item -Path (Join-Path $AppFolder "*") -Destination $ReleaseFolder -Recurse -Force
$VersionTextPath = Join-Path $ReleaseFolder "VERSION.txt"
"$AppVersion" | Set-Content -Path $VersionTextPath -Encoding UTF8

Write-Host ""
Write-Host "Build finalizado."
Write-Host "Aplicacion lista en: $AppFolder"
Write-Host "Copia liberable en:  $ReleaseFolder"
Write-Host "Version:             $AppVersion"
