$ErrorActionPreference = 'Stop'

function Get-PackageList($export) {
  foreach ($source in $export.Sources) {
    foreach ($package in $source.Packages) {
      if (-not $source.SourceDetails.Identifier -or -not $package.PackageIdentifier) {
        throw 'Invalid WinGet package entry.'
      }
      "$($source.SourceDetails.Identifier)/$($package.PackageIdentifier)"
    }
  }
}

Push-Location $PSScriptRoot
$tempFile = Join-Path ([IO.Path]::GetTempPath()) "winget-$([guid]::NewGuid()).json"
try {
  if ((git branch --show-current) -ne 'master') {
    throw 'Run this backup from the master checkout.'
  }

  winget.exe export -o $tempFile --accept-source-agreements --disable-interactivity
  if ($LASTEXITCODE -ne 0) { throw "WinGet export failed ($LASTEXITCODE)." }

  $export = Get-Content -LiteralPath $tempFile -Raw | ConvertFrom-Json
  $packages = @(Get-PackageList $export)
  if (!$packages.Count) { throw 'Refusing to save an empty WinGet export.' }

  # Preserve the original timestamp and client version until the package list changes.
  if (Test-Path apps.json) {
    $previous = Get-Content apps.json -Raw | ConvertFrom-Json
    if (!(Compare-Object @(Get-PackageList $previous) $packages)) { return }
  }

  Copy-Item -LiteralPath $tempFile -Destination apps.json
  git add -- apps.json
  if ($LASTEXITCODE -ne 0) { throw 'Cannot stage WinGet backup.' }
  git commit -m 'chore(winget): update installed apps' -- apps.json
  if ($LASTEXITCODE -ne 0) { throw 'Cannot commit WinGet backup.' }
}
finally {
  if (Test-Path -LiteralPath $tempFile) { Remove-Item -LiteralPath $tempFile }
  Pop-Location
}
