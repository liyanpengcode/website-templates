# G1:11 个多页模板合并版

    npm install
    npm run dev      # 首页 http://localhost:4321/ ,页面形如 /education/index.html
    npm run build    # 输出到 dist/

- `src/sections/`:区块模板,页眉页脚等跨页面共用
- `src/themes/*.json`:每个主题各页面的区块、文字和图片
- `assets/`:shared 为全部主题相同的文件
- contact 等页面的 PHP 文件按原样复制,本地开发服务器不执行 PHP
- education 主题调用 http://localhost:3000/api,需先启动后端;未包含 test-debug.html

主题:education(above-educational-bootstrap-responsive-template)、basic(basic-free-html5-template-for-multi-purpose)、restaurant(bestro-restaurant-bootstrap-html5-template)、car(car-care-auto-mobile-html5-bootstrap-web-template)、creative(creative-bee-corporate-free-html5-web-template)、delight(delight-multi-purpose-free-html5-website-template)、everest(everest-corporate-business-bootstrap-template)、ladder(free-bootstrap-template-for-multi-purpose-ladder)、moto(moto-business-html5-responsive-web-template)、realestate(park-city-bootstrap-html-real-estate-responsive-template)、swifty(swifty-business-html5-website-template)
