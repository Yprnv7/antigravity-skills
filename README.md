# Antigravity Skills & Custom Rules

A repository holding custom agent skills, engineering rules, and Antigravity marketplace plugin metadata for cross-machine sync on macOS, Linux, and Windows.

Note: Third-party marketplace plugins listed in `plugins-and-sidecars-config.json` are resolved through the Antigravity Plugins Manager rather than vendored inside this repository.

## Quick Install

### macOS and Linux
```bash
git clone https://github.com/Yprnv7/antigravity-skills.git ~/antigravity-skills
cd ~/antigravity-skills
chmod +x install.sh && ./install.sh
```

### Windows (Command Prompt)
```cmd
git clone https://github.com/Yprnv7/antigravity-skills.git %USERPROFILE%\antigravity-skills
cd %USERPROFILE%\antigravity-skills
install.bat
```

### Windows (PowerShell)
```powershell
git clone https://github.com/Yprnv7/antigravity-skills.git $env:USERPROFILE\antigravity-skills
Set-Location $env:USERPROFILE\antigravity-skills
.\install.ps1
```

Once installed, restart Antigravity.

## License

MIT License
