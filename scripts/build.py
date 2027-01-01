#!/usr/bin/env python3
"""把 src/ 和 shared/ 组装成网站，输出到 _site/"""
import json, os, re, shutil, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parent.parent

def render(text, partials):
    def part(m):
        html = (partials / f"{m[1].decode()}.html").read_bytes()
        if m[2]:  # 高亮第 n 个菜单项
            items = [x.end() - 1 for x in re.finditer(rb"<li>", html)]
            at = items[int(m[2])]
            html = html[:at] + b' class="active"' + html[at:]
        return html
    return re.sub(rb"<!--@include ([\w-]+)(?: active=(\d+))?-->", part, text)

def build(out, inject=True):
    shutil.rmtree(out, ignore_errors=True)
    for manifest in sorted(ROOT.glob("src/*/*/template.json")):
        src = manifest.parent
        dest = out / "templates" / src.relative_to(ROOT / "src")
        shutil.copytree(src / "files", dest)
        for target, name in json.loads(manifest.read_text(encoding="utf-8"))["shared"].items():
            (dest / target).parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(ROOT / "shared" / name, dest / target)
        for page in (src / "pages").glob("*.html"):
            (dest / page.name).write_bytes(render(page.read_bytes(), src / "partials"))
    if inject:
        shutil.copytree(ROOT / "site", out, dirs_exist_ok=True)
        for f in out.rglob("*.html"):
            data = f.read_bytes()
            i = data.lower().rfind(b"</body>")
            if i >= 0:
                path = os.path.relpath(out / "i18n.js", f.parent).replace(os.sep, "/")
                f.write_bytes(data[:i] + f'<script charset="utf-8" src="{path}"></script>'.encode() + data[i:])

if __name__ == "__main__":
    build(ROOT / "_site")
    print("已生成 _site/")
