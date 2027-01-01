# G2:8 个单页模板合并版

需要 Node.js 18.20.8 以上(建议 20 或 22)。

    npm install
    npm run dev      # 打开 http://localhost:4321/fitness/ (末尾斜杠不能省)
    npm run build    # 输出到 dist/

- `src/sections/`:页面区块模板,`-v1`、`-v2` 表示结构不同的版本
- `src/themes/*.json`:每个主题的区块顺序、文字和图片
- `assets/shared/`:8 个主题完全相同的文件;`assets/<主题>/`:各自的文件
- `public/` 每次构建时自动生成,不要手改

主题:fitness(add-life-health-fitness-free-bootstrap-html5-template)、beauty(aroma-beauty-and-spa-responsive-bootstrap-template)、cloud(cloud-hosting-free-bootstrap-responsive-website-template)、elegant(elegant-free-multi-purpose-bootstrap-responsive-template)、corporate(frames-corporate-bootstrap-free-html5-template)、hosting(speed-hosting-bootstrap-free-html5-template)、business(team-business-flat-bootstrap-html5-template)、techking(techking-free-html5-template-for-corporate-business)
