param([switch]$Reload)
$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
$argsList = @('app.main:app', '--host', '127.0.0.1', '--port', '8000')
if ($Reload) { $argsList += '--reload' }
python -m uvicorn @argsList
exit $LASTEXITCODE
