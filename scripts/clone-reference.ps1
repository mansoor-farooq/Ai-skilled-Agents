<#
.SYNOPSIS
  Clone a public repo into a standalone reference folder (no .git), record commit + license.
.EXAMPLE
  .\clone-reference.ps1 -Url https://github.com/owner/repo
  .\clone-reference.ps1 -Url https://github.com/owner/repo -Name my-ref -Root $env:USERPROFILE\References
#>
param(
  [Parameter(Mandatory)][string]$Url,
  [string]$Name,
  [string]$Root = (Join-Path $env:USERPROFILE 'References')
)
$ErrorActionPreference = 'Stop'
if ($Url -notmatch '^https://[^\s]+$') { throw "Url must be an https:// repository URL" }
if (-not (Get-Command git -ErrorAction SilentlyContinue)) { throw "git is not installed" }
if (-not $Name) { $Name = ($Url.TrimEnd('/') -replace '\.git$','') -split '/' | Select-Object -Last 1 }
if ($Name -notmatch '^[\w.\-]+$') { throw "Invalid -Name '$Name'" }

New-Item -ItemType Directory -Path $Root -Force | Out-Null
$dest = Join-Path $Root $Name
if (Test-Path $dest) { throw "Already exists: $dest (choose another -Name or delete it)" }

git clone --depth 1 --quiet -- $Url $dest
if ($LASTEXITCODE -ne 0) { throw "git clone failed" }
$sha = (git -C $dest rev-parse HEAD).Trim()
Remove-Item (Join-Path $dest '.git') -Recurse -Force

$licFile = Get-ChildItem $dest -File -ErrorAction SilentlyContinue |
  Where-Object { $_.Name -match '^(LICEN[CS]E|COPYING|UNLICENSE)' } | Select-Object -First 1
$licenseKind = 'NO LICENSE FILE (all rights reserved: inspiration only)'
if ($licFile) {
  $t = Get-Content $licFile.FullName -Raw
  $licenseKind = switch -Regex ($t) {
    'GNU AFFERO'                         { 'AGPL (copyleft: do not paste into closed product)'; break }
    'GNU LESSER GENERAL'                 { 'LGPL (copyleft: check linking rules)'; break }
    'GNU GENERAL PUBLIC'                 { 'GPL (copyleft: do not paste into closed product)'; break }
    'Apache License'                     { 'Apache-2.0 (permissive: keep license + NOTICE)'; break }
    'Permission is hereby granted, free of charge' { 'MIT (permissive: keep notice)'; break }
    'Redistribution and use in source'   { 'BSD (permissive: keep notice)'; break }
    'ISC License|Permission to use, copy, modify, and/or distribute' { 'ISC (permissive: keep notice)'; break }
    'This is free and unencumbered'      { 'Unlicense (public domain)'; break }
    default                              { 'UNRECOGNIZED: read the file manually' }
  }
}

$when = Get-Date -Format 'yyyy-MM-dd HH:mm'
$meta = "# Reference: $Name`r`n- Source: $Url`r`n- Commit: $sha`r`n- Cloned: $when`r`n- License: $licenseKind$(if($licFile){" ($($licFile.Name))"})`r`n"
[IO.File]::WriteAllText((Join-Path $dest 'REFERENCE.md'), $meta, (New-Object Text.UTF8Encoding($false)))
Add-Content -Path (Join-Path $Root 'INDEX.md') -Value "- $Name | $Url | $($sha.Substring(0,10)) | $licenseKind | $when"

Write-Host "Cloned to : $dest"
Write-Host "Commit    : $sha"
Write-Host "License   : $licenseKind"
Write-Host "Next      : read the license, then copy pieces one by one into your project."
