#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
VideoCaptioner 环境检查脚本
用于验证运行环境是否正确配置
"""

import sys
import importlib
import os
from pathlib import Path

# 设置 Windows 控制台编码
if sys.platform == 'win32':
    try:
        # 尝试设置 UTF-8 编码
        import io
        sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
        sys.stderr = io.TextIOWrapper(sys.stderr.buffer, encoding='utf-8', errors='replace')
    except:
        pass

def check_python_version():
    """检查 Python 版本"""
    print("=" * 50)
    print("检查 Python 版本...")
    version = sys.version_info
    print(f"  Python 版本: {version.major}.{version.minor}.{version.micro}")
    
    if version.major < 3 or (version.major == 3 and version.minor < 8):
        print("  [X] Python 版本过低，需要 Python 3.8 或更高版本")
        return False
    else:
        print("  [OK] Python 版本符合要求")
        return True

def check_package(package_name, import_name=None):
    """检查包是否已安装"""
    if import_name is None:
        import_name = package_name
    
    try:
        module = importlib.import_module(import_name)
        version = getattr(module, '__version__', '未知版本')
        print(f"  [OK] {package_name}: {version}")
        return True
    except ImportError:
        print(f"  [X] {package_name}: 未安装")
        return False

def check_required_packages():
    """检查必需的包"""
    print("\n" + "=" * 50)
    print("检查必需的 Python 包...")
    
    packages = [
        ("PyQt5", "PyQt5"),
        ("openai", "openai"),
        ("diskcache", "diskcache"),
        ("yt_dlp", "yt_dlp"),
        ("pydub", "pydub"),
        ("requests", "requests"),
        ("psutil", "psutil"),
        ("langdetect", "langdetect"),
        ("tenacity", "tenacity"),
    ]
    
    all_ok = True
    for package_name, import_name in packages:
        if not check_package(package_name, import_name):
            all_ok = False
    
    return all_ok

def check_optional_packages():
    """检查可选的包"""
    print("\n" + "=" * 50)
    print("检查可选的 Python 包...")
    
    optional_packages = [
        ("GPUtil", "GPUtil"),
    ]
    
    for package_name, import_name in optional_packages:
        check_package(package_name, import_name)

def check_system_tools():
    """检查系统工具"""
    print("\n" + "=" * 50)
    print("检查系统工具...")
    
    import subprocess
    
    tools = {
        "ffmpeg": ["ffmpeg", "-version"],
        "aria2": ["aria2c", "--version"],
    }
    
    for tool_name, cmd in tools.items():
        try:
            result = subprocess.run(
                cmd, 
                capture_output=True, 
                text=True,
                timeout=5
            )
            if result.returncode == 0:
                version_line = result.stdout.split('\n')[0] if result.stdout else "已安装"
                print(f"  [OK] {tool_name}: {version_line[:50]}")
            else:
                print(f"  [!] {tool_name}: 未找到（可选）")
        except (FileNotFoundError, subprocess.TimeoutExpired):
            print(f"  [!] {tool_name}: 未找到（可选）")

def check_directories():
    """检查必要的目录"""
    print("\n" + "=" * 50)
    print("检查项目目录...")
    
    directories = [
        "app",
        "resource",
        "work-dir",
        "AppData",
    ]
    
    all_ok = True
    for dir_name in directories:
        dir_path = Path(dir_name)
        if dir_path.exists():
            print(f"  [OK] {dir_name}/")
        else:
            print(f"  [!] {dir_name}/: 不存在（将自动创建）")
            if dir_name in ["work-dir", "AppData"]:
                try:
                    dir_path.mkdir(parents=True, exist_ok=True)
                    print(f"    -> 已创建 {dir_name}/")
                except Exception as e:
                    print(f"    [X] 创建失败: {e}")
                    all_ok = False
    
    return all_ok

def check_main_file():
    """检查主文件"""
    print("\n" + "=" * 50)
    print("检查主程序文件...")
    
    main_file = Path("main.py")
    if main_file.exists():
        print("  [OK] main.py 存在")
        return True
    else:
        print("  [X] main.py 不存在")
        print("    请确保在项目根目录运行此脚本")
        return False

def main():
    """主函数"""
    print("\n" + "=" * 50)
    print("VideoCaptioner 环境检查")
    print("=" * 50)
    
    results = []
    
    # 检查 Python 版本
    results.append(check_python_version())
    
    # 检查主文件
    results.append(check_main_file())
    
    # 检查必需的包
    results.append(check_required_packages())
    
    # 检查可选的包
    check_optional_packages()
    
    # 检查系统工具
    check_system_tools()
    
    # 检查目录
    results.append(check_directories())
    
    # 总结
    print("\n" + "=" * 50)
    print("检查结果总结")
    print("=" * 50)
    
    if all(results):
        print("[OK] 所有必需组件检查通过！")
        print("\n可以运行以下命令启动应用：")
        print("  Windows: run.bat")
        print("  macOS/Linux: ./run.sh")
        print("  或直接运行: python main.py")
        return 0
    else:
        print("[X] 部分必需组件缺失")
        print("\n请运行环境设置脚本：")
        print("  Windows: powershell -ExecutionPolicy Bypass -File setup_env.ps1")
        print("  macOS/Linux: ./setup_env.sh")
        return 1

if __name__ == "__main__":
    sys.exit(main())
