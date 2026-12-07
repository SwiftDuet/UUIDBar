#!/usr/bin/env python3
"""Runs sdgen once, which generates the JavaScript of the window from its Swift declarations."""

import subprocess
import sys
from pathlib import Path

root = Path(__file__).resolve().parent.parent

sys.exit(subprocess.run(["sdgen", "Sources/UUIDBar", "-e", "js"], cwd=root).returncode)
