# 准备发布 VideoCaptionerF v0.1.0

## 步骤 1: 在 GitHub 上创建新仓库

1. 访问 https://github.com/new
2. 仓库名称: `VideoCaptionerF`
3. 描述: `Enhanced fork of VideoCaptioner with Ollama support and improved setup scripts`
4. 选择 Public 或 Private
5. **不要**初始化 README、.gitignore 或 LICENSE（我们已经有了）
6. 点击 "Create repository"

## 步骤 2: 使用自动化脚本（推荐）

### Windows 用户
```powershell
powershell -ExecutionPolicy Bypass -File release.ps1
```

### macOS/Linux 用户
```bash
chmod +x release.sh
./release.sh
```

脚本会自动：
- 更新配置文件中的 GitHub 用户名
- 初始化 Git 仓库（如果需要）
- 添加并提交所有更改

## 步骤 2.1: 手动初始化 Git 仓库（如果未使用脚本）

在项目根目录执行以下命令：

```bash
# 如果已有 Git 仓库，移除旧的远程仓库
git remote remove origin 2>/dev/null || true

# 添加所有文件
git add .

# 提交初始版本
git commit -m "Initial commit: VideoCaptionerF v0.1.0

- Added Ollama local transcription support
- Enhanced environment setup scripts
- Improved documentation
- Based on VideoCaptioner v1.4.0 by Weifeng"

# 添加远程仓库（替换 Freemanz 为你的 GitHub 用户名）
git remote add origin https://github.com/Freemanz/VideoCaptionerF.git

# 设置主分支名称
git branch -M main

# 推送代码
git push -u origin main
```

## 步骤 3: 创建版本标签

```bash
# 创建 v0.1.0 标签
git tag -a v0.1.0 -m "VideoCaptionerF v0.1.0

Features:
- Ollama local transcription support
- Enhanced environment setup scripts
- Improved documentation

Based on VideoCaptioner v1.4.0 by Weifeng"

# 推送标签到 GitHub
git push origin v0.1.0
```

## 步骤 4: 创建 GitHub Release

1. 访问 `https://github.com/Freemanz/VideoCaptionerF/releases/new`
2. 选择标签: `v0.1.0`
3. 标题: `VideoCaptionerF v0.1.0 - Initial Release`
4. 描述内容（可以复制以下内容）：

```markdown
## VideoCaptionerF v0.1.0

这是 VideoCaptionerF 的首次发布版本。

### 新增功能
- ✨ Ollama 本地语音转录支持
- 🔧 完善的环境设置脚本
- 📚 详细的文档

### 致谢
- 基于 [VideoCaptioner](https://github.com/WEIFENG2333/VideoCaptioner) v1.4.0
- 原作者: [Weifeng](https://github.com/WEIFENG2333)

### 完整更新日志
查看 [CHANGELOG_F.md](CHANGELOG_F.md) 了解详细信息。
```

5. 点击 "Publish release"

## 注意事项

⚠️ **重要**: 在推送之前，请确保：

1. **运行发布脚本** (`release.ps1` 或 `release.sh`) 自动替换 `Freemanz`
2. **手动替换** `main.py` 中的 `[Your Name]` 为你的实际姓名
3. 检查 `.gitignore` 确保敏感信息不会被提交
4. 确认所有文件都已正确修改
5. 如果已有 Git 仓库连接到原项目，记得移除旧的远程仓库

## 后续步骤

发布后，你可以：
- 更新 README.md 中的链接
- 添加更多功能
- 接受 Pull Requests
- 继续维护项目
