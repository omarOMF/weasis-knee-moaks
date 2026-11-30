@echo off
rem Installs Knee MOAKS Outline (experimental, with structure boxes) for Weasis on this PC and
rem opens Weasis with it. The regular Knee MOAKS install is left as it is.
rem Run it again any time to update. The PowerShell part below does the work.
set "KM_HERE=%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$s = Get-Content -Raw -LiteralPath '%~f0'; $i = $s.IndexOf('#' + 'POWERSHELL'); Invoke-Expression $s.Substring($i)"
if not "%KM_NO_PAUSE%"=="1" pause
exit /b
#POWERSHELL
$ErrorActionPreference = 'Stop'
$Product = 'Knee MOAKS Outline'
$Prefix = 'weasis-knee-moaks-outline'
$Folder = 'knee-moaks-outline'
$here = $env:KM_HERE
$dest = Join-Path $env:USERPROFILE ('Weasis-plugins\' + $Folder)
New-Item -ItemType Directory -Force -Path $dest | Out-Null

# Weasis keeps a cached copy of each plugin file name it has loaded, so every build has its own
# name; remove the older ones.
$jar = Get-ChildItem -LiteralPath $here -Filter ($Prefix + '*.jar') | Sort-Object LastWriteTime -Descending | Select-Object -First 1
if ($jar) {
  Get-ChildItem -LiteralPath $dest -Filter ($Prefix + '*.jar') | Remove-Item -Force
  Copy-Item -LiteralPath $jar.FullName -Destination $dest
}
$installed = Get-ChildItem -LiteralPath $dest -Filter ($Prefix + '*.jar') | Sort-Object LastWriteTime -Descending | Select-Object -First 1
if (-not $installed) {
  Write-Host ('The plugin file ' + $Prefix + '-*.jar was not found next to this installer.')
  exit 1
}

$jarUri = ([System.Uri]$installed.FullName).AbsoluteUri
$configPath = Join-Path $dest ($Folder + '.json')
$json = "{`r`n  ""weasisPreferences"": [`r`n    {`r`n      ""code"": ""felix.auto.start.125"",`r`n      ""value"": ""$jarUri"",`r`n      ""description"": ""$Product scoring panel""`r`n    }`r`n  ]`r`n}`r`n"
# UTF-8 without a byte-order mark, which Weasis's reader expects
[System.IO.File]::WriteAllText($configPath, $json, (New-Object System.Text.UTF8Encoding $false))

$configUri = ([System.Uri]$configPath).AbsoluteUri
$link = 'weasis://' + [System.Uri]::EscapeDataString('$weasis:config pro="felix.extended.config.properties ' + $configUri + '"')

# A double-clickable shortcut for next time, here and on the desktop
$shortcut = "[InternetShortcut]`r`nURL=$link`r`n"
$name = 'Open Weasis with ' + $Product + '.url'
[System.IO.File]::WriteAllText((Join-Path $dest $name), $shortcut, (New-Object System.Text.ASCIIEncoding))
$desktop = [Environment]::GetFolderPath('Desktop')
if ($desktop -and (Test-Path -LiteralPath $desktop)) {
  [System.IO.File]::WriteAllText((Join-Path $desktop $name), $shortcut, (New-Object System.Text.ASCIIEncoding))
}

Write-Host ($Product + ' is installed in ' + $dest)
Write-Host ('Next time, open Weasis with "Open Weasis with ' + $Product + '" on your desktop.')
if ($env:KM_NO_LAUNCH -eq '1') { exit 0 }
Write-Host 'Opening Weasis with the plugin (quit Weasis first if it is already open)...'
try {
  Start-Process $link
} catch {
  Write-Host 'Could not open Weasis. Is Weasis 4.8.1 installed with its Windows installer?'
}
