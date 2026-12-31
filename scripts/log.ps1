param([string]$Topic)
Set-Location (Split-Path $PSScriptRoot -Parent)
if (-not $Topic) {
  $dirs = Get-ChildItem -Directory | Where-Object { $_.Name -notin 'scripts','.git' } | Select-Object -ExpandProperty Name
  Write-Host ("Topics: " + ($dirs -join ', '))
  $Topic = Read-Host "Topic (existing or new)"
}
$Topic = ($Topic.Trim()) -replace '\s+','-'
New-Item -ItemType Directory -Force $Topic | Out-Null
$d = Get-Date -Format 'yyyy-MM-dd'
$f = "$Topic\$d.md"
if (-not (Test-Path $f)) {
@"
# ${Topic} - $d

**Time:** 

## What I learned
- 

## Commands
- 

## To review
- 
"@ | Set-Content -Encoding utf8 $f
}
Start-Process notepad $f -Wait
git add -A
git commit -m "${Topic}: $d"
git push
