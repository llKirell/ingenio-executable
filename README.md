# Ingenio Executable

Esta carpeta contiene el proceso de empaquetado del proyecto `Ingenio` sin ensuciar la carpeta fuente.

## Version

- `Version actual`: `1.0.0`
- `Nombre del ejecutable`: `Ingenio_Dinet.exe`

## Estructura

- `build_ingenio.ps1`: script para regenerar el ejecutable.
- `generate_icon.py`: genera el icono `.ico` corporativo.
- `version_info.txt`: metadatos de version para Propiedades de Windows.
- `assets/`: recursos de empaquetado como el icono.
- `installer/`: base de instalador para Inno Setup.
  - `build_setup.ps1`: compila el `.iss` cuando `Inno Setup 6` esta instalado.
- `build/`: archivos temporales de PyInstaller.
- `dist/Ingenio_Dinet/`: salida principal del ejecutable.
- `release/`: copias listas para entregar.
- `spec/`: archivo `.spec` generado por PyInstaller.

## Generar de nuevo

```powershell
PowerShell -ExecutionPolicy Bypass -File .\build_ingenio.ps1
```

## Ejecutable

El archivo principal queda como:

```text
dist\Ingenio_Dinet\Ingenio_Dinet.exe
```
