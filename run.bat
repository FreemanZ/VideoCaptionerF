@echo off
:: VideoCaptioner Launcher for Windows
:: 自动检测并设置运行环境

echo ========================================
echo VideoCaptioner 启动脚本
echo ========================================
echo.

:: Check Python installation
echo [1/5] 检查 Python 环境...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [错误] 未找到 Python
    echo 请从 https://www.python.org/downloads/ 下载并安装 Python 3.8+
    echo.
    echo 或者运行环境设置脚本:
    echo   powershell -ExecutionPolicy Bypass -File setup_env.ps1
    pause
    exit /b 1
)
python --version
echo [✓] Python 环境正常
echo.

:: Check if main.py exists
if not exist "main.py" (
    echo [错误] main.py 未找到，请从项目根目录运行此脚本
    pause
    exit /b 1
)

:: Create virtual environment if not exists
echo [2/5] 检查虚拟环境...
if not exist "venv" (
    echo [提示] 虚拟环境不存在，正在创建...
    python -m venv venv
    if %errorlevel% neq 0 (
        echo [错误] 虚拟环境创建失败
        echo 建议运行环境设置脚本: powershell -ExecutionPolicy Bypass -File setup_env.ps1
        pause
        exit /b 1
    )
    echo [✓] 虚拟环境创建成功
) else (
    echo [✓] 虚拟环境已存在
)
echo.

:: Activate virtual environment
echo [3/5] 激活虚拟环境...
call venv\Scripts\activate.bat
if %errorlevel% neq 0 (
    echo [错误] 无法激活虚拟环境
    pause
    exit /b 1
)
echo [✓] 虚拟环境已激活
echo.

:: Check and install dependencies
echo [4/5] 检查依赖包...
python -c "import PyQt5" >nul 2>&1
if %errorlevel% neq 0 (
    echo [提示] 依赖包未安装，正在安装...
    echo 这可能需要几分钟时间，请耐心等待...
    python -m pip install --upgrade pip setuptools wheel --quiet
    pip install -r requirements.txt
    if %errorlevel% neq 0 (
        echo [错误] 依赖安装失败
        echo 请检查网络连接或手动运行: pip install -r requirements.txt
        pause
        exit /b 1
    )
    echo [✓] 依赖安装完成
) else (
    echo [✓] 依赖包已安装
)
echo.

:: Run the application
echo [5/5] 启动应用...
echo ========================================
echo.
python main.py

:: Pause on error
if %errorlevel% neq 0 (
    echo.
    echo ========================================
    echo 应用退出时发生错误 (错误代码: %errorlevel%)
    echo ========================================
    pause
)