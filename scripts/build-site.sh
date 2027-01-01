#!/bin/bash
# 构建整个网站到 _site/
set -e
cd "$(dirname "$0")/.."
rm -rf _site && mkdir _site
for p in multipage onepage industry; do
  (cd templates/$p && npm install && npm run build)
  cp -R templates/$p/dist _site/$p
done
cp -R templates/standalone _site/
cp -R site/. _site/
