# HOD selftest: checks files, formats and size budgets. Run: powershell -File selftest.ps1
$ErrorActionPreference = 'Stop'
$root = if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $env:USERPROFILE '.claude' }
$fail = 0
function Check($ok, $msg) { if ($ok) { "PASS  $msg" } else { "FAIL  $msg"; $script:fail++ } }

foreach ($n in 'hod-analyst','hod-architect','hod-verifier') {
    $p = Join-Path $root "agents\$n.md"
    if (-not (Test-Path $p)) { Check $false "$n exists"; continue }
    $t = Get-Content $p -Raw
    Check ($t -match "(?m)^name: $n\s*$") "$n frontmatter name matches filename"
    Check ($t -match '(?m)^description: .{20,}') "$n has description"
    Check ($t -match '(?m)^tools: ') "$n limits tools"
    Check ($t -notmatch '(?m)^tools:.*\b(Edit|Write|Bash)\b') "$n is read-only (no Edit/Write/Bash)"
    Check ((Get-Item $p).Length -le 2500) "$n size $((Get-Item $p).Length) B <= 2500"
}

$s = Join-Path $root 'skills\plan-pro\SKILL.md'
Check (Test-Path $s) 'plan-pro skill exists'
if (Test-Path $s) {
    $t = Get-Content $s -Raw
    Check ($t -match '(?m)^name: plan-pro\s*$') 'plan-pro name ok'
    Check ($t -match 'hod-analyst' -and $t -match 'hod-architect' -and $t -match 'hod-verifier') 'plan-pro references all 3 agents'
    Check ((Get-Item $s).Length -le 4000) "plan-pro size $((Get-Item $s).Length) B <= 4000"
}

$c = Join-Path $root 'CLAUDE.md'
$t = Get-Content $c -Raw
$m = [regex]::Match($t, '(?s)<!-- hod:start -->(.*?)<!-- hod:end -->')
Check $m.Success 'CLAUDE.md has hod block markers'
if ($m.Success) {
    $b = [Text.Encoding]::UTF8.GetByteCount($m.Value)
    Check ($b -le 2200) "HOD always-on block $b B <= 2200 (~$([int]($b/4)) tokens)"
}

$sp = Join-Path $root 'settings.json'
$set = if (Test-Path $sp) { Get-Content $sp -Raw } else { '' }
Check ($set -notmatch 'hod') 'no HOD dependency on hooks (update-safe)'

if ($fail -eq 0) { 'ALL PASS' } else { "$fail FAILED"; exit 1 }
