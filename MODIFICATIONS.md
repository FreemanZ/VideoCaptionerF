# VideoCaptionerF 修改说明

本文档列出了从 VideoCaptioner 到 VideoCaptionerF 的所有修改。

## 📝 已修改的文件

### 核心文件
- `main.py` - 更新版权信息，保留原作者信息
- `app/config.py` - 更新版本号、应用名称、仓库 URL
- `README.md` - 添加 Fork 说明，保留原项目信息

### 用户界面
- `app/view/main_window.py` - 更新关于对话框信息
- `app/view/task_creation_interface.py` - 更新版权标签
- `app/components/transcription_setting_card.py` - 添加 Ollama 设置界面支持

### 核心功能
- `app/core/asr/ollama.py` - **新增** Ollama ASR 实现
- `app/core/asr/transcribe.py` - 添加 Ollama 转录支持
- `app/core/asr/__init__.py` - 导出 OllamaASR
- `app/core/entities.py` - 添加 OLLAMA 枚举和配置
- `app/core/task_factory.py` - 添加 Ollama 配置传递
- `app/common/config.py` - 添加 Ollama 转录配置项

### 环境设置
- `setup_env.ps1` - **新增** Windows 环境设置脚本
- `setup_env.sh` - **新增** macOS/Linux 环境设置脚本
- `check_env.py` - **新增** 环境检查工具
- `run.bat` - 改进的 Windows 启动脚本
- `run.sh` - 改进的 macOS/Linux 启动脚本

### 文档
- `SETUP.md` - **新增** 详细的环境设置指南
- `QUICKSTART.md` - **新增** 快速开始指南
- `CHANGELOG_F.md` - **新增** Fork 版本更新日志
- `RELEASE_NOTES.md` - **新增** 发布说明
- `prepare_release.md` - **新增** 发布准备指南

### 发布工具
- `release.ps1` - **新增** Windows 发布脚本
- `release.sh` - **新增** macOS/Linux 发布脚本
- `.gitignore` - 更新，添加必要的忽略规则

## 🔄 版本信息

- **原项目版本**: VideoCaptioner v1.4.0
- **Fork 版本**: VideoCaptionerF v0.1.0
- **基于**: VideoCaptioner v1.4.0 by Weifeng

## ✨ 新增功能

1. **Ollama 本地语音转录支持**
   - 完整的 Ollama ASR 实现
   - 配置界面和测试功能
   - 与现有系统无缝集成

2. **改进的环境设置**
   - 自动化环境配置
   - 环境检查工具
   - 更好的错误提示

3. **完善的文档**
   - 详细的环境设置指南
   - 快速开始指南
   - 版本更新日志

## 📋 待完成事项

在发布前，请确保：

1. ✅ 所有代码修改已完成
2. ⚠️ 替换 `[YourUsername]` 为实际 GitHub 用户名（运行 release 脚本）
3. ⚠️ 替换 `[Your Name]` 为实际姓名（在 main.py 中）
4. ⚠️ 在 GitHub 上创建 VideoCaptionerF 仓库
5. ⚠️ 推送代码并创建 v0.1.0 标签
6. ⚠️ 创建 GitHub Release

## 🚀 发布流程

请按照 `prepare_release.md` 中的步骤进行发布。
