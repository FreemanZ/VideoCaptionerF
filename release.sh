#!/bin/bash
# VideoCaptionerF Release Script
# 用于准备和发布 v0.1.0 版本

set -e

echo "========================================"
echo "VideoCaptionerF Release Preparation"
echo "========================================"
echo ""

# 检查是否在正确的目录
if [ ! -f "main.py" ]; then
    echo "Error: Please run this script from the project root directory"
    exit 1
fi

# 提示用户输入 GitHub 用户名
read -p "Enter your GitHub username: " GITHUB_USERNAME
if [ -z "$GITHUB_USERNAME" ]; then
    echo "Error: GitHub username is required"
    exit 1
fi

echo ""
echo "GitHub Username: $GITHUB_USERNAME"
echo ""

# 替换配置文件中的占位符
echo "Updating configuration files..."
sed -i.bak "s/\[YourUsername\]/$GITHUB_USERNAME/g" app/config.py
sed -i.bak "s/\[YourUsername\]/$GITHUB_USERNAME/g" app/view/main_window.py
sed -i.bak "s/\[YourUsername\]/$GITHUB_USERNAME/g" prepare_release.md

# 清理备份文件
rm -f app/config.py.bak app/view/main_window.py.bak prepare_release.md.bak

echo "[OK] Configuration files updated"
echo ""

# 检查 Git 状态
echo "Checking Git status..."
if ! git status &> /dev/null; then
    echo "Initializing Git repository..."
    git init
fi

# 添加所有文件
echo "Adding files to Git..."
git add .

# 检查是否有更改
if git diff --staged --quiet; then
    echo "[WARN] No changes to commit"
else
    # 提交更改
    echo "Committing changes..."
    git commit -m "Initial commit: VideoCaptionerF v0.1.0

- Added Ollama local transcription support
- Enhanced environment setup scripts
- Improved documentation
- Based on VideoCaptioner v1.4.0 by Weifeng"
    echo "[OK] Changes committed"
fi

echo ""
echo "========================================"
echo "Next Steps:"
echo "========================================"
echo ""
echo "1. Create a new repository on GitHub:"
echo "   https://github.com/new"
echo "   Repository name: VideoCaptionerF"
echo ""
echo "2. Add the remote and push:"
echo "   git remote remove origin 2>/dev/null || true"
echo "   git remote add origin https://github.com/$GITHUB_USERNAME/VideoCaptionerF.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "3. Create version tag:"
echo "   git tag -a v0.1.0 -m 'VideoCaptionerF v0.1.0'"
echo "   git push origin v0.1.0"
echo ""
echo "4. Create GitHub Release:"
echo "   Visit: https://github.com/$GITHUB_USERNAME/VideoCaptionerF/releases/new"
echo ""
