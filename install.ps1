<#
.SYNOPSIS
  Installs (or removes) the Super Rules block into Codex and Antigravity global rule files.
.DESCRIPTION
  Codex       -> <home>\.codex\AGENTS.md
  Antigravity -> <home>\.gemini\GEMINI.md
  The block is wrapped in markers, so re-running replaces it (no duplicates) and
  -Uninstall removes only that block. Existing content is kept and backed up first.
  No hooks are installed, so nothing can block a chat.
.EXAMPLE
  .\install.ps1                      # both tools
  .\install.ps1 -Target codex
  .\install.ps1 -Uninstall
  .\install.ps1 -HomeDir C:\temp\fakehome   # test without touching real files
#>
param(
  [ValidateSet('both','codex','antigravity')][string]$Target = 'both',
  [switch]$Uninstall,
  [string]$HomeDir = $env:USERPROFILE
)

$ErrorActionPreference = 'Stop'
$begin = '<!-- SUPER-RULES-KIT:BEGIN -->'
$end   = '<!-- SUPER-RULES-KIT:END -->'
$rulesPath = Join-Path $PSScriptRoot 'CORE_RULES.md'
$utf8 = New-Object System.Text.UTF8Encoding($false)

if (-not (Test-Path $rulesPath)) { throw "CORE_RULES.md not found next to install.ps1" }
$rules = [IO.File]::ReadAllText($rulesPath, $utf8).Trim()
$block = "$begin`r`n$rules`r`n$end"
$pattern = [regex]::Escape($begin) + '[\s\S]*?' + [regex]::Escape($end)

$files = @()
if ($Target -in 'both','codex')       { $files += (Join-Path $HomeDir '.codex\AGENTS.md') }
if ($Target -in 'both','antigravity') { $files += (Join-Path $HomeDir '.gemini\GEMINI.md') }

foreach ($f in $files) {
  $dir = Split-Path $f
  if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
  $old = if (Test-Path $f) { [IO.File]::ReadAllText($f, $utf8) } else { '' }

  $clean = [regex]::Replace($old, $pattern, '').TrimEnd()
  $new = if ($Uninstall) { $clean } else { (($clean, '', $block) -join "`r`n").TrimStart() }
  if ($new -and -not $new.EndsWith("`n")) { $new += "`r`n" }

  if ($new -eq $old) { Write-Host "[skip] $f (already up to date)"; continue }

  if (Test-Path $f) {
    $bak = "$f.bak-superrules-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
    Copy-Item $f $bak
    Write-Host "[backup] $bak"
  }
  [IO.File]::WriteAllText($f, $new, $utf8)
  Write-Host ("[{0}] {1}" -f ($(if ($Uninstall) {'removed'} else {'installed'}), $f))
}
# --- skills (loaded on demand, so they cost no tokens until used) and helper scripts ---
$skillSrc = Join-Path $PSScriptRoot 'skills'
$skillDirs = @()
if ($Target -in 'both','codex')       { $skillDirs += (Join-Path $HomeDir '.codex\skills') }
if ($Target -in 'both','antigravity') { $skillDirs += (Join-Path $HomeDir '.gemini\skills') }
$names = if (Test-Path $skillSrc) { Get-ChildItem $skillSrc -Directory | Select-Object -ExpandProperty Name } else { @() }
foreach ($sd in $skillDirs) {
  $legacy = Join-Path $sd 'sr-claude-handoff'
  if (Test-Path $legacy) { Remove-Item $legacy -Recurse -Force; Write-Host "[migrated] removed old $legacy" }
  foreach ($n in $names) {
    $to = Join-Path $sd $n
    if ($Uninstall) {
      if (Test-Path $to) { Remove-Item $to -Recurse -Force; Write-Host "[removed] $to" }
    } else {
      New-Item -ItemType Directory -Path $to -Force | Out-Null
      Copy-Item (Join-Path $skillSrc "$n\*") $to -Recurse -Force
      Write-Host "[skill] $to"
    }
  }
}
$helper = Join-Path $HomeDir '.super-rules-kit'
if ($Uninstall) {
  if (Test-Path $helper) { Remove-Item $helper -Recurse -Force; Write-Host "[removed] $helper" }
} elseif (Test-Path (Join-Path $PSScriptRoot 'scripts')) {
  New-Item -ItemType Directory -Path $helper -Force | Out-Null
  Copy-Item (Join-Path $PSScriptRoot 'scripts') $helper -Recurse -Force
  Write-Host "[scripts] $helper\scripts"
}
Write-Host "Done. Start a NEW chat in each tool for the rules to load."
