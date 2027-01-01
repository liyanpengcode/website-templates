#!/bin/bash
# 构建整个网站到 _site/
set -e
cd "$(dirname "$0")/.."
rm -rf _site && mkdir _site
for p in multipage onepage industry; do
  (cd templates/$p && npm install && npm run build)
  cp -R templates/$p/dist _site/$p
done
cp -R templates/standalone templates/demos _site/
{
  echo '<!doctype html><html lang="zh"><meta charset="utf-8"><meta name="viewport" content="width=device-width"><title>网站模板库</title><body><h1>网站模板库</h1>'
  echo '<ul><li><a href="multipage/index.html">企业多页网站</a></li><li><a href="onepage/index.html">单页推广网站</a></li><li><a href="industry/index.html">行业主题</a></li></ul><h2>独立模板和示例</h2><ul>'
  for d in _site/standalone/* _site/demos/*; do
    n=${d#_site/}
    if [ -f "$d/index.html" ]; then echo "<li><a href=\"$n/index.html\">$n</a></li>"; fi
  done
  echo '</ul></body></html>'
} > _site/index.html
