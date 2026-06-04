# Copy latest BlueBookMap.html from Obsidian vault to index.html
$src = "D:\マイドライブ\00_Obsidian\AI_ONLY\ObsidianVault\X_X-FILE\BlueBookMap.html"
$dst = Join-Path $PSScriptRoot "index.html"
if (-not (Test-Path $src)) { throw "Not found: $src" }
Copy-Item -Force $src $dst
Write-Host "Updated: $dst"
