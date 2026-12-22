# Opens one of these sites in MindAttic Browser, served straight from its repo next to this one (https://<site>.local/),
# so pages behave as deployed and can be recorded:
#
#   .\capture.ps1                                   # mindattic.com, just browse
#   .\capture.ps1 ryandebraal.com -capture video    # film from open to close
#   .\capture.ps1 Hyperspace -capture screen 5      # a PNG every 5 seconds
#   .\capture.ps1 mindattic.com -capture video screen 5
#
# Output: R:\MindAttic\Media\Capture\<site>\<site>_<timestamp>.<ext> (ISO 8601, ':' as '.'). Pages can also call window.mindattic.capture.raise(...).
# Opens the Browser's deploy, <Release folder>\MindAttic.Browser (Get-MindAtticRelease in the agent standard's
# paths.ps1); rebuild it with ..\MindAttic.Browser\run.ps1 -Redeploy (or its run.bat, 1) Redeploy, or /release).
param([string]$Site = 'mindattic.com')

$paths = $null
for ($d = $PSScriptRoot; $d -and -not $paths; $d = Split-Path -Parent $d) {
    $p = Join-Path $d 'mindattic-agent-standard\shared\paths.ps1'
    if (Test-Path -LiteralPath $p) { $paths = $p }
}
if (-not $paths) { throw 'paths.ps1 not found: this script expects the workspace root (with mindattic-agent-standard) above it.' }
. $paths
$browser = Join-Path (Get-MindAtticRelease) 'MindAttic.Browser\MindAttic.Browser.exe'
if (-not (Test-Path $browser)) {
    throw "MindAttic Browser is not deployed at $browser. Run ..\MindAttic.Browser\run.ps1 -Redeploy first."
}
$workspace = Split-Path -Parent $PSScriptRoot
$folder = Join-Path $workspace $Site
if (-not (Test-Path (Join-Path $folder 'index.htm')) -and -not (Test-Path (Join-Path $folder 'index.html'))) {
    $sites = Get-ChildItem $workspace -Directory | Where-Object { Test-Path (Join-Path $_.FullName 'index.htm*') } | ForEach-Object Name
    throw "No site '$Site' next to this repo. Sites: $($sites -join ', ')"
}
& $browser $folder @args
