<#
.SYNOPSIS
  Installs (or removes) the Super Rules block into Codex and Antigravity global rule files, and the HOD agents/skill/rules into Claude Code (~\.claude).
.DESCRIPTION
  Codex       -> <home>\.codex\AGENTS.md
  Antigravity -> <home>\.gemini\GEMINI.md
  The block is wrapped in markers, so re-running replaces it (no duplicates) and
  -Uninstall removes only that block. Existing content is kept and backed up first.
  No hooks are installed, so nothing can block a chat.
.EXAMPLE
  .\install.ps1                      # Codex + Antigravity (Claude Code is opt-in: -Target claude or all)
  .\install.ps1 -Target codex
  .\install.ps1 -Uninstall
  .\install.ps1 -HomeDir C:\temp\fakehome   # test without touching real files
  .\install.ps1 -CodexDir D:\tools\codex -GeminiDir E:\ai\gemini   # tools kept on other drives
#>
param(
  [ValidateSet('both','codex','antigravity','claude','all')][string]$Target = 'both',
  [switch]$Uninstall,
  [string]$HomeDir = $env:USERPROFILE,
  [string]$CodexDir,    # custom Codex folder (default: <home>\.codex, or $env:CODEX_HOME)
  [string]$GeminiDir,   # custom Antigravity/Gemini folder (default: <home>\.gemini)
  [string]$ClaudeDir    # custom Claude Code folder (default: <home>\.claude, or $env:CLAUDE_CONFIG_DIR)
)

$ErrorActionPreference = 'Stop'
# Tool folders: explicit parameter > environment variable (only when -HomeDir was not given) > <home>\.tool
$useEnv = -not $PSBoundParameters.ContainsKey('HomeDir')
if (-not $CodexDir)  { $CodexDir  = if ($useEnv -and $env:CODEX_HOME)        { $env:CODEX_HOME }        else { Join-Path $HomeDir '.codex' } }
if (-not $GeminiDir) { $GeminiDir = Join-Path $HomeDir '.gemini' }
if (-not $ClaudeDir) { $ClaudeDir = if ($useEnv -and $env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $HomeDir '.claude' } }
$begin = '<!-- SUPER-RULES-KIT:BEGIN -->'
$end   = '<!-- SUPER-RULES-KIT:END -->'
$rulesPath = Join-Path $PSScriptRoot 'CORE_RULES.md'
$utf8 = New-Object System.Text.UTF8Encoding($false)

if (-not (Test-Path $rulesPath)) { throw "CORE_RULES.md not found next to install.ps1" }
$rules = [IO.File]::ReadAllText($rulesPath, $utf8).Trim()
$block = "$begin`r`n$rules`r`n$end"
$pattern = [regex]::Escape($begin) + '[\s\S]*?' + [regex]::Escape($end)

$files = @()
if ($Target -in 'all','both','codex')       { $files += (Join-Path $CodexDir 'AGENTS.md') }
if ($Target -in 'all','both','antigravity') { $files += (Join-Path $GeminiDir 'GEMINI.md') }

foreach ($f in $files) {
  $dir = Split-Path $f
  if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
  $old = if (Test-Path $f) { [IO.File]::ReadAllText($f, $utf8) } else { '' }

  $clean = [regex]::Replace($old, $pattern, '').TrimEnd()
  $new = if ($Uninstall) { $clean }
         elseif ($old -match $pattern) { [regex]::Replace($old, $pattern, { param($m) $block }) }
         else { (($clean, '', $block) -join "`r`n").TrimStart() }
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
if ($Target -in 'all','both','codex')       { $skillDirs += (Join-Path $CodexDir 'skills') }
if ($Target -in 'all','both','antigravity') { $skillDirs += (Join-Path $GeminiDir 'skills') }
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
# The helper is shared by Codex and Antigravity: remove it only when both go (all/both); never for -Target claude.
if ($Uninstall) {
  if ($Target -in 'all','both' -and (Test-Path $helper)) { Remove-Item $helper -Recurse -Force; Write-Host "[removed] $helper" }
} elseif ($Target -in 'all','both','codex','antigravity' -and (Test-Path (Join-Path $PSScriptRoot 'scripts'))) {
  New-Item -ItemType Directory -Path $helper -Force | Out-Null
  Copy-Item (Join-Path $PSScriptRoot 'scripts') $helper -Recurse -Force
  Write-Host "[scripts] $helper\scripts"
}

# --- HOD kit for Codex and Antigravity: rules block, agents, hod-plan skill (source: .\hod\<tool>) ---
$hodSrcRoot = Join-Path $PSScriptRoot 'hod'
$hodTargets = @()
if ($Target -in 'all','both','codex') {
  $hodTargets += @{ Src='codex'; Md=(Join-Path $CodexDir 'AGENTS.md'); Agents=(Join-Path $CodexDir 'agents'); Skills=(Join-Path $CodexDir 'skills') }
}
if ($Target -in 'all','both','antigravity') {
  $hodTargets += @{ Src='antigravity'; Md=(Join-Path $GeminiDir 'GEMINI.md'); Agents=(Join-Path $GeminiDir 'agents'); Skills=(Join-Path $GeminiDir 'config\skills') }
}
$hBegin = '<!-- hod:start -->'; $hEnd = '<!-- hod:end -->'
$hPattern = [regex]::Escape($hBegin) + '[\s\S]*?' + [regex]::Escape($hEnd)
foreach ($t in $hodTargets) {
  $src = Join-Path $hodSrcRoot $t.Src
  if (-not (Test-Path $src)) { continue }
  $old = if (Test-Path $t.Md) { [IO.File]::ReadAllText($t.Md, $utf8) } else { '' }
  $clean = [regex]::Replace($old, $hPattern, '').TrimEnd()
  $new = $clean
  if (-not $Uninstall) {
    $hodBlock = [IO.File]::ReadAllText((Join-Path $src 'HOD_RULES.md'), $utf8).Trim()
    $new = if ($old -match $hPattern) { [regex]::Replace($old, $hPattern, { param($m) $hodBlock }) }
           else { (($clean, '', $hodBlock) -join "`r`n").TrimStart() }
  }
  if ($new -and -not $new.EndsWith("`n")) { $new += "`r`n" }
  if ($new -ne $old) {
    New-Item -ItemType Directory -Path (Split-Path $t.Md) -Force | Out-Null
    if (Test-Path $t.Md) { $bak = "$($t.Md).bak-hod-$(Get-Date -Format 'yyyyMMdd-HHmmss')"; Copy-Item $t.Md $bak; Write-Host "[backup] $bak" }
    [IO.File]::WriteAllText($t.Md, $new, $utf8)
    Write-Host ("[{0}] {1}" -f ($(if ($Uninstall) {'hod removed'} else {'hod installed'}), $t.Md))
  } else { Write-Host "[skip] $($t.Md) (HOD block up to date)" }
  foreach ($f in Get-ChildItem (Join-Path $src 'agents') -File) {
    $to = Join-Path $t.Agents $f.Name
    if ($Uninstall) { if (Test-Path $to) { Remove-Item $to -Force; Write-Host "[removed] $to" } }
    else { New-Item -ItemType Directory -Path $t.Agents -Force | Out-Null; Copy-Item $f.FullName $to -Force; Write-Host "[hod-agent] $to" }
  }
  foreach ($d in Get-ChildItem (Join-Path $src 'skills') -Directory) {
    $to = Join-Path $t.Skills $d.Name
    if ($Uninstall) { if (Test-Path $to) { Remove-Item $to -Recurse -Force; Write-Host "[removed] $to" } }
    else { New-Item -ItemType Directory -Path $to -Force | Out-Null; Copy-Item (Join-Path $d.FullName '*') $to -Recurse -Force; Write-Host "[hod-skill] $to" }
  }
}

# --- Claude Code: HOD agents, plan-pro skill, selftest, and the HOD rules block in CLAUDE.md ---
if ($Target -in 'all','claude') {
  $cSrc = Join-Path $PSScriptRoot 'claude'
  $cHome = $ClaudeDir
  if (Test-Path $cSrc) {
    $hBegin = '<!-- hod:start -->'; $hEnd = '<!-- hod:end -->'
    $hPattern = [regex]::Escape($hBegin) + '[\s\S]*?' + [regex]::Escape($hEnd)
    $claudeMd = Join-Path $cHome 'CLAUDE.md'
    $old = if (Test-Path $claudeMd) { [IO.File]::ReadAllText($claudeMd, $utf8) } else { '' }
    $clean = [regex]::Replace($old, $hPattern, '').TrimEnd()
    $new = $clean
    if (-not $Uninstall) {
      $hodBlock = [IO.File]::ReadAllText((Join-Path $cSrc 'HOD_RULES.md'), $utf8).Trim()
      $new = (($clean, '', $hodBlock) -join "`r`n").TrimStart()
    }
    if ($new -and -not $new.EndsWith("`n")) { $new += "`r`n" }
    if ($new -ne $old) {
      if (-not (Test-Path $cHome)) { New-Item -ItemType Directory -Path $cHome -Force | Out-Null }
      if (Test-Path $claudeMd) { $bak = "$claudeMd.bak-hod-$(Get-Date -Format 'yyyyMMdd-HHmmss')"; Copy-Item $claudeMd $bak; Write-Host "[backup] $bak" }
      [IO.File]::WriteAllText($claudeMd, $new, $utf8)
      Write-Host ("[{0}] {1}" -f ($(if ($Uninstall) {'removed'} else {'installed'}), $claudeMd))
    } else { Write-Host "[skip] $claudeMd (already up to date)" }

    foreach ($f in Get-ChildItem (Join-Path $cSrc 'agents') -File) {
      $to = Join-Path $cHome "agents\$($f.Name)"
      if ($Uninstall) { if (Test-Path $to) { Remove-Item $to -Force; Write-Host "[removed] $to" } }
      else { New-Item -ItemType Directory -Path (Split-Path $to) -Force | Out-Null; Copy-Item $f.FullName $to -Force; Write-Host "[agent] $to" }
    }
    foreach ($d in Get-ChildItem (Join-Path $cSrc 'skills') -Directory) {
      $to = Join-Path $cHome "skills\$($d.Name)"
      if ($Uninstall) { if (Test-Path $to) { Remove-Item $to -Recurse -Force; Write-Host "[removed] $to" } }
      else { New-Item -ItemType Directory -Path $to -Force | Out-Null; Copy-Item (Join-Path $d.FullName '*') $to -Recurse -Force; Write-Host "[skill] $to" }
    }
    $hodTo = Join-Path $cHome 'hod'
    if ($Uninstall) { if (Test-Path $hodTo) { Remove-Item $hodTo -Recurse -Force; Write-Host "[removed] $hodTo" } }
    else { New-Item -ItemType Directory -Path $hodTo -Force | Out-Null; Copy-Item (Join-Path $cSrc 'hod\*') $hodTo -Recurse -Force; Write-Host "[hod] $hodTo" }
  }
}
Write-Host "Done. Start a NEW chat in each tool for the rules to load."
