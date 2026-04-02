import sys
import subprocess
import json
import logging
from pathlib import Path
from typing import List, Dict, Optional

logger = logging.getLogger(__name__)

VENV_PYTHON = Path("/app/.venv/bin/python")
UV_BIN = Path("/app/.venv/bin/uv")


class PackageManager:
    @staticmethod
    def _get_uv() -> str:
        if UV_BIN.exists():
            return str(UV_BIN)
        return "uv"

    @staticmethod
    def _get_python() -> str:
        if VENV_PYTHON.exists():
            return str(VENV_PYTHON)
        return sys.executable

    @staticmethod
    def list_installed_packages() -> List[Dict[str, str]]:
        try:
            uv = PackageManager._get_uv()
            process = subprocess.Popen(
                [uv, "pip", "list", "--format=json"],
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                text=True,
            )
            stdout, stderr = process.communicate()

            if process.returncode != 0:
                logger.error(
                    f"Failed to list packages (exited {process.returncode}): {stderr}"
                )
                return []

            try:
                packages = json.loads(stdout)
                return packages
            except json.JSONDecodeError as e:
                logger.error(
                    f"Failed to parse uv pip list output: {e}. Output was: {stdout}"
                )
                return []
        except Exception as e:
            logger.error(f"Error listing packages: {str(e)}")
            return []

    @staticmethod
    def get_package_version(package_name: str) -> Optional[str]:
        packages = PackageManager.list_installed_packages()
        for pkg in packages:
            if pkg["name"].lower() == package_name.lower():
                return pkg["version"]
        return None

    @staticmethod
    def install_package(package_name: str) -> bool:
        try:
            logger.info(f"Installing package: {package_name}")
            uv = PackageManager._get_uv()
            result = subprocess.run(
                [uv, "pip", "install", package_name],
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                text=True,
            )
            if result.returncode != 0:
                logger.error(f"Failed to install {package_name}: {result.stderr}")
                return False
            return True
        except Exception as e:
            logger.error(f"Failed to install {package_name}: {str(e)}")
            return False

    @staticmethod
    def upgrade_package(package_name: str) -> bool:
        try:
            logger.info(f"Upgrading package: {package_name}")
            uv = PackageManager._get_uv()
            result = subprocess.run(
                [uv, "pip", "install", "--upgrade", package_name],
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                text=True,
            )
            if result.returncode != 0:
                logger.error(f"Failed to upgrade {package_name}: {result.stderr}")
                return False
            return True
        except Exception as e:
            logger.error(f"Failed to upgrade {package_name}: {str(e)}")
            return False
