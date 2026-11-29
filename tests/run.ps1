$ErrorActionPreference = "Stop"

$ROOT = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$LocalCUFFC = Join-Path $ROOT "cuffc.exe"
$CUFFC = if ($env:CUFFC) {
    $env:CUFFC
} elseif (Test-Path -LiteralPath $LocalCUFFC -PathType Leaf) {
    $LocalCUFFC
} else {
    "cuffc.exe"
}
Set-Location $ROOT

& $CUFFC --root $ROOT tests/core_tests.cuff

if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}
