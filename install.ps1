$ErrorActionPreference = 'Stop'
$src = Join-Path $PSScriptRoot 'skills'
$dstRoot = Join-Path $env:USERPROFILE '.dsh\skills'
if (-not (Test-Path -LiteralPath $src)) { throw "skills directory not found: $src" }
New-Item -ItemType Directory -Force -Path $dstRoot | Out-Null
Get-ChildItem -LiteralPath $src -Directory | ForEach-Object {
  $to = Join-Path $dstRoot $_.Name
  if (Test-Path -LiteralPath $to) { Remove-Item -LiteralPath $to -Recurse -Force }
  Copy-Item -LiteralPath $_.FullName -Destination $to -Recurse
  Write-Host "installed: $($_.Name)"
}
Write-Host "Done. Reopen DSH sessions to take effect."
