$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$fail = @()
$cfgPath = Join-Path $PSScriptRoot "validate.config.json"
$cfg = @{ forbiddenPatterns = @(); maxLines = @{ "AGENTS.md" = 70; default = 80 } }
if (Test-Path $cfgPath) { $cfg = Get-Content $cfgPath -Raw | ConvertFrom-Json }
$files = Get-ChildItem $root -Recurse -File | Where-Object { $_.FullName -notmatch "\\\\(\.git|\.audit|node_modules|bin|obj)\\\\" }
$secretPatterns = @("ghp_[A-Za-z0-9]{20,}","BEGIN (RSA|OPENSSH|EC) PRIVATE KEY","password\s*=\s*[""\']","AKIA[0-9A-Z]{16}","sk-[A-Za-z0-9]{20,}")
$allPatterns = @($secretPatterns) + @($cfg.forbiddenPatterns | Where-Object { $_ })
foreach ($f in $files) {
  $text = Get-Content $f.FullName -Raw -ErrorAction SilentlyContinue
  foreach ($pat in $allPatterns) { if ($text -match $pat) { $fail += "Forbidden pattern in $($f.FullName.Substring($root.Length+1))" } }
  $lines = (Get-Content $f.FullName -ErrorAction SilentlyContinue | Measure-Object).Count
  $limit = if ($f.Name -eq "AGENTS.md" -and $f.Directory.Name -eq ".agents") { $cfg.maxLines."AGENTS.md" } else { $cfg.maxLines.default }
  if ($lines -gt $limit) { $fail += "$($f.Name) has $lines lines (limit $limit)" }
}

foreach ($f in $files) {
  if ($f.FullName -match "\\\\templates\\\\|\\\\examples\\\\") { continue }
  if (-not $cfg.checkPlaceholders) { continue }
  if ($text -match "\$[A-Z][A-Z0-9_]{2,}") { $fail += "Placeholder left in $($f.FullName.Substring($root.Length+1))" }
}

if ($fail) { $fail | ForEach-Object { Write-Error $_ -ErrorAction Continue }; exit 1 }
$tokens = [int](($files | Measure-Object Length -Sum).Sum / 4)
"OK: $($files.Count) files, about $tokens tokens"
