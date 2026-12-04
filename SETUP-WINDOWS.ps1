# Start the committed browser builds. No upstream downloads or separate servers.
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
if (Get-Command py -ErrorAction SilentlyContinue) {
    & py -3 STUDIO.py
} elseif (Get-Command python -ErrorAction SilentlyContinue) {
    & python STUDIO.py
} else {
    throw 'Python 3 is required for the local preview. Install Python 3 and rerun.'
}
if ($LASTEXITCODE -ne 0) { throw "Studio startup failed (exit $LASTEXITCODE)." }
