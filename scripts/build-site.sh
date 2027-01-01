#!/bin/bash
set -e
cd "$(dirname "$0")/.."
rm -rf _site
(cd app && npm install && npm run build)
cp -R app/dist _site
cp -R standalone _site/standalone
cp -R site/. _site/
python3 - <<'PYI'
import os
from pathlib import Path
for f in Path("_site").rglob("*.html"):
    b = f.read_bytes()
    i = b.lower().rfind(b"</body>")
    if i >= 0:
        src = os.path.relpath("_site/i18n.js", f.parent).replace(os.sep, "/")
        f.write_bytes(b[:i] + f'<script charset="utf-8" src="{src}"></script>'.encode() + b[i:])
PYI

(cd web && npm install && npx astro build --base /website-templates/restaurant)
cp -R web/dist _site/restaurant

(cd web && SITE=gym npx astro build --base /website-templates/gym --outDir dist-gym)
cp -R web/dist-gym _site/gym
