# Starts the FastAPI backend (port 8000) and the Next.js frontend (port 3000) in two windows.
# Usage (from the project root, PowerShell):  .\dev.ps1
$root = $PSScriptRoot
$venv = Join-Path $root "backend\.venv"

if (-not (Test-Path $venv)) {
    Write-Host "Creating virtual environment and installing backend dependencies..."
    python -m venv $venv
    & "$venv\Scripts\python.exe" -m pip install -r (Join-Path $root "backend\requirements.txt")
}
if (-not (Test-Path (Join-Path $root "backend\.env"))) { Copy-Item (Join-Path $root "backend\.env.example") (Join-Path $root "backend\.env") }
if (-not (Test-Path (Join-Path $root ".env.local"))) { Copy-Item (Join-Path $root ".env.local.example") (Join-Path $root ".env.local") }
if (-not (Test-Path (Join-Path $root "node_modules"))) { Push-Location $root; pnpm install; Pop-Location }

Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$root\backend'; & '$venv\Scripts\python.exe' -m uvicorn app.main:app --reload --port 8000"
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$root'; pnpm dev"

Write-Host "Frontend:  http://localhost:3000"
Write-Host "Backend:   http://localhost:8000   (API docs: http://localhost:8000/docs)"
