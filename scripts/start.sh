#!/bin/bash
# 启动后端和网站（需要先启动 MongoDB），打开 http://localhost:8000
cd "$(dirname "$0")/.."
bash scripts/build-site.sh
(cd backend/node && npm install && npm run dev) &
trap 'kill 0' EXIT
python3 -m http.server 8000 -d _site
