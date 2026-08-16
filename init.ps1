# Run this once after cloning this repo to append a `study-cp` function to
# your PowerShell profile ($PROFILE), only if not already present — never
# touches anything else already in that file.
#
# The repo path is auto-detected from where this script lives ($PSScriptRoot),
# so it works regardless of where you clone it.

$RepoDir = $PSScriptRoot

$FuncBlock = @"

function study-cp {
    Set-Location "$RepoDir"
    Start-Process -NoNewWindow -FilePath python -ArgumentList "tracker-server.py"
    Start-Sleep -Milliseconds 500
    Set-Location "$RepoDir"
    claude
}
"@

if (-not (Test-Path -Path $PROFILE)) {
    New-Item -ItemType File -Path $PROFILE -Force | Out-Null
}

Write-Host "==> Checking $PROFILE for study-cp"
$existing = Select-String -Path $PROFILE -Pattern '^function study-cp' -Quiet -ErrorAction SilentlyContinue
if ($existing) {
    Write-Host "  already present, leaving $PROFILE untouched"
} else {
    Add-Content -Path $PROFILE -Value $FuncBlock
    Write-Host "  appended study-cp to $PROFILE"
}

Write-Host "Done. Run: . `$PROFILE   (to load it into this session)"
