#!/bin/bash
set -e
cd "$(dirname "$0")/.."
rm -rf _site && mkdir _site
cp -R templates _site/
cp -R site/. _site/
python3 - <<'INJECT'
import os
from pathlib import Path
for f in Path("_site").rglob("*.html"):
    b = f.read_bytes()
    i = b.lower().rfind(b"</body>")
    if i >= 0:
        src = os.path.relpath("_site/i18n.js", f.parent).replace(os.sep, "/")
        f.write_bytes(b[:i] + f'<script charset="utf-8" src="{src}"></script>'.encode() + b[i:])
INJECT
