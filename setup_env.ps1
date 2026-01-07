# VideoCaptioner Environment Setup Script (PowerShell)
# For Windows systems

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "VideoCaptioner Environment Setup" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check Python installation
Write-Host "[1/6] Checking Python environment..." -ForegroundColor Yellow
try {
    $pythonVersion = python --version 2>&1
    Write-Host "[OK] Found Python: $pythonVersion" -ForegroundColor Green
    
    # Check Python version
    $versionMatch = $pythonVersion -match "Python (\d+)\.(\d+)"
    if ($versionMatch) {
        $major = [int]$matches[1]
        $minor = [int]$matches[2]
        if ($major -lt 3 -or ($major -eq 3 -and $minor -lt 8)) {
            Write-Host "[ERROR] Python version too low, need Python 3.8 or higher" -ForegroundColor Red
            Write-Host "  Please download from: https://www.python.org/downloads/" -ForegroundColor Red
            exit 1
        }
    }
} catch {
    Write-Host "[ERROR] Python not found" -ForegroundColor Red
    Write-Host "  Please download and install Python 3.8+ from: https://www.python.org/downloads/" -ForegroundColor Red
    exit 1
}

# Check pip
Write-Host "[2/6] Checking pip..." -ForegroundColor Yellow
try {
    $pipVersion = python -m pip --version 2>&1
    Write-Host "[OK] $pipVersion" -ForegroundColor Green
} catch {
    Write-Host "[WARN] pip not installed, installing..." -ForegroundColor Yellow
    python -m ensurepip --upgrade
}

# Create virtual environment
Write-Host "[3/6] Setting up virtual environment..." -ForegroundColor Yellow
if (Test-Path "venv") {
    Write-Host "[OK] Virtual environment already exists" -ForegroundColor Green
} else {
    Write-Host "  Creating virtual environment..." -ForegroundColor Yellow
    python -m venv venv
    if ($LASTEXITCODE -eq 0) {
        Write-Host "[OK] Virtual environment created successfully" -ForegroundColor Green
    } else {
        Write-Host "[ERROR] Failed to create virtual environment" -ForegroundColor Red
        exit 1
    }
}

# Activate virtual environment and upgrade pip
Write-Host "[4/6] Activating virtual environment and upgrading tools..." -ForegroundColor Yellow
& "venv\Scripts\Activate.ps1"
if ($LASTEXITCODE -ne 0) {
    Write-Host "[ERROR] Failed to activate virtual environment" -ForegroundColor Red
    Write-Host "  If you encounter execution policy error, run: Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser" -ForegroundColor Yellow
    exit 1
}
Write-Host "[OK] Virtual environment activated" -ForegroundColor Green

# Upgrade pip, setuptools, wheel
python -m pip install --upgrade pip setuptools wheel --quiet
Write-Host "[OK] pip upgraded" -ForegroundColor Green

# Install dependencies
Write-Host "[5/6] Installing Python dependencies..." -ForegroundColor Yellow
Write-Host "  This may take a few minutes, please wait..." -ForegroundColor Gray
python -m pip install -r requirements.txt
if ($LASTEXITCODE -eq 0) {
    Write-Host "[OK] Dependencies installed successfully" -ForegroundColor Green
} else {
    Write-Host "[ERROR] Failed to install dependencies" -ForegroundColor Red
    Write-Host "  Please check network connection or manually run: pip install -r requirements.txt" -ForegroundColor Yellow
    exit 1
}

# Check system tools
Write-Host "[6/6] Checking system tools..." -ForegroundColor Yellow

# Check ffmpeg
$ffmpegFound = $false
try {
    $ffmpegVersion = ffmpeg -version 2>&1 | Select-Object -First 1
    if ($ffmpegVersion -match "ffmpeg") {
        Write-Host "[OK] FFmpeg is installed" -ForegroundColor Green
        $ffmpegFound = $true
    }
} catch {
    # FFmpeg not found
}

if (-not $ffmpegFound) {
    Write-Host "[WARN] FFmpeg not found (optional but recommended)" -ForegroundColor Yellow
    Write-Host "  For video processing, download from: https://ffmpeg.org/download.html" -ForegroundColor Gray
    Write-Host "  Or use Chocolatey: choco install ffmpeg" -ForegroundColor Gray
}

# Check aria2
$aria2Found = $false
try {
    $aria2Version = aria2c --version 2>&1 | Select-Object -First 1
    if ($aria2Version -match "aria2") {
        Write-Host "[OK] Aria2 is installed" -ForegroundColor Green
        $aria2Found = $true
    }
} catch {
    # Aria2 not found
}

if (-not $aria2Found) {
    Write-Host "[WARN] Aria2 not found (optional)" -ForegroundColor Yellow
    Write-Host "  For video download acceleration, download from: https://github.com/aria2/aria2/releases" -ForegroundColor Gray
    Write-Host "  Or use Chocolatey: choco install aria2" -ForegroundColor Gray
}

# Create necessary directories
Write-Host ""
Write-Host "Creating necessary directories..." -ForegroundColor Yellow
$directories = @("work-dir", "AppData\cache", "AppData\models", "AppData\logs")
foreach ($dir in $directories) {
    if (-not (Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
        Write-Host "[OK] Created directory: $dir" -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Environment setup completed!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "To run the application:" -ForegroundColor Yellow
Write-Host "  .\run.bat" -ForegroundColor White
Write-Host "  or" -ForegroundColor Gray
Write-Host "  venv\Scripts\activate" -ForegroundColor White
Write-Host "  python main.py" -ForegroundColor White
Write-Host ""
