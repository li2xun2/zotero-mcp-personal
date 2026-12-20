param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('ReadOnly', 'Write')]
    [string]$Mode,
    [string]$ZoteroExe = ''
)

$ErrorActionPreference = 'Stop'

$base = Join-Path $env:APPDATA 'Zotero\Zotero'
$ini = Join-Path $base 'profiles.ini'
if (-not (Test-Path -LiteralPath $ini)) {
    throw "Zotero profiles.ini not found: $ini"
}

$pathLine = Get-Content -LiteralPath $ini | Where-Object { $_ -match '^Path=' } | Select-Object -First 1
if (-not $pathLine) { throw 'Zotero profile Path not found in profiles.ini' }
$relativeLine = Get-Content -LiteralPath $ini | Where-Object { $_ -match '^IsRelative=' } | Select-Object -First 1
$relative = -not ($relativeLine -match '^IsRelative=0$')
$profilePath = if ($relative) { Join-Path $base ($pathLine -replace '^Path=', '') } else { $pathLine -replace '^Path=', '' }
$prefsPath = Join-Path $profilePath 'prefs.js'
if (-not (Test-Path -LiteralPath $prefsPath)) { throw "Zotero prefs.js not found: $prefsPath" }

if (-not $ZoteroExe) {
    $cmd = Get-Command zotero.exe -ErrorAction SilentlyContinue
    if ($cmd) {
        $ZoteroExe = $cmd.Source
    } else {
        throw 'Pass -ZoteroExe with the path to zotero.exe'
    }
}

$groups = if ($Mode -eq 'ReadOnly') { 'core,literature' } else { 'core,literature,write' }
$prefName = 'extensions.zotero.llmforzotero.mcpToolGroups'
$prefix = 'user_pref("' + $prefName + '", '

Write-Host "Switching Zotero MCP mode to $Mode ($groups)"
Get-Process zotero -ErrorAction SilentlyContinue | ForEach-Object {
    if ($_.MainWindowHandle -ne 0) { [void]$_.CloseMainWindow() }
}
$deadline = (Get-Date).AddSeconds(20)
while ((Get-Date) -lt $deadline) {
    if (-not (Get-Process zotero -ErrorAction SilentlyContinue)) { break }
    Start-Sleep -Milliseconds 500
}
if (Get-Process zotero -ErrorAction SilentlyContinue) {
    Get-Process zotero -ErrorAction SilentlyContinue | Stop-Process -Force
    Start-Sleep -Seconds 2
}

Copy-Item -LiteralPath $prefsPath -Destination ($prefsPath + '.bak-' + (Get-Date -Format 'yyyyMMdd-HHmmss')) -Force
$lines = Get-Content -LiteralPath $prefsPath -Encoding UTF8 | Where-Object { -not $_.StartsWith($prefix) }
$lines += 'user_pref("' + $prefName + '", "' + $groups + '");'
[System.IO.File]::WriteAllLines($prefsPath, [string[]]$lines, [System.Text.UTF8Encoding]::new($false))

Start-Process -FilePath $ZoteroExe
Start-Sleep -Seconds 5
Write-Host "Mode set to $Mode. Restart the agent client and open a new session to refresh MCP tools."
