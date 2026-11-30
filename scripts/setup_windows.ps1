# Install elan + Lean 4.33.1 (pinned), then verify all passing proof files.
$ErrorActionPreference = "Stop"
$zip = "$env:TEMP\elan-win.zip"
Invoke-WebRequest -Uri "https://github.com/leanprover/elan/releases/latest/download/elan-x86_64-pc-windows-msvc.zip" -OutFile $zip
Expand-Archive -Path $zip -DestinationPath "$env:TEMP\elan-win" -Force
& "$env:TEMP\elan-win\elan-init.exe" -y --default-toolchain leanprover/lean4:v4.33.1
$env:Path = "$env:USERPROFILE\.elan\bin;" + $env:Path
lean --version
$root = Split-Path -Parent $PSScriptRoot
foreach ($f in @("A104320_FiniteStructure.lean", "A104320_SpecialCases.lean", "Warmup_SumOdds.lean")) {
  Write-Output "== verifying $f =="
  lean (Join-Path $root $f)
  if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
Write-Output "ALL_VERIFIED"
