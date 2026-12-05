# Antigravity Skills & Plugins Installer for Windows PowerShell
$ErrorActionPreference = "Stop"

Write-Host "=======================================================" -ForegroundColor Cyan
Write-Host "  Antigravity Skills & Plugins Installer (PowerShell)  " -ForegroundColor Cyan
Write-Host "=======================================================" -ForegroundColor Cyan
Write-Host ""

$TargetDir = Join-Path $env:USERPROFILE ".gemini\config"
$ScriptDir = $PSScriptRoot

Write-Host "[1/4] Ensuring target directory exists at $TargetDir..." -ForegroundColor Yellow
@("skills", "rules") | ForEach-Object {
    $dir = Join-Path $TargetDir $_
    if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
}

Write-Host "[2/4] Copying skills and rules..." -ForegroundColor Yellow
Copy-Item -Path (Join-Path $ScriptDir "skills\*") -Destination (Join-Path $TargetDir "skills") -Recurse -Force
Write-Host "      - Skills copied." -ForegroundColor Green
if (Test-Path (Join-Path $ScriptDir "plugins")) {
    New-Item -ItemType Directory -Force -Path (Join-Path $TargetDir "plugins") | Out-Null
    Copy-Item -Path (Join-Path $ScriptDir "plugins\*") -Destination (Join-Path $TargetDir "plugins") -Recurse -Force
    Write-Host "      - Plugins copied." -ForegroundColor Green
}
Copy-Item -Path (Join-Path $ScriptDir "rules\*") -Destination (Join-Path $TargetDir "rules") -Recurse -Force
Write-Host "      - Rules copied." -ForegroundColor Green

Write-Host "[3/4] Updating plugins and sidecars configuration..." -ForegroundColor Yellow
$ConfigPath = Join-Path $TargetDir "config.json"
$PluginCfgPath = Join-Path $ScriptDir "plugins-and-sidecars-config.json"

if (Test-Path $ConfigPath) {
    $cfg = Get-Content $ConfigPath -Raw | ConvertFrom-Json
} else {
    $cfg = [PSCustomObject]@{}
}

if (Test-Path $PluginCfgPath) {
    $pcfg = Get-Content $PluginCfgPath -Raw | ConvertFrom-Json
    if (-not $cfg.PSObject.Properties['plugins']) {
        $cfg | Add-Member -NotePropertyName "plugins" -NotePropertyValue ([PSCustomObject]@{})
    }
    if (-not $cfg.PSObject.Properties['sidecars']) {
        $cfg | Add-Member -NotePropertyName "sidecars" -NotePropertyValue ([PSCustomObject]@{})
    }
    foreach ($prop in $pcfg.plugins.PSObject.Properties) {
        $cfg.plugins | Add-Member -NotePropertyName $prop.Name -NotePropertyValue $prop.Value -Force
    }
    foreach ($prop in $pcfg.sidecars.PSObject.Properties) {
        $cfg.sidecars | Add-Member -NotePropertyName $prop.Name -NotePropertyValue $prop.Value -Force
    }
    $cfg | ConvertTo-Json -Depth 20 | Set-Content -Path $ConfigPath -Encoding UTF8
    Write-Host "      - config.json updated successfully." -ForegroundColor Green
}

Write-Host ""
Write-Host "[4/4] Installation complete! Restart Antigravity to load changes." -ForegroundColor Cyan
