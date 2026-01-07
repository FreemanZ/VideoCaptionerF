#!/bin/bash
# VideoCaptioner Launcher for macOS/Linux
# 自动检测并设置运行环境

set -e  # 遇到错误立即退出

echo "========================================"
echo "VideoCaptioner 启动脚本"
echo "========================================"
echo ""

# Check Python installation
echo "[1/5] 检查 Python 环境..."
if ! command -v python3 &> /dev/null && ! command -v python &> /dev/null; then
    echo "[错误] 未找到 Python"
    echo "  macOS: brew install python3"
    echo "  Linux: sudo apt install python3 python3-pip python3-venv"
    echo ""
    echo "  或者运行环境设置脚本: ./setup_env.sh"
    exit 1
fi

# Determine Python command
if command -v python3 &> /dev/null; then
    PYTHON_CMD="python3"
    PIP_CMD="pip3"
else
    PYTHON_CMD="python"
    PIP_CMD="pip"
fi

$PYTHON_CMD --version
echo "[✓] Python 环境正常"
echo ""

# Check if main.py exists
if [ ! -f "main.py" ]; then
    echo "[错误] main.py 未找到，请从项目根目录运行此脚本"
    exit 1
fi

# Create virtual environment if not exists
echo "[2/5] 检查虚拟环境..."
if [ ! -d "venv" ]; then
    echo "[提示] 虚拟环境不存在，正在创建..."
    $PYTHON_CMD -m venv venv
    if [ $? -ne 0 ]; then
        echo "[错误] 虚拟环境创建失败"
        echo "建议运行环境设置脚本: ./setup_env.sh"
        exit 1
    fi
    echo "[✓] 虚拟环境创建成功"
else
    echo "[✓] 虚拟环境已存在"
fi
echo ""

# Activate virtual environment
echo "[3/5] 激活虚拟环境..."
source venv/bin/activate
if [ $? -ne 0 ]; then
    echo "[错误] 无法激活虚拟环境"
    exit 1
fi
echo "[✓] 虚拟环境已激活"
echo ""

# Check and install dependencies
echo "[4/5] 检查依赖包..."
if ! $PYTHON_CMD -c "import PyQt5" 2>/dev/null; then
    echo "[提示] 依赖包未安装，正在安装..."
    echo "这可能需要几分钟时间，请耐心等待..."
    $PYTHON_CMD -m pip install --upgrade pip setuptools wheel --quiet
    $PIP_CMD install -r requirements.txt
    if [ $? -ne 0 ]; then
        echo "[错误] 依赖安装失败"
        echo "请检查网络连接或手动运行: pip install -r requirements.txt"
        exit 1
    fi
    echo "[✓] 依赖安装完成"
else
    echo "[✓] 依赖包已安装"
fi
echo ""

# Run the application
echo "[5/5] 启动应用..."
echo "========================================"
echo ""
$PYTHON_CMD main.py