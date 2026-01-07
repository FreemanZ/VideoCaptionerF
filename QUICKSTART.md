# VideoCaptioner 快速开始指南

## 🚀 一键设置环境（推荐）

### Windows

```powershell
# 1. 运行环境设置脚本
powershell -ExecutionPolicy Bypass -File setup_env.ps1

# 2. 启动应用
run.bat
```

### macOS / Linux

```bash
# 1. 运行环境设置脚本
chmod +x setup_env.sh
./setup_env.sh

# 2. 启动应用
chmod +x run.sh
./run.sh
```

## 📋 环境检查

运行环境检查脚本，查看当前环境状态：

```bash
python check_env.py
```

## 🔧 手动设置（如果自动脚本失败）

### 1. 安装 Python 3.8+

- **Windows**: https://www.python.org/downloads/
- **macOS**: `brew install python3`
- **Linux**: `sudo apt install python3 python3-pip python3-venv`

### 2. 创建虚拟环境

```bash
# Windows
python -m venv venv

# macOS/Linux
python3 -m venv venv
```

### 3. 激活虚拟环境

```bash
# Windows
venv\Scripts\activate

# macOS/Linux
source venv/bin/activate
```

### 4. 安装依赖

```bash
pip install --upgrade pip setuptools wheel
pip install -r requirements.txt
```

### 5. 运行应用

```bash
python main.py
```

## 📦 可选系统工具

### FFmpeg（推荐）

用于视频处理功能。

- **Windows**: 
  - 下载: https://ffmpeg.org/download.html
  - 或使用 Chocolatey: `choco install ffmpeg`
- **macOS**: `brew install ffmpeg`
- **Linux**: `sudo apt install ffmpeg`

### Aria2（可选）

用于视频下载加速。

- **Windows**: 
  - 下载: https://github.com/aria2/aria2/releases
  - 或使用 Chocolatey: `choco install aria2`
- **macOS**: `brew install aria2`
- **Linux**: `sudo apt install aria2`

## ✅ 验证安装

运行环境检查脚本：

```bash
python check_env.py
```

如果所有必需组件显示 `[OK]`，说明环境设置成功！

## 🎯 下一步

1. 配置 LLM API（用于字幕断句、校正）
   - 可以使用项目的中转站: https://api.videocaptioner.cn
   - 或配置自己的 OpenAI/DeepSeek 等 API

2. 配置转录模型
   - 默认使用 B 接口（中文、英文）
   - 其他语言建议使用本地 Whisper 模型

3. 开始使用
   - 拖拽视频文件到软件窗口
   - 或使用 URL 下载功能

## ❓ 遇到问题？

查看 [SETUP.md](SETUP.md) 获取详细的环境设置说明和常见问题解答。
