# VideoCaptionerF Release Script (PowerShell)
# 用于准备和发布 v0.1.0 版本

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "VideoCaptionerF Release Preparation" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 检查是否在正确的目录
if (-not (Test-Path "main.py")) {
    Write-Host "[ERROR] Please run this script from the project root directory" -ForegroundColor Red
    exit 1
}

# 提示用户输入 GitHub 用户名
$GITHUB_USERNAME = Read-Host "Enter your GitHub username"
if ([string]::IsNullOrWhiteSpace($GITHUB_USERNAME)) {
    Write-Host "[ERROR] GitHub username is required" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "GitHub Username: $GITHUB_USERNAME" -ForegroundColor Green
Write-Host ""

# 替换配置文件中的占位符
Write-Host "Updating configuration files..." -ForegroundColor Yellow

$files = @(
    "app\config.py",
    "app\view\main_window.py",
    "prepare_release.md"
)

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = Get-Content $file -Raw -Encoding UTF8
        $content = $content -replace '\[YourUsername\]', $GITHUB_USERNAME
        Set-Content $file -Value $content -Encoding UTF8 -NoNewline
    }
}

Write-Host "[OK] Configuration files updated" -ForegroundColor Green
Write-Host ""

# 检查 Git 状态
Write-Host "Checking Git status..." -ForegroundColor Yellow
try {
    git status | Out-Null
} catch {
    Write-Host "Initializing Git repository..." -ForegroundColor Yellow
    git init
}

# 添加所有文件
Write-Host "Adding files to Git..." -ForegroundColor Yellow
git add .

# 检查是否有更改
$status = git status --porcelain
if ($status) {
    # 提交更改
    Write-Host "Committing changes..." -ForegroundColor Yellow
    git commit -m "Initial commit: VideoCaptionerF v0.1.0

- Added Ollama local transcription support
- Enhanced environment setup scripts
- Improved documentation
- Based on VideoCaptioner v1.4.0 by Weifeng"
    Write-Host "[OK] Changes committed" -ForegroundColor Green
} else {
    Write-Host "[WARN] No changes to commit" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Next Steps:" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Create a new repository on GitHub:" -ForegroundColor Yellow
Write-Host "   https://github.com/new" -ForegroundColor White
Write-Host "   Repository name: VideoCaptionerF" -ForegroundColor White
Write-Host ""
Write-Host "2. Add the remote and push:" -ForegroundColor Yellow
Write-Host "   git remote remove origin" -ForegroundColor White
Write-Host "   git remote add origin https://github.com/$GITHUB_USERNAME/VideoCaptionerF.git" -ForegroundColor White
Write-Host "   git branch -M main" -ForegroundColor White
Write-Host "   git push -u origin main" -ForegroundColor White
Write-Host ""
Write-Host "3. Create version tag:" -ForegroundColor Yellow
Write-Host "   git tag -a v0.1.0 -m 'VideoCaptionerF v0.1.0'" -ForegroundColor White
Write-Host "   git push origin v0.1.0" -ForegroundColor White
Write-Host ""
Write-Host "4. Create GitHub Release:" -ForegroundColor Yellow
Write-Host "   Visit: https://github.com/$GITHUB_USERNAME/VideoCaptionerF/releases/new" -ForegroundColor White
Write-Host ""
