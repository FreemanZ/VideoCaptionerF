import logging
import os
from pathlib import Path

VERSION = "v0.1.0"
YEAR = 2025
APP_NAME = "VideoCaptionerF"
AUTHOR = "Weifeng & Contributors"
ORIGINAL_AUTHOR = "Weifeng"

# Original repository
ORIGINAL_REPO_URL = "https://github.com/WEIFENG2333/VideoCaptioner"

# Fork repository
HELP_URL = "https://github.com/Freemanz/VideoCaptionerF"
GITHUB_REPO_URL = "https://github.com/Freemanz/VideoCaptionerF"
RELEASE_URL = "https://github.com/Freemanz/VideoCaptionerF/releases/latest"
FEEDBACK_URL = "https://github.com/Freemanz/VideoCaptionerF/issues"

# 路径
ROOT_PATH = Path(__file__).parent.parent

RESOURCE_PATH = ROOT_PATH / "resource"
APPDATA_PATH = ROOT_PATH / "AppData"
WORK_PATH = ROOT_PATH / "work-dir"


BIN_PATH = RESOURCE_PATH / "bin"
ASSETS_PATH = RESOURCE_PATH / "assets"
SUBTITLE_STYLE_PATH = RESOURCE_PATH / "subtitle_style"
TRANSLATIONS_PATH = RESOURCE_PATH / "translations"

LOG_PATH = APPDATA_PATH / "logs"
SETTINGS_PATH = APPDATA_PATH / "settings.json"
CACHE_PATH = APPDATA_PATH / "cache"
MODEL_PATH = APPDATA_PATH / "models"

FASER_WHISPER_PATH = BIN_PATH / "Faster-Whisper-XXL"

# 日志配置
LOG_LEVEL = logging.INFO
LOG_FORMAT = "%(asctime)s - %(name)s - %(levelname)s - %(message)s"

# 环境变量添加 bin 路径，添加到PATH开头以优先使用
os.environ["PATH"] = str(FASER_WHISPER_PATH) + os.pathsep + os.environ["PATH"]
os.environ["PATH"] = str(BIN_PATH) + os.pathsep + os.environ["PATH"]

# 添加 VLC 路径
os.environ["PYTHON_VLC_MODULE_PATH"] = str(BIN_PATH / "vlc")

# 创建路径
for p in [CACHE_PATH, LOG_PATH, WORK_PATH, MODEL_PATH]:
    p.mkdir(parents=True, exist_ok=True)
