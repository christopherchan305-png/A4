# Run E2E Tests Script
# This script helps run the E2E tests with proper setup

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Library Management E2E Test Runner" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Python is installed
try {
    $pythonVersion = python --version 2>&1
    Write-Host "✓ Python found: $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Python not found. Please install Python 3.11+" -ForegroundColor Red
    exit 1
}

# Check if dependencies are installed
Write-Host ""
Write-Host "Checking dependencies..." -ForegroundColor Yellow

$pipList = pip list 2>&1 | Out-String

if ($pipList -match "playwright") {
    Write-Host "✓ Playwright is installed" -ForegroundColor Green
} else {
    Write-Host "✗ Playwright not found. Installing dependencies..." -ForegroundColor Yellow
    pip install -r requirements.txt
    Write-Host "✓ Dependencies installed" -ForegroundColor Green
}

# Check if Playwright browsers are installed
Write-Host ""
Write-Host "Checking Playwright browsers..." -ForegroundColor Yellow
$playwrightCheck = playwright install --dry-run chromium 2>&1 | Out-String

if ($playwrightCheck -match "is already installed") {
    Write-Host "✓ Playwright browsers are installed" -ForegroundColor Green
} else {
    Write-Host "Installing Playwright browsers..." -ForegroundColor Yellow
    playwright install chromium
    Write-Host "✓ Browsers installed" -ForegroundColor Green
}

# Run the E2E tests
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Running E2E Tests..." -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

pytest tests/test_e2e.py -v

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Test Execution Complete" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
