@echo off
setlocal enabledelayedexpansion

echo =======================================================
echo   Antigravity Skills ^& Plugins Installer for Windows
echo =======================================================
echo.

set "TARGET_DIR=%USERPROFILE%\.gemini\config"
set "SCRIPT_DIR=%~dp0"

echo [1/4] Ensuring target directory exists at:
echo       %TARGET_DIR%
if not exist "%TARGET_DIR%" mkdir "%TARGET_DIR%"
if not exist "%TARGET_DIR%\skills" mkdir "%TARGET_DIR%\skills"
if not exist "%TARGET_DIR%\rules" mkdir "%TARGET_DIR%\rules"

echo.
echo [2/4] Copying skills and rules...
xcopy /E /I /Y /Q "%SCRIPT_DIR%skills" "%TARGET_DIR%\skills" >nul
echo       - Skills copied.
if exist "%SCRIPT_DIR%plugins" (
    if not exist "%TARGET_DIR%\plugins" mkdir "%TARGET_DIR%\plugins"
    xcopy /E /I /Y /Q "%SCRIPT_DIR%plugins" "%TARGET_DIR%\plugins" >nul
    echo       - Plugins copied.
)
xcopy /E /I /Y /Q "%SCRIPT_DIR%rules" "%TARGET_DIR%\rules" >nul
echo       - Rules copied.

echo.
echo [3/4] Updating plugins and sidecars configuration in config.json...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$configPath = Join-Path $env:USERPROFILE '.gemini\config\config.json';" ^
  "$pluginCfgPath = Join-Path '%SCRIPT_DIR%' 'plugins-and-sidecars-config.json';" ^
  "if (Test-Path $configPath) { $cfg = Get-Content $configPath -Raw | ConvertFrom-Json } else { $cfg = [PSCustomObject]@{} };" ^
  "if (Test-Path $pluginCfgPath) { $pcfg = Get-Content $pluginCfgPath -Raw | ConvertFrom-Json } else { exit 0 };" ^
  "if (-not $cfg.PSObject.Properties['plugins']) { $cfg | Add-Member -NotePropertyName 'plugins' -NotePropertyValue ([PSCustomObject]@{}) };" ^
  "if (-not $cfg.PSObject.Properties['sidecars']) { $cfg | Add-Member -NotePropertyName 'sidecars' -NotePropertyValue ([PSCustomObject]@{}) };" ^
  "foreach ($prop in $pcfg.plugins.PSObject.Properties) { $cfg.plugins | Add-Member -NotePropertyName $prop.Name -NotePropertyValue $prop.Value -Force };" ^
  "foreach ($prop in $pcfg.sidecars.PSObject.Properties) { $cfg.sidecars | Add-Member -NotePropertyName $prop.Name -NotePropertyValue $prop.Value -Force };" ^
  "$cfg | ConvertTo-Json -Depth 20 | Set-Content -Path $configPath -Encoding UTF8;" ^
  "Write-Host '      - config.json updated successfully.'"

echo.
echo [4/4] Installation complete!
echo Please restart Antigravity on your Windows machine to load all skills.
echo.
pause
