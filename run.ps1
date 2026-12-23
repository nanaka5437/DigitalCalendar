param(
    [string]$QtVersion = "6.9.2",
    [string]$QtRoot = "C:\Qt",
    [string]$MingwBin = ""
)

$ErrorActionPreference = "Stop"

$qtPrefix = Join-Path $QtRoot "$QtVersion\mingw_64"
$mingw = if ($MingwBin) { $MingwBin } else { "$QtRoot\Tools\mingw1310_64\bin" }

if (!(Test-Path "$qtPrefix\bin")) {
    throw "Qt desktop kit not found: $qtPrefix"
}

$env:Path = "$qtPrefix\bin;$mingw;$env:Path"

& ".\build\DigitalCalendar.exe"
