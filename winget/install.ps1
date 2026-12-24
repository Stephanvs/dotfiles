$ErrorActionPreference = 'Stop'
Get-Command winget.exe | Out-Null
& "$PSScriptRoot/schedule-backuptask.ps1"
