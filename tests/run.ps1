$ErrorActionPreference = "Stop"

$ROOT = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$CUFFC = if ($env:CUFFC) { $env:CUFFC } else { "cuffc.exe" }
Set-Location $ROOT

& $CUFFC --root $ROOT tests/core_tests.cuff

if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}
