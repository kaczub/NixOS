"""Synchronizuj tylko przypięte aplikacje Docka po instalacji przez Homebrew."""

import plistlib
import subprocess
import sys
from pathlib import Path
from urllib.parse import unquote, urlparse

apps = [Path(arg) for arg in sys.argv[1:] if Path(arg).is_dir()]
if not apps:
    sys.exit(0)

defaults = "/usr/bin/defaults"
domain = "com.apple.dock"
prefs = plistlib.loads(subprocess.check_output([defaults, "export", domain, "-"]))
current = []
for tile in prefs.get("persistent-apps", []):
    url = tile.get("tile-data", {}).get("file-data", {}).get("_CFURLString", "")
    current.append(Path(unquote(urlparse(url).path)).resolve() if url else None)
if current == [app.resolve() for app in apps]:
    sys.exit(0)

tiles = [
    {"tile-type": "file-tile", "tile-data": {"file-data": {
        "_CFURLString": app.as_uri() + "/", "_CFURLStringType": 15
    }}}
    for app in apps
]
subprocess.run([defaults, "write", domain, "persistent-apps",
                plistlib.dumps(tiles).decode()], check=True)
subprocess.run(["/usr/bin/killall", "Dock"], check=False)
