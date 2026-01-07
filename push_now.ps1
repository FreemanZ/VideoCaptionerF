# 快速推送脚本 - 推送到 GitHub

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Pushing VideoCaptionerF to GitHub" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 检查远程仓库
Write-Host "Checking remote repository..." -ForegroundColor Yellow
$remote = git remote get-url origin 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "[ERROR] No remote repository configured" -ForegroundColor Red
    Write-Host "Please run: git remote add origin https://github.com/FreemanZ/VideoCaptionerF.git" -ForegroundColor Yellow
    exit 1
}

Write-Host "[OK] Remote: $remote" -ForegroundColor Green
Write-Host ""

# 推送主分支
Write-Host "Pushing main branch..." -ForegroundColor Yellow
git push -u origin main
if ($LASTEXITCODE -ne 0) {
    Write-Host "[ERROR] Failed to push main branch" -ForegroundColor Red
    Write-Host "Please check:" -ForegroundColor Yellow
    Write-Host "  1. GitHub repository exists: https://github.com/FreemanZ/VideoCaptionerF" -ForegroundColor White
    Write-Host "  2. You have push permissions" -ForegroundColor White
    Write-Host "  3. Your GitHub credentials are configured" -ForegroundColor White
    exit 1
}
Write-Host "[OK] Main branch pushed" -ForegroundColor Green
Write-Host ""

# 推送标签
Write-Host "Pushing tags..." -ForegroundColor Yellow
git push origin v0.1.0
if ($LASTEXITCODE -ne 0) {
    Write-Host "[WARN] Failed to push tag, but main branch was pushed" -ForegroundColor Yellow
    Write-Host "You can push the tag manually: git push origin v0.1.0" -ForegroundColor Yellow
} else {
    Write-Host "[OK] Tag v0.1.0 pushed" -ForegroundColor Green
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Push completed!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "1. Visit: https://github.com/FreemanZ/VideoCaptionerF" -ForegroundColor White
Write-Host "2. Create Release: https://github.com/FreemanZ/VideoCaptionerF/releases/new" -ForegroundColor White
Write-Host "   - Select tag: v0.1.0" -ForegroundColor Gray
Write-Host "   - Title: VideoCaptionerF v0.1.0 - Initial Release" -ForegroundColor Gray
Write-Host "   - Description: See RELEASE_NOTES.md" -ForegroundColor Gray
Write-Host ""
