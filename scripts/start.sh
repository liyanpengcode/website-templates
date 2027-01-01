#!/bin/bash
# 启动后端和企业多页模板（需要先启动 MongoDB）。按 Ctrl+C 同时停止
set -e
cd "$(dirname "$0")/.."
(cd backend/node && npm install && npm run dev) &
trap 'kill 0' EXIT
cd templates/multipage
npm install
npm run dev
