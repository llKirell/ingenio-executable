$ErrorActionPreference = "Stop"

$CompilerCandidates = @(
  "C:\Users\ctrlreckcc\AppData\Local\Programs\Inno Setup 6\ISCC.exe",
  "C:\Program Files (x86)\Inno Setup 6\ISCC.exe",
  "C:\Program Files\Inno Setup 6\ISCC.exe"
)

$Compiler = $CompilerCandidates | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $Compiler) {
  throw "No se encontro ISCC.exe. Instala Inno Setup 6 para generar el instalador."
}

$ScriptPath = "C:\Users\ctrlreckcc\Desktop\Erik11\Proyectos\Ingenio_Executable\installer\Ingenio_Dinet.iss"
& $Compiler $ScriptPath
