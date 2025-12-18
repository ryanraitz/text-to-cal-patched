# =====================================================
# test-to-cal-patched one-command launcher (Windows)
# File: generate_progress_report.ps1
# =====================================================

$ErrorActionPreference = "Stop"

# Always run from the folder that contains this script
$ROOT = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $ROOT

Write-Host "Project root: $ROOT" -ForegroundColor Cyan

# 1) Ensure virtual environment exists
if (-Not (Test-Path ".\.venv")) {
    Write-Host "Creating virtual environment..." -ForegroundColor Yellow
    py -m venv .venv
}

# 2) Allow local scripts (safe for local dev)
try {
    Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force | Out-Null
} catch {}

# 3) Activate venv
Write-Host "Activating virtual environment..." -ForegroundColor Green
. ".\.venv\Scripts\Activate.ps1"

# 4) Upgrade pip
python -m pip install --upgrade pip

# 5) Install dependencies
if (Test-Path ".\requirements.txt") {
    Write-Host "Installing dependencies from requirements.txt..." -ForegroundColor Green
    python -m pip install -r requirements.txt
} else {
    Write-Host "requirements.txt not found; installing minimal deps..." -ForegroundColor Yellow
    python -m pip install PyQt5 playwright
}

# 6) Ensure Playwright browsers are installed
python -m playwright install

# 7) Run app
Write-Host "Generating progress report (patched project)..." -ForegroundColor Cyan
python .\dietCalculator.py
