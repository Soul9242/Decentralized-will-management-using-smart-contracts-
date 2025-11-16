# WillLocker Startup Script
Write-Host "=== Starting WillLocker ===" -ForegroundColor Cyan
Write-Host ""

# Check if .env exists
if (-not (Test-Path .env)) {
    Copy-Item env.example .env
    Write-Host "Created .env file" -ForegroundColor Yellow
}

# Update registry address if needed
$envContent = Get-Content .env -Raw
if ($envContent -notmatch "VITE_REGISTRY_ADDRESS=0x5FbDB2315678afecb367f032d93F642f64180aa3") {
    (Get-Content .env) -replace 'VITE_REGISTRY_ADDRESS=0x\.\.\.', 'VITE_REGISTRY_ADDRESS=0x5FbDB2315678afecb367f032d93F642f64180aa3' | Set-Content .env
    Write-Host "Updated .env with registry address" -ForegroundColor Yellow
}

# Stop existing processes
Write-Host "Cleaning up old processes..." -ForegroundColor Yellow
Get-Process node -ErrorAction SilentlyContinue | Where-Object {$_.Path -like "*New folder*"} | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 2

# Start Hardhat
Write-Host "Starting Hardhat node..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PWD'; Write-Host 'Hardhat Node - http://localhost:8545' -ForegroundColor Cyan; npx hardhat node" -WindowStyle Minimized
Start-Sleep -Seconds 5

# Start Backend
Write-Host "Starting backend server..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PWD\backend'; Write-Host 'Backend Server - http://localhost:5000' -ForegroundColor Cyan; npm start" -WindowStyle Minimized
Start-Sleep -Seconds 3

# Start Frontend
Write-Host "Starting frontend..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PWD\frontend'; Write-Host 'Frontend - http://localhost:3000' -ForegroundColor Cyan; Write-Host 'Compiling...' -ForegroundColor Yellow; npm run dev" -WindowStyle Normal

Write-Host ""
Write-Host "=== Services Started ===" -ForegroundColor Green
Write-Host ""
Write-Host "Hardhat:  http://localhost:8545" -ForegroundColor White
Write-Host "Backend:  http://localhost:5000" -ForegroundColor White
Write-Host "Frontend: http://localhost:3000" -ForegroundColor White
Write-Host ""
Write-Host "Open http://localhost:3000 in your browser!" -ForegroundColor Magenta
Write-Host ""
Write-Host "Note: Frontend may take 10-20 seconds to compile." -ForegroundColor Yellow
Write-Host "Check the frontend window for 'Local: http://localhost:3000' message." -ForegroundColor Yellow
Write-Host ""

