# VideoCaptionerF 更新日志

## v0.1.0 (2025-01-XX)

### 新增功能
- ✨ 添加 Ollama 本地语音转录支持
  - 支持通过本地 Ollama 服务进行语音识别
  - 完整的 Ollama 配置界面
  - 支持多种 Whisper 模型（whisper, whisper-large 等）

### 改进
- 🔧 完善环境设置脚本
  - 新增 `setup_env.ps1` (Windows PowerShell)
  - 新增 `setup_env.sh` (macOS/Linux)
  - 新增 `check_env.py` 环境检查工具
  - 改进 `run.bat` 和 `run.sh` 启动脚本

- 📚 新增文档
  - `SETUP.md` - 详细的环境设置指南
  - `QUICKSTART.md` - 快速开始指南

### 技术改进
- 优化错误处理和用户提示
- 改进代码结构和可维护性

### 致谢
- 基于 [VideoCaptioner](https://github.com/WEIFENG2333/VideoCaptioner) v1.4.0
- 原作者: [Weifeng](https://github.com/WEIFENG2333)
