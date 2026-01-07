#!/bin/bash
# VideoCaptioner 环境设置脚本
# 用于 macOS/Linux 系统

set -e  # 遇到错误立即退出

echo "========================================"
echo "VideoCaptioner 环境设置"
echo "========================================"
echo ""

# 检查 Python 安装
echo "[1/6] 检查 Python 环境..."
if ! command -v python3 &> /dev/null && ! command -v python &> /dev/null; then
    echo "✗ 未找到 Python"
    echo "  macOS: brew install python3"
    echo "  Linux: sudo apt install python3 python3-pip python3-venv"
    exit 1
fi

# 确定 Python 命令
if command -v python3 &> /dev/null; then
    PYTHON_CMD="python3"
    PIP_CMD="pip3"
else
    PYTHON_CMD="python"
    PIP_CMD="pip"
fi

PYTHON_VERSION=$($PYTHON_CMD --version 2>&1)
echo "✓ 找到 $PYTHON_VERSION"

# 检查 Python 版本
PYTHON_VER=$($PYTHON_CMD -c 'import sys; print(".".join(map(str, sys.version_info[:2])))')
PYTHON_MAJOR=$(echo $PYTHON_VER | cut -d. -f1)
PYTHON_MINOR=$(echo $PYTHON_VER | cut -d. -f2)

if [ "$PYTHON_MAJOR" -lt 3 ] || ([ "$PYTHON_MAJOR" -eq 3 ] && [ "$PYTHON_MINOR" -lt 8 ]); then
    echo "✗ Python 版本过低，需要 Python 3.8 或更高版本"
    exit 1
fi

# 检查 pip
echo "[2/6] 检查 pip..."
if ! $PYTHON_CMD -m pip --version &> /dev/null; then
    echo "  正在安装 pip..."
    $PYTHON_CMD -m ensurepip --upgrade
fi
echo "✓ pip 已就绪"

# 创建虚拟环境
echo "[3/6] 设置虚拟环境..."
if [ ! -d "venv" ]; then
    echo "  正在创建虚拟环境..."
    $PYTHON_CMD -m venv venv
    echo "✓ 虚拟环境创建成功"
else
    echo "✓ 虚拟环境已存在"
fi

# 激活虚拟环境并升级 pip
echo "[4/6] 激活虚拟环境并升级工具..."
source venv/bin/activate
$PYTHON_CMD -m pip install --upgrade pip setuptools wheel --quiet
echo "✓ pip 已升级"

# 安装依赖
echo "[5/6] 安装 Python 依赖..."
echo "  这可能需要几分钟时间，请耐心等待..."
$PIP_CMD install -r requirements.txt
if [ $? -eq 0 ]; then
    echo "✓ 依赖安装成功"
else
    echo "✗ 依赖安装失败"
    echo "  请检查网络连接或手动运行: pip install -r requirements.txt"
    exit 1
fi

# 检查系统工具
echo "[6/6] 检查系统工具..."

# 检查 ffmpeg
if command -v ffmpeg &> /dev/null; then
    FFMPEG_VERSION=$(ffmpeg -version 2>&1 | head -n 1)
    echo "✓ FFmpeg 已安装: $FFMPEG_VERSION"
else
    echo "⚠ FFmpeg 未找到（可选但推荐）"
    echo "  用于视频处理"
    if [[ "$OSTYPE" == "darwin"* ]]; then
        echo "  安装: brew install ffmpeg"
    else
        echo "  安装: sudo apt install ffmpeg"
    fi
fi

# 检查 aria2
if command -v aria2c &> /dev/null; then
    ARIA2_VERSION=$(aria2c --version 2>&1 | head -n 1)
    echo "✓ Aria2 已安装: $ARIA2_VERSION"
else
    echo "⚠ Aria2 未找到（可选）"
    echo "  用于视频下载加速"
    if [[ "$OSTYPE" == "darwin"* ]]; then
        echo "  安装: brew install aria2"
    else
        echo "  安装: sudo apt install aria2"
    fi
fi

# 创建必要的目录
echo ""
echo "创建必要的目录..."
directories=("work-dir" "AppData/cache" "AppData/models" "AppData/logs")
for dir in "${directories[@]}"; do
    if [ ! -d "$dir" ]; then
        mkdir -p "$dir"
        echo "✓ 创建目录: $dir"
    fi
done

echo ""
echo "========================================"
echo "环境设置完成！"
echo "========================================"
echo ""
echo "运行应用:"
echo "  ./run.sh"
echo "  或"
echo "  source venv/bin/activate"
echo "  python main.py"
echo ""
