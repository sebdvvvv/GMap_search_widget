# Builds dist\GMap_search.exe:  .\build.ps1
# Needs Python 3.12 or later. The packages go into build\venv, not into your Python.
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

$python = "$PSScriptRoot\build\venv\Scripts\python.exe"
if (-not (Test-Path $python)) {
    python -m venv build\venv
    if ($LASTEXITCODE) { throw 'Python was not found, or could not make build\venv.' }
}
& $python -m pip install --quiet --disable-pip-version-check -r requirements.txt
if ($LASTEXITCODE) { throw 'The packages could not be installed.' }

& $python -m PyInstaller --noconfirm --clean --log-level WARN --onefile --windowed --name GMap_search `
    --icon "$PSScriptRoot\gmap_search.ico" --add-data "$PSScriptRoot\gmap_search.ico;." `
    --specpath build --workpath build\work --distpath dist src\search_widget.py
if ($LASTEXITCODE) { throw 'The build failed.' }
Get-Item dist\GMap_search.exe
