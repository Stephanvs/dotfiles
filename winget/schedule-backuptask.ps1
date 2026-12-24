$taskName = 'winget-backup'
$launcherPath = Join-Path (Split-Path -Path $PSScriptRoot -Parent) 'windows\run-hidden.vbs'
$powershellPath = (Get-Command pwsh.exe -ErrorAction Stop).Source
$action = New-ScheduledTaskAction -Execute 'wscript.exe' -WorkingDirectory $PSScriptRoot -Argument "//B //Nologo `"$launcherPath`" --cwd `"$PSScriptRoot`" `"$powershellPath`" -WindowStyle Hidden -NoProfile -NonInteractive -ExecutionPolicy Bypass -File backup-winget.ps1"
$trigger = New-ScheduledTaskTrigger -Once -At ([DateTime]::Today) -RepetitionInterval (New-TimeSpan -Hours 1)
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent().Name
$principal = New-ScheduledTaskPrincipal -UserId $currentUser -LogonType Interactive -RunLevel Limited

Register-ScheduledTask -TaskName $taskName -Action $action -Trigger $trigger -Principal $principal -Force -ErrorAction Stop | Out-Null

