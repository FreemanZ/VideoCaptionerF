# VideoCaptionerF v0.1.0 发布说明

## 🎉 关于 VideoCaptionerF

**VideoCaptionerF** 是基于 [VideoCaptioner](https://github.com/WEIFENG2333/VideoCaptioner) 的增强版本，保留了原项目的所有功能，并添加了新的特性。

## ✨ 新增功能

### Ollama 本地语音转录支持
- 支持通过本地 Ollama 服务进行语音识别
- 完整的 Ollama 配置界面
- 支持多种 Whisper 模型（whisper, whisper-large, whisper-medium 等）
- 与现有转录接口无缝集成

### 改进的环境设置
- **Windows**: `setup_env.ps1` - 自动化环境配置脚本
- **macOS/Linux**: `setup_env.sh` - 自动化环境配置脚本
- **环境检查工具**: `check_env.py` - 验证环境是否正确配置
- **改进的启动脚本**: `run.bat` 和 `run.sh` - 自动检测和设置环境

### 完善的文档
- `SETUP.md` - 详细的环境设置指南
- `QUICKSTART.md` - 快速开始指南
- `CHANGELOG_F.md` - 版本更新日志

## 📋 技术改进

- 优化错误处理和用户提示
- 改进代码结构和可维护性
- 更好的跨平台支持

## 🙏 致谢

- **原项目**: [VideoCaptioner](https://github.com/WEIFENG2333/VideoCaptioner) v1.4.0
- **原作者**: [Weifeng](https://github.com/WEIFENG2333) - 感谢创建了优秀的 VideoCaptioner 项目

## 📝 许可证

本项目遵循 GPL-3.0 许可证，与原项目保持一致。

## 🔗 相关链接

- 原项目: https://github.com/WEIFENG2333/VideoCaptioner
- 本项目: https://github.com/[YourUsername]/VideoCaptionerF
