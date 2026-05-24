Set-Location $PSScriptRoot

$node = Get-Command node -ErrorAction SilentlyContinue
if (-not $node) {
    $cursorNode = "$env:LOCALAPPDATA\Programs\cursor\resources\app\resources\helpers\node.exe"
    if (Test-Path $cursorNode) { $node = @{ Source = $cursorNode } }
}

if ($node) {
    Write-Host "`n  LeadsGenox -> http://127.0.0.1:5500/`n" -ForegroundColor Green
    Start-Process "http://127.0.0.1:5500/"
    & $node.Source "$PSScriptRoot\server.js"
} else {
    Write-Host "Opening index.html directly (no Node.js)..." -ForegroundColor Yellow
    Start-Process "$PSScriptRoot\index.html"
}
