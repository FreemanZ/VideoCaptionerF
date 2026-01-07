# VideoCaptioner 环境设置指南

本文档说明如何为 VideoCaptioner 项目设置运行环境。

## 快速开始

### Windows 用户

#### 方式一：使用自动设置脚本（推荐）

1. **运行环境设置脚本**（首次使用）：
   ```powershell
   powershell -ExecutionPolicy Bypass -File setup_env.ps1
   ```
   
   如果遇到执行策略错误，请先运行：
   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   ```

2. **启动应用**：
   ```cmd
   run.bat
   ```

#### 方式二：手动设置

1. **检查 Python 环境**
   - 需要 Python 3.8 或更高版本
   - 下载地址：https://www.python.org/downloads/
   - 安装时勾选 "Add Python to PATH"

2. **创建虚拟环境**
   ```cmd
   python -m venv venv
   ```

3. **激活虚拟环境**
   ```cmd
   venv\Scripts\activate
   ```

4. **安装依赖**
   ```cmd
   pip install --upgrade pip setuptools wheel
   pip install -r requirements.txt
   ```

5. **运行应用**
   ```cmd
   python main.py
   ```

### macOS / Linux 用户

#### 方式一：使用自动设置脚本（推荐）

1. **运行环境设置脚本**（首次使用）：
   ```bash
   chmod +x setup_env.sh
   ./setup_env.sh
   ```

2. **启动应用**：
   ```bash
   chmod +x run.sh
   ./run.sh
   ```

#### 方式二：手动设置

1. **安装系统依赖**（macOS）
   ```bash
   brew install python3 ffmpeg aria2
   ```

2. **安装系统依赖**（Linux）
   ```bash
   sudo apt update
   sudo apt install python3 python3-pip python3-venv ffmpeg aria2
   ```

3. **创建虚拟环境**
   ```bash
   python3 -m venv venv
   ```

4. **激活虚拟环境**
   ```bash
   source venv/bin/activate
   ```

5. **安装依赖**
   ```bash
   pip install --upgrade pip setuptools wheel
   pip install -r requirements.txt
   ```

6. **运行应用**
   ```bash
   python main.py
   ```

## 系统要求

### 必需组件

- **Python 3.8+**
  - Windows: https://www.python.org/downloads/
  - macOS: `brew install python3`
  - Linux: `sudo apt install python3`

### 可选但推荐的组件

- **FFmpeg**（用于视频处理）
  - Windows: https://ffmpeg.org/download.html 或 `choco install ffmpeg`
  - macOS: `brew install ffmpeg`
  - Linux: `sudo apt install ffmpeg`

- **Aria2**（用于视频下载加速）
  - Windows: https://github.com/aria2/aria2/releases 或 `choco install aria2`
  - macOS: `brew install aria2`
  - Linux: `sudo apt install aria2`

## 依赖说明

项目主要依赖包括：

- **PyQt5**: GUI 框架
- **openai**: OpenAI API 客户端（用于 Whisper API 和 LLM）
- **yt_dlp**: 视频下载工具
- **pydub**: 音频处理库
- **diskcache**: 缓存系统
- **其他**: 详见 `requirements.txt`

## 常见问题

### Windows

**Q: 运行 setup_env.ps1 时提示"无法加载文件，因为在此系统上禁止运行脚本"**

A: 这是 PowerShell 执行策略限制，运行以下命令：
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

**Q: 找不到 Python**

A: 
1. 确认已安装 Python 3.8+
2. 检查是否添加到 PATH 环境变量
3. 尝试使用完整路径：`C:\Python3x\python.exe`

**Q: pip 安装依赖失败**

A:
1. 检查网络连接
2. 尝试使用国内镜像源：
   ```cmd
   pip install -r requirements.txt -i https://pypi.tuna.tsinghua.edu.cn/simple
   ```

### macOS / Linux

**Q: 找不到 python3 命令**

A: 某些系统可能使用 `python` 而不是 `python3`，脚本会自动检测。

**Q: 权限错误**

A: 确保脚本有执行权限：
```bash
chmod +x setup_env.sh run.sh
```

**Q: 虚拟环境激活失败**

A: 确保使用正确的激活命令：
- macOS/Linux: `source venv/bin/activate`
- Windows: `venv\Scripts\activate`

## 验证安装

运行以下命令验证环境是否正确设置：

```bash
# 激活虚拟环境后
python -c "import PyQt5; print('PyQt5:', PyQt5.__version__)"
python -c "import openai; print('OpenAI:', openai.__version__)"
python -c "import yt_dlp; print('yt-dlp:', yt_dlp.version.__version__)"
```

如果所有命令都能正常输出版本号，说明环境设置成功。

## 下一步

环境设置完成后，请参考 [README.md](README.md) 了解如何使用 VideoCaptioner。
