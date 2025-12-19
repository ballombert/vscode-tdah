param(
  [string]$Product = 'Code',
  [switch]$Replace,
  [switch]$Force
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Write-Info($m){ Write-Host "[update] $m" -ForegroundColor Cyan }
function Write-Ok($m){ Write-Host "[update] $m" -ForegroundColor Green }
function Write-Warn($m){ Write-Host "[update] $m" -ForegroundColor Yellow }
function Write-Err($m){ Write-Host "[update] $m" -ForegroundColor Red }

$userRoot = Join-Path $env:APPDATA (Join-Path $Product 'User')
$profilesRoot = Join-Path $userRoot 'profiles'
$storagePath = Join-Path (Join-Path $userRoot 'globalStorage') 'storage.json'

# Warn if the target VS Code product is running as it can overwrite storage.json
$procName = ($Product -eq 'Code - Insiders') ? 'Code - Insiders' : 'Code'
$isRunning = $false
try {
  $isRunning = @(Get-Process -ErrorAction SilentlyContinue | Where-Object { $_.Name -eq $procName }).Count -gt 0
} catch {}
if ($isRunning -and -not $Force) {
  Write-Err "$procName is currently running. Close it or rerun with -Force to proceed."
  exit 2
}

if (-not (Test-Path $profilesRoot)) { Write-Err "Profiles folder not found: $profilesRoot"; exit 1 }
if (-not (Test-Path $storagePath)) { Write-Err "storage.json not found: $storagePath"; exit 1 }

Write-Info "Reading $storagePath"
$storage = Get-Content -Raw -Path $storagePath | ConvertFrom-Json

Write-Info "Scanning $profilesRoot"
$entries = @()
Get-ChildItem -Path $profilesRoot -Directory -ErrorAction SilentlyContinue | ForEach-Object {
  $id = $_.Name
  $metaPath = Join-Path $_.FullName 'profile.json'
  if (-not (Test-Path $metaPath)) { return }
  try {
    $meta = Get-Content -Raw -Path $metaPath | ConvertFrom-Json
    $name = $meta.name
    if ($name) { $entries += [pscustomobject]@{ location = $id; name = $name } }
  } catch {}
}

if (-not $entries) { Write-Warn "No profiles with metadata found" }

# Merge or replace userDataProfiles
if ($Replace -or -not $storage.PSObject.Properties.Name.Contains('userDataProfiles')){
  $storage | Add-Member -NotePropertyName 'userDataProfiles' -NotePropertyValue @() -Force
}

$existing = @()
if ($storage.userDataProfiles) { $existing = @($storage.userDataProfiles) }

if ($Replace){
  $storage.userDataProfiles = $entries
} else {
  $map = @{}
  foreach($e in $existing){ $map[$e.location] = $e }
  foreach($e in $entries){ if (-not $map.ContainsKey($e.location)) { $existing += $e } }
  $storage.userDataProfiles = $existing
}

# Backup and write
$backup = "$storagePath.bak"
Copy-Item -Force -Path $storagePath -Destination $backup
Write-Info "Backup saved: $backup"

$json = $storage | ConvertTo-Json -Depth 100
# Write UTF-8 WITHOUT BOM (VS Code requirement)
[System.IO.File]::WriteAllText($storagePath, $json, [System.Text.UTF8Encoding]::new($false))
Write-Ok ("Updated userDataProfiles with {0} entries" -f ($storage.userDataProfiles | Measure-Object).Count)
